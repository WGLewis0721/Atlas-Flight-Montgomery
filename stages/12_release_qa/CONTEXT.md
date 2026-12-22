# 12_release_qa — Release readiness
Role: stage-specific implementer. Read only named input references and necessary project code.
## Inputs
../11_history/output/receipt.json and artifacts (accepted)
- Stable resources: shared/QA_SPEC.md; shared/APPROVED_DECISIONS.md
- ../../shared/APPROVED_DECISIONS.md and ../../_config/targets.json (targets only).
## Process
Clean checkout build, full regression, real hardware, source audit, coverage, accessibility, privacy and security. Track each claim to evidence; publish nothing until user approves.
Execute real commands/tools; record exact versions/commands, results and screenshots/video where appropriate. Resolve blocked inputs or write blocker; never fabricate results. Commit only if owner allows; retain reversible local diffs and exact worktree identity.
## Outputs
Write these actual files in output/: release_report.md, regression_results.json, package_manifest.json. Add output/receipt.json from ../../shared/templates/receipt.example.json, relative artifact names, checks with evidence, worktree identity, blockers. Store large binary assets in agreed project/data or local evidence path with hash in manifest, not dummy content.
## Gate
All required scopes verified or clearly blocked; owner signs release. Run python scripts/pipeline.py verify 12_release_qa at root. Obtain owner review before setting review=accepted, reviewer=owner identifier and status=complete. Run advance; next stage uses this receipt. If not passed, remain blocked and log next action.
