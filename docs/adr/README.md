# Architecture Decision Records

ADRs record **durable choices** that are expensive to reverse: layering, contracts with TRUSS,
dependencies, security posture, process rules.

They do not replace GitHub issues. Start with an [ADR issue](https://github.com/afri-bit/truss-vscode/issues/new?template=adr.yml) (or an RFC discussion if you need debate); the accepted write-up lives here so agents and humans can find it later.

## When to write one

Write an ADR when two or more of these are true:

- The choice affects more than one layer, or the boundary to TRUSS.
- Reversing it later needs a migration, a breaking change to the manifest, or a large rewrite.
- Contributors (including agents) would otherwise keep re-litigating the question.

Always for: a new runtime dependency, a webview or other UI toolchain, a TRUSS contract decision, a license or process rule, a change to the agent setup. Skip it for a localized bugfix, copy changes, or a feature with an OpenSpec change and no contested design.

## Index

| ADR | Title | Status |
|---|---|---|
| [0001](0001-github-first-agentic-workflow.md) | GitHub-first agentic workflow with OpenSpec | Accepted |
| [0002](0002-branch-and-commit-rules.md) | Branch prefixes, no `claude/`, commit identity | Accepted |
| [0003](0003-extension-uses-truss-public-contracts.md) | The extension uses only TRUSS's public contracts | Accepted |
| [0004](0004-apache-license.md) | Apache License 2.0 | Accepted |
| [0005](0005-native-ui-no-webview.md) | Native VS Code UI only; no webview for now | Accepted |

## How to add one

1. Open or reuse an ADR issue.
2. Copy [0000-template.md](0000-template.md) to `docs/adr/NNNN-short-title.md` (next free four-digit number; check open branches for a clash). In Claude Code: `/adr`.
3. Fill Context, Options, Decision, Consequences.
4. Land it in a PR. Status is **Proposed** until the maintainer accepts it; agents never mark their own ADR Accepted.

| Status | Meaning |
|---|---|
| Proposed | Under review |
| Accepted | In force |
| Superseded | Replaced by a later ADR (link it) |
| Rejected | Considered and declined |
