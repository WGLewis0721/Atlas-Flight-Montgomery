# 01_research — Research and data rights
Role: stage-specific implementer. Read only named input references and necessary project code.
## Inputs
../00_provision/output/receipt.json and artifacts (accepted)
- Stable resources: shared/RESEARCH_REGISTER.md; shared/templates/source_register.csv
- ../../shared/APPROVED_DECISIONS.md and ../../_config/targets.json (targets only).
## Process
Verify city AOI, actual datasets, imagery coverage and license; download permissible data and record source dates/hash/CRS, prove georeference. Study public movement references, inspect owned Paper Flight. Confirm historic source bounds, never infer coverage.
Execute real commands/tools; record exact versions/commands, results and screenshots/video where appropriate. Resolve blocked inputs or write blocker; never fabricate results. Commit only if owner allows; retain reversible local diffs and exact worktree identity.
## Outputs
Write these actual files in output/: source_register.csv, coverage.geojson, research_findings.md, risk_register.md. Add output/receipt.json from ../../shared/templates/receipt.example.json, relative artifact names, checks with evidence, worktree identity, blockers. Store large binary assets in agreed project/data or local evidence path with hash in manifest, not dummy content.
## Gate
Rights and coverage audit; source traceability; owner approves area. Run python scripts/pipeline.py verify 01_research at root. Obtain owner review before setting review=accepted, reviewer=owner identifier and status=complete. Run advance; next stage uses this receipt. If not passed, remain blocked and log next action.
