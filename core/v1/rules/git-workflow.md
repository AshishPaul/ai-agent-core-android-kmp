# Git Workflow Convention (reusable)

A simple, reviewable branch/commit convention for phase/epic execution. Projects may override
naming in their overlay.

## Branch strategy
- One working branch per epic; stack that epic's story commits on the same branch.
- Branch name: `feature/<epic_name>_<epic_description>`.

## Commit messages
- Story commits use: `<story-id>: <concise message>`.
- Keep commits small and reviewable (one slice per commit where practical).

## PR / integration
- Raise one PR per epic to the integration branch (e.g. `dev`) when the epic scope is complete
  (or per-story if the project prefers smaller PRs).
- **Always ask the user before running `commit`, `push`, or `open PR`.**

## Hygiene
- Do not mix unrelated refactors into a story commit.
- Keep instruction/doc updates in the same commit as the change that made them true.

