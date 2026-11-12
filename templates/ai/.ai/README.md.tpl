# .ai/ — AI tooling layout

**Source of truth — [`../AGENTS.md`](../AGENTS.md)**. Other files only bridge tools that need
their own entry point or add tool-specific detail.

| Tool | File | Artifacts |
|---|---|---|
| Codex (Desktop / CLI / IDE) | `AGENTS.md` (native); optional `.codex/config.toml` | `.ai/artifacts/` |
| Cursor / `cursor-agent` | `AGENTS.md` (native); `.cursor/rules/*.mdc`; `.cursorignore` | `.ai/artifacts/` |
| Kimi Code (Desktop / CLI) | `AGENTS.md` (native) | `.ai/artifacts/` |
| Claude (Code / Cowork) | `CLAUDE.md` (`@AGENTS.md` import); `.claude/` | `.ai/artifacts/` |
| Gemini CLI / Antigravity | `GEMINI.md` (`@AGENTS.md` import); Antigravity reads `AGENTS.md` | `.ai/artifacts/` |
| Devin / Windsurf | `AGENTS.md` (native) | `.ai/artifacts/` |
| VS Code / GitHub Copilot CLI | `AGENTS.md` where supported; `.github/copilot-instructions.md` bridge | `.ai/artifacts/` |
| OpenCode | `AGENTS.md` (native) | `.ai/artifacts/` |
| DeepSeek Harness | `AGENTS.md` (native); `.agents/skills/` (native); optional `.dsh/` profiles | `.ai/artifacts/` |
| Aide (legacy, archived) | Open `AGENTS.md` explicitly; no maintained repository-instructions contract | `.ai/artifacts/` |

## Rule
Project changes → edit **`AGENTS.md`**. Tool-specific detail → that tool's file.
Do not duplicate shared rules in tool-specific files. Add runtime configuration only for a
concrete repository need. An artifact is a durable session result (plan, research, diff, task list).
`manifest.json` lists the files this kit generated; `--prune-legacy` reports leftovers
from older kit versions.

<!-- Below: repository-specific notes (artifact index, commands, subagents). -->

<!-- Initialized by init-ai-tooling __VERSION__ (__DATE__). -->
