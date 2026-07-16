# AI Core Entrypoint

This is the shared, project-agnostic entrypoint for the AI instruction system.
It is designed to be reusable across multiple Android/KMP repositories.

## Path conventions (mount-agnostic)
References in this core use placeholders so they survive any mount point:
- `{core}/` = this shared-core root (project-configurable; canonical `.ai/shared/`, legacy `ai/core-shared/`).
- `{overlay}/` = the project overlay root (canonical `.ai/project/`, legacy `ai/projects/<slug>/`).

## Purpose
- Provide common guidance reusable across Android native and Kotlin Multiplatform repositories.
- Define the loading contract for the reusable core layer.
- Offer optional architecture patterns without forcing a single style on every project.

## Execution model
- Use this repository-local `{core}/` path as the execution source.
- If a canonical upstream shared-core repo exists, sync should be explicit task work; agents should not assume direct filesystem access outside workspace boundaries.

## Scope

Core may contain:
- general coding, debugging, refactoring, and testing guidance
- reusable Android/KMP rules, skills, flows, templates, audits, and scripts
- optional architecture patterns and decision criteria (clean architecture, MVI, etc.)
- reusable instruction-maintenance patterns (audit/checklist/bootstrap templates)

Core must not contain:
- project names, module names, endpoint details, or app-specific flows
- mandatory enforcement of a specific architecture style
- assumptions that every repository uses clean architecture, MVI, or identical KMP source-set boundaries

## Load order inside the core layer
1. `v1/AGENT_CORE_GUIDE.md`
2. Relevant stable files under `v1/`
3. Relevant files under `governance/` (especially `governance/ai-sync-governance.md`)
4. `session/` only if there is active reusable-core work in flight
5. `draft/` only when explicitly opted into a proposal

## Core usage rules
- Treat architecture docs as optional patterns unless a project overlay explicitly adopts them.
- Use project overlays to define what is actually true in the current repository.
- If a core guideline conflicts with the live project, prefer the project overlay and record a reusable improvement proposal under `draft/` if needed.

## Task continuity & handoff (reusable rule)
For any multi-step or research-heavy task:
1. **Create a draft plan** in the project session directory (`session/CURRENT_TASK.md`) before starting work. Include: goal, approach, step checklist, and open questions.
2. **Persist progress incrementally** – update the session file after each meaningful milestone so that progress survives crashes or agent handoffs.
3. **Self-contained handoff** – the session file must allow any agent to resume without user re-explanation.
4. **Archive on completion** – move finished task notes to `session/COMPLETED/` and delete `CURRENT_TASK.md`.

## Agent session protocol (mandatory – every interaction)
Every time an AI agent converses with the user (not just big tasks), follow this protocol:

### On every interaction
1. **Capture decisions & context** – If the conversation produces a decision, insight, architectural choice, or clarification, persist it immediately:
   - Ephemeral/task-specific → `session/CURRENT_TASK.md` or `session/DECISIONS_LOG.md`
   - Permanent project truth → appropriate file under `rules/`, `context/`, or `flows/`
   - Reusable cross-project → `{core}/v1/` or `{core}/draft/`
2. **Update session state** – Keep `session/CURRENT_TASK.md` current with latest status, even for small incremental progress.

### On task start
- Create/update `session/CURRENT_TASK.md` with goal, plan, and status.
- If analysis or research is involved, start capturing findings immediately.

### On task completion
- Archive to `session/COMPLETED/<date>_<slug>.md`.
- Update any stable docs (`rules/`, `context/`, `flows/`) if the task changed project norms.

### Auto-sync shared core after modifications
Whenever `{core}/` files are modified in any project, the agent must run:
```bash
ai/scripts/sync-core-shared.sh push --yes
```
This pushes changes to the canonical hub (path set via `$AI_CANONICAL_HUB_DIR` in each project's sync script).

To pull latest shared core into the current project:
```bash
ai/scripts/sync-core-shared.sh pull
```

On explicit user request to "sync shared core", the agent must follow
`governance/ai-sync-governance.md` and run the sync commands automatically.

**Agents must auto-push after editing any core-shared file** so that all repositories using the shared core stay in sync.

## Relationship with project overlays
- This core defines reusable guidance.
- Project overlays (in `<project-root>/{overlay}/`) define repository truth.
- Session files are temporary and must not silently replace stable core or project guidance.
