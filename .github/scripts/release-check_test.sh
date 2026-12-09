#!/usr/bin/env bash
# Tests for release-check.sh. Run: bash .github/scripts/release-check_test.sh
set -u

script="$(cd "$(dirname "$0")" && pwd)/release-check.sh"
failures=0
work="$(mktemp -d)" || exit 1
trap 'rm -rf "$work"' EXIT

# fixture VERSION DATE [EXTRA_HEADING]: a repository root with matching files
fixture() {
	rm -rf "$work/r" && mkdir -p "$work/r"
	printf '{\n  "name": "x",\n  "version": "%s"\n}\n' "$1" >"$work/r/package.json"
	cat >"$work/r/CHANGELOG.md" <<EOF2
# Changelog

## [Unreleased]

## [$1] - $2

${3:-### Added}

- First entry.

## [0.0.1] - 2026-01-01

### Added

- Old entry.
EOF2
}

# check NAME WANT_EXIT TAG DATE
check() {
	local out code
	out="$(cd "$work/r" && bash "$script" "$3" "$4" "$work/notes.md" 2>&1)"
	code=$?
	if [ "$code" -ne "$2" ]; then
		echo "FAIL $1: exit = $code, want $2"
		echo "$out"
		failures=$((failures + 1))
	else
		echo "ok   $1"
	fi
}

fixture 0.2.0 2026-12-10
check "consistent release passes" 0 v0.2.0 2026-12-10
grep -q 'First entry' "$work/notes.md" && echo "ok   notes file holds the section" || { echo "FAIL notes file"; failures=$((failures + 1)); }
check "pre-release tag with matching files fails on version" 1 v0.2.0-rc.1 2026-12-10
check "tag without v fails" 1 0.2.0 2026-12-10
check "package.json mismatch fails" 1 v0.3.0 2026-12-10
check "date mismatch fails" 1 v0.2.0 2026-12-11
fixture 0.2.0 2026-12-10 "### Misc"
check "unknown changelog heading fails" 1 v0.2.0 2026-12-10
fixture 0.2.0 tbd
check "undated section fails" 1 v0.2.0 2026-12-10
fixture 0.2.0 2026-12-10
sed 's/^- First entry\.$//' "$work/r/CHANGELOG.md" >"$work/r/CHANGELOG.new" && mv "$work/r/CHANGELOG.new" "$work/r/CHANGELOG.md"
check "section without entries fails" 1 v0.2.0 2026-12-10
fixture 0.2.0 2026-12-10
sed 's/"version": "0.2.0"/"version": "0.0.1"/' "$work/r/package.json" >"$work/r/package.new" && mv "$work/r/package.new" "$work/r/package.json"
check "an older section than the latest fails" 1 v0.0.1 2026-01-01
rm "$work/r/package.json"
check "missing package.json fails" 1 v0.0.1 2026-01-01
bash "$script" >/dev/null 2>&1; [ $? -eq 2 ] && echo "ok   no arguments -> 2" || { echo "FAIL usage"; failures=$((failures + 1)); }

[ "$failures" -gt 0 ] && { echo "$failures failure(s)"; exit 1; }
echo "all passed"
