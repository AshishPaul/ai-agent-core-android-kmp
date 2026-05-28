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
- core (`ai/core-shared/`): reusable, project-agnostic patterns
- project overlay (`ai/projects/<slug>/`): repository truth and local constraints

If a project-specific rule appears reusable across multiple repos:
- copy the generalized version into core (no project names)
- keep a local project delta file only for true local differences

