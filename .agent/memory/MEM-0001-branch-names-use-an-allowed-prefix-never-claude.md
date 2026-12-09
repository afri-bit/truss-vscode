---
id: MEM-0001
type: semantic
title: Branch names use an allowed prefix, never claude/
summary: Branches are <type>/<name> with feature, bugfix, hotfix, chore, release, task, docs and similar; a claude/ prefix is never allowed.
topics: [git, owner-preferences]
created: 2026-12-09T09:37:50Z
updated: 2026-12-09T09:37:50Z
author: orchestrator
source: maintainer request, repository scaffolding session 2026-12-09
status: active
confidence: high
---

## What
Branch names are `<type>/<name>`. Allowed types: feature, feat, bugfix, fix, hotfix, release, chore, task, docs, refactor, test, ci, build, perf, spec, deps, style, revert. The maintainer explicitly excluded a `claude/` prefix.

## Why it matters
CI (`repo-rules.yml`) and `guard-git.sh` reject any other name. Cloud sessions often start on a harness-named branch.

## How to apply
Before the first commit run `git switch -c <type>/<name>`, commit and push only that branch. The rule lives in `.github/scripts/branch-name-check.sh`.
