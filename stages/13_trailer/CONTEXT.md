# 13_trailer — Film and marketing delivery
Role: stage-specific implementer. Read only named input references and necessary project code.
## Inputs
../12_release_qa/output/receipt.json and artifacts (accepted)
- Stable resources: shared/TRAILER_SPEC.md; shared/design/DESIGN_SYSTEM.md
- ../../shared/APPROVED_DECISIONS.md and ../../_config/targets.json (targets only).
## Process
After accepted present-day city and appropriate release gate, use real app capture to produce exact 60s film and separate crops, integrate website, verify ffprobe/media rights; owner approves publishing.
Execute real commands/tools; record exact versions/commands, results and screenshots/video where appropriate. Resolve blocked inputs or write blocker; never fabricate results. Commit only if owner allows; retain reversible local diffs and exact worktree identity.
## Outputs
Write these actual files in output/: trailer_manifest.json, website_media_review.md, export_checks.json. Add output/receipt.json from ../../shared/templates/receipt.example.json, relative artifact names, checks with evidence, worktree identity, blockers. Store large binary assets in agreed project/data or local evidence path with hash in manifest, not dummy content.
## Gate
Actual playable files, rights, 60-second timing, all 3 aspect ratios, no voiceover. Run python scripts/pipeline.py verify 13_trailer at root. Obtain owner review before setting review=accepted, reviewer=owner identifier and status=complete. Run advance; next stage uses this receipt. If not passed, remain blocked and log next action.
