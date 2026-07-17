#!/usr/bin/env bash
# snapshot-handoff.sh — print a session handoff snapshot for the single project overlay.
# CANONICAL GENERIC COPY — lives in the shared core; project-agnostic. Copy into .ai/scripts/.
# Session lives at .ai/project/session.
set -euo pipefail

REPO_ROOT="$(git rev-parse --show-toplevel 2>/dev/null || pwd)"
cd "$REPO_ROOT"

SESSION_DIR=".ai/project/session"

print_section() {
  local title="$1"
  local file="$2"
  echo "=== $title ==="
  if [ -f "$file" ]; then
    cat "$file"
  else
    echo "(not present)"
  fi
  echo
}

print_section "CURRENT_TASK.md" "$SESSION_DIR/CURRENT_TASK.md"
print_section "DECISIONS_LOG.md" "$SESSION_DIR/DECISIONS_LOG.md"
echo "=== COMPLETED ==="
ls "$SESSION_DIR/COMPLETED" 2>/dev/null || echo "(none)"

