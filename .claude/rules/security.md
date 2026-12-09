---
paths:
  - "src/infrastructure/**"
  - "src/presentation/**"
  - "package.json"
  - ".github/**"
---

# Security rules

- Spawn processes with an argument array (`spawn`, `execFile`), never a shell string; no user or file text concatenated into a command. Bound output size, set a timeout, support cancellation, kill children on dispose.
- The extension never reads, stores or forwards the daemon's bearer token (ADR 0003); it talks to TRUSS through the `truss` CLI. Validate every CLI response (shape and size) before use.
- Flow files, run logs and step output are untrusted input: validate, bound, render as plain text.
- TRUSS secret values are never read, stored, echoed or logged by the extension.
- Paths come from `vscode.Uri` and workspace roots, joined with `path`/`Uri.joinPath`, never string concatenation.
- New dependency: justify in the PR (purpose, alternatives, licence, install scripts, size) and run `npm audit`. Runtime dependencies are rare: the bundle ships what it imports.
- No secrets in the repository, logs, CI output or the `.vsix`. Hooks (`guard-secrets.sh`) and CI enforce part of this.
- Escalate to `security-engineer` for changes to these areas.
