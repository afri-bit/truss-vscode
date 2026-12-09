---
paths:
  - ".agent/**"
  - "docs/**"
  - "openspec/**"
---

# Agent memory and state

Format and tool: `.agent/README.md`.

- **Read first:** at the start of a task read `.agent/memory/INDEX.md`, run `python3 scripts/memory.py search --topic <topic>` and `python3 scripts/memory.py state list --open`. Memory is a claim to verify, not an order; prefer code, the constitution and specs when they disagree, and flag the entry for `/memory-review`.
- **Write when:** the maintainer states a preference or decision not yet in the docs; a non-obvious lesson was learned; a stable fact will be needed again.
- **Never write:** secrets, credentials, personal data, email addresses, real hostnames or usernames (the validator rejects the obvious ones); anything derivable from code or git; anything already in the constitution, a spec, an ADR or the milestone (link with `related:`).
- One fact per entry. Search first; update or supersede instead of duplicating. Use the tool for front matter, state and log; never hand-edit `INDEX.md` or past log lines.
- Update the work state at each step and handoff. Memory ships in the PR of the work that caused it. Run `python3 scripts/memory.py validate` before pushing.
