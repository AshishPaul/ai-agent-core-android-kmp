# AI Core v1

This is the reusable core pack intended to be portable across multiple software projects.

## Contents
- `base/` universal engineering principles and instruction-maintenance playbooks
- `platform/kmp/` Kotlin Multiplatform and Compose Multiplatform practices (incl. `sqldelight-rules.md`)
- `architecture/` reusable architectural patterns and evaluation criteria (incl. `ai-provider-abstraction.md`)
- `rules/` reusable guardrails: `core-rules`, `naming-conventions`, `refactor-rules`,
  `completion-governance`, `deferral-governance`, `direction-check`, `git-workflow`
- `skills/` generic task playbooks
- `audits/` generic audit prompts
- `templates/` reusable templates (feature/refactor/task + project overlay bootstrap)

## Scope
Do not put project names, module names, endpoints, or app-specific assumptions here.

## Architecture policy
- Architecture files in the core pack are optional pattern references, not mandatory project law.
- Projects may follow clean architecture, legacy layered structures, hybrid designs, or other shapes.
- Project overlays must document what is actually true in the current repository.

## Layering contract
- Core files are the canonical source for reusable engineering guidance.
- Project-level rules should add only project-specific constraints beyond core files.
- Project-level skills should reference relevant core skills first and then record local deltas, guardrails, and repo-specific checks.

## Reusable instruction-system operations
- Use `templates/project-overlay-bootstrap-template.md` when initializing AI instructions for a new project.
- Use `base/instruction-maintenance.md` when auditing stale, redundant, or conflicting instructions.
