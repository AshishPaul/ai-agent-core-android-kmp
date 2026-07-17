#!/usr/bin/env bash
# check-instruction-links.sh — validates that .ai/ paths referenced in the LIVE instruction
# surface actually exist on disk.
#
# CANONICAL GENERIC COPY — lives in the shared core; project-agnostic. Copy into .ai/scripts/.
#
# Scope (live only):
#   AGENTS.md and .ai/project/** — EXCEPT session/COMPLETED and session/archive (frozen history).
# Ignores the .ai/shared mirror (it has its own mount-agnostic path convention).
#
# NOTE: for git_mode local_only repos, .ai/ and AGENTS.md are git-ignored, so we scan the
# filesystem with `find` (not `git ls-files`, which would return nothing).
#
# Exit 0 = all referenced paths resolve; Exit 1 = broken references found.
# Run at task completion as a doc-sync validation gate.
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
cd "$REPO_ROOT"

TMP="$(mktemp)"; trap 'rm -f "$TMP"' EXIT

# Collect the live instruction/doc files to scan.
{
  [ -f AGENTS.md ] && echo AGENTS.md
  find .ai/project -type f \( -name '*.md' -o -name '*.sh' \) \
    -not -path '.ai/project/session/COMPLETED/*' \
    -not -path '.ai/project/session/archive/*'
} 2>/dev/null | sort -u \
  | while IFS= read -r f; do
      [ -f "$f" ] || continue
      # Extract .ai/... path references ending in .md or .sh
      grep -oE '\.ai/[A-Za-z0-9._/-]+\.(md|sh)' "$f" 2>/dev/null || true
    done | sort -u > "$TMP"

total=0; missing=0
while IFS= read -r p; do
  [ -z "$p" ] && continue
  total=$((total+1))
  if [ ! -e "$p" ]; then echo "BROKEN: $p"; missing=$((missing+1)); fi
done < "$TMP"

echo "checked $total referenced paths; $missing broken"
[ "$missing" -eq 0 ] || { echo "FAIL: fix broken references before marking Done."; exit 1; }
echo "OK: all referenced instruction paths resolve."

