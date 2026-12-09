# Glossary

Terms used in specs, docs and code. TRUSS's own glossary (`afri-bit/truss`, `docs/GLOSSARY.md`) is the source for TRUSS concepts.

| Term | Meaning |
|---|---|
| **TRUSS** | The portable pipeline execution platform: CLI, local daemon with scheduling, desktop app. |
| **Flow** | One YAML file of steps describing work TRUSS runs; normally in `.truss/flows/`. The word for new text. |
| **Pipeline** | The older name of a flow. Appears only where TRUSS keeps it as a released contract (daemon API paths and fields, `truss pipelines`). |
| **Project** | A folder with a `truss.yaml`. |
| **Step**, **Job** | A command of a flow; a named group of steps run in order. |
| **Run** | One execution of a flow, with its log and result. |
| **Trigger** | Why a run started: `manual`, `schedule`, `catch-up`, `file`, `run`, `local`. |
| **Daemon** | TRUSS's background service that starts flows and keeps run history; reachable over a local HTTP API with a bearer token that the extension does not use. |
| **Contract** | A public, documented interface of TRUSS the extension may depend on: flow-file schema, CLI with `--json` (which also reports what the daemon knows). |
| **Port / adapter** | An interface the application layer needs / its implementation in infrastructure. |
| **Host** | The VS Code extension host process the extension runs in (possibly remote). |
| **Change** | An OpenSpec folder under `openspec/changes/` describing planned work. |
| **Capability** | An OpenSpec spec under `openspec/specs/` describing implemented behavior. |
| **Tier** | Risk class of a piece of work (0 chore, 1 feature, 2 contract or safety), see `CLAUDE.md`. |
| **Handoff report** | The closing report of a delegated task: Done, Checks, Decisions, Needs human, Follow-ups. |
