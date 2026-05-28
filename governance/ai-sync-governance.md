# AI Sync Governance

This policy defines how shared AI core instructions are synchronized across repositories.

## Canonical hub
- Canonical hub directory: `$AI_CANONICAL_HUB_DIR` (set per machine; default configured in each project's `sync-core-shared.sh`)
- Shared core source of truth: `<hub>/core/`
- Shared governance source of truth: `<hub>/governance/`

## Repository-local mirrors
Each project keeps a local execution mirror at:
- `<repo>/ai/core-shared/`

Agents execute from the local mirror, not directly from hub paths.

## Mandatory sync protocol
### On session start
Run:
```bash
ai/scripts/sync-core-shared.sh pull
```

### After editing any `ai/core-shared/` file
Run:
```bash
ai/scripts/sync-core-shared.sh push --yes
```
Then run:
```bash
ai/scripts/sync-core-shared.sh pull
```

### On explicit user request: "sync shared core"
Agent must automatically run:
1. `ai/scripts/sync-core-shared.sh status`
2. `ai/scripts/sync-core-shared.sh pull`
3. If current repo has local `ai/core-shared/` edits intended for hub: `ai/scripts/sync-core-shared.sh push --yes`
4. Final `ai/scripts/sync-core-shared.sh status` verification

## Conflict handling
If status shows drift in both directions:
1. Pull from hub first.
2. Re-apply intended local changes.
3. Push to hub.
4. Ask sibling repos to pull.

Never force-delete or overwrite unknown drift without explicit user confirmation.

## Git tracking mode model
Shared sync behavior is the same for all projects; git handling differs by project overlay policy.

Supported modes:
- `tracked` — repo tracks `ai/` changes in git (personal projects)
- `local_only` — repo ignores `ai/` in git (office/local execution projects)

Each project overlay must define its mode in a local policy file under `ai/projects/<slug>/rules/`.

## Agent reporting requirements
After any sync action, report:
- command(s) run
- whether push occurred
- whether sibling repos should pull
- final status outcome

