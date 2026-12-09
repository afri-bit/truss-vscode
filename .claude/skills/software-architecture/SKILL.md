---
name: software-architecture
description: Architecture practice for the extension - layered dependency rules, ports and adapters, quality-attribute scenarios, C4 and Mermaid diagrams, writing ADRs, fitness functions. Use when designing features that cross layers or when writing and reviewing ADRs and architecture docs.
---

# Software architecture

- **Rules:** `.claude/rules/layering.md`; mechanical check `.claude/hooks/check-layering.sh`. Dependencies point inward.
- **Ports and adapters:** the application layer defines what it needs (`TrussRunner`, `DaemonClient`, ...) as interfaces in its own terms; infrastructure adapts the CLI and HTTP to them; tests use in-memory fakes.
- **Quality attributes** for this product, in priority order: *correctness and honesty* (never show a wrong status; unknown is shown as unknown), *safety of actions* (runs start only on explicit user action), *responsiveness* (nothing blocks the extension host), *portability* (Linux, macOS, Windows, remote), *low footprint*.
- **Scenarios** make a quality attribute testable: "When the daemon is unreachable, the flow list shows 'daemon not running' within 3 s and offers Start." Put them in specs.
- **Diagrams:** Mermaid in `docs/ARCHITECTURE.md`; verify names against the code.
- **ADRs:** durable, hard-to-reverse choices (`/adr`). Options, decision, consequences, revisit trigger. The maintainer accepts them.
- **Fitness functions:** executable checks of the architecture: layering script, manifest test, bundle-size note in releases.
- **Evolution:** start in-process; move heavy work to a worker or separate process only when measurements show a need, and record it.
