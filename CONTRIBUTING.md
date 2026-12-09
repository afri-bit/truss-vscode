# Contributing to TRUSS for VS Code

Bug reports, documentation, tests and focused pull requests are welcome, all in this repository:
[afri-bit/truss-vscode](https://github.com/afri-bit/truss-vscode). Problems in TRUSS itself (CLI, daemon, flow files) belong in [afri-bit/truss](https://github.com/afri-bit/truss).

## Where to start

| Doc | What it is |
|---|---|
| [docs/workflow/README.md](docs/workflow/README.md) | The loop: issue, OpenSpec change, ADR, pull request |
| [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) | Layers and the boundary to TRUSS |
| [openspec/constitution.md](openspec/constitution.md) | Principles and hard rules |
| [docs/MILESTONE.md](docs/MILESTONE.md) | What the current release contains |
| [docs/adr/README.md](docs/adr/README.md) | Architecture decisions |
| [docs/agents.md](docs/agents.md), [CLAUDE.md](CLAUDE.md) | Working with Claude Code in this repository |

## GitHub first

**Discussions** are for ideas, questions and RFCs. **Issues** are actionable work: the issue body is the brief for humans and agents, so fill the form completely, especially *acceptance criteria* and *out of scope*. **Pull requests** are the change.

## Branches and commits

- Branch from `main` as `<type>/<name>`: `feature/`, `bugfix/`, `hotfix/`, `chore/`, `release/`, `task/`, `docs/`, `refactor/`, `test/`, `ci/`, `build/`, `perf/`, `spec/`, `deps/`, `style/`, `revert/` (and `feat/`, `fix/`). Lowercase, hyphenated. **Branches such as `claude/...` are rejected by CI.**
- Conventional commits (`feat:`, `fix:`, `docs:`, `chore:` ...), one topic each. The maintainer's agent setup requires commits authored by `afri-bit`; outside contributors commit as themselves and the maintainer squash-merges.
- Keep a PR under about 400 changed lines, or say why. Reference the issue (`Fixes #n`) and link the OpenSpec change or ADR.

## Spec-driven development

Behavior changes start with a spec: `/opsx:propose <name>` creates `openspec/changes/<name>/`; tests name the
scenarios they cover (`// spec: <capability>/<requirement>`); `/opsx:archive` merges the change into `openspec/specs/` after merge.
Install the CLI with `npm install -g @fission-ai/openspec`, or use `npx`. Bugfixes need a failing test, not necessarily a change folder.

## Development setup

```bash
git clone https://github.com/afri-bit/truss-vscode.git && cd truss-vscode
npm install
npm run compile
```

F5 in VS Code launches a development host. Before opening a PR run `bash scripts/verify.sh` (format, lint,
layering, spec validation, compile, unit tests, tooling tests). The VS Code host tests
(`npm run test:integration`) need a display; CI runs them on Linux, macOS and Windows.

## Changelog

User-visible changes go under `## [Unreleased]` in [CHANGELOG.md](CHANGELOG.md) in the same PR
(Keep a Changelog headings: Added, Changed, Deprecated, Removed, Fixed, Security).

## Releasing (maintainer)

1. `release/x.y.z` branch: bump `package.json`, date the changelog section; PR to `main`.
2. After merge, push the tag `vx.y.z`. `.github/workflows/release.yml` checks tag, `package.json` and changelog agree, runs the gate, builds the `.vsix`, creates the GitHub Release and publishes when `VSCE_PAT` / `OVSX_PAT` secrets exist.

## License

By contributing you agree that your contributions are licensed under the [Apache License 2.0](LICENSE).
