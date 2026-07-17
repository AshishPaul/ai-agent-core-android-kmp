# Instruction Maintenance Playbook

Use this playbook when auditing or updating an AI instruction set.

## Goals
- keep instructions aligned with live code ownership
- remove stale or redundant guidance
- preserve layering (core reusable vs project-specific)
- keep handoff/recovery quality high for multi-agent workflows

## Audit checklist
1. Entrypoints and load order
   - confirm `AGENTS.md` and project/core entrypoint docs agree
   - prefer repository-relative paths over machine-specific absolute paths
2. Architecture ownership alignment
   - verify context docs reflect current module boundaries and dependency direction
   - verify extracted/external modules are documented in ownership sections
3. Rules and skills consistency
   - ensure project rules reference core rules via current local paths
   - remove duplicate guardrails repeated across many files without extra value
4. Flows and feature status
   - mark implemented vs planned behavior explicitly
   - ensure flow docs reference current module names and DI owners
5. Session and decisions hygiene
   - keep session files temporary and task-scoped
   - move durable architecture decisions to project `decisions/`
6. Validation notes
   - record what was compile-validated vs what remains manual-runtime validation

## Cleanup heuristics
- keep: stable, behavior-defining guidance used by multiple tasks
- rewrite: stale wording, outdated module names, obsolete dependency ownership
- remove/retire: duplicated instructions that add no unique project value
- move to draft: speculative guidance not yet approved as stable truth

## Core vs project boundary
> Path convention: `{core}/` = the shared-core mount (project-configurable; canonical `.ai/shared/`),
> `{overlay}/` = the project overlay mount (canonical `.{overlay}/`).
- core (`{core}/`): reusable, project-agnostic patterns
- project overlay (`{overlay}/`): repository truth and local constraints

If a project-specific rule appears reusable across multiple repos:
- copy the generalized version into core (no project names)
- keep a local project delta file only for true local differences

## Documentation hygiene & anti-staleness
- **"Touch it, sync it":** when a change adds/renames/deletes a symbol, screen, table/column,
  dependency, destination, or flow that a doc references, update that doc in the **same change**.
- **Live vs historical is explicit:** keep authoritative state in the live docs/rules/session files;
  keep point-in-time snapshots in a `COMPLETED/`/`archive/` area and never read them for current state.
- **Prefer capability-level docs over file enumerations:** describe *what exists and why*; keep fragile
  exhaustive file lists in a generated tree file and the code, not in prose.
- **Spot-verify against code** before trusting existing doc text — it may already be stale.
- **Mark status truthfully** (`PLAN`/`ACTIVE`/`DONE`/`DEFERRED`); update references when a plan ships.

## Reference-integrity check (autonomy gate)
- Provide/run a repo link checker that verifies every doc/instruction path referenced in the **live**
  surface exists on disk (skipping the shared submodule + historical archives).
- Treat broken references as a doc-sync failure: a story/task is not `Done` while any exist.

## Context-freshness check (cheap anti-staleness gate)
- For actively-developed repos, add a **zero-LLM-token** freshness check that fingerprints the
  source files each context doc is derived from and flags drift — so a re-scan is targeted (only the
  changed topics) instead of scanning the whole repo. See `v1/skills/instruction/context-freshness.md`
  (ships a generic `check-context-freshness.sh` + `context-manifest.sample.conf`).
- Run it at session start; on STALE, confirm with the user, re-scan only the drifted topics, then
  reset the baseline.

## Decisions-log hygiene
- Newest on top; append a dated entry per non-trivial decision.
- **Look up by grepping the topic/id** — do not read the log end-to-end.
- **Rollup:** when a phase/milestone closes, move that phase's entries to an archived log and keep only
  the current (+ previous) phase live, so read cost stays bounded as the project grows.

## Context-retrieval protocol (find context cheaply)
Deterministic order, stop when satisfied: active-task file → item-by-id (e.g. story doc) → topic index
(context pointers) → roadmap/phase → rules → decisions-log grep. Avoid blind semantic search when a
deterministic path exists; never search historical/archived folders for current state.

