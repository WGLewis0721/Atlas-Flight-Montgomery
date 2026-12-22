# 09_city_scale — Present-day city expansion
Role: stage-specific implementer. Read only named input references and necessary project code.
## Inputs
../08_audio_access/output/receipt.json and artifacts (accepted)
- Stable resources: shared/landmarks.csv; shared/signature_journeys.csv; shared/QA_SPEC.md
- ../../shared/APPROVED_DECISIONS.md and ../../_config/targets.json (targets only).
## Process
Expand owner-approved city AOI, all 17 supported anchors and 9 signature journeys; measure coverage, tile/asset performance and current day completeness. Sparse traffic, seasonal/weather/time support.
Execute real commands/tools; record exact versions/commands, results and screenshots/video where appropriate. Resolve blocked inputs or write blocker; never fabricate results. Commit only if owner allows; retain reversible local diffs and exact worktree identity.
## Outputs
Write these actual files in output/: city_coverage.geojson, city_acceptance.md, perf_metrics.json. Add output/receipt.json from ../../shared/templates/receipt.example.json, relative artifact names, checks with evidence, worktree identity, blockers. Store large binary assets in agreed project/data or local evidence path with hash in manifest, not dummy content.
## Gate
Owner accepts present-day city coverage and geographic fidelity before marketing. Run python scripts/pipeline.py verify 09_city_scale at root. Obtain owner review before setting review=accepted, reviewer=owner identifier and status=complete. Run advance; next stage uses this receipt. If not passed, remain blocked and log next action.
