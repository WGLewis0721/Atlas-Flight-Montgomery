param(
    [Parameter(Mandatory)][string]$SourceDem,
    [Parameter(Mandatory)][string]$PointProbe,
    [Parameter(Mandatory)][string]$QgisProcess
)

# Run in the QGIS/OSGeo4W environment so GDAL and PROJ use its bundled DLLs and database.
$ErrorActionPreference = 'Stop'
$dem = (Get-Item -LiteralPath $SourceDem).FullName
$probe = Get-Content -Raw -LiteralPath $PointProbe | ConvertFrom-Json
$output = Join-Path ([IO.Path]::GetTempPath()) ('AtlasGis-' + [guid]::NewGuid())
[void][IO.Directory]::CreateDirectory($output)
$projectedDem = Join-Path $output 'downtown-alabama-east.tif'
$samplePoint = Join-Path $output 'usgs-point.geojson'
$projectedPoint = Join-Path $output 'usgs-point-alabama-east.gpkg'
$pointCsv = Join-Path $output 'usgs-point.csv'
$pointLas = Join-Path $output 'usgs-point.las'

$proj = projinfo EPSG:26929
if ($LASTEXITCODE -ne 0 -or ($proj -join "`n") -notmatch 'Alabama East') {
    throw 'PROJ did not recognize NAD83 / Alabama East.'
}

gdalwarp -q -t_srs EPSG:26929 -r bilinear $dem $projectedDem
if ($LASTEXITCODE -ne 0) {
    throw "GDAL DEM reprojection failed: $LASTEXITCODE"
}

$rasterInfo = gdalinfo -json $projectedDem
if ($LASTEXITCODE -ne 0) {
    throw "GDAL could not read the reprojected DEM: $LASTEXITCODE"
}
$raster = $rasterInfo | ConvertFrom-Json -AsHashtable
if ($raster.coordinateSystem.wkt -notmatch 'ID\["EPSG",26929\]') {
    throw 'The output DEM did not report the expected projected CRS.'
}

$query = [uri]$probe.elevationQuery
$location = @{}
foreach ($part in $query.Query.TrimStart('?').Split('&')) {
    $key, $value = $part.Split('=', 2)
    $location[$key] = $value
}
@{
    type = 'FeatureCollection'
    features = @(@{
        type = 'Feature'
        geometry = @{ type = 'Point'; coordinates = @([double]$location.x, [double]$location.y) }
        properties = @{ elevation_m = $probe.elevationMeters; source = 'USGS EPQS' }
    })
} | ConvertTo-Json -Depth 7 | Set-Content -LiteralPath $samplePoint -Encoding utf8

& $QgisProcess --no-python --skip-loading-plugins run native:reprojectlayer -- `
    "INPUT=$samplePoint" 'TARGET_CRS=EPSG:26929' "OUTPUT=$projectedPoint" | Out-Host
if ($LASTEXITCODE -ne 0 -or !(Test-Path -LiteralPath $projectedPoint -PathType Leaf)) {
    throw "QGIS point reprojection failed: $LASTEXITCODE"
}
$vectorInfo = ogrinfo -json -al $projectedPoint
if ($LASTEXITCODE -ne 0) {
    throw "OGR could not read the reprojected GeoPackage: $LASTEXITCODE"
}
$vector = $vectorInfo | ConvertFrom-Json -AsHashtable
if ($vector.layers[0].featureCount -ne 1 -or
    $vector.layers[0].geometryFields[0].coordinateSystem.wkt -notmatch 'ID\["EPSG",26929\]') {
    throw 'The QGIS GeoPackage did not contain the expected projected point.'
}

@('X,Y,Z', "$($location.x),$($location.y),$($probe.elevationMeters)") |
    Set-Content -LiteralPath $pointCsv -Encoding ascii
pdal translate -i $pointCsv -o $pointLas --reader readers.text --writer writers.las `
    --readers.text.override_srs=EPSG:4326 --writers.las.scale_x=0.000001 --writers.las.scale_y=0.000001
if ($LASTEXITCODE -ne 0) {
    throw "PDAL could not write the sample LAS: $LASTEXITCODE"
}
$pointInfo = pdal info --summary $pointLas
if ($LASTEXITCODE -ne 0) {
    throw "PDAL could not read the sample LAS: $LASTEXITCODE"
}
$cloud = $pointInfo | ConvertFrom-Json -AsHashtable
if ($cloud.summary.num_points -ne 1 -or
    [Math]::Abs($cloud.summary.bounds.minz - $probe.elevationMeters) -gt 0.02) {
    throw 'The LAS round trip did not preserve the input sample within the test tolerance.'
}

[ordered]@{
    projectedCrs = 'EPSG:26929'
    rasterSize = $raster.size
    vectorFeatures = $vector.layers[0].featureCount
    rasterSha256 = (Get-FileHash -LiteralPath $projectedDem).Hash
    vectorSha256 = (Get-FileHash -LiteralPath $projectedPoint).Hash
    lasPoints = $cloud.summary.num_points
    lasSha256 = (Get-FileHash -LiteralPath $pointLas).Hash
    scratchDirectory = $output
} | ConvertTo-Json
