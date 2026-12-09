---
name: triage
description: Triage one or more GitHub issues of afri-bit/truss-vscode (kind, completeness, labels, path, owner agents). Use at intake or when asked what to work on.
argument-hint: "<issue numbers or 'open'>"
user-invocable: true
---

## User Input

```text
$ARGUMENTS
```

Use the `issue-triager` agent. For "open": `gh issue list --repo afri-bit/truss-vscode --state open --json number,title,labels,url --limit 50`, then triage each.
Output a table: issue | kind | complete? | labels to add | path | owner agents. Do not edit or comment on issues unless asked.
