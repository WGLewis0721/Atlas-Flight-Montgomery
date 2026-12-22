# 08_audio_access — Audio, narration and accessibility
Role: stage-specific implementer. Read only named input references and necessary project code.
## Inputs
../07_controls_xr/output/receipt.json and artifacts (accepted)
- Stable resources: shared/APPROVED_DECISIONS.md; shared/ENGINEERING_SPEC.md; shared/QA_SPEC.md
- ../../shared/APPROVED_DECISIONS.md and ../../_config/targets.json (targets only).
## Process
Original music stems, sound effects, spatial audio, local voice, cited scripted narrative and constrained followups; full accessibility controls and no required account.
Execute real commands/tools; record exact versions/commands, results and screenshots/video where appropriate. Resolve blocked inputs or write blocker; never fabricate results. Commit only if owner allows; retain reversible local diffs and exact worktree identity.
## Outputs
Write these actual files in output/: audio_manifest.csv, accessibility_tests.json, narration_sources.csv. Add output/receipt.json from ../../shared/templates/receipt.example.json, relative artifact names, checks with evidence, worktree identity, blockers. Store large binary assets in agreed project/data or local evidence path with hash in manifest, not dummy content.
## Gate
Rights, accessibility and audio/citation tests. Run python scripts/pipeline.py verify 08_audio_access at root. Obtain owner review before setting review=accepted, reviewer=owner identifier and status=complete. Run advance; next stage uses this receipt. If not passed, remain blocked and log next action.
