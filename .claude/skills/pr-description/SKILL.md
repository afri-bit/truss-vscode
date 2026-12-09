---
name: pr-description
description: Draft a short, phone-readable pull request description for the current branch in this repository's format (needs-a-human first, then how to try it). Use when the maintainer asks for a PR.
user-invocable: true
---

# PR description

Fill `.github/PULL_REQUEST_TEMPLATE.md`. Keep it short; a reviewer reads it on a phone.

1. Facts: `git log main..HEAD --oneline`, `git diff main...HEAD --stat`, the work state (`python3 scripts/memory.py state list`), the OpenSpec change path.
2. **Needs a human** first: ADRs to accept, guardrail paths touched (`.claude/`, `.github/`, `scripts/`, `.agent/`), contract or dependency decisions, anything not verified (for example the VS Code host tests the sandbox could not run). Remove the section if empty.
3. **Try it**: `npm run compile`, press F5 (Run Extension), what to expect.
4. **What changed**: what and why, tier, change path, `Fixes #n`.
5. **Checks**: paste the `scripts/verify.sh` table; `Reviewed: <commit>` and `HEAD: <commit>`; open tasks.
6. Notes: dependencies added, compatibility impact (manifest, TRUSS contracts), follow-ups.

Do not add `Signed-off-by`, session links or generated-by lines. Do not create the PR unless asked.
