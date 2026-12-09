---
paths:
  - "src/extension.ts"
  - "src/presentation/**"
  - "package.json"
---

# VS Code extension rules

- `package.json` is a contract: every command, view, setting, menu and activation event is implemented, and every implemented one is declared. `test/unit/manifest` checks commands; extend it for new contribution kinds.
- Command ids are `truss.<verb>`; titles are `Verb noun` with `"category": "TRUSS"`.
- Activation is lazy and minimal (`workspaceContains:truss.yaml` and commands). Never `*`. Never block `activate`.
- Register every disposable in `context.subscriptions`; long work is async, cancellable and shows progress (`vscode.window.withProgress`).
- Settings are namespaced `truss.*`, documented in the manifest with defaults, validated on read. A setting that is a path to an executable is workspace-untrusted: honor Workspace Trust (`capabilities.untrustedWorkspaces` in the manifest) before running anything.
- Anything that starts, stops or cancels a TRUSS run is an explicit user action with visible state; never triggered by opening a file, a timer or a passive event.
- Raise the minimum `engines.vscode` only with a reason in the changelog; keep `@types/vscode` equal to it.
- Native UI only (activity bar container, tree views, status bar, quick picks, output channel). A webview needs a new ADR and a spec (ADR 0005).
