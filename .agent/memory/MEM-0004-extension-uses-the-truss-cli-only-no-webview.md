---
id: MEM-0004
type: semantic
title: Extension uses the truss CLI only; no webview
summary: Maintainer decided: native sidebar and tree views, no webview; the extension talks to TRUSS through the CLI with --json and never reads the daemon token.
topics: [architecture, security, truss-contracts]
created: 2026-12-09T13:41:28Z
updated: 2026-12-09T13:41:28Z
author: afri-bit
source: ADR-0003,ADR-0005
status: active
confidence: high
related: [ADR-0003, ADR-0005]
---

## What
Decided 2026-12-09: native UI only (sidebar, tree views), no webview. TRUSS is reached through the CLI with --json (status, runs --active, schedules, pipelines show); the extension never reads or holds the daemon token.

## Why it matters
The token is the daemon's only defense against web pages calling the loopback API. The CLI JSON carries the daemon's own objects, so nothing the sidebar needs is lost. Gaps: no push events, no metrics, no log offsets.

## How to apply
Do not add a webview, an HTTP daemon client or token handling without a new ADR. If the CLI is not enough, ask TRUSS for a scoped, TRUSS-issued token first.
