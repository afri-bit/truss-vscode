---
paths:
  - "docs/**"
  - "README.md"
  - "CHANGELOG.md"
  - "CONTRIBUTING.md"
  - "openspec/**"
---

# Documentation

- Decide the audience first: end user (`docs/user/`, task-based) or engineer (`docs/engineering/`, `docs/ARCHITECTURE.md`, `docs/adr/`).
- Document only verified behavior; mark planned features as planned and link the OpenSpec change.
- The same PR updates docs and `CHANGELOG.md` when behavior or architecture changes.
- **Changelog:** [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), newest first, entries under `## [Unreleased]`, headings only Added, Changed, Deprecated, Removed, Fixed, Security (the release check enforces it). One entry = a bold title and one or two sentences a user understands, with a link to the spec or issue. Internal-only changes (tooling, refactors) are not listed unless they change what users get.
- README and CHANGELOG say what is true now, not what is planned.
- Mermaid for diagrams. Plain words, short sentences.
