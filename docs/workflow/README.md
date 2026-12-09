# Workflow: GitHub first, OpenSpec driven

Intent lives on **GitHub** ([afri-bit/truss-vscode](https://github.com/afri-bit/truss-vscode)). Behavior lives in **OpenSpec** (`openspec/`). Decisions live in **ADRs** (`docs/adr/`). Do not invent a problem the issue does not state.

| Work | Start | Artifact |
|---|---|---|
| Idea, question, RFC | Discussion | Promote to an issue when actionable |
| Feature or behavior change | Issue (`enhancement`) | `openspec/changes/<name>/` (proposal, delta specs, optional design, tasks) |
| Bug or small fix | Issue (`bug`) | A failing test, then the fix; usually no change folder |
| Durable design choice | ADR issue | `docs/adr/NNNN-title.md` |
| Chore | Issue or direct | Branch, change, `/verify`, PR |
| Implementation | Pull request | `Fixes #n` + link to the change or ADR |

## The loop

```mermaid
flowchart LR
  A[Issue = the brief] --> B{Kind}
  B -- feature --> C["/opsx:propose"]
  B -- bug --> D[Failing test]
  B -- ADR --> E["/adr"]
  C --> F["/opsx:apply: tests + code"]
  D --> F
  F --> G["/verify"]
  G --> H["/review (independent)"]
  H -- findings --> F
  H -- clean --> I[PR, maintainer reviews and merges]
  I --> J["/opsx:archive"]
```

1. Read the whole issue (acceptance criteria, out of scope). Incomplete brief: stop and list what is missing (`/triage`).
2. Branch from `main` as `<type>/<name>`, never `claude/` ([ADR 0002](../adr/0002-branch-and-commit-rules.md)).
3. Features: `/opsx:propose` → review the change → `/opsx:apply`. Tick tasks only when their test passes.
4. `bash scripts/verify.sh`, then an independent `/review`; fix; `/review delta <sha>`.
5. Update `CHANGELOG.md` `[Unreleased]` and docs in the same PR.
6. Open the PR when the maintainer asks (template: `.github/PULL_REQUEST_TEMPLATE.md`). The maintainer merges. After merge: `/opsx:archive`.

## Tiers

Process matches risk: tier 0 chore, tier 1 feature, tier 2 contract or safety (`CLAUDE.md`). Tier 2 adds a compatibility note, an ADR for contract decisions, and security and portability review.

## Specs in this repository

`openspec/specs/` = implemented, `openspec/changes/` = planned. They never override `openspec/constitution.md`. Validate with `npm run spec:validate`; tests name scenarios with `// spec: <capability>/<requirement>`.

GitHub setup (once): [github-setup.md](github-setup.md).
