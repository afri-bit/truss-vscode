#!/usr/bin/env bash
# Usage: branch-name-check.sh <branch>
#
# Exits 0 when <branch> follows the repository's branch naming rule
# (constitution, Branching), 1 when it does not, 2 on a usage error.
# main is the only long-lived branch and is always accepted.
#
# The rule is an allowlist: <type>/<name> where <type> is one of the prefixes below and <name> is
# lowercase and hyphenated. Anything else is rejected, including harness-generated names such as
# claude/..., copilot/... or codex/... (there is no exemption).
# Must stay compatible with bash 3.2 (macOS).
set -u

types='feature|feat|bugfix|fix|hotfix|release|chore|task|docs|refactor|test|ci|build|perf|spec|deps|style|revert'

if [ $# -ne 1 ] || [ -z "$1" ]; then
	echo "usage: branch-name-check.sh <branch>" >&2
	exit 2
fi

branch="$1"
case "$branch" in
main) exit 0 ;;
esac

re="^(${types})/[a-z0-9][a-z0-9._-]*\$"
if [[ "$branch" =~ $re ]]; then
	exit 0
fi

echo "error: branch '$branch' is not allowed. Use <type>/<name> with <type> one of ${types//|/, }, and <name> lowercase, hyphenated (letters, digits, '.', '_', '-'). Prefixes such as claude/ are never allowed." >&2
exit 1
