# Agent compatibility review

| Status | Date | Related |
|---|---|---|
| Accepted for 2.2.0 | 2026-11-12 | `AGENTS.md`, `templates/ai/`, `README.md`, `README.ru.md` |

## Decision

Keep repository-wide instructions in one `AGENTS.md`. Generate tool-specific files only when
a maintained tool needs a different entry point. `CLAUDE.md` and `GEMINI.md` import the shared
file. `.github/copilot-instructions.md` is a short pointer because Copilot support for agent
instruction files differs by surface. Do not generate empty runtime configuration for every tool.

## Compatibility map

| Tool | Project instructions | Kit decision |
|---|---|---|
| Cursor / `cursor-agent` | Root `AGENTS.md`; `.cursor/rules/` for scoped rules | Native plus existing Cursor-specific rules |
| Codex Desktop / CLI / IDE | Hierarchical `AGENTS.md` discovery | Native; `.codex/config.toml` remains optional |
| Kimi Code CLI / embedded desktop runtime | Merged `AGENTS.md` from project root to working directory | Native shared file; no empty `.kimi-code/` config |
| Claude Code / Claude app coding runtime | `CLAUDE.md` with imports | Keep the `@AGENTS.md` bridge and `.claude/` guardrails |
| Gemini CLI / Antigravity | `GEMINI.md` hierarchy and imports; Antigravity supports agent instructions | Keep the `@./AGENTS.md` bridge |
| Devin / Windsurf | `AGENTS.md`; tool rules only for scoped triggers | Native shared file; no legacy `.windsurfrules` |
| VS Code / GitHub Copilot CLI | Support varies by surface among `AGENTS.md` and Copilot instructions | Generate a thin `.github/copilot-instructions.md` bridge |
| OpenCode | Hierarchical `AGENTS.md` | Native shared file |
| Aide by CodeStory | Upstream repositories are archived; no maintained discovery contract found | Best effort only: open `AGENTS.md` explicitly; make no automatic-support claim |

## Primary references

- [Cursor rules and AGENTS.md](https://docs.cursor.com/context/rules-for-ai)
- [Cursor CLI rules](https://docs.cursor.com/en/cli/using)
- [Codex prompting guide: using AGENTS.md](https://developers.openai.com/cookbook/examples/gpt-5/codex_prompting_guide)
- [Kimi Code CLI agents and merged AGENTS.md](https://moonshotai.github.io/kimi-cli/en/customization/agents.html)
- [Gemini CLI project context and imports](https://geminicli.com/docs/cli/gemini-md/)
- [GitHub Copilot custom-instructions support](https://docs.github.com/en/copilot/reference/custom-instructions-support)
- [VS Code: configure AI for a codebase](https://code.visualstudio.com/docs/agents/guides/customize-copilot-guide)
- [OpenCode instructions](https://opencode.ai/docs/instructions/)
- [CodeStory Aide organization (archived repositories)](https://github.com/codestoryai)

## Limits

This review verifies documented instruction discovery, not every vendor UI build. Desktop products
that embed the same agent runtime may still change behavior between releases. The generated files
therefore avoid vendor-specific settings unless the repository has a concrete need, and the README
does not promise maintained automatic discovery for archived Aide.
