---
paths:
  - "test/**"
  - "src/**/*.ts"
---

# Tests ship with behavior

Constitution principle III (non-negotiable). Applies to every behavioral change.

- New or changed behavior comes with tests in the same change. Writing the test first is the
  recommended way to work: watch it fail for the right reason, implement, refactor. A regression fix
  starts from a test that reproduces the defect.
- Mocha **tdd** UI (`suite`, `test`) with strict `assert`. Unit tests mirror `src/` under `test/unit/` and
  must not need VS Code. Host behavior (activation, commands, views) goes in `test/integration/`
  (`@vscode/test-cli`, run under xvfb in CI).
- Contracts with TRUSS (CLI output, daemon API, flow file) get contract tests against recorded
  fixtures in `test/fixtures/`, never against a live daemon.
- Name what a test covers: `// spec: <capability>/<requirement title>`.
- Assert values and messages, not only "does not throw". Cover boundaries and negative paths.
- No real timers, sleeps, network or wall clock: inject a clock. Fixtures are small and deterministic; large or private data is never committed.
- Never weaken, skip or delete a test to get green. If a test is wrong, say why in the PR.
- Mechanical changes with no observable effect (formatting, typos, equivalent refactors) need no new test.
- Single file: `npm run compile-tests`, then `npx mocha --ui tdd out/test/unit/<path>.test.js`.

```ts
suite('Logger', () => {
    // spec: extension-host/Diagnostic log lines
    test('writes timestamp, level and message', () => {
        const { lines, logger } = capture();
        logger.info('hello');
        assert.deepStrictEqual(lines, ['2026-12-09T10:00:00.000Z INFO hello']);
    });
});
```
