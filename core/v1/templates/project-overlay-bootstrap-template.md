# Project Overlay Bootstrap Template

Use this template to initialize AI instructions for a new Android/KMP repository.

## 1) Create directory structure

```text
ai/
  core-shared/                      # reusable core mirror for local execution
    AGENT_CORE.md
    v1/
  projects/
    <project-slug>/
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
```

## 2) Root entrypoint (`AGENTS.md`)
- load `ai/core-shared/AGENT_CORE.md` first
- then `ai/projects/<project-slug>/AGENT_PROJECT.md`
- then relevant stable files in both layers
- include handoff/session rule for active tasks

## 3) Project entrypoint (`AGENT_PROJECT.md`)
Document:
- project identity (targets/stack)
- module ownership map
- task routing (ui/data/network/auth/storage)
- flow routing
- current durable architecture decisions

## 4) Minimum context files
Create:
- `context/project.md`
- `context/modules.md`
- `context/architecture.md`
- `context/di.md`
- `context/error-handling.md`

## 5) Rules/skills layering
- project rules should reference core rules first
- skills should include only project-specific deltas beyond core skills
- avoid copying full core rules into project files

## 6) Session model
- `CURRENT_TASK.md` active goal/scope
- `PROGRESS.md` completion log
- `NEXT_STEPS.md` continuation guide
- `DECISIONS_TEMP.md` temporary decisions

## 7) Decision model
- use `decisions/` for durable architecture decisions
- use `draft/` for unapproved proposals

## 8) First validation pass
- ensure all references point to existing paths
- run a stale-reference grep for old module names/path roots
- run one compile/lint check after major instruction-driven architecture updates

