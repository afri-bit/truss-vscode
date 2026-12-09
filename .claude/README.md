# Claude Code setup

Everything an AI agent needs to work on this repository like a disciplined engineering team. The full description (roster, flow, guardrails, gate) is in [docs/agents.md](../docs/agents.md). Entry point for agents: [CLAUDE.md](../CLAUDE.md).

```
.claude/
  settings.json   shared permissions and hooks (personal overrides: settings.local.json, git-ignored)
  agents/         19 specialist agents with model tiers (opus / sonnet / haiku)
  skills/         process skills (/feature, /review, /verify ...), domain skills, and the generated openspec-* skills
  commands/opsx/  /opsx:propose, apply, archive, explore (OpenSpec)
  rules/          always-on and path-scoped conventions
  hooks/          git, destructive-command and secret guards; layering; formatting; session context (each with a _test.sh)
```

- The `openspec-*` skills and `commands/opsx/` come from `openspec init`; refresh with `openspec update`, do not hand-edit.
- New skill: `.claude/skills/<name>/SKILL.md` with `name` and a "use when" `description`. New agent: `.claude/agents/<name>.md`; keep the roster table in `docs/agents.md` in sync.
- Subagents cannot start subagents: run the `orchestrator` as the main session (`claude --agent orchestrator` or `/orchestrate`).
