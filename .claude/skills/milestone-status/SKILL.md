---
name: milestone-status
description: Compare docs/MILESTONE.md with the OpenSpec specs, changes and code: which release items are specified, planned, implemented or missing, and what the next change should be. Use before choosing the next feature or when asked how far the release is.
user-invocable: true
---

# Milestone status

1. Read `docs/MILESTONE.md` (scope) and list `openspec/specs/` (implemented) and `openspec/changes/` (planned, with unticked tasks: `openspec list`).
2. For each milestone item: **specified** (a change or spec exists), **planned** (tasks open), **implemented** (spec in `openspec/specs/` and code and tests), or **missing**. Check the code, not only the docs.
3. Name discrepancies (spec without code, code without spec, item outside the milestone).
4. Recommend the next change with a one-line reason. Do not start features outside the milestone.
