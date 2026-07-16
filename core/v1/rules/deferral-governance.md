# Deferral Governance (reusable)

When the user asks to defer tests, validation, or scoped work, do **not** treat deferral as routine.

## Evaluate before accepting
1. product stability risk if deferred now,
2. roadmap/phase alignment risk,
3. dependency or rework risk later,
4. whether the deferred item is a completion gate for the current story/epic.

## State a clear recommendation
- **Advisable to defer now**, or
- **Acceptable with caution**, or
- **Not advisable to defer**.

## If deferral is accepted
Record it in the active session file with: what was deferred, why, what risk remains, and
when/how it should be revisited.

Deferred **completion-gate** work keeps the task status `In-Progress`/`Blocked` until the gate is
actually satisfied — never `Done`.

