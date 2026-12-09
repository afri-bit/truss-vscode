---
name: truss-domain
description: What TRUSS is and which of its contracts the extension depends on - flows, steps, runs, triggers, the daemon, the truss command line (and the daemon API it wraps). Use when designing or reviewing anything that reads or runs TRUSS data, names a TRUSS concept in the UI, or when unsure what TRUSS does.
---

# TRUSS, as the extension sees it

TRUSS runs automation on the user's own machine: by hand, on a schedule, when files change or after
another flow. It remembers every run. Sources of truth live in the TRUSS repository (`afri-bit/truss`):
`docs/overview.md`, `docs/GLOSSARY.md`, `docs/cli.md`, `docs/daemon-api.md`, `docs/pipeline-reference.md`.
Read those (or `gh api repos/afri-bit/truss/contents/docs/<file>`) instead of trusting this summary for detail.

## Words (use these in UI text)

| Word | Meaning |
|---|---|
| Project | A folder with a `truss.yaml` (project metadata). |
| Flow | One YAML file of steps, normally in `.truss/flows/`. The word for new text. |
| Step | One command of a flow; can wait for others (`needs`). |
| Job | A named group of steps that run one after another. |
| Run | One execution of a flow, with its log and result. |
| Trigger | Why a run started: `manual`, `schedule`, `catch-up`, `file`, `run`, `local`. |
| Daemon | The background service that starts flows and keeps history. |

"Pipeline" is the older name; it survives only where it is a released contract (daemon paths and
JSON fields such as `/pipelines`, the `truss pipelines` command, `TRUSS_PIPELINE`). Do not use it in new text.

## Contracts the extension may rely on

1. **Flow files** (YAML, `version: "1"`): validated by `truss validate`; reference in `docs/pipeline-reference.md`.
2. **Command line**: `truss run <flow>`, `truss validate`, `truss flows ...`, `truss runs ...`, `truss daemon ...`, `truss init`. Scripts should prefer the `--json` option of commands. Exit codes are documented (`truss help exit-codes`).
3. **Daemon HTTP API**: base path `/api/v1`, JSON bodies, `snake_case` fields, RFC 3339 times, `Authorization: Bearer <token>` on every call (the extension does not call it directly, ADR 0003), errors as `{"error": "..."}`. Endpoints include `/status`, `/metrics`, `/pipelines`, `/runs`, `/runs/{id}/log?offset=`, run cancel. A foreign `Host` is refused (403).

Not contracts: Go packages, files in the TRUSS home directory, log file layout beyond what the docs promise.

## What TRUSS is not

Not a CI service: no team server, no containers. The extension must not promise what TRUSS does not do.

## Facts to verify before use

Whether a daemon is running (the CLI works without it) and the exact `--json` shapes: read them from the TRUSS docs and record the TRUSS version a fixture came from.
