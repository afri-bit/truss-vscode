---
paths:
  - "src/**/*.ts"
  - "test/**/*.ts"
---

# TypeScript conventions

- 4 spaces, single quotes, about 100 columns (Prettier: `npm run format`). ESLint is the gate (`npm run lint`).
- `strict` is on. No `any` (lint error); use `unknown` and narrow at boundaries (webview messages, JSON from the CLI or daemon, files).
- Explicit types on exports. Discriminated unions for protocols, with exhaustive `switch`.
- JSDoc on exported functions, classes and non-obvious helpers: summary line, `@param`/`@returns` where it helps, `@remarks` for side effects.
- Errors: `catch (err: unknown)` and `formatUnknownError` from `src/shared/errors`. Prefer typed error classes for conditions callers handle. An empty `catch` only with a one-line reason.
- Logging goes through the injected `Logger`; `console` is a lint error. Never log secret values or full environment dumps.
- Async: `async`/`await`; every promise is awaited or has a `.catch`; support cancellation (`AbortSignal` or `CancellationToken`) for anything that spawns or waits.
- Resources are `Disposable`s registered in `context.subscriptions`.
- Time and randomness are injected, never read in `core` or `application` logic.
- Match existing import style; no drive-by reordering or reformatting.
