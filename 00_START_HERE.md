# Atlas Flight — production workspace
Owner: William Lewis. Design baseline: December 22, 2026. Status: specification, not a built project.
1. Give Codex the separate CODEX_ATLAS_FLIGHT_PROVISIONING.md and this archive; specify local destination and your newly created GitHub repository URL. Do not reuse the Paper Flight repo.
2. Codex must extract, inventory, install and verify dependencies, populate stage inputs, and run the stage gate. Read setup/questionnaire.md.
3. Start Claude Code at the new workspace root. Give it the instruction in MASTER_EXECUTION_PROMPT.md. It reads CLAUDE.md and CONTEXT.md first, then only the active stage contract and cited references.
4. Review stage output receipts and evidence; approve or reject each stage before proceeding. Continue independent unblocked work while waiting where feasible; never mark a blocked prerequisite satisfied.
5. Source of truth: shared/APPROVED_DECISIONS.md. Proposed numeric tuning is in _config/targets.json. Log deviations, do not silently change intent.
6. No existing Unreal project, downloaded terrain, registered MCP or generated promo is claimed by this handoff. The executable HTML in shared/design is an offline design reference, not Atlas Flight runtime.
