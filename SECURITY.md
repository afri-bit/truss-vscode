# Security policy

## Supported versions

Only the latest released version of the extension receives security fixes.

## Reporting a vulnerability

Please do **not** open a public issue for a vulnerability. Use GitHub's private reporting:
**Security > Report a vulnerability** on <https://github.com/afri-bit/truss-vscode/security>.

Include the extension and VS Code versions, your OS, what you did, and what you expected. We aim to
acknowledge a report within a week.

## Scope

This extension spawns the `truss` command line and may talk to the TRUSS daemon on the local
machine. In scope: command or argument injection, leaking the daemon token or TRUSS secret values,
unsafe rendering of flow files or step output, running code from an untrusted workspace, and
supply-chain problems in this repository. Problems in TRUSS itself belong in
<https://github.com/afri-bit/truss>.
