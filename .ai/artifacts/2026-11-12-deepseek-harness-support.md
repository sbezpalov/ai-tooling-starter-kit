# DeepSeek Harness compatibility addendum

| Status | Date | Related |
|---|---|---|
| Accepted | 2026-11-12 | `AGENTS.md`, `templates/ai/`, `README.md`, `README.ru.md` |

## Decision

DeepSeek Harness needs no generated redirect or empty `.dsh/` directory. Its base profile loads
project-level `AGENTS.md`-compatible instructions by default, so the kit's source-of-truth model
works natively. DSH also discovers portable skills from project and user `.agents/skills/` roots.

Use `.dsh/` only when a repository has a concrete DSH-specific need, such as a profile, local
skill override, or hooks bridge. Runtime profiles and hook configuration are operational settings,
not universal scaffold content.

## Discovery contracts

- Instructions: user-global `$DSH_HOME/AGENTS.md`, then applicable project `AGENTS.md` files.
- Project skills: `<project>/.dsh/skills` before `<project>/.agents/skills`.
- User skills: `~/.dsh/skills` before `~/.agents/skills`.
- A skill is a directory containing `SKILL.md` or a flat `<name>.md` entry.
- Desktop profiles use an installation-owned runtime and should be verified independently.

## Primary references

- [DeepSeek Harness agent instructions](https://github.com/deepseek-ai/deepseek-harness/tree/master/packages/context/agent-instructions)
- [DeepSeek Harness skill discovery](https://github.com/deepseek-ai/deepseek-harness/blob/master/docs/subsystems/skills.md)
- [Filesystem skill provider](https://github.com/deepseek-ai/deepseek-harness/tree/master/packages/skill/skill-filesystem)

## Limits

The repository scaffold covers instructions and portable skills. It does not install DSH, choose a
profile, configure a model provider, or mount hooks. Those choices vary by host and security policy.
