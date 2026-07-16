# Instruction Scope Contract

> Path convention: `{core}/` = shared-core mount (canonical `.ai/shared/`); `{overlay}/` = project
> overlay mount (canonical `.ai/project/`). Placeholders keep references mount-agnostic across repos.

## Core layer (shared, local execution mirror)
Reusable core files under `{core}/` are the local execution source for all agents.
They mirror the canonical hub at `$AI_CANONICAL_HUB_DIR/core/` (hub path set per machine via env var or sync script default).

Core may contain:
- reusable engineering guidance
- optional architecture patterns and evaluation criteria
- reusable rules, skills, flows, templates, scripts, and audits
- governance policies (under `{core}/governance/`)

Core must not contain:
- project names, repo-specific module names, endpoints, or current-task state
- mandatory enforcement of a single architecture style
- assumptions that every project follows clean architecture or strict KMP layout

## Project overlay layer (per-repository)
Project overlay files in `{overlay}/` define repository truth.

Project overlays may contain:
- actual module and dependency structure
- project-specific rules, flows, skills, scripts, and audits
- legacy exceptions and current-state caveats
- project task continuity and proposals in `session/` and `draft/`

Project overlays should reference shared core guidance and record only local differences.
