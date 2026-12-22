# 04_flight — Aircraft, motion and camera
Role: stage-specific implementer. Read only named input references and necessary project code.
## Inputs
../03_foundation/output/receipt.json and artifacts (accepted)
- Stable resources: shared/ENGINEERING_SPEC.md; shared/QA_SPEC.md
- ../../shared/APPROVED_DECISIONS.md and ../../_config/targets.json (targets only).
## Process
Build asset and physically inspired simulation in greybox, profile/avoidance, camera modes and recovery; reuse verified own assets if useful; test deterministic replay at frame rates; compare recordings with desired feel.
Execute real commands/tools; record exact versions/commands, results and screenshots/video where appropriate. Resolve blocked inputs or write blocker; never fabricate results. Commit only if owner allows; retain reversible local diffs and exact worktree identity.
## Outputs
Write these actual files in output/: flight_metrics.json, flight_review.md, capture_manifest.json. Add output/receipt.json from ../../shared/templates/receipt.example.json, relative artifact names, checks with evidence, worktree identity, blockers. Store large binary assets in agreed project/data or local evidence path with hash in manifest, not dummy content.
## Gate
Actual flight video and metrics, owner feel sign-off. Run python scripts/pipeline.py verify 04_flight at root. Obtain owner review before setting review=accepted, reviewer=owner identifier and status=complete. Run advance; next stage uses this receipt. If not passed, remain blocked and log next action.
