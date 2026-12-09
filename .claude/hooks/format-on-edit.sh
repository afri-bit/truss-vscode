#!/usr/bin/env bash
# PostToolUse hook for Write, Edit and MultiEdit: format what was just edited with the repo's
# Prettier (src/ and test/ TypeScript). Never fails the tool call: formatting is a convenience,
# `npm run format:check` and `npm run lint` are the gate.
file=$(jq -r '.tool_input.file_path // empty' 2>/dev/null)
[ -n "$file" ] && [ -f "$file" ] || exit 0
root=${CLAUDE_PROJECT_DIR:-$(pwd)}
prettier="$root/node_modules/.bin/prettier"
[ -x "$prettier" ] || exit 0

case "$file" in
  "$root"/src/*.ts | "$root"/test/*.ts)
    "$prettier" --write "$file" >/dev/null 2>&1 || true ;;
esac
exit 0
