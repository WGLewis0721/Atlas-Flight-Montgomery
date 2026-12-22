# 11_history — Historical reconstruction
Role: stage-specific implementer. Read only named input references and necessary project code.
## Inputs
../10_sharing_web/output/receipt.json and artifacts (accepted)
- Stable resources: shared/RESEARCH_REGISTER.md; shared/ENGINEERING_SPEC.md
- ../../shared/APPROVED_DECISIONS.md and ../../_config/targets.json (targets only).
## Process
After present-day city accepted, reconstruct 2000/1975/1955 with evidence/date/era manifests; same-coordinate comparison and prelaunch time portal, era locked during active flight. Optional interpretive scenes reviewed.
Execute real commands/tools; record exact versions/commands, results and screenshots/video where appropriate. Resolve blocked inputs or write blocker; never fabricate results. Commit only if owner allows; retain reversible local diffs and exact worktree identity.
## Outputs
Write these actual files in output/: era_manifest.csv, historical_review.md, comparison_tests.json. Add output/receipt.json from ../../shared/templates/receipt.example.json, relative artifact names, checks with evidence, worktree identity, blockers. Store large binary assets in agreed project/data or local evidence path with hash in manifest, not dummy content.
## Gate
Four-era evidence and coverage; no invented historical accuracy. Run python scripts/pipeline.py verify 11_history at root. Obtain owner review before setting review=accepted, reviewer=owner identifier and status=complete. Run advance; next stage uses this receipt. If not passed, remain blocked and log next action.
