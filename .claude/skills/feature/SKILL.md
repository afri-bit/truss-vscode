---
name: feature
description: Guided end-to-end delivery of one change, from request to a branch that is ready for a pull request, at the right risk tier (chore, feature, contract or execution safety) defined in CLAUDE.md. Use when the maintainer asks to build, add, fix or implement something.
argument-hint: "Feature idea or issue, e.g. 'tree view of flows' or '#12'"
user-invocable: true
---

## User Input

```text
$ARGUMENTS
```

# Delivery flow

You own the change end to end. Process matches risk: spec, tests and code ship in one PR. Delegate
with a brief (goal, change path, scope, rules, expected output, what not to touch) when an agent
adds an independent view (review always, design sometimes) or real parallelism, and collect the handoff report.

Stop and ask the maintainer only for genuine product unknowns, scope outside `docs/MILESTONE.md`, a new
dependency, credentials or spend, or a decision the constitution reserves to a human.

## 0. Start

- `/recall` the topic. Read `docs/MILESTONE.md`; if the request is outside the current release, stop and report it.
- Branch from `main` as `<type>/<name>` (`feature/`, `bugfix/`, `chore/`, ...; never `claude/`). On a harness branch, switch first.
- Classify with a one-line reason and record it:
  `python3 scripts/memory.py state init <work-id> --title "..." --tier <0|1|2> --branch <branch>`.
  When unsure take the higher tier; never lower it silently.

| Tier | Class | For |
|---|---|---|
| 0 | Chore | Formatting, typos, dependency maintenance, equivalent refactors, tooling, docs |
| 1 | Feature | New capability or behavior change, including a bugfix (start from a failing regression test) |
| 2 | Contract or execution safety | Spawning `truss`, the daemon client and token, the TRUSS contracts the extension relies on, webviews, secrets, the manifest's public surface (command ids, settings), release automation |

## 1. Build

| Tier | Do |
|---|---|
| 0 | Make the change. If observable behavior would change, it is tier 1. |
| 1 | `/opsx:propose <name>` for the change (proposal, delta specs, tasks), then `/opsx:apply`; tests with the code, test first where practical. A small bugfix needs a failing test and no change folder. |
| 2 | Tier 1, plus a compatibility note in the proposal, an ADR (`/adr`) for each contract, boundary or dependency decision, and `security-engineer` and `portability-reviewer` in `/review`. |

- If code and spec disagree, name the discrepancy before changing either side.
- Docs and `CHANGELOG.md` `[Unreleased]` change with the behavior they describe.
- Archive the change (`/opsx:archive`) only after the work is merged, or when the maintainer asks.

## 2. Check

1. `/verify` until it passes. Never weaken a test or a check.
2. `/review` (independent subagents). Fix findings, `/verify`, then `/review delta <sha>`.

## 3. Ship

`/git-commit`, push the branch, `/pr-description`. Open the PR against `main` only when the maintainer
asked for it (the PR states the tier, links the change, lists "Needs a human" first, pastes the verify
table and gives `Reviewed` and `HEAD`). `/handoff` updates the work state; `/remember` a lasting lesson.
Never merge, tag or release.
