---
name: release-engineering
description: Release checklist for the extension - versioning, CHANGELOG, packaging a .vsix, release check script, marketplace publishing steps for the maintainer. Use when preparing or reviewing a release. Never tag or publish without the maintainer.
---

# Release engineering

Semantic Versioning; pre-1.0 minor versions may break. The version lives in `package.json`; the tag is `vX.Y.Z`.

1. A `release/x.y.z` branch bumps `package.json` (`npm version` is not used: it tags) and turns `## [Unreleased]` into `## [x.y.z] - YYYY-MM-DD` (a new empty `[Unreleased]` stays on top). Headings only Added, Changed, Deprecated, Removed, Fixed, Security.
2. `bash scripts/verify.sh`, `bash .github/scripts/release-check.sh vX.Y.Z YYYY-MM-DD`, `npm run vsix`, inspect the `.vsix` (`npx @vscode/vsce ls`).
3. PR to `main`, reviewed, merged by the maintainer.
4. **Maintainer only:** push the tag `vX.Y.Z`. `.github/workflows/release.yml` re-runs the checks, builds the `.vsix`, creates the GitHub Release from the changelog section and (when the `VSCE_PAT` / `OVSX_PAT` secrets exist) publishes to the marketplaces.
5. Agents never run `git tag`, `gh release`, `vsce publish` or `ovsx publish`, and never see tokens.

Supply chain: `npm ci` in CI, `npm audit --omit=dev`, actions pinned to major versions, least-privilege permissions.
