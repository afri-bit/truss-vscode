# 0003. The extension uses only TRUSS's public contracts

- **Status**: Proposed
- **Date**: 2026-12-09

## Context

TRUSS (Go) exposes a flow-file schema, a command line with `--json` output and exit codes, and a daemon HTTP API
(`/api/v1`, bearer token, loopback). The extension needs flows, runs and logs. It could also read TRUSS's state files,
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
an issue is opened in `afri-bit/truss` first. Open points for the maintainer: how the extension obtains the daemon token, minimum supported TRUSS version.

## Consequences

- Contract tests use recorded fixtures (`test/fixtures/`); no live daemon in unit tests.
- Some features wait on TRUSS changes. That is deliberate.
- The extension must handle "TRUSS not installed" and "daemon not running" as normal states (constitution, principle V).
- Revisit if TRUSS publishes an official client library or JSON schema for flow files.
