# 06_routes — Scenic routing and journey UI
Role: stage-specific implementer. Read only named input references and necessary project code.
## Inputs
../05_city_corridor/output/receipt.json and artifacts (accepted)
- Stable resources: shared/ENGINEERING_SPEC.md; shared/signature_journeys.csv; shared/design/DESIGN_SYSTEM.md
- ../../shared/APPROVED_DECISIONS.md and ../../_config/targets.json (targets only).
## Process
Implement address/POI/coordinate search, 3 route types, animated preview, distance/duration/highlights, detour budget and manual corridor; use actual loaded geographic graph, planner through arrival.
Execute real commands/tools; record exact versions/commands, results and screenshots/video where appropriate. Resolve blocked inputs or write blocker; never fabricate results. Commit only if owner allows; retain reversible local diffs and exact worktree identity.
## Outputs
Write these actual files in output/: route_tests.json, screens_review.md, route_manifest.json. Add output/receipt.json from ../../shared/templates/receipt.example.json, relative artifact names, checks with evidence, worktree identity, blockers. Store large binary assets in agreed project/data or local evidence path with hash in manifest, not dummy content.
## Gate
Collision-safe deterministic route tests and detour cap; full guest journey. Run python scripts/pipeline.py verify 06_routes at root. Obtain owner review before setting review=accepted, reviewer=owner identifier and status=complete. Run advance; next stage uses this receipt. If not passed, remain blocked and log next action.
