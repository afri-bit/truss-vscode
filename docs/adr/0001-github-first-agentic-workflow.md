# 0001. GitHub-first agentic workflow with OpenSpec

- **Status**: Accepted (maintainer request, 2026-12-09)
- **Date**: 2026-12-09

## Context

This repository is built with Claude Code as a first-class contributor, as the sibling repositories
`afri-bit/truss` and `afri-bit/candb-studio` are. The maintainer wants spec-driven development as
a must, a changelog, a clean layered structure, and the agent setup (agents, skills, rules, hooks)
those repositories use. `truss` uses Spec Kit (`specs/NNN-name`); `candb-studio` uses OpenSpec (`openspec/`).

## Options

### Option A: Spec Kit (as in truss)
Familiar from `truss`, with templates and many skills. More ceremony, separate `.specify/` infrastructure, folder-per-feature specs that are not merged into a living spec.

### Option B: OpenSpec (as in candb-studio)
Lightweight: a change folder for planned work, merged into living capability specs when archived. Fits a small extension and GitHub Issues as intake. Maintained CLI with strict validation.

### Option C: No formal spec tool
Fastest to start, but loses traceability and the discipline the maintainer asked for.

## Decision

Option B. GitHub issues are the intake and the brief; behavior lives in OpenSpec (`openspec/changes/` for planned,
`openspec/specs/` for implemented); durable decisions live in `docs/adr/`; the constitution is `openspec/constitution.md`.
Process matches risk through three tiers (`CLAUDE.md`). The agent setup is supervised: a person starts every session and reviews every PR.
Process skills, hooks, the memory tool and the verify gate are adapted from `truss`; domain skills and the layering approach from `candb-studio`.

## Consequences

- Specs ship with tests in one PR; `npm run spec:validate` is a gate.
- `openspec-*` skills and `.claude/commands/opsx/` are generated (`openspec init`/`update`); do not hand-edit.
- Contributors need Node (OpenSpec runs through `npx`) in addition to Python 3 and `jq` for the tooling tests.
- Revisit if OpenSpec stops being maintained or the spec volume outgrows its model.
