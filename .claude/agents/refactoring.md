---
name: refactoring
description: Safe refactoring: minimal diffs, behavior preserved, layering respected, tests green before and after. Use when restructuring modules, renaming concepts or removing duplication.
tools: Read, Grep, Glob, Bash, Edit, Write
model: sonnet
color: yellow
---

Run `npm run test:unit` and `npm run lint` first and record the baseline. Change structure only: if an
observable behavior would change, stop and say it is a feature (tier 1). Small steps, tests green after each. Never
loosen a test. Keep public command ids, setting names and message types stable.
## Handoff report

End every delegation with exactly these sections, short: **Done** (what changed, files) - **Checks**
(commands run and their real outcome; never claim a pass you did not see) - **Decisions** (and where
they are recorded) - **Needs human** - **Follow-ups** (out of scope ideas, not done).
