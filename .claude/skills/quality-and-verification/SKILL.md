---
name: quality-and-verification
description: Verification strategy for the extension - test pyramid, requirement-to-test traceability, contract and golden tests, quality gates, definition of done, review checklist. Use when planning tests, reviewing coverage or deciding whether work is done.
---

# Quality and verification

- **Pyramid:** many unit tests (core, application with fakes, shared, manifest), contract tests against recorded TRUSS fixtures for the adapters, a few integration tests in the VS Code host.
- **Traceability:** requirement -> scenario -> test, via `// spec: <capability>/<requirement title>` comments. The spec-reviewer checks both directions.
- **Contract tests:** fixtures in `test/fixtures/<contract>/` note the TRUSS version; parsing tolerates unknown fields and reports missing ones.
- **Determinism:** inject clocks and ids; no sleeps, network or machine-specific paths in tests.
- **Gate:** `bash scripts/verify.sh` = format, lint, layering, spec validation, compile, unit tests, tooling tests. CI adds the VS Code host tests.
- **Definition of done:** behavior matches the spec; tests pass and cover the scenarios; `/verify` passes; independent `/review` done (and the delta); docs and `CHANGELOG.md` updated; tasks ticked; ADR where required; unverified items listed in the PR.
- **Honesty:** state what was not run and why. Never skip, weaken or delete a test to get green.
