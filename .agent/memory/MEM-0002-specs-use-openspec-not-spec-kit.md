---
id: MEM-0002
type: semantic
title: Specs use OpenSpec, not Spec Kit
summary: Spec-driven development here is OpenSpec (openspec/), with a changelog and the Apache-2.0 license; Spec Kit is not used.
topics: [openspec, workflow, owner-preferences]
created: 2026-12-09T09:37:50Z
updated: 2026-12-09T09:37:50Z
author: orchestrator
source: maintainer request, repository scaffolding session 2026-12-09
status: active
confidence: high
---

## What
Behavior is specified with OpenSpec: planned work in `openspec/changes/<name>/`, implemented behavior in `openspec/specs/<capability>/spec.md`. A changelog (`CHANGELOG.md`, Keep a Changelog) is mandatory. The license is Apache-2.0.

## Why it matters
The sibling `truss` repository uses Spec Kit (`specs/NNN-name`); this one deliberately does not.

## How to apply
Use `/opsx:propose`, `/opsx:apply`, `/opsx:archive`. Do not create `specs/` or `.specify/`.
