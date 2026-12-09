---
paths:
  - "src/presentation/webview/**"
  - "webview-ui/**"
---

# Webview rules (applies once a webview exists)

- Strict CSP with a nonce, no remote content, no inline event handlers, minimal `localResourceRoots`.
- Every message between host and webview is typed in one shared module; the host validates `type`, shape and size of everything it receives.
- All TRUSS-derived text (flow names, step output, run logs) is untrusted: render as text, never as HTML.
- Theme with VS Code CSS variables; keyboard accessible; virtualize long lists and logs; state survives hidden/shown cycles.
- A webview toolchain (Svelte, Vite, ...) is a new dependency decision: ADR plus maintainer approval first.
