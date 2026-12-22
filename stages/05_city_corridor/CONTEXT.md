# 05_city_corridor — Actual downtown vertical slice
Role: stage-specific implementer. Read only named input references and necessary project code.
## Inputs
../04_flight/output/receipt.json and artifacts (accepted)
- Stable resources: shared/ENGINEERING_SPEC.md; shared/landmarks.csv
- ../../shared/APPROVED_DECISIONS.md and ../../_config/targets.json (targets only).
## Process
Hydrate legal GIS/imagery and terrain; build Capitol/Dexter/Court Square/Riverfront; verified anchors, safe obstacle geometry, LOD, city materials and quiet environment.
Execute real commands/tools; record exact versions/commands, results and screenshots/video where appropriate. Resolve blocked inputs or write blocker; never fabricate results. Commit only if owner allows; retain reversible local diffs and exact worktree identity.
## Outputs
Write these actual files in output/: corridor_coverage.geojson, landmark_registry.csv, visual_review.md. Add output/receipt.json from ../../shared/templates/receipt.example.json, relative artifact names, checks with evidence, worktree identity, blockers. Store large binary assets in agreed project/data or local evidence path with hash in manifest, not dummy content.
## Gate
Recognizable real corridor, matched photo checks, no fictitious topology. Run python scripts/pipeline.py verify 05_city_corridor at root. Obtain owner review before setting review=accepted, reviewer=owner identifier and status=complete. Run advance; next stage uses this receipt. If not passed, remain blocked and log next action.
