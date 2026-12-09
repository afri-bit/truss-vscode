---
name: documentation
description: How to write documentation for this repository - user how-tos, engineering docs, ADRs, README and the changelog - and keep it true to the behavior. Use for any docs task.
---

# Documentation

| Audience | Where | Style |
|---|---|---|
| Extension users | `README.md`, `docs/user/` | Task-based: goal, steps, result, what to do when it fails. Screenshots only when they add something. |
| Contributors | `CONTRIBUTING.md`, `docs/workflow/`, `docs/ARCHITECTURE.md`, `docs/engineering/` | Precise, linked to code and specs. |
| Decision makers | `docs/adr/` | Context, options, decision, consequences. |
| Release readers | `CHANGELOG.md` | What changed for the user, in plain words. |

- Verify every statement against the code or run the command. Mark planned work as planned and link its OpenSpec change.
- One topic per page; headings that say what the page does; short sentences; no marketing words.
- Use TRUSS vocabulary from `docs/GLOSSARY.md` ("flow", not "pipeline").
- Changelog entries go under `[Unreleased]` in the same PR as the behavior (see `.claude/rules/documentation.md`).
- Describe TRUSS on its own terms; link to the TRUSS docs instead of copying them.
