# AGENTS.md — ai-tooling-starter-kit

> Shared instructions for AI coding agents and humans. Codex, Cursor, Kimi Code, Devin/Windsurf,
> OpenCode, DeepSeek Harness, Copilot CLI and other AGENTS-compatible tools read this file natively. Claude Code
> and Gemini CLI import it through their tool-specific files.
> Keep it short: write down only what an agent cannot infer from the code.

## 1. Project
Starter kit that scaffolds a consistent AI-tooling layout for Claude, Codex, Cursor, Kimi,
Gemini/Antigravity, Devin/Windsurf, Copilot, OpenCode and DeepSeek Harness from three equivalent scripts,
plus a repo-bootstrap companion family. Public, MIT. English is the default language
for scaffolds and primary docs; `*.ru.md` are translations and must say the same thing.

## 2. Stack
Bash, Python 3.6+ (stdlib only), PowerShell 5.1 and 7+. CI — GitHub Actions
(`.github/workflows/ci.yml`: Ubuntu + Windows, PS 5.1 and 7).

## 3. Structure
| Path | Purpose |
|---|---|
| `init-ai-tooling.{sh,ps1}`, `init_ai_tooling.py` | AI-layout family: `AGENTS.md`, `CLAUDE.md`, `GEMINI.md`, `.claude/`, `.cursor/`, `.ai/` |
| `init-repo-bootstrap.{sh,ps1}`, `init_repo_bootstrap.py` | Repo-bootstrap family: `LICENSE`, `CHANGELOG.md`, `SECURITY.md`, `.gitattributes`, `.editorconfig`, `.github/` templates, `docs/` + ADR registry |
| `templates/ai/`, `templates/repo/` | Source of truth for generated text (`*.tpl` + `layout.json`) |
| `VERSION` | Release number, copied into the scripts by `tools/sync-templates.py` |
| `tools/` | `sync-templates.py` — embeds `templates/` + `VERSION` into the six scripts |
| `tests/` | `compare-trees.py` (byte-for-byte parity), `legacy-fixture.py` (`--prune-legacy` fixture) |
| `skills/repo-tidy/` | Agent skill that checks and repairs a repository against the layout tradition the kit generates (`check_layout.py`, `md_links.py`) |
| `.github/` | CI workflow |
| `.ai/`, `.claude/`, `.cursor/` | This repository's own AI layout, scaffolded by the kit (dogfood) |

## 4. Status / current priority
- Release **2.3.0** (2026-12-05): generated `AGENTS.md` and this file record that GitHub Actions
  not starting because of the spending limit or a failed payment is expected. Shared rules stay
  in `AGENTS.md`.
- Release **2.2.0** (2026-11-12): broader agent compatibility, a Copilot bridge, the bundled
  `repo-tidy` skill, and Windows-safe checker output. The generated layout remains one-source:
  shared rules stay in `AGENTS.md`.
- Unreleased: DeepSeek Harness uses the same `AGENTS.md` and portable `.agents/skills/`
  contracts; `.dsh/` remains optional for repository-specific profiles and hooks.
- Tests: no unit suite — the check is the CI parity matrix. On Windows (2026-11-12), template
  sync, Python compile, Bash syntax, bash = Python = PS 5.1 = PS 7 trees for both families,
  idempotency, forced-ASCII output, and repo-tidy passed. ShellCheck remains a CI gate because
  it is not installed in the verified Windows environment.
- Blocked: nothing. Next: collect real-world feedback on the 2.2.0 compatibility matrix.

## 5. How to make changes (agent)
```bash
python3 tools/sync-templates.py            # after editing templates/ or VERSION
python3 tools/sync-templates.py --check    # CI gate: generated blocks are current
shellcheck init-ai-tooling.sh init-repo-bootstrap.sh
python3 tests/compare-trees.py DIR_A DIR_B # byte-for-byte parity of two scaffolded trees
python3 skills/repo-tidy/scripts/check_layout.py .   # layout tradition: 0 errors
python3 skills/repo-tidy/scripts/md_links.py .       # 0 broken links
```
The full parity matrix (dry-run, AI / repo / `--also-repo` trees, idempotency, hostile
names, PS 5.1 + 7) lives in `.github/workflows/ci.yml`.

- `templates/<family>/*.tpl` + `layout.json` + `VERSION` are the source of truth for
  generated text. Never hand-edit the `BEGIN GENERATED … END GENERATED` block in a script.
- Logic changes land in **all three** scripts of the affected family at once
  (`init-ai-tooling.{sh,ps1}` + `init_ai_tooling.py`, `init-repo-bootstrap.{sh,ps1}` +
  `init_repo_bootstrap.py`).
- Output is LF on every OS; `.ps1` files are UTF-8 **with BOM** and CRLF on disk.
- PowerShell templates are literal here-strings (`@'…'@`); substitution uses `.Replace()`.
- Pitfalls already hit are listed in `CONTRIBUTING.md` — read it before touching `.ps1`.
- A change to the generated layout and to `skills/repo-tidy/reference/standard.md` (+ `.ru.md`)
  and `check_layout.py` lands together: the skill describes what the kit generates.
- `skills/repo-tidy/` is English with `standard.ru.md` as the Russian pair; its scripts need
  Python 3.9+ (they are tools, not scaffolded code).
- Paths the kit no longer generates go in `layout.json` `legacy_files` / `legacy_artifact_dirs`
  so `--prune-legacy` reports them.

- Владелец (sbezpalov) не покупает GitHub billing и платные минуты Actions: личный тариф
  GitHub Pro, много приватных репозиториев.
- Если GitHub Actions не запускается из-за лимита расходов или неуспешной оплаты
  (`recent account payments have failed or your spending limit needs to be increased`),
  это ожидаемое поведение, а не сбой.
- Не предлагать решения по биллингу и не спрашивать, чинить ли это; максимум коротко
  отметить, что CI не запускался, и опираться на локальные проверки теми же командами,
  что в workflow.

## 6. Security (NEVER)
- Commit or print secrets (`.env`, keys, tokens); only `*.example` files belong in the repo.
- Make a script delete or overwrite user files without `--force` / `-Force`.
- Add runtime dependencies to the scripts (stdlib Python 3.6+, Bash, PowerShell 5.1 only).

## 7. Definition of Done
`tools/sync-templates.py --check`, `shellcheck`, the three-way parity check, and the
repo-tidy checker (0 errors on the repository and on a fresh scaffold) pass;
behaviour changes are reflected in both READMEs and both CHANGELOGs.

## Tool layout
Artifacts — in `.ai/artifacts/` (shared by every tool; 2.0.0 dropped per-tool `artifacts/`
folders). Details — `.ai/README.md`.
Plans, research, and other durable session results from every tool go there, named
`YYYY-MM-DD-topic.md`. Codex reads this file natively and uses the shared artifacts directory.
