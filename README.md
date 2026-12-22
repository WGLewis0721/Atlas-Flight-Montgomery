# Atlas Flight: Montgomery

Unreal Engine production workspace for Atlas Flight: Montgomery.

## Start here

The owner-supplied production archive provides 14 numbered stages from host provisioning through the trailer. Start with [00_START_HERE.md](00_START_HERE.md). Open this folder in Claude Code and give it [MASTER_EXECUTION_PROMPT.md](MASTER_EXECUTION_PROMPT.md). Claude Code loads [CLAUDE.md](CLAUDE.md) and follows the [workspace router](CONTEXT.md) to the current stage.

- [Provisioning evidence and remaining checks](setup/PREFLIGHT.md)
- [Engine and agent integration references](stages/00_provision/references/vendor-documentation.md)
- [Montgomery source checks](shared/references/montgomery-preflight.md)

Run `python scripts/pipeline.py status` from the workspace root. Stage 00 requires verified host evidence and owner acceptance before the numbered production stages advance. See the [local setup record](setup/PREFLIGHT.md) for tested capabilities and remaining checks.

Installed tools, engine files, skill and MCP installations, credentials, raw source data and runtime outputs are excluded from Git. A fresh clone needs the skill directories from the owner-supplied archive and its own local toolchain and evidence.
