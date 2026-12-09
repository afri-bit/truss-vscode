---
name: security-engineering
description: Security practice for a VS Code extension that spawns the truss CLI, reads untrusted flow files and step output - trust boundaries, STRIDE prompts, supply chain, secure release. Use for security reviews and threat models.
---

# Security engineering

## Trust boundaries

| Boundary | Untrusted side | Controls |
|---|---|---|
| Workspace -> extension | Flow files, `truss.yaml`, workspace settings, executable path in workspace settings | Validate, bound sizes, honor Workspace Trust |
| Extension -> `truss` process | Arguments built from user or file data | Argument array, `shell: false`, allowlisted subcommands, timeout, output cap |
| Extension -> `truss` output | JSON and text from the CLI | Validate shape and size, render as plain text, report what cannot be read |
| Extension -> daemon | (none for now; the token is never held by the extension) | ADR 0003 |
| Dependencies and CI | npm packages, actions, tokens | Review, pin, `npm audit`, least-privilege workflow permissions |

## STRIDE prompts for a change

Spoofing (a different daemon on the port?), Tampering (a flow file that changes the command?),
Repudiation (can the user see what ran?), Information disclosure (token, secrets, paths in logs?),
Denial of service (unbounded output, runaway polling?), Elevation (workspace setting that runs code?).

## Secrets

TRUSS secret values never appear in logs, settings, telemetry or error text, and the extension never reads the daemon token. Redact before logging. Tests use fake tokens that cannot be mistaken for real ones.

## Release

Marketplace tokens live only in repository secrets used by the release workflow; no agent handles them. Inspect the `.vsix` contents before publishing. Report vulnerabilities per `SECURITY.md`.
