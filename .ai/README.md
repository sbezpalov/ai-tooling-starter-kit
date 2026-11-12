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

<!-- Initialized by init-ai-tooling 2.0.0 (2026-09-24). -->

<!-- Below: repository-specific notes (artifact index, commands, subagents). -->

## Artifacts in this repository

| Artifact | What |
|---|---|
| [`2026-07-30-codex-support-plan.md`](artifacts/2026-07-30-codex-support-plan.md) | Pre-change plan for Codex support (shipped in 1.1.0) |
| [`2026-11-04-generator-vs-repo-tidy-tradition.md`](artifacts/2026-11-04-generator-vs-repo-tidy-tradition.md) | Where the generated layout differed from the repo-tidy tradition and what was adopted |
| [`2026-11-12-agent-compatibility.md`](artifacts/2026-11-12-agent-compatibility.md) | Evidence and decisions for the 2.2.0 multi-agent compatibility map |
| [`2026-11-12-deepseek-harness-support.md`](artifacts/2026-11-12-deepseek-harness-support.md) | Addendum for native DeepSeek Harness instructions and skill discovery |

This repository is itself scaffolded by the kit (dogfood): `.claude/` and `.cursor/` hold
no repository-specific commands, agents or rules yet.
