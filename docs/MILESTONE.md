# Release milestone

This file is the release scope. OpenSpec capabilities say how one behavior works; this file says which capabilities belong in
the current release and which wait. Agents and contributors read it before choosing or expanding a feature. `main` is the integration branch.

## v0.0.x: scaffold (current)

| Capability | What it means | Spec | State |
|---|---|---|---|
| Extension host | Activation on `truss.yaml`, `TRUSS: Show Output`, diagnostic log lines, Workspace Trust declaration | `openspec/specs/extension-host` | Implemented |
| Project setup | Layers, gates, CI, release automation, agent setup, OpenSpec | [ADR 0001](adr/0001-github-first-agentic-workflow.md) to [0004](adr/0004-apache-license.md) | Implemented |

Not included: any feature that reads or runs TRUSS flows.

## v0.1.0: first useful version (scope not yet decided)

The maintainer decides this list. These are candidates that follow from what TRUSS already
exposes (CLI, daemon API); none has a spec, and none may be started until it appears in the table above or is approved here:

- Show the flows of the open project (the files in `.truss/flows/`) in a tree view.
- Validate a flow file with `truss validate` and show problems in the editor.
- Run a flow from the command palette and follow its log.
- Show recent runs and their status from the daemon, including "daemon not running" as a state.

Open questions: minimum supported TRUSS version; how the extension finds `truss` and the daemon token ([ADR 0003](adr/0003-extension-uses-truss-public-contracts.md));
whether any view needs a webview (needs an ADR for the toolchain).

## Not planned

Reimplementing TRUSS logic in the extension, container or remote execution, anything that depends on TRUSS internals.
