# 00_provision — Codex provisioning
Role: stage-specific implementer. Read only named input references and necessary project code.
## Inputs
../../setup/questionnaire.md and user supplied location/remote
- Stable resources: setup/prerequisites.csv; setup/MCP_SKILLS.md; setup/questionnaire.md
- ../../shared/APPROVED_DECISIONS.md and ../../_config/targets.json (targets only).
## Process
Acquire approved tools from official sources; inspect host and owner paths; install compatible toolchain and test actual blank packaged UE build, editor MCP or documented fallback; locate Paper Flight read-only; configure git remote only from user.
Execute real commands/tools; record exact versions/commands, results and screenshots/video where appropriate. Resolve blocked inputs or write blocker; never fabricate results. Commit only if owner allows; retain reversible local diffs and exact worktree identity.
## Outputs
Write these actual files in output/: tool_manifest.json, host_inventory.json, paper_flight_inventory.md, build_smoke.log. Add output/receipt.json from ../../shared/templates/receipt.example.json, relative artifact names, checks with evidence, worktree identity, blockers. Store large binary assets in agreed project/data or local evidence path with hash in manifest, not dummy content.
## Gate
Evidence of actual versions and build; no paid/manual blockers concealed. Run python scripts/pipeline.py verify 00_provision at root. Obtain owner review before setting review=accepted, reviewer=owner identifier and status=complete. Run advance; next stage uses this receipt. If not passed, remain blocked and log next action.
