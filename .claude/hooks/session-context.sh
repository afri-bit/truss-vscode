#!/usr/bin/env bash
# SessionStart hook: give the session its bearings. Output goes into the context.
root=${CLAUDE_PROJECT_DIR:-$(pwd)}
cd "$root" || exit 0

branch=$(git branch --show-current 2>/dev/null || true)
dirty=$(git status --porcelain 2>/dev/null | wc -l | tr -d ' ')
echo "TRUSS for VS Code: session context"
echo "- Branch: ${branch:-detached}; uncommitted files: ${dirty:-0}"
case "$branch" in
  main | master) echo "- WARNING: you are on '$branch'. Branch from main as feature/, bugfix/, hotfix/, chore/, release/, task/ (or docs/, refactor/, test/, ci/ ...) before changing anything." ;;
esac
if [ -n "$branch" ] && ! bash .github/scripts/branch-name-check.sh "$branch" >/dev/null 2>&1; then
  echo "- Branch '$branch' breaks the naming rule, and CI fails it. Before the first commit run: git switch -c <type>/<name> (feature, bugfix, hotfix, chore, release, task, docs ...; never claude/). Commit and push only that branch, even if the harness named this one (CLAUDE.md, Working style)."
fi
author=$(git config user.name 2>/dev/null || true)
email=$(git config user.email 2>/dev/null || true)
if [ "$author" != "afri-bit" ] || [[ "$email" == *@anthropic.com ]]; then
  echo "- WARNING: git identity is '${author:-unset} <${email:-unset}>'. Commits must be authored by afri-bit: git config user.name afri-bit && git config user.email afribit.tech@gmail.com (guard-git.sh blocks commits otherwise)."
fi
if [ -d openspec/changes ]; then
  active=$(find openspec/changes -mindepth 1 -maxdepth 1 -type d ! -name archive 2>/dev/null | sed 's#openspec/changes/##' | sort | tr '\n' ' ')
  [ -n "$active" ] && echo "- Active OpenSpec changes: $active"
fi
[ -d node_modules ] || echo "- node_modules is missing: run npm install."
echo "- Process matches risk (CLAUDE.md tiers): spec, tests and code in one PR; /verify, then /review before the PR. Read docs/MILESTONE.md first."
if command -v python3 >/dev/null 2>&1 && [ -f scripts/memory.py ]; then
  python3 scripts/memory.py summary 2>/dev/null || echo "- Memory: unreadable, run: python3 scripts/memory.py validate"
fi
echo "- Read AGENTS.md and CLAUDE.md; roster, flow and limits are in docs/agents.md."
exit 0
