#!/usr/bin/env bash
# Usage: scripts/verify.sh [--only name,name,...]
#
# The local quality gate, the same checks CI runs (CI adds the VS Code host tests). Prints one
# line per check and exits 1 if any check fails or its tool is missing, 0 otherwise. A missing
# tool is reported as "missing" and never counts as a pass. Exit 2 is a usage error.
#
# Checks: format (prettier), lint (eslint), layering (import rules for src/), spec (OpenSpec
# strict validation), compile (webpack bundle), unit (tsc + mocha), tooling (memory validation,
# Python and shell tests of the guards). --only runs a subset, for example --only lint,unit.
#
# The last lines name the commit the result belongs to; paste the output into the pull request
# as verification evidence. Must stay compatible with bash 3.2 (macOS).
set -u

checks="format lint layering spec compile unit tooling"
usage="usage: verify.sh [--only name,...]   names: ${checks// /, }"

root="$(cd "$(dirname "$0")/.." && pwd)"
cd "$root" || exit 2

only=""
while [ $# -gt 0 ]; do
	case "$1" in
	--only)
		[ $# -ge 2 ] && [ -n "$2" ] || { echo "$usage" >&2; exit 2; }
		set -f # no glob expansion of the names
		[ -n "$(printf '%s' "$2" | tr -d ', ')" ] || { echo "$usage" >&2; exit 2; }
		for name in $(printf '%s' "$2" | tr ',' ' '); do
			case " $checks " in *" $name "*) ;; *) echo "verify.sh: unknown check '$name'; $usage" >&2; exit 2 ;; esac
		done
		set +f
		only=",$2,"; shift ;;
	-h | --help) sed -n '2,/^set -u/p' "$0" | sed '$d'; exit 0 ;;
	*) echo "$usage" >&2; exit 2 ;;
	esac
	shift
done

logs="$(mktemp -d)" || exit 2
[ -n "$logs" ] && [ -d "$logs" ] || exit 2
trap 'rm -rf "$logs"' EXIT
failed=0
summary=""

wanted() { [ -z "$only" ] || case "$only" in *",$1,"*) return 0 ;; *) return 1 ;; esac; }

# record NAME RESULT [DETAIL]
record() {
	summary="$summary$(printf '%-9s %s' "$1" "$2")${3:+  ($3)}
"
	case "$2" in pass) ;; *) failed=1 ;; esac
}

# check NAME COMMAND...: runs the command, keeps its output for the report.
check() {
	local name="$1"
	shift
	if "$@" >"$logs/$name.log" 2>&1; then
		record "$name" pass
	else
		record "$name" fail
		echo "--- $name: first lines of output" >&2
		head -n 20 "$logs/$name.log" >&2
	fi
}

tooling() {
	python3 scripts/memory.py validate &&
		python3 -m unittest discover -s scripts/tests &&
		bash .claude/hooks/guard-git_test.sh &&
		bash .claude/hooks/check-layering_test.sh &&
		bash .github/scripts/branch-name-check_test.sh &&
		bash .github/scripts/commit-identity-check_test.sh &&
		bash .github/scripts/release-check_test.sh &&
		bash scripts/verify_test.sh
}

if ! command -v npm >/dev/null 2>&1 || [ ! -d node_modules ]; then
	for c in format lint spec compile unit; do
		wanted "$c" && record "$c" missing "needs node, npm and 'npm ci' (node_modules not found)"
	done
else
	wanted format && check format npm run --silent format:check
	wanted lint && check lint npm run --silent lint
	wanted spec && check spec npm run --silent spec:validate
	wanted compile && check compile npm run --silent compile
	wanted unit && check unit npm run --silent test:unit
fi

if wanted layering; then
	if command -v jq >/dev/null 2>&1; then
		check layering bash .claude/hooks/check-layering.sh --all
	else
		record layering missing "needs jq"
	fi
fi

if wanted tooling; then
	if command -v python3 >/dev/null 2>&1 && command -v jq >/dev/null 2>&1; then
		check tooling tooling
	else
		record tooling missing "needs python3 and jq"
	fi
fi

printf '%s' "$summary"
dirty=""
[ -n "$(git status --porcelain 2>/dev/null)" ] && dirty=" + uncommitted changes"
echo "commit    $(git rev-parse --short HEAD 2>/dev/null || echo none)$dirty"
if [ "$failed" -ne 0 ] || [ -z "$summary" ]; then
	echo "result    FAIL"
	exit 1
fi
echo "result    PASS"
