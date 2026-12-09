# Agent setup

How Claude Code builds this extension with a team of specialised agents. Decision: [ADR 0001](adr/0001-github-first-agentic-workflow.md) (workflow) and [ADR 0002](adr/0002-branch-and-commit-rules.md) (branches and commits).
Principles: [constitution](../openspec/constitution.md). Workflow: [AGENTS.md](../AGENTS.md). How the main session behaves: [CLAUDE.md](../CLAUDE.md).

## Mode

**Supervised.** A person starts every agent session and reviews every PR. Agents plan, delegate, implement, review each other and push feature branches; the maintainer decides on PRs, merges, tags and releases. There is no unattended agent in this repository.

## Layers

| Layer | Location | Purpose |
|---|---|---|
| Principles | `openspec/constitution.md`, `docs/MILESTONE.md` | What is non-negotiable; what the release contains |
| Specs | `openspec/` | OpenSpec changes (planned) and specs (implemented); `config.yaml` rules |
| Coding rules | `.claude/rules/*.md` | Git, specs, tests, TypeScript, layering, VS Code, webview, security, TRUSS contracts, docs, agent team and memory; loaded by file path |
| Agents | `.claude/agents/*.md` | Focused roles with their own tools and model |
| Skills and commands | `.claude/skills/`, `.claude/commands/opsx/` | Repeatable procedures (`/feature`, `/review`, `/verify`, `/opsx:*`) and domain knowledge |
| Guardrails | `.claude/settings.json`, `.claude/hooks/`, `.github/CODEOWNERS` | Permissions and mechanical safety |
| Memory and state | `.agent/`, `scripts/memory.py` | Facts, lessons, work state, event log |
| Enforcement | `.github/workflows/`, `scripts/verify.sh` | CI and the local gate |

## Roster

The main session is the orchestrator and builder. It implements and integrates the change and delegates where an agent adds value.
No subagent starts another agent: repository agents leave `Agent` out of their tools (`orchestrator`, which runs only as the main session, has it).

| Agent | Model | Access | Use for |
|---|---|---|---|
| `orchestrator` | opus | all (main session only) | Plan, delegate, gate, escalate (`/orchestrate`) |
| `system-architect` | opus | docs | Layers, boundaries, ADRs, diagrams |
| `code-reviewer` | opus | read-only | Independent review: correctness, layering, tests, scope |
| `spec-reviewer` | opus | read-only | Implementation versus OpenSpec change |
| `security-engineer` | opus | read-only | Process spawning, daemon token, untrusted input, supply chain |
| `portability-reviewer` | sonnet | read-only | Linux, macOS, Windows, remote workspaces |
| `vscode-extension` | sonnet | edit | Activation, commands, views, manifest |
| `truss-integrator` | sonnet | edit | TRUSS CLI, daemon API and flow-file clients, contract tests |
| `frontend-webview` | sonnet | edit | Webview panels (once a spec requires one) |
| `ux-designer` | sonnet | docs | Commands, views, states, accessibility |
| `requirements-engineer` | sonnet | docs | OpenSpec proposals, specs, tasks |
| `tester` | sonnet | edit | Unit, contract and host tests |
| `devops-engineer` | sonnet | edit | Workflows, release scripts, packaging |
| `technical-writer` | sonnet | docs | Docs, README, changelog wording |
| `refactoring` | sonnet | edit | Behavior-preserving restructuring |
| `repo-explorer` | haiku | read-only | Cheap discovery |
| `issue-triager` | haiku | read-only | Classify issues, check briefs |
| `check-runner` | haiku | read-only | Run `scripts/verify.sh`, compact report |
| `release-engineer` | haiku | edit | Release checklist (never tags or publishes) |
| `memory-keeper` | haiku | `.agent/` | Memory upkeep |

Agents end every delegation with the **handoff report**: Done, Checks, Decisions, Needs human, Follow-ups.

## Flow

```mermaid
flowchart LR
  I[Issue / request] --> T[Tier + /recall]
  T --> S["/opsx:propose (tier 1-2)"]
  S --> B["Build: /opsx:apply, tests first"]
  T --> B
  B --> V["/verify"]
  V --> R["/review: independent subagents"]
  R -- findings --> B
  R -- clean --> P["/git-commit, /pr-description"]
  P --> H["Maintainer: PR, merge, /opsx:archive"]
```

Skills: `/feature` (the whole flow), `/opsx:propose|apply|archive|explore`, `/verify`, `/review [delta <sha>]`, `/adr`, `/git-commit`,
`/pr-description`, `/from-issue`, `/triage`, `/orchestrate`, `/recall`, `/remember`, `/handoff`, `/memory-review`, `/team-status`,
`/release-readiness`, `/milestone-status`. Domain skills: `truss-domain`, `vscode-extension-engineering`, `software-architecture`,
`security-engineering`, `quality-and-verification`, `documentation`, `ux-for-vscode-extensions`, `release-engineering`, `orchestration-playbook`.

## Guardrails

| Mechanism | Where | Does |
|---|---|---|
| `guard-git.sh` | PreToolUse (Bash) | Blocks commits and pushes on `main`; **branch names without an allowed prefix (never `claude/`)**; commits not authored by `afri-bit`; force pushes, tag pushes, `--no-verify` |
| `guard-destructive.sh` | PreToolUse (Bash) | Blocks `rm -rf` outside build dirs, `git reset --hard`, `sudo`, publishing (`npm`, `vsce`, `ovsx`), `gh pr merge`, release creation, reading secret files |
| `guard-secrets.sh` | PreToolUse (Write, Edit) | Blocks writing `.env`/key files and credential-looking content |
| `check-layering.sh` | PostToolUse (Write, Edit) and CI | Import rules for `src/` |
| `format-on-edit.sh` | PostToolUse | Prettier on edited TypeScript |
| `session-context.sh` | SessionStart | Branch, identity, active changes, open work; warns about a bad branch name |
| `settings.json` permissions | Claude Code | Allowlist of safe commands; denies force-push, tags, merge, releases, publish, `.env` |
| `CODEOWNERS` | GitHub | Guardrail paths need the maintainer |
| CI `repo-rules.yml` | GitHub Actions | Branch name and commit identity on every push and PR |

The hooks are a convenience for agent sessions, not a security boundary (a wrapped shell command can evade them). The real gate is branch protection on `main` ([github-setup](workflow/github-setup.md)).
Every hook and script has a `_test.sh` with a failing and a passing example; `bash scripts/verify.sh` runs them (check `tooling`).

## Quality gate

`bash scripts/verify.sh` runs: `format`, `lint`, `layering`, `spec` (OpenSpec strict validation), `compile`, `unit`, `tooling`. A missing tool is reported as `missing`, never as a pass.
CI runs the same, plus the VS Code host tests on three operating systems. Paste the verify table in every PR.

## Memory and state

`.agent/` holds shared, committed memory (`memory/`), one work-state file per branch (`state/`) and an append-only event log (`log/`); see [.agent/README.md](../.agent/README.md).
Claude Code's own personal memory stays outside the repository.

## Changing the setup

Change rules, agents, skills, hooks and permissions in the same PR as the behavior they govern, and list them under "Needs a human". Test a new hook with a failing and a passing example before commit. Keep `CLAUDE.md` short; put depth in skills and rules.
