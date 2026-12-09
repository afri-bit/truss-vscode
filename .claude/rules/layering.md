---
paths:
  - "src/**"
---

# Layering

```
presentation -> application -> core        infrastructure implements ports defined in application/core
shared: logging, errors, constants (no other layer, no vscode)
src/extension.ts: the only place that wires layers together
```

- `src/core`: domain models and pure logic. No `vscode`, no other layer, no I/O, no clock.
- `src/application`: use cases and **ports** (interfaces). No `vscode`, no infrastructure, no presentation.
- `src/infrastructure`: adapters for ports: the `truss` CLI runner, the file system. No `vscode`. Imports the ports it implements from `application`/`core`; never `presentation`. A daemon HTTP adapter needs an ADR (ADR 0003).
- `src/presentation`: everything that is VS Code UI: commands, tree views, status bar. The only layer (with `extension.ts`) that imports `vscode`.
- Enforced mechanically by `.claude/hooks/check-layering.sh` (edit hook and `npm run check:layering` in CI). A violation is fixed by moving code, not by loosening the check.
- A new layer, a new top-level folder or a dependency from `core` outward needs an ADR.
