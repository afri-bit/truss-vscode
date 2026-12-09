---
id: MEM-0003
type: semantic
title: Commits are authored by afri-bit; Claude may co-author
summary: Every commit is authored by afri-bit; a Co-authored-by trailer naming Claude is allowed, session links and generated-by lines are not.
topics: [git, owner-preferences]
created: 2026-12-09T09:37:56Z
updated: 2026-12-09T09:37:56Z
author: orchestrator
source: convention of the sibling truss repository, adopted for this repository
status: active
confidence: medium
---

## What
Author name `afri-bit` with the maintainer's own address from git config. A `Co-authored-by: Claude` trailer (with Anthropic's no-reply address) is allowed. No `Signed-off-by`, session links or generated-by lines in commits or PR descriptions.

## Why it matters
`guard-git.sh` blocks commits with another identity and CI runs `commit-identity-check.sh`.

## How to apply
Set `git config user.name afri-bit` and the maintainer address before committing. Confidence is medium: copied from the truss repository, not restated for this one.
