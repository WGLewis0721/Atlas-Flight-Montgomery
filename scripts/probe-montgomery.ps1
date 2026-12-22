param([ValidateRange(1, 120)][int]$TimeoutSec = 25)

$ErrorActionPreference = 'Stop'
$footprints = 'https://gis.montgomeryal.gov/server/rest/services/OneView/Buildings_And_Addressess/MapServer/1/query?f=json&where=1%3D1&geometry=-86.315%2C32.369%2C-86.299%2C32.387&geometryType=esriGeometryEnvelope&inSR=4326&spatialRel=esriSpatialRelIntersects&returnCountOnly=true'
$elevation = 'https://epqs.nationalmap.gov/v1/json?x=-86.3009&y=32.3771&units=Meters&wkid=4326&includeDate=True'

$city = Invoke-RestMethod -Uri $footprints -TimeoutSec $TimeoutSec
if ($city.error -or $city.count -le 0) {
    throw 'Montgomery GIS did not return a positive downtown footprint count.'
}

$usgs = Invoke-RestMethod -Uri $elevation -TimeoutSec $TimeoutSec
$meters = 0.0
if ($usgs.error -or $usgs.location.spatialReference.wkid -ne 4326 -or
    ![double]::TryParse([string]$usgs.value, [System.Globalization.CultureInfo]::InvariantCulture, [ref]$meters) -or
    ![double]::IsFinite($meters)) {
    throw 'USGS did not return a numeric elevation for the WGS84 point.'
}

[ordered]@{
    observedAt = (Get-Date).ToUniversalTime().ToString('o')
    footprintCount = $city.count
    footprintQuery = $footprints
    elevationMeters = $meters
    elevationRasterId = $usgs.rasterId
    resolutionMeters = $usgs.resolution
    acquisitionDate = $usgs.attributes.AcquisitionDate
    elevationQuery = $elevation
} | ConvertTo-Json
