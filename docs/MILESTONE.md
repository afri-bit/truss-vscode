# Release milestone

This file is the release scope. OpenSpec capabilities say how one behavior works; this file says which capabilities belong in
the current release and which wait. Agents and contributors read it before choosing or expanding a feature. `main` is the integration branch.

## v0.0.x: scaffold (current)

| Capability | What it means | Spec | State |
|---|---|---|---|
| Extension host | Activation on `truss.yaml`, `TRUSS: Show Output`, diagnostic log lines, Workspace Trust declaration, empty TRUSS sidebar (native tree view, no webview) | `openspec/specs/extension-host` | Implemented |
| Project setup | Layers, gates, CI, release automation, agent setup, OpenSpec | [ADR 0001](adr/0001-github-first-agentic-workflow.md) to [0005](adr/0005-native-ui-no-webview.md) | Implemented |

Not included: any feature that reads or runs TRUSS flows.

## v0.1.0: first useful version (to be defined by the maintainer soon)

The scope is not defined yet. Until it is, no feature beyond the table above may be started. Ideas that follow from the TRUSS CLI, listed only as input for that decision (no spec, not approved):

- Show the flows of the open project (the files in `.truss/flows/`) in a tree view.
- Validate a flow file with `truss validate` and show problems in the editor.
- Run a flow from the command palette and follow its log.
- Show recent runs and their status (through the CLI), including "daemon not running" as a state.

Open questions: minimum supported TRUSS version; how the extension finds `truss`; what the sidebar's tree views show. Decided: no webview ([ADR 0005](adr/0005-native-ui-no-webview.md)); the extension uses the CLI and never holds the daemon token ([ADR 0003](adr/0003-extension-uses-truss-public-contracts.md)).

## Not planned

Reimplementing TRUSS logic in the extension, container or remote execution, anything that depends on TRUSS internals.
