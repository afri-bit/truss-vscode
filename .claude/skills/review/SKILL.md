---
name: review
description: Run an independent multi-agent review of the current branch: code-reviewer and spec-reviewer, plus security-engineer and portability-reviewer when relevant. Records the commit reviewed; 'delta' reviews only the changes since the last review. Use before opening or updating a PR.
argument-hint: "Optional focus, or 'delta <sha>' to review only changes since <sha>"
user-invocable: true
---

## User Input

```text
$ARGUMENTS
```

# Review

The code under review must not be reviewed by the session that wrote it, so always delegate to
subagents. Do not review the diff yourself. Tell each subagent not to start other agents.

## Full review (default)

1. Scope: `git diff main...HEAD --name-only` and `git log main..HEAD --oneline`. No diff: say so and stop.
   Commit or stash first so the commit is what the reviewers read; note `git rev-parse --short HEAD`.
2. Always spawn `code-reviewer` (diff, change path if any, focus, the commit).
3. In parallel spawn:
   - `spec-reviewer` if the branch has an `openspec/changes/<name>/` folder, edits `openspec/specs/`, or changes behavior.
   - `security-engineer` if the diff touches `src/infrastructure/`, process spawning, HTTP, webviews, `package.json` dependencies, `.github/`, `.claude/`, `scripts/` or secrets and environment handling.
   - `portability-reviewer` if the diff touches process execution, paths, shells, the CLI runner, scripts or CI workflows.
4. Merge the reports into one list ordered by severity (blockers, should fix, nits); remove duplicates,
   keep `file:line`, state each reviewer's verdict **verbatim**. Start with `Reviewed: <commit>` and the reviewers that ran.
5. Do not apply fixes unless asked. Offer: fix, then `/review delta <commit>`.

## Delta review (`delta <sha>`)

1. Changes: `git log --no-merges --oneline <sha>..HEAD` and `git diff <sha> HEAD`; leave out what a merge of `main` brought in.
2. Only docs or `.agent/` changed: say no re-review is needed. Otherwise spawn the reviewers whose findings were fixed plus any the changed paths now trigger; give each the earlier findings.
3. Report as above, starting with `Reviewed: <sha>..<HEAD>`.

## In the pull request

Under "Checks" state `Reviewed: <commit>` and `HEAD: <commit>`. If they differ, a delta review covers the
difference, or list under "Needs a human" what was not reviewed. A PR that was not independently reviewed says so at the top.
