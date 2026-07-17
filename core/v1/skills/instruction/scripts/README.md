# Instruction tooling — canonical generic scripts

Single source of truth for the **project-agnostic** `.ai/scripts/` helpers. These ship with the
shared core (so every consuming project can pull + install identical tooling) and must stay
**free of any project specifics** (no app names, module names, auth/crypto/domain details).

## What lives here (generic — safe to copy verbatim)
| Script | Purpose |
|---|---|
| `aiw.sh` | Thin wrapper dispatching to the helpers below (`v`, `s`, `q`, `t`, `snap`). |
| `check-instruction-links.sh` | Verifies `.ai/` paths referenced in live docs resolve on disk. |
| `run-audit.sh` | Prints the load-set for a shared-core audit playbook. |
| `snapshot-handoff.sh` | Prints a session handoff snapshot from `.ai/project/session`. |
| `start-task.sh` | Bootstraps `CURRENT_TASK.md` for a new session. |
| `../check-context-freshness.sh` | Zero-LLM-token context-freshness gate (lives one level up). |

## What is intentionally NOT here (overlay-owned)
These encode **project policy** and legitimately differ per repo, so each project owns its copy
under `.ai/scripts/` (seed from a sibling, then adapt):
- `generate-quickstart-map.sh` — the project's task-type → doc map (e.g. which context/skill files
  to read for auth, UI, data). Necessarily project-specific.
- `validate-instructions.sh` — structural validation plus **project-specific guards** (e.g. stale
  path patterns, "no top-level `docs/`" vs "context lives in `docs/`"). Layout-dependent.
- `sync-core-shared.sh` — the bootstrap sync tool; must exist before the first `pull`, and its
  defaults (hub path / distribution mode) are repo-specific. Keep it project-local.
- `regen-directory-tree.sh` — walks the repo's own module/source layout; inherently per-repo.

## Install / refresh into a project
```bash
# from the repo root, after a core pull:
cp .ai/shared/core/v1/skills/instruction/scripts/*.sh .ai/scripts/
cp .ai/shared/core/v1/skills/instruction/check-context-freshness.sh .ai/scripts/
chmod +x .ai/scripts/*.sh
```
Re-run after every `sync-core-shared.sh pull` to keep the generic tooling identical across repos.

