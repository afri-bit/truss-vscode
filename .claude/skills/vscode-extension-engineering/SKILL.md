---
name: vscode-extension-engineering
description: Effective TypeScript and VS Code extension engineering for this repo - activation, disposables, commands, views, settings, Workspace Trust, process spawning, progress and cancellation, webpack bundling, testing with Mocha and @vscode/test-cli. Use when writing or reviewing extension-host or shared TypeScript.
---

# VS Code extension engineering

## Anatomy of this repo

`src/extension.ts` wires `shared -> infrastructure -> application -> presentation` (see `docs/ARCHITECTURE.md`).
Webpack bundles to `dist/extension.js` (`vscode` is external). `package.json` declares contributions.
Unit tests (`test/unit`, plain Mocha, no host) cover core, application, shared and the manifest; `test/integration` runs in a real VS Code.

## Practices

- **Activation:** `workspaceContains:truss.yaml`; commands activate the extension automatically (no `onCommand` needed). Do the minimum in `activate`; create services lazily.
- **Disposables:** everything with a lifetime goes into `context.subscriptions` or a `DisposableStore`-like owner.
- **Commands:** `truss.<verb>`, declared in the manifest, registered in `src/presentation/commands`. Return values and errors are handled: show a message with the next step, log detail through `Logger`.
- **Long work:** `vscode.window.withProgress` with cancellation; wire `CancellationToken` to `AbortSignal` for spawn and fetch.
- **Child processes:** `child_process.spawn` with an argument array, `shell: false`, bounded buffered output, timeout, kill on cancel and dispose. Windows: `.cmd`/`.bat` need care; test it.
- **Workspace Trust:** declare `capabilities.untrustedWorkspaces`; do not run a workspace-provided executable path in an untrusted workspace.
- **Remote:** the extension host may run on a remote machine; use `vscode.Uri` and the file-system API for workspace files.
- **Settings:** prefix `truss.`, defaults in the manifest, read through one typed accessor, react to `onDidChangeConfiguration`.
- **Output:** the `TRUSS` output channel via `Logger`; never `console`.
- **Bundle size:** the bundle ships what it imports; question every runtime dependency.

## Testing

Pure logic in unit tests with injected clock and fakes (ports make this easy). Host behavior in integration tests: activate the extension, assert contributed commands exist, execute them. `.vscode-test.mjs` selects files via `VSCODE_TEST_FILES`. In sandboxes that cannot download VS Code, say the host tests were not run.

## Commands

`npm run compile` - `npm run watch` - `npm run lint` - `npm run format` - `npm run test:unit` - `npm run test:integration` - `npm run vsix`. F5 (Run Extension) launches a development host.
