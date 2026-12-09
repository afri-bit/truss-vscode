# TRUSS for VS Code

## Project

A VS Code extension for [TRUSS](https://github.com/afri-bit/truss), the portable pipeline execution
platform (CLI, local daemon, desktop app). The extension is a **client** of TRUSS: it works through
TRUSS's public contracts (flow files, the `truss` command line with `--json`; the daemon only through the CLI, ADR 0003)
and never depends on Go internals.

The extension is TypeScript. Development is spec-driven with **OpenSpec**: specifications define
intended behavior, and ship with the tests and the code.

## Development Workflow

Behavior that users can depend on is specified in OpenSpec and ships with tests, in the same pull
request as the code:

- planned work: `openspec/changes/<name>/` (proposal, delta specs, optional design, tasks)
- implemented behavior: `openspec/specs/<capability>/spec.md`

Use `/opsx:propose`, `/opsx:apply`, `/opsx:archive` (see `CLAUDE.md`). Small mechanical changes
(formatting, typos, dependency upkeep, equivalent refactors) need no specification unless they alter
observable behavior. `CHANGELOG.md` is updated with every user-visible change.

## Sources of Truth

| Artifact | Purpose |
|---|---|
| `openspec/constitution.md` | Project-wide principles and hard rules. Wins any conflict. |
| `docs/MILESTONE.md` | What the current release includes. Read before choosing or expanding a feature. |
| `openspec/specs/`, `openspec/changes/` | Implemented and planned behavior. |
| `docs/ARCHITECTURE.md`, `docs/adr/` | Layers and boundaries; why decisions were made. |
| `docs/GLOSSARY.md` | Vocabulary (use "flow", not "pipeline"). |
| Source code | The current implementation, not automatically the intended behavior. |

If implementation and specification disagree, do not silently change either side. Identify the discrepancy first.

## Before Implementing

1. Read this file, `CLAUDE.md`, `docs/MILESTONE.md` and `openspec/constitution.md`.
2. Find the relevant capability or change under `openspec/` and read it.
3. Inspect the existing implementation. Do not assume structure from general conventions when the repository defines it.
4. Do not silently expand scope, and do not invent requirements: ask, or decide and record the decision where a reviewer will see it.

## Generated and Tooling Files

- `.claude/` is the Claude Code agent setup (agents, skills, rules, hooks, permissions); `docs/agents.md` describes it. `.agent/` is shared agent memory and work state. Do not store requirements in either.
- The `openspec-*` skills and `.claude/commands/opsx/` come from `openspec init`; refresh them with `openspec update`, do not hand-edit.
- The product must not depend on Claude Code or OpenSpec being present at runtime.

## Completion

Before declaring work complete: behavior matches the spec; tests for the scenarios pass;
`bash scripts/verify.sh` passes; nothing changed outside the scope; `CHANGELOG.md` is updated; unresolved
limitations and anything not verified are reported. Do not claim completion with failing tests or unimplemented specified behavior.
