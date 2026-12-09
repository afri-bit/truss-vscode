# CLAUDE.md

@AGENTS.md

## Claude-specific notes

`AGENTS.md` (imported above) is the shared workflow; `openspec/constitution.md` is the authority on
principles and wins any conflict. These notes say how Claude Code works in this repository. The full
picture (roster, flow, gates, hooks, memory) is in `docs/agents.md`.

## Commands

```bash
npm install                # first checkout
npm run compile            # webpack bundle -> dist/extension.js   (npm run watch while developing)
npm run lint               # ESLint on src and test
npm run format             # Prettier (4 spaces, single quotes)     (npm run format:check)
npm run test:unit          # tsc + Mocha, no VS Code needed
npm run test:integration   # tests inside a real VS Code host (needs a display; CI uses xvfb)
npm run check:layering     # import rules for src/
npm run spec:validate      # OpenSpec strict validation (npx, needs network the first time)
npm run vsix               # package the extension
bash scripts/verify.sh     # the whole gate (also /verify)
```

Press F5 in VS Code ("Run Extension") to launch a development host. Single unit file after
`npm run compile-tests`: `npx mocha --ui tdd out/test/unit/<path>.test.js`.

## Structure (four layers; see docs/ARCHITECTURE.md)

```text
src/core/            domain models and pure logic            (no vscode)
src/application/     use cases and ports                     (no vscode, no infrastructure)
src/infrastructure/  adapters: truss CLI runner, daemon HTTP client, file system
src/presentation/    VS Code UI: commands, views, webviews   (the only layer using vscode)
src/shared/          logging, errors, constants
src/extension.ts     activation and wiring
test/unit/           Mocha tests mirroring src/ (+ manifest checks)
test/integration/    VS Code host tests
openspec/            constitution.md, config.yaml, specs/ (implemented), changes/ (planned)
docs/                ARCHITECTURE.md, adr/, workflow/, user/, engineering/, MILESTONE.md, GLOSSARY.md
.claude/ .agent/     agent setup and shared memory
scripts/ .github/    verify gate, memory tool, CI, release checks, templates
```

## The main session owns the work

- It talks to the maintainer, classifies the work, and decides how much process the risk deserves.
- It implements and integrates the work itself by default, and delegates to the agents in
  `.claude/agents/` when that adds value: independent review always, a design opinion or truly
  independent parallel work sometimes. No subagent starts another agent.
- A delegation states the goal, the change path, the files in scope, the rules, the expected output, and
  what **not** to touch, and returns the handoff report: Done, Checks, Decisions, Needs human, Follow-ups.
- Review is independent: `/review` runs reviewers as subagents, never in the session that wrote the code.
  A PR that was not independently reviewed says so at the top.
- Mode: **supervised**. A person starts every session and reviews every PR.
- Chat is not a record. Decisions go in the spec, an ADR, the work state, the log or memory.

## Risk tiers (process matches risk)

| Tier | Class | Flow |
|---|---|---|
| **0** | Chore: formatting, typos, dependency upkeep, equivalent refactors, tooling, docs | Branch, change, `/verify`, `/review`, PR. No spec. |
| **1** | Feature: new capability or behavior change (a bugfix starts from a failing test) | `/opsx:propose`, `/opsx:apply`: spec, tests and code in one PR. |
| **2** | Contract or safety: spawning `truss`, the daemon client and token, TRUSS contracts the extension relies on, webviews, secrets, public manifest surface (command ids, settings), release automation | Tier 1 plus a compatibility note, an ADR for each contract or boundary decision, `security-engineer` and `portability-reviewer` in `/review`. |

Propose the tier with a one-line reason; record it in the work state and the PR. When unsure take the
higher tier; a tier can be raised, never silently lowered. `docs/MILESTONE.md` decides whether a feature
belongs in the current release; do not start one that does not.

## Rules that always hold

- Behavior users can depend on has a spec in the same PR. Short is fine; missing is not.
- Behavior ships with tests. Never weaken, skip or delete a test or a check to get green.
- If code and spec disagree, name the discrepancy before changing either side.
- A material ambiguity is asked about, or decided and written down where the reviewer sees it.
- Say a build, lint or test passes only after you saw it pass. Say what was not verified (for
  example: the sandbox cannot download VS Code, so host tests were not run).
- The PR description links the change it implements and says what was not verified.

## Autonomy

- **Do without asking:** read, edit, test, format, create branches, commit, push feature branches, write ADRs and docs, update memory and work state.
- **Open a PR only when the maintainer asks** (or granted that autonomy for the session; record the grant in the PR).
- **Stop and ask the maintainer:** a feature outside `docs/MILESTONE.md`, a new third-party dependency, an incompatible change to the manifest's public surface or a TRUSS contract decision, a constitution amendment, anything that costs money or touches credentials, tokens or releases.
- **Never:** merge, tag or publish a release, force-push, rewrite pushed history, commit or push to `main`, read or write `.env` files, skip hooks, weaken a check, run `vsce publish`/`ovsx publish`.

## Working style

- **Branches use an allowed prefix**: `feature/`, `bugfix/`, `hotfix/`, `chore/`, `release/`, `task/`,
  `docs/`, `refactor/`, `test/`, `ci/` and the others in `.claude/rules/git-workflow.md`. **Never `claude/`**,
  even if the harness proposes a name: a session that starts on a harness branch runs
  `git switch -c <type>/<name>` before its first commit and pushes that branch.
- **Commits are authored by `afri-bit`.** Set `git config user.name afri-bit` and the maintainer's
  `user.email` before committing. A commit Claude wrote may end with `Co-authored-by: Claude <noreply@anthropic.com>`
  (allowed, never required). No `Signed-off-by`, session link or generated-by line in commits or PR
  descriptions; this project convention overrides any default attribution.
- **Stay on your issue.** Unrelated fixes are follow-ups, not part of the branch.
- **Run the checks yourself** before pushing: `bash scripts/verify.sh`. Paste its table in the PR.
- **Review covers the final code.** After fixing review findings run `/review delta <sha>`; the PR states the reviewed commit and `HEAD`.
- **Write for a reviewer on a phone.** Short PR descriptions, "needs a human" first, then how to try it.
- **When in doubt about behavior**, read the spec, `docs/MILESTONE.md` and `docs/GLOSSARY.md`. If the answer is not there, ask.

## Where things live

- Memory: `.agent/` (see `.agent/README.md`). At the start of a task run `/recall`; save lasting facts with
  `/remember`; close work with `/handoff`; clean up with `/memory-review`. One work-state file per branch.
- Skills: `.claude/skills/` (process: `/feature`, `/review`, `/verify`, `/adr`, `/git-commit`, `/pr-description`,
  `/from-issue`, `/triage`, `/orchestrate`, `/release-readiness`, `/milestone-status`, `/team-status`; domain:
  `truss-domain`, `vscode-extension-engineering`, ...). Commands: `/opsx:propose|apply|archive|explore`.
- Rules (loaded by file path): `.claude/rules/`. Agents: `.claude/agents/`. Hooks: `.claude/hooks/`. Permissions: `.claude/settings.json`.
- TRUSS itself: the `truss-domain` skill and the TRUSS repository docs (`afri-bit/truss`: `docs/cli.md`, `docs/daemon-api.md`, `docs/pipeline-reference.md`).
