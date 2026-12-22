# 07_controls_xr — Control methods and PCVR
Role: stage-specific implementer. Read only named input references and necessary project code.
## Inputs
../06_routes/output/receipt.json and artifacts (accepted)
- Stable resources: shared/ENGINEERING_SPEC.md; shared/QA_SPEC.md
- ../../shared/APPROVED_DECISIONS.md and ../../_config/targets.json (targets only).
## Process
Add mouse, head pose, phone roll, controller, pause switching/recenter; Meta Quest PCVR, hand throw/point and controllers; comfort-first, real device tests, spectator prototype; no hardware claim without hardware.
Execute real commands/tools; record exact versions/commands, results and screenshots/video where appropriate. Resolve blocked inputs or write blocker; never fabricate results. Commit only if owner allows; retain reversible local diffs and exact worktree identity.
## Outputs
Write these actual files in output/: device_matrix.csv, xr_metrics.json, input_tests.json. Add output/receipt.json from ../../shared/templates/receipt.example.json, relative artifact names, checks with evidence, worktree identity, blockers. Store large binary assets in agreed project/data or local evidence path with hash in manifest, not dummy content.
## Gate
Real hardware captures and measured tracking/perf/comfort, unsupported flagged. Run python scripts/pipeline.py verify 07_controls_xr at root. Obtain owner review before setting review=accepted, reviewer=owner identifier and status=complete. Run advance; next stage uses this receipt. If not passed, remain blocked and log next action.
