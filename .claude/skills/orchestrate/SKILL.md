---
name: orchestrate
description: Run the multi-agent loop (plan, delegate by model tier, verify, review, loop) for an issue, an OpenSpec change or a free-form task. The main session is the orchestrator.
argument-hint: "<issue number | change name | task description>"
user-invocable: true
---

## User Input

```text
$ARGUMENTS
```

Act as the orchestrator and follow `.claude/skills/orchestration-playbook/SKILL.md` and `.claude/agents/orchestrator.md`.
You are the main session, so you may start workers; workers may not start workers.

1. Intake and classify (issue -> `/from-issue`; change name -> read `openspec/changes/<name>/`).
2. Present a short plan: task groups, owner agent, model tier, order, parallelism, gates. For tier 2 or more than about 3 files, wait for the maintainer's go-ahead before delegating writes.
3. Delegate with a brief; independent groups in parallel.
4. After each round `/verify`, then review (`code-reviewer`, plus others by routing). Max 3 loops per group, then escalate.
5. Finish with what changed, evidence, residual risks, follow-ups. No PR, tag, publish or archive unless asked.
