#!/usr/bin/env bash
# Layering guard for src/ (see .claude/rules/layering.md and docs/ARCHITECTURE.md).
#
#   check-layering.sh --all      scan the whole tree (npm run check:layering, CI)
#   (no args)                    PostToolUse hook mode: reads the tool-call JSON on stdin and checks
#                                only the edited file; exit 2 feeds the message back to Claude.
#
# Dependencies point inward: presentation -> application -> core. Infrastructure implements ports
# that application/core define. Wiring happens only in src/extension.ts.
#
#   core            imports nothing from vscode, application, infrastructure or presentation
#   application     no vscode, infrastructure or presentation
#   infrastructure  no vscode, no presentation. It imports the ports it implements from application/core
#                   and uses plain Node; anything that needs the VS Code API belongs in presentation.
#   shared          no vscode and no other layer
#
# Set LAYERING_ROOT to check another tree (used by the tests). Bash 3.2 compatible.
set -u
cd "${LAYERING_ROOT:-${CLAUDE_PROJECT_DIR:-$(git rev-parse --show-toplevel)}}" || exit 0

# layer : space-separated forbidden targets ("vscode" or another layer name)
RULES=(
  "src/core:vscode application infrastructure presentation"
  "src/application:vscode infrastructure presentation"
  "src/infrastructure:vscode presentation"
  "src/shared:vscode core application infrastructure presentation"
)

import_re="(from|require\\(|import\\()[[:space:]]*['\"]"

# scan_file FILE -> prints violations, returns 1 if any
scan_file() {
  local file="$1" layer forbidden target rule found=0 line spec
  for rule in "${RULES[@]}"; do
    layer="${rule%%:*}"
    case "$file" in "$layer"/*) ;; *) continue ;; esac
    forbidden="${rule#*:}"
    while IFS= read -r line; do
      spec="$(printf '%s' "$line" | sed -E "s/.*(from|require\\(|import\\()[[:space:]]*['\"]([^'\"]+)['\"].*/\\2/")"
      for target in $forbidden; do
        if [ "$target" = "vscode" ]; then
          if [ "$spec" = "vscode" ]; then echo "$file: '$line' ($layer must not import vscode)"; found=1; fi
        elif printf '%s' "$spec" | grep -Eq "^(\\.\\./)+${target}(/|\$)"; then
          echo "$file: '$line' ($layer must not depend on $target)"; found=1
        fi
      done
    done < <(grep -E "$import_re" "$file" 2>/dev/null)
  done
  return $found
}

if [ "${1:-}" = "--all" ]; then
  bad=0
  while IFS= read -r f; do
    scan_file "$f" || bad=1
  done < <(find src -name '*.ts' -type f 2>/dev/null | sort)
  if [ "$bad" -ne 0 ]; then
    echo "Layering violation (see above, .claude/rules/layering.md)." >&2
    exit 1
  fi
  echo "layering ok (core, application, infrastructure, shared respect their import rules)"
  exit 0
fi

# Hook mode
file=$(jq -r '.tool_input.file_path // .tool_input.path // empty' 2>/dev/null)
[ -z "$file" ] && exit 0
rel="${file#"$PWD"/}"
case "$rel" in src/*.ts) ;; *) exit 0 ;; esac
[ -f "$rel" ] || exit 0
if out=$(scan_file "$rel"); then exit 0; fi
echo "Layering violation: $out. Move the VS Code-specific or cross-layer part to the right layer (see .claude/rules/layering.md)." >&2
exit 2
