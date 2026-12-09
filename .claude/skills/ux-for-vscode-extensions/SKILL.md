---
name: ux-for-vscode-extensions
description: UX principles for a VS Code extension that shows automation runs - native surfaces first, states, keyboard use, accessibility, terminology, safe actions, copy. Use when designing or reviewing commands, views, status bar items and webviews.
---

# UX for VS Code extensions

- **Native first:** command palette, tree view, status bar, quick pick, output channel, notifications, then a webview if the content needs it (graphs, rich logs).
- **States are a feature:** no TRUSS project, `truss` not found, daemon not running, loading, empty, running, succeeded, failed, cancelled, stale. Each has its own words and icon; "empty" is never confused with "error".
- **Honest status:** show what is known and when it was read; never a green check for an unknown result.
- **Actions that change things** (run, cancel, pause, register) are explicit, labeled with the verb and the object, and never fire from passive events. Destructive or long ones confirm or show progress with Cancel.
- **Keyboard:** every action reachable from the command palette; sensible `when` clauses; no mouse-only paths.
- **Accessibility:** WCAG 2.2 AA; theme colors and codicons only; color is never the only signal; labels for screen readers.
- **Words:** `TRUSS: Verb noun` command titles; "flow", "run", "step"; errors say what happened and what to do next; no jargon from the implementation.
- **Notifications are expensive:** use them for outcomes the user asked for or must act on, not for progress chatter.
