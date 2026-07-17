#!/usr/bin/env bash
# aiw.sh — thin AI-workflow wrapper around the project's .ai/scripts helpers.
# CANONICAL GENERIC COPY — lives in the shared core. Do not add project specifics here;
# per-project customization belongs in the overlay (.ai/project), not in this wrapper.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

usage() {
  cat <<'EOF'
Usage: aiw <command> [args]

Commands:
  v                    Run instruction validation
  s status             Show canonical-hub vs mirror drift status
  s pull [--yes]       Sync canonical hub -> local mirror
  s push [--yes]       Promote local mirror -> canonical hub (guarded)
  vs                   Run validation, then sync status
  q                    Generate quick-start read map
  t <task-name>        Bootstrap new task session files
  snap                 Print current session handoff snapshot
  help                 Show this help

Examples:
  aiw v
  aiw s status
  aiw s pull --yes
  aiw s push --yes
  aiw vs
  aiw q
  aiw t "My new task"
  aiw snap
EOF
}

cmd="${1:-help}"
shift || true

case "$cmd" in
  v)
    bash "$SCRIPT_DIR/validate-instructions.sh" "$@"
    ;;
  s)
    bash "$SCRIPT_DIR/sync-core-shared.sh" "$@"
    ;;
  vs)
    bash "$SCRIPT_DIR/validate-instructions.sh"
    bash "$SCRIPT_DIR/sync-core-shared.sh" status
    ;;
  q)
    bash "$SCRIPT_DIR/generate-quickstart-map.sh" "$@"
    ;;
  t)
    bash "$SCRIPT_DIR/start-task.sh" "$@"
    ;;
  snap)
    bash "$SCRIPT_DIR/snapshot-handoff.sh" "$@"
    ;;
  help|-h|--help)
    usage
    ;;
  *)
    echo "Unknown command: $cmd" >&2
    usage
    exit 1
    ;;
esac

