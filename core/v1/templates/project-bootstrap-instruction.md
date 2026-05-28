# Project Bootstrap Instruction (Code + AI Layers)

Use this as a single bootstrap instruction for setting up both:

- project code structure and baseline conventions
- layered AI instruction system (`core-shared` + project overlay)

Applies to both:

- new projects (greenfield)
- existing projects (brownfield migration)

## 0) Inputs to collect first

- `project_slug`: short id used in `ai/projects/<project_slug>/`
- `project_type`: Android, KMP, backend, web, or mixed
- `module_map`: current or planned modules and owners
- `dependency_direction`: current or target allowed module dependency flow
- `canonical_hub_dir`: reusable core upstream path (if available)
- `repo_root`: local repository root

## 1) Choose bootstrap mode

### Mode A: New project

- Initialize code modules with a minimal vertical slice and one runnable target.
- Initialize AI layered system in the same PR.

### Mode B: Existing project

- Inventory current modules, ownership, and architecture drift first.
- Add AI layered system without forcing immediate large code refactors.
- Capture mismatches as decisions/drafts instead of silent rewrites.

## 2) Code bootstrap checklist

1. Define module ownership and dependency direction.
2. Create/confirm composition root(s) and DI boundaries.
3. Add one representative flow (or endpoint/use case) end to end.
4. Add minimum test/lint/compile checks used by the team.
5. Document architecture truth in repo docs (not aspirational only).

## 3) AI instruction bootstrap checklist

Create this structure:

```text
ai/
  core-shared/
    AGENT_CORE.md
    v1/
  projects/
    <project_slug>/
      AGENT_PROJECT.md
      README.md
      context/
      rules/
      skills/
      flows/
      audits/
      decisions/
      session/
      draft/
  scripts/
```

Then set load order:

1. `AGENTS.md`
2. `ai/core-shared/AGENT_CORE.md`
3. relevant stable files under `ai/core-shared/v1/`
4. `ai/projects/<project_slug>/AGENT_PROJECT.md`
5. relevant stable files under `ai/projects/<project_slug>/`
6. session/draft only when active or explicitly requested

## 4) Minimum stable files to add

### Core layer

- `ai/core-shared/AGENT_CORE.md`
- `ai/core-shared/v1/AGENT_CORE_GUIDE.md`
- `ai/core-shared/v1/base/instruction-maintenance.md`
- `ai/core-shared/v1/templates/project-overlay-bootstrap-template.md`

### Project layer

- `ai/projects/<project_slug>/AGENT_PROJECT.md`
- `ai/projects/<project_slug>/context/project.md`
- `ai/projects/<project_slug>/context/modules.md`
- `ai/projects/<project_slug>/context/architecture.md`
- `ai/projects/<project_slug>/context/di.md`
- `ai/projects/<project_slug>/context/error-handling.md`

## 5) Session and handoff model

Use project session files for in-flight work only:

- `CURRENT_TASK.md`
- `PROGRESS.md`
- `NEXT_STEPS.md`
- `DECISIONS_TEMP.md`

Promote durable outcomes to:

- `ai/projects/<project_slug>/decisions/` (project truth)
- `ai/core-shared/v1/` (reusable stable)
- `ai/projects/<project_slug>/draft/` or `ai/core-shared/draft/` (proposals)

## 6) Ops automation model

- Validation: `bash ai/scripts/aiw.sh v`
- Drift status: `bash ai/scripts/aiw.sh s status`
- Quick-start map: `bash ai/scripts/aiw.sh q`
- Pull reusable core: `bash ai/scripts/aiw.sh s pull --yes`
- Push reusable core: `bash ai/scripts/aiw.sh s push --yes` (guarded)

Policy:

- Always require explicit user confirmation before validation/sync script execution.
- Always require explicit user confirmation before mirror -> hub promotion (`s push`).

## 7) Brownfield migration pattern (existing projects)

1. Mirror current reality first in project `context/` and `rules/`.
2. Mark planned target state separately in `draft/` or decision docs.
3. Migrate instructions incrementally by feature/module boundary.
4. After each major architecture change:
   - update module ownership docs
   - update decision log
   - run validation/status checks (with user confirmation)

## 8) Done criteria

Bootstrap is complete when:

- load order is documented and consistent across entrypoints
- core vs project boundary is clear and enforced
- module ownership and dependency direction are explicit
- at least one flow has stable instruction coverage
- session/handoff files are present and usable
- validation and drift-check commands are documented for operators

## 9) First follow-up after bootstrap

- generate project quick-start map
- create first decision record for architecture baseline
- create one short onboarding command block in root docs
- schedule first instruction audit after the next major architecture PR


