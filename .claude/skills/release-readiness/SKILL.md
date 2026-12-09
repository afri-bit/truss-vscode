---
name: release-readiness
description: Check whether the extension can be tagged: milestone items done, package.json version, CHANGELOG section, CI green, release-check script, .vsix contents. Read-only; never tags or publishes. Use before the maintainer cuts a release.
user-invocable: true
---

# Release readiness

Read-only. Never run `git tag`, `gh release`, `vsce publish` or `ovsx publish`.

1. `docs/MILESTONE.md`: every item of the target release is implemented (state matches `openspec/specs/`); archived changes for it.
2. `package.json` `version`, and the dated `## [x.y.z] - YYYY-MM-DD` section in `CHANGELOG.md` with only Keep a Changelog headings.
3. `bash .github/scripts/release-check.sh v<version> <YYYY-MM-DD>` passes.
4. `bash scripts/verify.sh` passes; CI is green on `main` (`gh run list`).
5. `npm run vsix`, then list the package contents: no `src/`, tests, `.claude/` or secrets; `LICENSE` and `README.md` included.
6. `npm audit --omit=dev` is clean or explained.

Report a table: item | state | evidence, and what the maintainer must do (merge, tag, marketplace tokens).
