#!/usr/bin/env bash
# Tests for check-layering.sh. Run: bash .claude/hooks/check-layering_test.sh
set -u
hook="$(cd "$(dirname "$0")" && pwd)/check-layering.sh"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
failures=0
mkdir -p "$work/src/core" "$work/src/application" "$work/src/infrastructure" "$work/src/presentation" "$work/src/shared"

# put FILE CONTENT
put() { printf '%s\n' "$2" >"$work/$1"; }

# check NAME WANT_EXIT
check() {
	LAYERING_ROOT="$work" bash "$hook" --all >/dev/null 2>&1
	local code=$?
	if [ "$code" -ne "$2" ]; then echo "FAIL $1: exit = $code, want $2"; failures=$((failures + 1)); else echo "ok   $1"; fi
}

put src/core/a.ts "export const a = 1;"
put src/presentation/p.ts "import * as vscode from 'vscode'; import { a } from '../core/a';"
check "clean tree passes" 0

put src/core/bad.ts "import * as vscode from 'vscode';"
check "core importing vscode fails" 1
rm "$work/src/core/bad.ts"

put src/core/bad.ts "import { x } from '../infrastructure/x';"
check "core importing infrastructure fails" 1
rm "$work/src/core/bad.ts"

put src/application/bad.ts "import { p } from '../presentation/p';"
check "application importing presentation fails" 1
rm "$work/src/application/bad.ts"

put src/application/bad.ts "const v = require('vscode');"
check "application requiring vscode fails" 1
rm "$work/src/application/bad.ts"

put src/application/ok.ts "import { a } from '../core/a';"
check "application importing core passes" 0

put src/infrastructure/bad.ts "import { s } from '../presentation/s';"
check "infrastructure importing presentation fails" 1
rm "$work/src/infrastructure/bad.ts"

put src/infrastructure/vs.ts "import * as vscode from 'vscode';"
check "infrastructure importing vscode fails" 1
rm "$work/src/infrastructure/vs.ts"

put src/infrastructure/ok.ts "import { RunnerPort } from '../application/ports';"
check "infrastructure importing a port from application passes" 0
rm "$work/src/infrastructure/ok.ts"

put src/shared/bad.ts "import { a } from '../core/a';"
check "shared importing core fails" 1
rm "$work/src/shared/bad.ts"

# Hook mode: edited file is checked on its own
put src/core/bad.ts "import * as vscode from 'vscode';"
jq -n --arg f "$work/src/core/bad.ts" '{tool_input:{file_path:$f}}' | (cd "$work" && LAYERING_ROOT="$work" bash "$hook" >/dev/null 2>&1)
code=$?
if [ "$code" -eq 2 ]; then echo "ok   hook mode blocks a violating edit"; else echo "FAIL hook mode: exit = $code, want 2"; failures=$((failures + 1)); fi
jq -n --arg f "$work/src/presentation/p.ts" '{tool_input:{file_path:$f}}' | (cd "$work" && LAYERING_ROOT="$work" bash "$hook" >/dev/null 2>&1)
code=$?
if [ "$code" -eq 0 ]; then echo "ok   hook mode allows a clean edit"; else echo "FAIL hook mode clean: exit = $code, want 0"; failures=$((failures + 1)); fi

[ "$failures" -gt 0 ] && { echo "$failures failure(s)"; exit 1; }
echo "all passed"
