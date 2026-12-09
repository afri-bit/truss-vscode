#!/usr/bin/env bash
# Tests for branch-name-check.sh. Run: bash .github/scripts/branch-name-check_test.sh
set -u

script="$(cd "$(dirname "$0")" && pwd)/branch-name-check.sh"
failures=0

# check WANT_EXIT BRANCH
check() {
	local want="$1" branch="$2" code
	bash "$script" "$branch" >/dev/null 2>&1
	code=$?
	if [ "$code" -ne "$want" ]; then
		echo "FAIL '$branch': exit = $code, want $want"
		failures=$((failures + 1))
	else
		echo "ok   '$branch' -> $code"
	fi
}

for ok in main feature/flow-explorer bugfix/fix-output-channel hotfix/activation-crash \
	release/0.1.0 task/update-docs chore/bump-deps feature/a feat/x fix/x docs/readme refactor/logger \
	test/manifest ci/node-24 build/webpack perf/startup spec/run-history deps/eslint revert/x style/x; do
	check 0 "$ok"
done

for bad in claude/scaffold-0tceic claude/x claude/pensive-shannon-uk5dds copilot/x codex/x develop \
	feature feature/ feature/Upper feature/-x feature//x feature/a/b Feature/x release task chores/x \
	"feature/with space" origin/feature/x refs/heads/feature/x main/x my-branch wip/x; do
	check 1 "$bad"
done

check 2 ""
bash "$script" >/dev/null 2>&1
[ $? -eq 2 ] && echo "ok   no argument -> 2" || { echo "FAIL no argument"; failures=$((failures + 1)); }

if [ "$failures" -gt 0 ]; then
	echo "$failures failure(s)"
	exit 1
fi
echo "all passed"
