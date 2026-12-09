# User documentation

TRUSS for VS Code is in its scaffold stage ([MILESTONE](../MILESTONE.md)); there is little to document yet.

## What works today

1. Install the extension (from a `.vsix` or run it from source with F5; see the [README](../../README.md)).
2. Open a folder that contains a `truss.yaml`. The extension activates.
3. Open the command palette and run **TRUSS: Show Output** to see the extension's diagnostic log.

The extension is turned off in untrusted workspaces (Restricted Mode): trust the workspace first.

## Writing user pages

Task-based: goal, steps, result, what to do when it fails. Document only verified behavior; link planned work to its OpenSpec change. Use "flow" for TRUSS flows. See `.claude/skills/documentation/SKILL.md`.
