# Atlas Flight host preflight

The supplied production archive contains the authored brief, stage contracts, reference indexes and workflow scripts. The archive SHA-256 is `f6a04dbb98f439a97532cfb247b9b81f218248c2a3cb3eb5999a8d2fe81b7a75`.

## Local checks

- Git initialized a scratch repository, Git LFS generated a pointer, and the Atlas checkout has its local LFS hooks. GitHub authenticated access and the repository permissions were verified.
- Python executed in an isolated virtual environment. Node served and fetched a loopback HTTP response. FFmpeg encoded a 10-frame H.264 clip and the authored media checker verified it with FFprobe.
- Blender 5.2.2 LTS exported and re-imported a disposable triangle as GLB. Godot 4.7.2, installed under the ignored local tool directory, imported that GLB and produced a 320 × 240 OpenGL Compatibility frame on the laptop's Intel Iris Xe graphics. [Godot release](https://godotengine.org/download/archive/4.7.2-stable/)
- Playwright 1.66.1 rendered the authored offline design reference in Chromium 159.0.8154.6. The GitHub workflow runs the same browser assertion and verifies the on-disk stage layout.
- MediaPipe 1.5.0 ran local CPU inference on the vendor sample photo, returning 478 landmarks and a finite 4 × 4 face transform. The live webcam and steering loop still need consent and validation. [Google Face Landmarker](https://developers.google.com/edge/mediapipe/solutions/vision/face_landmarker?tab=Python)
- Claude Code and Codex CLI reported an active login. The eight bundled workflow skills for each client were checked against their counterparts and placed in their local discovery folders. Editor MCP calls remain pending.
- The [Montgomery source checks](../shared/references/montgomery-preflight.md) report an actual GIS footprint count and elevation response. They also record which sources need coverage or rights confirmation before use.
- QGIS 4.4.0 was installed through the reviewed WinGet package. The [GIS smoke](../stages/01_research/scripts/check-gis.ps1) used GDAL 3.13.3 to reproject a real USGS DEM sample, PROJ 9.8.1 with the verified NOAA Alabama grid, QGIS to reproject the USGS measurement to a GeoPackage, and PDAL 2.10.0 to round-trip the measurement through LAS. This checks file handling and the local horizontal transform. The production AOI and vertical datum remain open.

## Laptop development and production validation

Use the laptop for source validation, GIS conversion, Blender asset experiments, browser UI and input prototyping. The Godot compatibility check supplies a local 3D prototype path for portable GLB assets. Keep the authored Unreal target and handoff contracts in place. The Godot result covers a single test asset and frame. It leaves the Unreal build and Quest PCVR gates open.

The laptop reported 7.73 GiB usable RAM, integrated graphics and about 30 GiB free before installing tools. Epic recommends 32 GB of RAM and 8 GB of graphics RAM. The production editor, C++/SDK, packaging, Cesium, MRQ and editor MCP checks need access to a suitable Windows GPU workstation. The Quest Link, hands and controllers checks also require a connected physical headset and the active OpenXR runtime. [Epic hardware specifications](https://dev.epicgames.com/documentation/en-us/unreal-engine/hardware-and-software-specifications-for-unreal-engine)

Use the ignored `stages/00_provision/output/` for host receipts, logs, precise installed versions and unresolved local checks. Clone users can restore the bundled skill folders from the owner archive. Use the [vendor references](../stages/00_provision/references/vendor-documentation.md) when a suitable Unreal development workstation is available. Stage 00 remains pending until its real checks pass and the owner accepts the evidence.

## Reproduce the local MediaPipe check

Create a Python 3.12 x64 virtual environment and install the exact Windows wheels with `python -m pip install --only-binary=:all: --require-hashes -r setup/requirements-mediapipe-win-py312.txt` using that environment's interpreter. Run `python stages/07_controls_xr/scripts/face-landmarker-smoke.py MODEL IMAGE`. The [versioned model](https://storage.googleapis.com/mediapipe-models/face_landmarker/face_landmarker/float16/1/face_landmarker.task) yielded SHA-256 `64184e229b263107bc2b804c6625db1341ff2bb731874b0bcc2fe6544e0bc9ff`. The [vendor sample photo](https://storage.googleapis.com/mediapipe-assets/business-person.png) yielded SHA-256 `1f61cf0603cef77ffca4e24848ddf8290b5651d03b957e93b742c9ef963b5c11`.

## Reproduce the local GIS check

Use PowerShell 7 with the QGIS installation's `bin` directory on `PATH`. For the preferred Alabama transform, add the cache directory containing the verified [NOAA grid](https://cdn.proj.org/us_noaa_alhpgn.tif) alongside the QGIS PROJ database directory in `PROJ_DATA`. The [PROJ catalog](https://cdn.proj.org/files.geojson) gives SHA-256 `bc633833c2b03ec4c9776c7b89952e6a50e926f9cc1202302bb9e36df8e93383`. Use the QGIS process executable with the QGIS and Qt runtime paths set for the same shell. Pass the sampled DEM, probe JSON and QGIS executable into `stages/01_research/scripts/check-gis.ps1` as `-SourceDem`, `-PointProbe` and `-QgisProcess`.
