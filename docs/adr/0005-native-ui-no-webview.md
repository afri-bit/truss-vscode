# 0005. Native VS Code UI only; no webview for now

- **Status**: Accepted (maintainer, in session, 2026-12-09)
- **Date**: 2026-12-09

## Context

The extension needs somewhere to show TRUSS information. VS Code offers native surfaces (activity bar container, tree views, status bar, quick picks, output channel) and webviews (custom HTML). A webview brings a bundler for a UI toolchain, a CSP, a message protocol to validate, and a larger attack surface. The maintainer wants a dedicated TRUSS sidebar with a few tree views (contents to be decided), and no webview for now.

## Options

### Option A: Native UI only
Activity bar container "TRUSS" with tree views. Themed and accessible by default, small bundle, no untrusted-HTML boundary. Limited to what tree items, icons, tooltips and commands can express.

### Option B: Tree views plus webviews for rich content (graphs, logs)
More expressive. Adds a toolchain, CSP and message validation, and more review burden before there is a need.

## Decision

Option A. The extension contributes one activity bar container (`truss`) with the view `truss.explorer`. What the tree shows is decided in later OpenSpec changes. A webview needs a new ADR that states the content a native surface cannot show, plus a spec.

## Consequences

- No webview code, toolchain, agent or rule exists in the repository until a later ADR brings one.
- The manifest declares the container and views; `test/unit/manifest` checks that code and manifest agree.
- Rich log or graph views wait or use the output channel and the editor.
- Revisit when a requirement cannot be met with tree items and commands.
