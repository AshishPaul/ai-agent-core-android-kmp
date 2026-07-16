# Completion Governance (reusable)

Generic definition of "done" for a story/task/epic. Projects may add specifics in their overlay.

## Implementation-ready before coding
A story/task must record, before code starts (typically in the active session file):
- impacted files/modules + dependency-direction check,
- data/contract/schema/query changes (concrete names and shapes),
- component/API specs (signatures, params, fallbacks),
- per-slice acceptance criteria + tests,
- a validation plan (agent-run + user-manual).

## Dual validation gate
A story/task is not `Done` until **both** pass:
1. **Agent-run validation** — compile/tests/lint/audits as applicable (include at least one real
   build/assemble task for shippable deliverables, not only compile).
2. **User manual validation** — explicit confirmation for behaviour/visual changes.

If validation is blocked by environment/tooling, status stays `Blocked`/`In-Progress` (not `Done`)
unless the user explicitly accepts the blocker.

## Doc-sync gate (same change, not "later")
`Done` also requires the affected docs/instructions to be current **in the same change**:
- update any architecture/context doc describing something added/renamed/deleted (symbol, screen,
  table, dependency, destination, flow),
- append a decisions-log entry for any non-trivial decision,
- archive task detail to the session `COMPLETED/` area and reset the active-task file,
- run the repo's instruction link/reference check (see `base/instruction-maintenance.md`).
- If nothing was doc-worthy, state "no doc impact" explicitly rather than skipping the check.

## After validation
- Open a PR to the integration branch before treating the work as complete.
- Ask the user before running git actions (`commit`, `push`, `open PR`).

