# 03_foundation — Unreal project foundation
Role: stage-specific implementer. Read only named input references and necessary project code.
## Inputs
../02_design/output/receipt.json and artifacts (accepted)
- Stable resources: shared/ENGINEERING_SPEC.md; _config/targets.json
- ../../shared/APPROVED_DECISIONS.md and ../../_config/targets.json (targets only).
## Process
Scaffold separate UE C++ project and web folder; pin engine/plugins; implement georeferenced systems/map state, test fixtures, CI build scripts and package; no changes to Paper Flight.
Execute real commands/tools; record exact versions/commands, results and screenshots/video where appropriate. Resolve blocked inputs or write blocker; never fabricate results. Commit only if owner allows; retain reversible local diffs and exact worktree identity.
## Outputs
Write these actual files in output/: architecture.md, build.log, project_manifest.json. Add output/receipt.json from ../../shared/templates/receipt.example.json, relative artifact names, checks with evidence, worktree identity, blockers. Store large binary assets in agreed project/data or local evidence path with hash in manifest, not dummy content.
## Gate
Clean package and reproducible boot with tests. Run python scripts/pipeline.py verify 03_foundation at root. Obtain owner review before setting review=accepted, reviewer=owner identifier and status=complete. Run advance; next stage uses this receipt. If not passed, remain blocked and log next action.
