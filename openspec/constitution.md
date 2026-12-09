# TRUSS for VS Code Constitution

This is the minimum bar for every change. It overrides ad-hoc process and the generated agent
files. Amend it only through a pull request that the maintainer approves.

## Core Principles

### I. A client of TRUSS's public contracts

The extension MUST depend only on TRUSS's public contracts: the flow file schema, the `truss`
command line with its `--json` output and exit codes, and, through the CLI, the daemon. It MUST NOT depend
on Go packages, on TRUSS's private files, or on behavior its documentation does not promise. A
contract the extension needs and TRUSS lacks is requested in the TRUSS repository first.

### II. TypeScript extension host with strict layering

The extension is TypeScript, bundled to `dist/extension.js`, targeting `engines.vscode`.
`src/core` and `src/application` MUST NOT import `vscode`; `src/infrastructure` implements ports;
only `src/presentation` and `src/extension.ts` use the VS Code API. Dependencies point inward
(`docs/ARCHITECTURE.md`). The layering check is a gate.

### III. Tests ship with behavior (non-negotiable)

A change that adds or modifies behavior MUST include automated tests in the same pull request:
unit tests under `test/unit/`, contract tests against recorded fixtures for TRUSS contracts, and
integration tests under `test/integration/` when the VS Code host is involved. Tests MUST NOT be
skipped, weakened or deleted to get green. Exceptions (documentation, configuration with no
runtime effect) are stated in the PR.

### IV. Spec-driven development with OpenSpec

Behavior users can depend on is specified in `openspec/`: planned work as a change under
`openspec/changes/<name>/`, implemented behavior in `openspec/specs/<capability>/spec.md`, in the
same pull request as the code. Requirements use SHALL/MUST with WHEN/THEN scenarios; tests name the
scenario they cover. If code and spec disagree, the discrepancy is named before either side
changes. Tiny mechanical changes (formatting, typos, equivalent refactors, dependency upkeep) need no spec.

### V. Honest results

The extension MUST NOT show a state it did not read. "Unknown", "empty", "daemon not running",
"TRUSS not found" and "error" MUST be distinguishable. Data it cannot interpret MUST be reported
with its location, never dropped or guessed.

### VI. Safe actions and untrusted input

Starting, stopping, cancelling or registering anything in TRUSS MUST be an explicit, visible user
action, never a side effect of opening a file or a timer. Flow files, run logs and step output
are untrusted and MUST be validated, bounded and escaped. Processes MUST be
spawned with argument arrays, never shell strings. TRUSS secret values MUST NOT be logged, stored
or displayed, and the extension MUST NOT read or hold the daemon token.

### VII. Portable and deterministic

Behavior MUST work on Linux, macOS and Windows, and in remote workspaces where the extension host
runs elsewhere. Logic in `core` and `application` MUST NOT read the wall clock or ambient
environment; time and randomness are injected.

### VIII. Evidence before claims

A build, lint, test, compatibility or security claim MUST be backed by a run that was seen to pass.
What was not verified MUST be said. The project MUST NOT claim certification or compliance.

### IX. Small, purposeful changes

One issue, one branch, one pull request, under about 400 changed lines or with a reason. A new
runtime dependency needs a stated purpose, alternatives, licence and the maintainer's approval.

## Branching and commits (hard rules)

- `main` is the only long-lived branch; nobody commits or pushes to it directly.
- A branch is `<type>/<name>` with `<type>` one of `feature`, `feat`, `bugfix`, `fix`, `hotfix`,
  `release`, `chore`, `task`, `docs`, `refactor`, `test`, `ci`, `build`, `perf`, `spec`, `deps`,
  `style`, `revert`, and `<name>` lowercase and hyphenated. A `claude/` prefix (or any other) is
  never allowed. Enforced by `.claude/hooks/guard-git.sh` and CI.
- Every commit is authored by `afri-bit`. A `Co-authored-by` trailer may name a helper. No
  `Signed-off-by`, session links or generated-by lines. Enforced by the guard hook and CI.
- Commits are conventional (`feat:`, `fix:`, `docs:`, `chore:` ...), one topic each.
- Never force-push, rewrite pushed history, skip hooks, merge, tag or publish a release from an agent session.

## Agentic operation

The mode is **supervised**: a person starts every session and reviews every pull request. Review
is independent: code is never reviewed by the session that wrote it. Changes to `.claude/`,
`.github/`, `scripts/` and `.agent/` are guardrail changes and are listed under "Needs a human".
Details: `docs/agents.md`.

## Quality gates

Before a pull request: `bash scripts/verify.sh` passes (format, lint, layering, spec validation,
compile, unit tests, tooling tests); CI additionally runs the VS Code host tests on Linux, macOS
and Windows. `CHANGELOG.md` `[Unreleased]` describes user-visible changes. The pull request
states what was not verified.

## Documentation and licence

The project is licensed under the Apache License 2.0 (`LICENSE`, `NOTICE`). `CHANGELOG.md` follows
Keep a Changelog and Semantic Versioning. Architecture decisions that are hard to reverse are
recorded in `docs/adr/`. `docs/MILESTONE.md` says what the current release contains.

## Governance

This constitution wins any conflict with other project documents. Amendments: edit this file, bump
**Version** and **Last Amended**, and say so in the pull request.

**Version**: 1.1.0 | **Ratified**: 2026-12-09 | **Last Amended**: 2026-12-09
