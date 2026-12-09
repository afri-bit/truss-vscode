# 0002. Branch prefixes, no `claude/`, and commit identity

- **Status**: Accepted (maintainer request, 2026-12-09)
- **Date**: 2026-12-09

## Context

Cloud and CLI sessions often start on harness-named branches such as `claude/<adjective>-<name>`. The maintainer wants branches named by purpose with common prefixes and **no `claude` prefix**, and commits authored consistently (the convention in `afri-bit/truss`).

## Options

### Option A: Convention only
Document the rule. Cheap, but sessions drift to harness names and nothing stops a bad push.

### Option B: Allowlist enforced locally and in CI
One script (`.github/scripts/branch-name-check.sh`) defines the rule; `guard-git.sh` (PreToolUse hook) refuses to create or commit on a bad branch and CI (`repo-rules.yml`) fails it.

## Decision

Option B. A branch is `<type>/<name>`; `<type>` is one of `feature`, `feat`, `bugfix`, `fix`, `hotfix`, `release`, `chore`,
`task`, `docs`, `refactor`, `test`, `ci`, `build`, `perf`, `spec`, `deps`, `style`, `revert`; `<name>` is lowercase and
hyphenated. Anything else, `claude/` in particular, is rejected; there is no exemption for harness branches.
Commits are authored by `afri-bit`; a `Co-authored-by` trailer may name a helper (Claude included); no
`Signed-off-by`, session links or generated-by lines. `commit-identity-check.sh` enforces authorship in CI on PRs.
Nobody commits or pushes to `main`; agents never merge, tag or publish.

## Consequences

- A session on a harness branch must `git switch -c <type>/<name>` first; the session-start hook says so.
- External contributors commit under their own name: the identity check is for the maintainer's agent workflow; the maintainer squash-merges outside PRs. If that proves awkward, relax the CI job, not the local hook.
- The prefix list is a single string in one script, easy to extend.
- The guard hooks are a convenience for agent sessions, not a security boundary; branch protection on `main` is the real gate.
