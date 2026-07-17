# Adopting the Context-Freshness Check (per-project runbook)

Copy-paste steps to add the zero-LLM-token context-freshness check to a project that uses this
shared core. Works for both layouts — substitute the overlay/scripts paths for your repo:

| | New layout | Legacy layout |
|---|---|---|
| overlay root | `.ai/project/` | `ai/projects/<slug>/` |
| scripts dir | `.ai/scripts/` | `ai/scripts/` |
| shared core | `.ai/shared/core/` | `ai/core-shared/` |

Below uses the **new layout**; swap paths if you're still on the legacy one.

## 1. Get the skill into your project's core mirror
- **Local rsync-mirror projects** (core mirrored from a local hub, `.ai/` git-excluded):
  ```bash
  AI_LOCAL_CORE_MIRROR_DIR="$PWD/.ai/shared/core" .ai/scripts/sync-core-shared.sh pull
  ```
- **Submodule projects** (core is a committed git submodule): `.ai/scripts/sync-core-shared.sh pull`
  (or copy the files directly if the hub isn't pushed yet).

This lands `v1/skills/instruction/{context-freshness.md, check-context-freshness.sh, context-manifest.sample.conf}`.

## 2. Install the scripts into your scripts dir
```bash
# Generic, project-agnostic tooling (single source of truth in the core):
cp .ai/shared/core/v1/skills/instruction/scripts/*.sh .ai/scripts/
cp .ai/shared/core/v1/skills/instruction/check-context-freshness.sh .ai/scripts/
chmod +x .ai/scripts/*.sh
```
Re-run this after every `sync-core-shared.sh pull` so the generic scripts stay identical across
repos. The **overlay-owned** scripts (`generate-quickstart-map.sh`, `validate-instructions.sh`,
`sync-core-shared.sh`, `regen-directory-tree.sh`) are project-specific — keep and adapt those
locally; see `scripts/README.md` in the core for the split.
The script is config-driven; manifest/baseline paths are env-overridable
(`CONTEXT_MANIFEST`, `CONTEXT_BASELINE`). Defaults: `.ai/project/context/context-manifest.conf`
and `.ai/project/context/.context-baseline`. If your context lives elsewhere (e.g. `docs/`),
either edit those two defaults in your copy or export the env vars.

## 3. Author the anchor map
Create `context-manifest.conf` next to where you keep context. One `topic = <path-regex>` per
context doc, pointing at the SOURCE files whose change would make that doc stale. Keep it small and
high-signal. Start from `.ai/shared/core/v1/skills/instruction/context-manifest.sample.conf`, or the
**multi-module KMP starter** below (adjust module/package names to your repo):

```conf
# Multi-module KMP starter (composeApp / core / ui with commonMain/androidMain/iosMain)
project        = (^|/)settings\.gradle\.kts$|(^|/)libs\.versions\.toml$|(^|/)build\.gradle\.kts$|(^|/)build-logic/.*\.kt$
modules        = (^|/)settings\.gradle\.kts$|(^|/)build\.gradle\.kts$
di             = /di/.*\.kt$|Module\.kt$
storage        = \.sq$|Database\.kt$|/dao/.*\.kt$|Dao\.kt$|DataStore.*\.kt$
networking     = (Api|Client|Ktor|Realtime|Socket|Service).*\.kt$|TrustManager.*\.kt$
ui             = (^|/)ui/.*\.kt$|Screen\.kt$|/composeResources/
error-handling = Resource\.kt$|Result\.kt$
```
Name each `topic` to match the context doc it guards (e.g. `di` → `.../context/di.md` or
`docs/architecture/di.md`).

## 4. Write the initial baseline
```bash
.ai/scripts/check-context-freshness.sh update
```

## 5. Wire the session-start step into your instruction docs
- In `AGENTS.md`, add a short "Context Freshness" section: on session start run
  `.ai/scripts/check-context-freshness.sh`; if STALE, name the drifted topics, ask the user to
  confirm, re-scan only those, update the docs, then run `update`.
- If present, add the same step to `context-pointers.md` and `session/INDEX.md`, plus a convention:
  "on context edit → run `check-context-freshness.sh update`."

## 6. Verify
```bash
.ai/scripts/check-context-freshness.sh status      # expect: CONTEXT FRESH
# quick STALE test: create a throwaway .kt matching a topic regex, run status, then delete it
```

## Notes
- The baseline is portable (content hashes), so **commit it** in repos that commit their AI system
  so all clones share the "last verified" point.
- Tune `context-manifest.conf` if a topic drifts without being flagged (too narrow) or flags on
  irrelevant edits (too broad) — that one file is the only knob.

