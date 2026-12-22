# 02_design — Design and reference assets
Role: stage-specific implementer. Read only named input references and necessary project code.
## Inputs
../01_research/output/receipt.json and artifacts (accepted)
- Stable resources: shared/design/DESIGN_SYSTEM.md; shared/design/golden_screens.html; shared/APPROVED_DECISIONS.md
- ../../shared/APPROVED_DECISIONS.md and ../../_config/targets.json (targets only).
## Process
Produce original high-fidelity desktop/mobile/VR mockups with verified imagery, tokens, component/state spec and canonical aircraft orthographic reference. Obtain owner sign-off screenshots; do not treat schematic images as real.
Execute real commands/tools; record exact versions/commands, results and screenshots/video where appropriate. Resolve blocked inputs or write blocker; never fabricate results. Commit only if owner allows; retain reversible local diffs and exact worktree identity.
## Outputs
Write these actual files in output/: design_approval.md, screen_manifest.json, aircraft_reference.md. Add output/receipt.json from ../../shared/templates/receipt.example.json, relative artifact names, checks with evidence, worktree identity, blockers. Store large binary assets in agreed project/data or local evidence path with hash in manifest, not dummy content.
## Gate
Approved screenshots and accessibility review. Run python scripts/pipeline.py verify 02_design at root. Obtain owner review before setting review=accepted, reviewer=owner identifier and status=complete. Run advance; next stage uses this receipt. If not passed, remain blocked and log next action.
