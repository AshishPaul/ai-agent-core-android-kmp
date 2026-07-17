# Skill: Context Freshness Check (cheap anti-staleness for context docs)

Keep the AI's project-context docs aligned with the code on actively-developed repos **without**
re-scanning the whole codebase every session. Detection is a pure-shell fingerprint check that
costs **zero LLM tokens**; a re-scan runs only for the topics that actually changed, and only after
the user confirms.

## When to use
Any repo whose context/architecture docs can drift from the code between sessions. Complements the
reference-integrity link checker (paths exist) with a **content-drift** check (docs still match code).

## Mechanism
- An **anchor map** links each context topic/doc to the high-signal source files it is derived from
  (build scripts, DI/module/network/storage/UI sources, schema files).
- A script hashes those anchor files (`git hash-object`) and compares to a stored **baseline**.
- If anchors changed, it names exactly which **topics** drifted and which doc(s) to refresh.

## Session protocol (wire into the project entrypoint / AGENTS.md)
1. On session start, run the check (near-zero cost).
2. **FRESH** → trust the context docs; proceed.
3. **STALE** → tell the user which topics look outdated and **ask for confirmation** before scanning.
4. On confirmation, **re-scan only the drifted topics** (targeted, using the listed changed anchors),
   update just those docs (code as-is — no refactor/architecture suggestions), then reset the baseline.

## Why it saves cost
- Detection is shell + git hashing — 0 tokens, run every session.
- The expensive scan runs **only** for changed topics, **only** after user confirmation.
- Token spend scales with actual change, not repo size → stays current without staleness debt.

## Core vs project split
- **Core (this skill):** project-agnostic pattern + a reference script + a sample manifest.
- **Project overlay:** its own `context-manifest.conf` (anchor→topic regex map) + `.context-baseline`,
  plus the script wired into the project's session-start protocol. Manifest/baseline locations are
  env-overridable (`CONTEXT_MANIFEST`, `CONTEXT_BASELINE`) so they can live wherever a repo keeps
  context (e.g. alongside `docs/`).

## Files shipped with this skill
- `check-context-freshness.sh` — generic, config-driven script (copy into the project's scripts dir,
  or reference directly).
- `context-manifest.sample.conf` — sample anchor map to copy and adapt to the repo's module/source
  layout.
- `ADOPTION.md` — copy-paste, per-project adoption runbook (rsync + submodule; new + legacy layout;
  multi-module KMP starter manifest).

## Adoption checklist (per project)
1. Copy `check-context-freshness.sh` into the project's scripts dir (or reference the core copy).
2. Author `context-manifest.conf`: one `topic = <path-regex>` per context doc, pointing at the
   source files that define that topic's truth. Keep the anchor set small and high-signal.
3. Run `check-context-freshness.sh update` to write the initial baseline.
4. Add the session-start check + "on context edit, run `update`" convention to the project's
   instruction/session docs.


