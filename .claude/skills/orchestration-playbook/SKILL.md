---
name: orchestration-playbook
description: How to orchestrate multi-agent work on TRUSS for VS Code - routing, model tiers, parallelism, the implement-verify-review loop, quality gates, handoff format and escalation. Use when planning or running any non-trivial task end to end, or when asked which agent or model to use.
---

# Orchestration playbook

The main session is the orchestrator and builder. Agents are a tool, not an obligation: use one for an
independent view (review, design) or for genuinely independent parallel work. Subagents never start agents.

## Routing

| Work | Agent | Tier |
|---|---|---|
| Find code, call sites, conventions | `repo-explorer` | haiku |
| Classify an issue, check a brief | `issue-triager` | haiku |
| Proposal, delta specs, tasks | `requirements-engineer` | sonnet |
| Layers, boundaries, ADRs, diagrams | `system-architect` | opus |
| Extension host, manifest, commands, views | `vscode-extension` | sonnet |
| TRUSS CLI, daemon and flow-file clients | `truss-integrator` | sonnet |
| Webview panels (once specified) | `frontend-webview` | sonnet |
| Command, view and state design | `ux-designer` | sonnet |
| Tests, fixtures, coverage | `tester` | sonnet |
| Workflows, release scripts, packaging | `devops-engineer` | sonnet |
| Docs, changelog | `technical-writer` | sonnet |
| Behavior-preserving restructuring | `refactoring` | sonnet |
| Review: correctness and scope | `code-reviewer` | opus |
| Review: spec convergence | `spec-reviewer` | opus |
| Review: security | `security-engineer` | opus |
| Review: OS differences | `portability-reviewer` | sonnet |
| Gate run and summary | `check-runner` | haiku |
| Release checklist | `release-engineer` | haiku |
| Memory upkeep | `memory-keeper` | haiku |

Pick the cheapest model that does the job well; escalate after two failed review loops.

## Delegation brief

Goal - change path (`openspec/changes/<name>/`) - files or folders in scope - rules to follow
(`.claude/rules/...`) - expected output - what **not** to touch - "do not start agents". Give a worker
only the context it needs; summarize results, do not paste whole files between agents.

## Loop

plan -> workers (parallel when files are disjoint) -> `/verify` -> review -> fix -> `/review delta`.
Same file, two writers: sequence them. After parallel workers, check cross-references yourself (workers cannot see each other's edits).
Maximum 3 review loops per group, then escalate to the maintainer with the findings and a recommendation.

## Gates

`bash scripts/verify.sh` is the gate. Say a check passes only after you saw it pass; say what was not verified (for example no VS Code host in the sandbox).

## Escalate to the maintainer

A feature outside `docs/MILESTONE.md`; a new dependency; an incompatible change to the manifest's public surface or a TRUSS contract decision; a constitution amendment; credentials, marketplace tokens, releases; a conflict between spec and code that you cannot resolve from the docs.
