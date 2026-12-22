# Montgomery source checks

The downtown points and envelope below were selected to test provider coverage. The production boundaries and historical period come from the authored stage instructions.

## City GIS

The City of Montgomery OneView service lists an address layer and a building footprint layer. The footprint layer returned 776 matches on an intersection query for WGS84 bounds `-86.315,32.369,-86.299,32.387`. Service metadata reported Web Mercator, EPSG:3857. The footprint vintage, redistribution rights and permission for derivative game and video use are pending item-level confirmation. Credit the City of Montgomery GIS Division and any listed source partners. [Montgomery OneView service](https://gis.montgomeryal.gov/server/rest/services/OneView/Buildings_And_Addressess/MapServer) · [Downtown count query](https://gis.montgomeryal.gov/server/rest/services/OneView/Buildings_And_Addressess/MapServer/1/query?f=json&where=1%3D1&geometry=-86.315%2C32.369%2C-86.299%2C32.387&geometryType=esriGeometryEnvelope&inSR=4326&spatialRel=esriSpatialRelIntersects&returnCountOnly=true)

## USGS elevation

The USGS Elevation Point Query Service returned approximately 83.68 meters at longitude `-86.3009`, latitude `32.3771` in WGS84. The result reported 1-meter source resolution, raster ID 87784 and acquisition date `1/2/2021`. This confirms a point sample. Verify the selected downloadable raster's full area coverage, horizontal and vertical datums, acquisition metadata and checksum before use. The National Map states its data are public domain and requests credit to the USGS National Geospatial Program. [Point query](https://epqs.nationalmap.gov/v1/json?x=-86.3009&y=32.3771&units=Meters&wkid=4326&includeDate=True) · [USGS terms](https://www.usgs.gov/faqs/what-are-terms-uselicensing-map-services-and-data-national-map)

The USGS 3DEP image service also returned a 128 × 128 GeoTIFF for the downtown envelope used in the footprint query. The raw sample and its provenance are stored locally under `data/raw/usgs/`. SHA-256 `a775293509d39a10f803d12933992458ac16b3c9ce2ae75ffacc212863ddf842`. The service snapshot describes data published through November 23, 2026. Use this sample for raster tooling checks while the production terrain inventory is pending. [USGS elevation service metadata](https://elevation.nationalmap.gov/arcgis/rest/services/3DEPElevation/ImageServer)

## Historical maps and photography

- The Library of Congress item identifies the Montgomery Sanborn map as dated 1950 and labels the digitized Sanborn collection public domain. The credit line is Library of Congress, Geography and Map Division, Sanborn Maps Collection. Review each sheet against the target blocks and georeference any sheet used for geometry. [Montgomery Sanborn map, image 2](https://www.loc.gov/resource/g3974mm.g3974mm_g00074195002/?sp=2)
- The University of Alabama lists Montgomery aerials covering Alabama State University and Huntingdon College in 1950, 1958, 1964 and 2009. Verify the frame, footprint, datum and rights with the holder before incorporating its imagery. [University of Alabama aerial catalog](https://alabamamaps.ua.edu/aerials/Counties/Montgomery/Montgomery.html)
- The Alabama Department of Archives and History collection is a discovery source for street-level and architectural references. Confirm coverage, the rights statement and attribution for each selected item. [Alabama Photographs and Pictures Collection](https://digital.archives.alabama.gov/digital/collection/photo)

## Streaming coverage and traversal research

- Cesium describes how to stream Google Photorealistic 3D Tiles and display provider credits. Montgomery coverage, target-block quality, capture rights and provider costs are open. Verify in a licensed live session before selecting this provider. Keep tile caches and tokens out of Git. [Cesium Unreal guide](https://cesium.com/learn/unreal/unreal-photorealistic-3d-tiles) · [Cesium attribution](https://cesium.com/learn/ion/content-usage-and-attribution-guide/) · [Google Map Tiles API policies](https://developers.google.com/maps/documentation/tile/policies)
- Doug Sheahan's public GDC talk covers the iteration of traversal controls for usability. Use the talk to inform questions about responsiveness and player control and build original Atlas Flight mechanics and assets. [Concrete Jungle Gym](https://www.gdcvault.com/play/1026422/Concrete-Jungle-Gym-Building-Traversal)
- The local Paper Flight checkout contains aircraft source and export files. Consider individual assets after the owner identifies assets for reuse and provides provenance. No Paper Flight files were copied.
