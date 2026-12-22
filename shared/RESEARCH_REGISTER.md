# Resource register — checked 2026-12-22

See [Montgomery source checks](references/montgomery-preflight.md) for the observed municipal query, USGS point sample, historical sources and rights status.

Verified pages and findings (specific local coverage/rights not yet verified).
| Resource | Use and verification |
|---|---|
| https://ruhrside.com/ | Creator reports hundreds of hours of Claude Code, German open data/OSM; not one prompt; engine/source stack not published in inspected page. Use method only, no copied game assets. |
| https://www.youtube.com/watch?v=OEaGEaCUq3g | Insomniac 2019 traversal GDC talk; greybox and physics prototype, iterative camera/steering; study publicly available content only. |
| https://gdcvault.com/play/1034283/Higher-Faster-Farther-Evolving-Traversal | 2024 Doug Sheahan developer session on new movement and speed; no proprietary code extraction. |
| https://www.gamedeveloper.com/design/don-t-mean-a-thing-if-you-aint-got-that-swing-in-i-spider-man-i- | Ryan Smith interview: physics and expressive camera, multiyear tuning. |
| https://www.gamedeveloper.com/programming/how-spider-man-2-s-traversal-physics-sling-a-faster-superhero-fantasy | Gliding pitch/yaw, playtesting and approachable interaction. |
| https://claudevideo.org/videos/spider-man-style-web-swinging-through-a-three-js-city | Shikhar demo, creator-reported Three.js assets; not independently verified code. |
| https://claudevideo.org/videos/web-swinging-hero-dives-between-skyscrapers-in-a-three-js | Iterative Three.js/Blender demo; no published prompt. |
| https://wccftech.com/gpt-6-3-astra-spider-man-browser-game/ | Astra browser demo, feasibility reference only. |
| https://arxiv.org/abs/2603.16021 | ICM paper v2; staged file architecture. |
| https://gis.montgomeryal.gov/server/rest/services/CitizenServe/BaseMap/MapServer | Verified layer catalog: address 6, building 7, streets 12, rail 13, rivers 22; source CRS 102629 esriFeet. Confirm query access, license, extents, dates and fields. |
| https://www.montgomeryal.gov/government/city-government/city-departments/geographical-information-system-gis | City GIS division inventory/contact; further datasets may require request. |
| https://www.usgs.gov/faqs/what-types-elevation-datasets-are-available-what-formats-do-they-come-and-where-can-i-download | USGS 3DEP DEM/LAS/LAZ; probe exact local tile inventory. |
| https://alabamamaps.ua.edu/aerials/Counties/Montgomery/Montgomery.html | Historical aerial index with 1950/1958/1964/1973 etc; choose nearest dated coverage, label differences. |
| https://alabamamaps.ua.edu/aerials/Counties/Montgomery/Montgomery_Obliques.htm | 1952 oblique aerial references, check reproduction rights. |
| https://www.loc.gov/item/sanborn00074_010/ | Montgomery Sanborn 1953 republication vol 1, 85 sheets; inspect individual sheets and rights. |
| https://www.loc.gov/item/sanborn00074_011/ | 1953 vol 2. |
| https://www.loc.gov/item/sanborn00074_012/ | 1953 vol 3. |
| https://cesium.com/learn/unreal/unreal-photorealistic-3d-tiles/ | Official Unreal plugin and georeferenced Google streaming; exact Montgomery coverage unknown. |
| https://developers.google.com/maps/documentation/tile/policies | Google tile policies; visible attribution mandatory where applicable, verify caching/derivation/offline/video rights before use. |
| https://dev.epicgames.com/documentation/unreal-engine/install-unreal-engine | Official installer workflow. |
| https://dev.epicgames.com/documentation/unreal-engine/unreal-mcp-in-unreal-editor | Official experimental Unreal MCP; check installed engine/plugin presence, local only dev tooling, configure both clients and smoke test. |
| https://dev.epicgames.com/documentation/en-us/unreal-engine/xr-best-practices-in-unreal-engine | VR performance and comfort settings. |
| https://dev.epicgames.com/documentation/unreal-engine/pixel-streaming-in-unreal-engine | Interactive server-rendered WebRTC, GPU cost and compatibility gates. |
| https://dev.epicgames.com/documentation/unreal-engine/movie-render-pipeline-in-unreal-engine | Sequencer/MRQ cinematic outputs. |
| https://developers.google.com/edge/mediapipe/solutions/vision/face_landmarker | Face landmarks and transformation matrices; head-pose adapter, locally processed. |
| https://developer.mozilla.org/en-US/docs/Web/API/DeviceOrientationEvent/requestPermission_static | Browser orientation permission requires supported secure context and user action. |

Additional discovery targets (not freshly validated): https://www.openstreetmap.org/copyright (license), https://www.openstreetmap.org (map), https://apps.nationalmap.gov/downloader/ (USGS download), https://archives.alabama.gov/ (archives), https://qgis.org/, https://gdal.org/, https://proj.org/, https://pdal.io/, https://www.blender.org/, https://ffmpeg.org/, https://github.com/ATDev-Inc/uemcp (third-party fallback candidate, inspect code, license and versions), https://code.claude.com/docs/ (MCP/skills), https://developers.openai.com/codex/ (Codex), https://github.com/RinDig/Interpretable-Context-Methodology-ICM- (prior context link; this turn could not open). Do not assume credentials/downloadability or permission. Pin fetched release/tag/hash, source date, license and usage; keep source links and summary notes rather than copying entire third-party articles. Do not use vendor map tiles to create a permanent asset library absent permission.
Paper Flight local reported path C:\Users\Willi\projects\paper-flight; GitHub search and 50 accessible repo list did not find it. Prior context reports Godot 4.7.2, earlier Three.js, 10 aircraft, 7 routes, 60Hz, lift/wind/slipstream; not live source inspection. Codex verifies local repo, read-only, records owned-asset provenance and remote. Port concepts/assets only, not Godot runtime.
