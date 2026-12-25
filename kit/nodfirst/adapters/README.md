# Command files for coding tools

Four short commands, each a pointer to a playbook in `nodfirst/playbooks/`. Building needs none: say what you want. `start.md` installs them; by hand, copy the folder of your tool:

| Tool | Copy from | To (in the project root) | How to call them |
|---|---|---|---|
| Claude Code | `nodfirst/adapters/claude/` (the `nf` and `nf-*` folders) | `.claude/skills/` | `/nf-safe` |
| OpenAI Codex | `nodfirst/adapters/codex/` (the `nf` and `nf-*` folders) | `.agents/skills/` | `$nf-safe` (typed by hand it runs even if no list appears) |
| Grok Build (formerly Cursor) | `nodfirst/adapters/cursor/*.md` | `.cursor/commands/` | `/nf-safe` |
| GitHub Copilot (VS Code, Visual Studio) | `nodfirst/adapters/copilot/*.prompt.md` | `.github/prompts/` | `/nf-safe` |
| Any other tool | — | — | "follow `nodfirst/playbooks/safe.md`" |

**For the agent that installs them.** Create the destination folder if missing; copy only files and folders named `nf` or starting with `nf-`; touch nothing else there; say what you copied. **Remove the commands of earlier versions:** `nf-adopt`, `nf-build`, `nf-check`, `nf-clarify`, `nf-fix`, `nf-idea`, `nf-plan`, `nf-review`, `nf-screens`, `nf-steps`, `nf-style`, and files starting with `nodfirst-` (if you may not delete, list them for the human).

**Claude Code:** also merge `nodfirst/adapters/claude/settings.json` into `.claude/settings.json` (create it if missing, add only what is not there, change nothing else; not valid JSON: stop and say so). The tool then asks the human before anything is pushed online.

OpenAI Codex may protect `.agents` and `.git` and ask permission to write there: say before that it is for these commands and for the saved copies. The commands appear in a new chat. Folders whose name starts with a dot are hidden on most computers: that is normal.

`CLAUDE.md` at the project root only imports `AGENTS.md`, for tools that read the first and not the second.
