# 0003. The extension uses only TRUSS's public contracts

- **Status**: Accepted (maintainer, in session, 2026-12-09)
- **Date**: 2026-12-09

## Context

TRUSS (Go) exposes a flow-file schema, a command line with `--json` output and exit codes, and a daemon HTTP API
(`/api/v1`, per-start random bearer token, loopback). The extension needs flows, runs and logs. It could also read TRUSS's state files,
embed a Go-built library, or reimplement parsing. TRUSS's own guidelines say SDKs and integrations must not depend on Go-specific implementation details.

## Options

### Option A: Public contracts only (CLI and daemon API, flow files)
Stable, documented, versioned by TRUSS releases; works the same on every OS and in remote workspaces. Limited to what TRUSS exposes; some needs require a TRUSS change first.

### Option B: Also read TRUSS's home-directory state
Faster to get some data, but couples the extension to private file layouts that can change in any release.

### Option C: Reimplement flow parsing in TypeScript
Works offline, but duplicates and drifts from TRUSS's validation.

## Decision

Option A. Each contract sits behind a port in `src/application` with one adapter in `src/infrastructure`. Adapters tolerate unknown fields,
report missing ones, and record the TRUSS version their fixtures came from; validation of flow files is delegated to `truss validate`. When a contract is missing,
an issue is opened in `afri-bit/truss` first.

**Daemon token.** The TRUSS daemon writes a random bearer token on every start and requires it on each API call; the token is its only defense against a web page
calling the loopback API (no CORS or Origin handling). The extension therefore never reads, holds or forwards the token. Transport is the `truss` command line
(`--json`); the CLI reads the token itself when it talks to a running daemon. Rejected: reading the token file (couples to a private file and spreads a credential
to a second process), and removing the token (opens the API to any local page or process). Future path, if the CLI is not enough: ask TRUSS for a scoped,
revocable token issued for editor clients, delivered through a documented contract and kept in VS Code `SecretStorage`. That needs a TRUSS change first.
Open point for the maintainer: minimum supported TRUSS version.

### What the CLI provides (checked against TRUSS source and `docs/cli.md`)

The `--json` output of the CLI carries the daemon's own objects, so the CLI is enough for the sidebar:

| Need | Command |
|---|---|
| Daemon up, running and queued counts, flow counts, recent runs | `truss status --json` (exits 0 with no daemon; prefer it to `truss daemon status`, which exits 1) |
| Active runs | `truss runs --active --json` |
| Next scheduled run per flow | `truss schedules --json` |
| One flow with schedules and latest runs | `truss pipelines show <name> --json` |
| Flows of the project, with load errors | `truss flows --json` |
| One run | `truss runs show <id\|last> --json` |
| Live log | `truss logs <id> --follow` (text) |

Commands that read the project run with the workspace folder as the working directory. Gaps, accepted: no push events (the extension polls), no host metrics, no log reads from an offset.

## Consequences

- Contract tests use recorded fixtures (`test/fixtures/`); no live daemon in unit tests.
- Some features wait on TRUSS changes. That is deliberate.
- No HTTP client or token handling exists in the extension for now; a daemon HTTP adapter needs a new ADR.
- The extension must handle "TRUSS not installed" and "daemon not running" as normal states (constitution, principle V).
- Revisit if TRUSS publishes an official client library or JSON schema for flow files.
