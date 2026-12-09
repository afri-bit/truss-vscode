# Architecture

The extension is a **client of TRUSS**. It reads and starts work through TRUSS's public contracts and renders the result in VS Code ([ADR 0003](adr/0003-extension-uses-truss-public-contracts.md), accepted).

## Context

```mermaid
flowchart LR
  user([User]) --> vscode[VS Code]
  subgraph host[Extension host]
    ext[TRUSS for VS Code]
  end
  vscode --> ext
  ext -- "spawn, --json" --> cli[truss CLI]
  ext -- "read via vscode.workspace" --> files[(truss.yaml, .truss/flows/*.yaml)]
  cli --> files
  cli -- "HTTP /api/v1 + token (TRUSS only)" --> daemon[TRUSS daemon]
  daemon --> files
```

Only the extension host box, the `vscode` link and the empty TRUSS sidebar exist today. The CLI and flow-file links are the intended boundary, not yet implemented. The extension does not call the daemon or hold its token ([ADR 0003](adr/0003-extension-uses-truss-public-contracts.md)).

## Layers

```mermaid
flowchart TB
  ext[src/extension.ts: wiring] --> pres[presentation]
  pres --> app[application: use cases and ports]
  app --> core[core: domain, pure]
  infra[infrastructure: adapters] -. implements ports .-> app
  shared[shared: logging, errors, constants]
```

| Layer | Holds | May import |
|---|---|---|
| `core` | Domain models and pure logic (flow, run, status) | nothing outside `core` |
| `application` | Use cases; **ports** such as a runner, defined as interfaces | `core` |
| `infrastructure` | Adapters: spawn `truss` (argument array, bounded, cancellable), file reading. No daemon HTTP client (ADR 0003) | the ports it implements (from `application`/`core`); Node; never `vscode` or `presentation` |
| `presentation` | Commands, sidebar and tree views, status bar: everything that uses the VS Code API | `application`, `core`, `vscode` |
| `shared` | `Logger`, error helpers, constants | nothing from other layers, no `vscode` |
| `extension.ts` | Creates the services and wires layers (the only place that sees all of them) | everything |

Dependencies point inward. `bash .claude/hooks/check-layering.sh --all` (`npm run check:layering`, CI) enforces the import rules, and its own test proves it catches violations. A new layer or an outward dependency from `core` needs an ADR.

## What exists today

| Piece | File | Notes |
|---|---|---|
| Activation and wiring | `src/extension.ts` | Creates the output channel and `Logger`, registers commands |
| Sidebar | `src/presentation/views/registerViews.ts`, `TrussTreeProvider.ts`, `resources/truss.svg` | `truss.explorer` in the TRUSS activity bar container; empty, shows the welcome text |
| Command registration | `src/presentation/commands/registerCommands.ts` | `truss.showOutput` |
| Logger | `src/shared/logging/Logger.ts` | Injected clock and sink; `<ISO> <LEVEL> <message>` |
| Error formatting | `src/shared/errors/errorUtils.ts` | `formatUnknownError` |
| Manifest | `package.json` | Activation on `workspaceContains:truss.yaml`; no support for untrusted workspaces |

`core`, `application` and `infrastructure` are empty on purpose: they fill when the first feature is specified ([MILESTONE](MILESTONE.md)).

## Quality attributes

1. **Honest status**: unknown, empty, "TRUSS not found", "daemon not running" and error are different states.
2. **Safe actions**: nothing starts, stops or cancels a run without an explicit user action.
3. **Responsive host**: no blocking work in `activate`; long work is async, cancellable, with progress.
4. **Portable**: Linux, macOS, Windows, and remote workspaces.
5. **Small**: the bundle ships what it imports; runtime dependencies need an ADR-level reason.

## Build and test

Webpack bundles `src/extension.ts` to `dist/extension.js` (`vscode` external). Unit tests (`test/unit`) run on plain Node with Mocha; host tests (`test/integration`) run in VS Code through `@vscode/test-cli`.
`test/unit/manifest` checks that `package.json` and the code agree. See [the workflow](workflow/README.md) and `scripts/verify.sh`.
