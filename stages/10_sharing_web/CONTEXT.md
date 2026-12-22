# 10_sharing_web — Website, accounts and shared journeys
Role: stage-specific implementer. Read only named input references and necessary project code.
## Inputs
../09_city_scale/output/receipt.json and artifacts (accepted)
- Stable resources: shared/design/DESIGN_SYSTEM.md; shared/ENGINEERING_SPEC.md
- ../../shared/APPROVED_DECISIONS.md and ../../_config/targets.json (targets only).
## Process
Guest now, optional sync accounts, share links/reels, spectator/local remote, shared route clock; native download/private web preview or proven Pixel Streaming; privacy/auth tests; no marketing yet.
Execute real commands/tools; record exact versions/commands, results and screenshots/video where appropriate. Resolve blocked inputs or write blocker; never fabricate results. Commit only if owner allows; retain reversible local diffs and exact worktree identity.
## Outputs
Write these actual files in output/: website_review.md, integration_tests.json, deployment_readiness.md. Add output/receipt.json from ../../shared/templates/receipt.example.json, relative artifact names, checks with evidence, worktree identity, blockers. Store large binary assets in agreed project/data or local evidence path with hash in manifest, not dummy content.
## Gate
Private working website and share tests, approved cost/credentials. Run python scripts/pipeline.py verify 10_sharing_web at root. Obtain owner review before setting review=accepted, reviewer=owner identifier and status=complete. Run advance; next stage uses this receipt. If not passed, remain blocked and log next action.
