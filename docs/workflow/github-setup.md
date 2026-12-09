# GitHub project setup (one repository)

Do this once on [afri-bit/truss-vscode](https://github.com/afri-bit/truss-vscode). It needs admin rights. Templates and workflows in this tree apply once they are on `main`.

## 1. Features

**Settings > General > Features:** Issues on; Discussions on (create categories Ideas, Q&A, RFCs, Announcements and map them to `.github/DISCUSSION_TEMPLATE/`).

## 2. Branch ruleset for `main`

**Settings > Rules > Rulesets > New branch ruleset** targeting `main`:

- Restrict deletions and block force pushes; require a pull request before merging.
- Require status checks: `Verify (format, lint, layering, spec, compile, unit, tooling)`, the three `VS Code host tests (...)` jobs, `Branch name`, `Commit identity` (and `Rule script tests`).
- Require review from code owners (`.github/CODEOWNERS` lists the guardrail paths: `.claude/`, `.github/`, `scripts/`, `.agent/`, `package.json`, the constitution).
- Optional: also add a ruleset that rejects pushes to branches whose name does not match `^(feature|feat|bugfix|fix|hotfix|release|chore|task|docs|refactor|test|ci|build|perf|spec|deps|style|revert)/.+` (branch name restriction), as a server-side twin of the `Branch name` check.

## 3. Labels

`.github/workflows/sync-labels.yml` applies `.github/labels.yml` on pushes to `main`. Run it once from the Actions tab (`workflow_dispatch`).

## 4. Release secrets (maintainer only)

| Secret | Used by | For |
|---|---|---|
| `VSCE_PAT` | `release.yml` | Publishing to the Visual Studio Marketplace (publisher `afri-bit`) |
| `OVSX_PAT` | `release.yml` | Publishing to Open VSX |

Without them the release workflow still builds the `.vsix` and creates the GitHub Release. Agents never see these tokens.

## 5. Dependabot and security

Dependabot is configured in `.github/dependabot.yml`. Enable **Private vulnerability reporting** (Settings > Code security) so `SECURITY.md` works.
