---
paths:
  - "openspec/**"
  - "docs/MILESTONE.md"
---

# Spec-driven development with OpenSpec

Behavior users can depend on is written down in OpenSpec and ships with tests, in the same pull
request as the code. Spec-driven development is a must here (constitution, principle IV).

- `openspec/changes/<name>/` holds **planned** work (`proposal.md`, delta `specs/<capability>/spec.md`,
  optional `design.md`, `tasks.md`). `openspec/specs/<capability>/spec.md` holds **implemented**
  behavior. `/opsx:archive` merges a finished change into `specs/`.
- Generate artifacts with `/opsx:propose` (the `openspec-propose` skill); never hand-craft the
  folder layout. Validate with `npm run spec:validate` (strict).
- Requirements use SHALL or MUST, one behavior each; every requirement has at least one concrete
  `WHEN`/`THEN` scenario. State error behavior (what the user sees). No implementation detail in a
  spec unless it is observable or an explicit constraint; decisions go to `design.md` or an ADR.
- Tests name what they cover: `// spec: <capability>/<requirement title>`.
- Tick a task in `tasks.md` only when its test passes.
- Read `docs/MILESTONE.md` first and stay inside the current release; a feature outside it needs the maintainer's decision.
- If code and spec disagree, name the discrepancy before changing either side.
- Resolve material ambiguity by asking, or decide and record it in the proposal, an ADR or the PR's "Needs a human" list. Do not invent requirements.
- `openspec/config.yaml` rules and `openspec/constitution.md` are binding. The generated `openspec-*` skills and `.claude/commands/opsx/` are refreshed by `openspec update`; do not hand-edit them.
