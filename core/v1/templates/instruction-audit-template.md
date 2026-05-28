# Instruction Audit Template

## Audit scope
- Core / Project / Both
- Date
- Auditor

## Entrypoint and load-order checks
- [ ] Entrypoints agree across `AGENTS.md`, core guide, project guide
- [ ] Paths are repository-relative (no machine-specific hard links)
- [ ] Session/draft usage rules are explicit

## Architecture alignment checks
- [ ] Context docs match live module ownership
- [ ] DI docs match actual composition roots
- [ ] Result-wrapper guidance matches current code contracts
- [ ] Extracted/submodule boundaries are documented

## Redundancy and staleness checks
- [ ] Duplicate rules removed or consolidated
- [ ] Stale module names/paths removed
- [ ] Planned vs implemented behavior is clearly marked

## Validation notes
- compile/lint/tasks run:
- known warnings/errors:
- confidence level:

## Follow-up actions
1.
2.
3.

