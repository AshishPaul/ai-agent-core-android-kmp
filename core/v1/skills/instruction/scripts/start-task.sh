#!/usr/bin/env bash
# start-task.sh — bootstrap the live session task file for the single project overlay.
# CANONICAL GENERIC COPY — lives in the shared core; project-agnostic. Copy into .ai/scripts/.
# Session lives at .ai/project/session.
set -euo pipefail

REPO_ROOT="$(git rev-parse --show-toplevel 2>/dev/null || pwd)"
cd "$REPO_ROOT"

TASK_NAME="${1:-Unnamed task}"
SESSION_DIR=".ai/project/session"
mkdir -p "$SESSION_DIR"

cat > "$SESSION_DIR/CURRENT_TASK.md" <<EOF
# Current Task

## Name
$TASK_NAME

## Goal

## Scope

## Constraints

## Affected modules / platforms

## Verification
EOF

echo "Initialized CURRENT_TASK.md for task: $TASK_NAME"
echo "Location: $SESSION_DIR"
echo "Decisions -> $SESSION_DIR/DECISIONS_LOG.md ; on completion archive to $SESSION_DIR/COMPLETED/"

