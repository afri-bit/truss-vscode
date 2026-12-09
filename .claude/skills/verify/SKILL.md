---
name: verify
description: Run the repository's quality gate with scripts/verify.sh (format, lint, layering, spec validation, compile, unit tests, tooling tests) and report the result truthfully. Use before pushing or opening a PR and after larger edits.
argument-hint: "Optional: --only check,check ; add 'integration' to also run the VS Code host tests"
user-invocable: true
---

## User Input

```text
$ARGUMENTS
```

# Verify

1. Run `bash scripts/verify.sh $ARGUMENTS` from the repository root (or delegate to `check-runner` for a compact report).
2. Paste its table (including the `commit` line) into the PR as evidence.
3. A check reported `missing` or `fail` is not a pass. Diagnose the cause; never skip, loosen or delete a check or test to get green.
4. The VS Code host tests (`npm run test:integration`) need to download VS Code and a display; say plainly when the sandbox cannot run them and that CI does.

Checks: `format`, `lint`, `layering`, `spec`, `compile`, `unit`, `tooling`. Details in `scripts/verify.sh`.
