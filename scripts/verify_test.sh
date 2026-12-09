#!/usr/bin/env bash
# Tests for verify.sh: it passes clean code, fails a broken check, never reports a missing tool
# as a pass, and rejects check names it does not know. Uses a throwaway repository with fake
# npm scripts, so it is fast and needs no network.
# Run: bash scripts/verify_test.sh
set -u

root="$(cd "$(dirname "$0")/.." && pwd)"
for t in git bash jq; do
	command -v "$t" >/dev/null 2>&1 || { echo "verify_test: $t not found on PATH; cannot run" >&2; exit 1; }
done
failures=0
work="$(mktemp -d)" || exit 1
[ -n "$work" ] && [ -d "$work" ] || exit 1
trap 'rm -rf "$work"' EXIT

mkdir -p "$work/repo/scripts" "$work/repo/node_modules" "$work/bin" "$work/withnpm"
cp "$root/scripts/verify.sh" "$work/repo/scripts/verify.sh"
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_SYSTEM=/dev/null
git -C "$work/repo" init -q
printf 'x\n' >"$work/repo/file.txt"
git -C "$work/repo" add -A
git -C "$work/repo" -c user.name=t -c user.email=t@example.com commit -q -m fixture

# A PATH with the basic tools and no npm.
for t in bash dirname mktemp rm head sed grep cat git tr jq; do
	ln -s "$(command -v "$t")" "$work/bin/$t"
done
# A fake npm whose "format:check" fails when FAKE_NPM_FAIL names it; everything else passes.
cp -R "$work/bin/." "$work/withnpm/"
cat >"$work/withnpm/npm" <<'FAKE'
#!/bin/sh
# usage: npm run --silent <script>
script="$3"
[ "$script" = "${FAKE_NPM_FAIL:-}" ] && { echo "fake failure in $script"; exit 1; }
exit 0
FAKE
chmod +x "$work/withnpm/npm"

# expect NAME WANT_EXIT WANT_LINE PATH ARGS...
expect() {
	local name="$1" want="$2" line="$3" path="$4"
	shift 4
	out="$(cd "$work/repo" && PATH="$path" bash scripts/verify.sh "$@" 2>&1)"
	code=$?
	if [ "$code" -ne "$want" ]; then
		echo "FAIL $name: exit = $code, want $want"
		echo "$out"
		failures=$((failures + 1))
	elif ! printf '%s\n' "$out" | grep -qE "$line"; then
		echo "FAIL $name: output lacks /$line/"
		echo "$out"
		failures=$((failures + 1))
	fi
}

expect "passing checks pass" 0 '^format +pass' "$work/withnpm" --only format,lint
expect "the result names the commit" 0 '^commit +[0-9a-f]{7}' "$work/withnpm" --only lint
expect "a pass says PASS" 0 '^result +PASS' "$work/withnpm" --only lint
FAKE_NPM_FAIL=lint expect "a failing check fails the run" 1 '^lint +fail' "$work/withnpm" --only lint
FAKE_NPM_FAIL=lint expect "a failure says FAIL" 1 '^result +FAIL' "$work/withnpm" --only lint
expect "missing npm is not a pass" 1 '^lint +missing' "$work/bin" --only lint
expect "an unknown check name is a usage error" 2 "unknown check 'lnt'" "$work/withnpm" --only lnt
expect "an empty --only is a usage error" 2 'usage' "$work/withnpm" --only ''
expect "an --only without names is a usage error" 2 'usage' "$work/withnpm" --only ,
expect "an unknown option is a usage error" 2 'usage' "$work/withnpm" --bogus

if [ "$failures" -ne 0 ]; then
	echo "verify_test: $failures failure(s)"
	exit 1
fi
echo "verify_test: ok"
