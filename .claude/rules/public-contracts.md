---
paths:
  - "src/infrastructure/**"
  - "src/application/**"
  - "test/fixtures/**"
---

# TRUSS contracts the extension depends on

The extension is a client of TRUSS (`afri-bit/truss`). It depends only on TRUSS's **public** contracts, never on Go internals (ADR 0003):

- the flow file schema (`docs/pipeline-reference.md`, `truss validate`),
- the `truss` command line and its `--json` output and exit codes (`docs/cli.md`),
- the daemon HTTP API under `/api/v1` (`docs/daemon-api.md`), reached through the CLI only for now (ADR 0003).

Rules:

- Each contract sits behind a port; one adapter per contract.
- Tolerate additions: ignore unknown fields. Never guess missing fields: report them (a visible error with the field and the TRUSS version), do not render a wrong value.
- Say which TRUSS version a fixture or an adapter was written against; a TRUSS change that breaks the extension is a follow-up in this repository, tracked by an issue.
- Use the word **flow**. "Pipeline" appears only where TRUSS keeps it as a released name (daemon paths, JSON fields, `truss.yaml` legacy block).
- If a needed contract does not exist in TRUSS, propose it there; do not read TRUSS's files or internals as a workaround.
