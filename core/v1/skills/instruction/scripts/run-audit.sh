#!/usr/bin/env bash
# run-audit.sh — print the load-set for a shared-core audit playbook.
# CANONICAL GENERIC COPY — lives in the shared core; project-agnostic. Copy into .ai/scripts/.
# Audits live under .ai/shared/core/v1/audits.
set -euo pipefail

REPO_ROOT="$(git rev-parse --show-toplevel 2>/dev/null || pwd)"
cd "$REPO_ROOT"

AUDIT_NAME="${1:-architecture}"
CORE_DIR=".ai/shared/core"

case "$AUDIT_NAME" in
  architecture) AUDIT_FILE="$CORE_DIR/v1/audits/architecture-audit.md" ;;
  code-quality) AUDIT_FILE="$CORE_DIR/v1/audits/code-quality-audit.md" ;;
  dependency)   AUDIT_FILE="$CORE_DIR/v1/audits/dependency-audit.md" ;;
  *)
    echo "Unknown audit: $AUDIT_NAME"
    echo "Use one of: architecture | code-quality | dependency"
    exit 1
    ;;
esac

cat <<EOF
Load:
- AGENTS.md
- $CORE_DIR/AGENT_CORE.md
- .ai/project/AGENT_PROJECT.md
- $AUDIT_FILE
- $CORE_DIR/v1/templates/instruction-audit-template.md

Then inspect the codebase and produce the audit report.
EOF

