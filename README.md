# Shared AI Instruction Core — Android / KMP

A reusable AI agent instruction system for Android native and Kotlin Multiplatform projects.
Designed to keep AI agent guidance consistent, project-agnostic, and incrementally improvable
across multiple repositories.

## What this is
A shared core of instruction files that AI coding agents (GitHub Copilot, Cursor, Codex, etc.)
read to understand engineering standards, KMP platform rules, architecture patterns, coding
principles, reusable skills, and governance policies.

Each project maintains a local mirror of this core and extends it with a project-specific
overlay. The core itself stays free of all project-specific content.

## Purpose
- Provide consistent, project-agnostic guidance that can be reused across multiple repositories.
- Keep architecture guidance as optional patterns rather than mandatory constraints.
- Allow each project to extend this core with its own overlay.

## Structure
- `core/` reusable entrypoint and versioned instruction packs
- `core/governance/` scope, conflict-resolution, and validation policies (canonical location)

## Usage in a project
Each project that uses this shared core should:
1. Reference `core/AGENT_CORE.md` as the first stable read.
2. Maintain its own project overlay under `<project-root>/{overlay}/`.
3. Keep project-specific instructions (modules, rules, skills, flows) in the project overlay only.
4. Run the project's `sync-core-shared.sh pull` at the start of each AI session.

## Adding a new project
1. Create `<project-root>/{overlay}/AGENT_PROJECT.md`.
2. Update `<project-root>/AGENTS.md` to load this shared core first, then the project overlay.
3. Document any deviations from core patterns in the project overlay.

## Updating the core
1. Draft the proposed change under `core/draft/`.
2. Review and verify it is still project-agnostic.
3. Promote to stable under `core/v1/`.
4. Update `core/CHANGELOG.md`.
5. Run `sync-core-shared.sh push --yes` from the modifying project.
6. Other repositories using this hub should pull on their next session.

## Sync mechanism
Projects consume this core through their local `sync-core-shared.sh` script:
- submodule mode (preferred): sync via `git submodule`
- legacy mode: sync via `rsync`

This GitHub repo is the canonical backup and version history.
See `HUB_GIT_POLICY.md` for isolation rules.
