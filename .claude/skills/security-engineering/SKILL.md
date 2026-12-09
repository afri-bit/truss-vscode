---
name: security-engineering
description: Security practice for a VS Code extension that spawns the truss CLI, talks to a local daemon with a bearer token and renders untrusted flow files and step output - trust boundaries, STRIDE prompts, supply chain, secure release. Use for security reviews and threat models.
---

# Security engineering

## Trust boundaries

| Boundary | Untrusted side | Controls |
|---|---|---|
| Workspace -> extension | Flow files, `truss.yaml`, workspace settings, executable path in workspace settings | Validate, bound sizes, honor Workspace Trust |
| Extension -> `truss` process | Arguments built from user or file data | Argument array, `shell: false`, allowlisted subcommands, timeout, output cap |
| Extension -> daemon | Responses | Loopback only, bearer token, validate shape and size, timeouts |
| Host -> webview | Messages, rendered text | CSP with nonce, typed validated protocol, render as text |
| Dependencies and CI | npm packages, actions, tokens | Review, pin, `npm audit`, least-privilege workflow permissions |

## STRIDE prompts for a change

Spoofing (a different daemon on the port?), Tampering (a flow file that changes the command?),
Repudiation (can the user see what ran?), Information disclosure (token, secrets, paths in logs?),
Denial of service (unbounded output, runaway polling?), Elevation (workspace setting that runs code?).

## Secrets

The daemon token and TRUSS secret values never appear in logs, settings, webviews, telemetry or error text. Redact before logging. Tests use fake tokens that cannot be mistaken for real ones.

## Release

Marketplace tokens live only in repository secrets used by the release workflow; no agent handles them. Inspect the `.vsix` contents before publishing. Report vulnerabilities per `SECURITY.md`.
