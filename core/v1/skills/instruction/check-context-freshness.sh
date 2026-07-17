#!/usr/bin/env bash
# check-context-freshness.sh — reusable, ZERO-LLM-token staleness check for AI context docs.
#
# Fingerprints the "anchor" source files each context doc is derived from (an anchor map) and
# compares them to a stored baseline. If anchors changed, it names which topics drifted so a
# re-scan can be TARGETED (only changed topics), not the whole repo.
#
# Project-agnostic: everything specific to a repo lives in the manifest + baseline, which are
# env-overridable so a project can keep them anywhere (e.g. alongside docs/).
#
#   CONTEXT_MANIFEST  (default: .ai/project/context/context-manifest.conf)
#   CONTEXT_BASELINE  (default: .ai/project/context/.context-baseline)
#
# Usage:
#   check-context-freshness.sh            # status (default): exit 0 = fresh, 1 = stale
#   check-context-freshness.sh status
#   check-context-freshness.sh update      # (re)write baseline = "context verified now"
#
# Manifest format (one per line):  <topic> = <extended-regex over repo-relative file paths>
# Candidate files come from `git ls-files` (+ untracked, not-ignored), so build outputs and
# git-ignored trees are excluded automatically.
set -euo pipefail

REPO_ROOT="$(git rev-parse --show-toplevel 2>/dev/null || true)"
[ -n "$REPO_ROOT" ] || REPO_ROOT="$(pwd)"
cd "$REPO_ROOT"

CONF="${CONTEXT_MANIFEST:-.ai/project/context/context-manifest.conf}"
BASELINE="${CONTEXT_BASELINE:-.ai/project/context/.context-baseline}"

[ -f "$CONF" ] || { echo "[error] missing manifest: $CONF (set CONTEXT_MANIFEST to override)"; exit 2; }

hash_file() {
  git hash-object "$1" 2>/dev/null || shasum -a 1 "$1" 2>/dev/null | awk '{print $1}'
}

candidate_files() {
  { git ls-files; git ls-files --others --exclude-standard; } 2>/dev/null | sort -u
}

compute_current() {
  local files; files="$(candidate_files)"
  grep -vE '^[[:space:]]*(#|$)' "$CONF" | while IFS= read -r line; do
    local topic regex
    topic="$(echo "${line%%=*}" | tr -d '[:space:]')"
    regex="${line#*=}"
    regex="${regex#"${regex%%[![:space:]]*}"}"
    [ -z "$topic" ] && continue
    echo "$files" | grep -E "$regex" 2>/dev/null | while IFS= read -r f; do
      [ -f "$f" ] || continue
      printf '%s\t%s\t%s\n' "$topic" "$f" "$(hash_file "$f")"
    done
  done | sort -u
}

cmd="${1:-status}"

case "$cmd" in
  update)
    {
      echo "# context baseline — regenerated $(date +%F' '%T)"
      echo "# git HEAD: $(git rev-parse --short HEAD 2>/dev/null || echo n/a)"
      compute_current
    } > "$BASELINE"
    n="$(grep -cvE '^#' "$BASELINE" || true)"
    echo "[update] baseline written: $BASELINE ($n anchor files)"
    ;;

  status|"")
    if [ ! -f "$BASELINE" ]; then
      echo "CONTEXT BASELINE MISSING — run: check-context-freshness.sh update"
      exit 1
    fi
    CUR="$(mktemp)"; BAS="$(mktemp)"; trap 'rm -f "$CUR" "$BAS"' EXIT
    compute_current > "$CUR"
    grep -vE '^#' "$BASELINE" | sort -u > "$BAS"

    stale_topics=""
    while IFS=$'\t' read -r topic path hash; do
      [ -z "${topic:-}" ] && continue
      old="$(awk -F'\t' -v t="$topic" -v p="$path" '$1==t && $2==p {print $3}' "$BAS")"
      if [ -z "$old" ]; then
        echo "  + [$topic] $path (new)"; stale_topics="$stale_topics $topic"
      elif [ "$old" != "$hash" ]; then
        echo "  ~ [$topic] $path (changed)"; stale_topics="$stale_topics $topic"
      fi
    done < "$CUR"
    while IFS=$'\t' read -r topic path hash; do
      [ -z "${topic:-}" ] && continue
      still="$(awk -F'\t' -v t="$topic" -v p="$path" '$1==t && $2==p {print $2}' "$CUR")"
      if [ -z "$still" ]; then
        echo "  - [$topic] $path (removed)"; stale_topics="$stale_topics $topic"
      fi
    done < "$BAS"

    uniq_topics="$(echo "$stale_topics" | tr ' ' '\n' | grep -vE '^$' | sort -u | tr '\n' ' ' || true)"
    if [ -z "$uniq_topics" ]; then
      echo "CONTEXT FRESH — anchors match baseline; no re-scan needed."
      exit 0
    fi
    echo ""
    echo "CONTEXT STALE — drifted topics:$uniq_topics"
    echo "Confirm a TARGETED re-scan of only these topics, update their docs (code as-is),"
    echo "then run 'check-context-freshness.sh update' to reset the baseline."
    exit 1
    ;;

  help|-h|--help)
    sed -n '2,20p' "$0" ;;
  *)
    echo "[error] unknown command: $cmd (use: status | update)"; exit 2 ;;
esac

