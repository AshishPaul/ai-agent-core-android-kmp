# Validation Policy

## Goals
- Keep the shared core reusable and project-agnostic.
- Prevent broken path references in project overlays.
- Make layer ownership explicit and maintainable.

## Recommended checks
- Ensure `ai/core-shared/` (and canonical hub `core/`) contains no project identifiers or module names.
- Ensure entrypoint files link to existing paths.
- Ensure project overlays describe current repository reality, not aspirational future state.
- Ensure draft files are not referenced as stable defaults.
- Review session files regularly and archive or promote content when tasks close.
- When validation or other work is proposed for deferral, require an explicit risk assessment first:
  - what could become unstable or misleading if deferred,
  - whether the deferred item is a release/story gate,
  - whether postponement is advisable, cautionary, or not advisable.

## Update workflow
1. Draft change under the appropriate `draft/` layer.
2. Review for scope compliance.
3. Promote to stable and update the relevant `CHANGELOG.md`.
4. Notify dependent projects if a shared core change affects load order or contracts.

