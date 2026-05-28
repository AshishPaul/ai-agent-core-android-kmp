# Hub Git Policy

This document defines the rules for how this repository is used and how it stays isolated
from the projects that consume it.

## What this repo is
A shared AI instruction core for Android/KMP projects.
It contains reusable agent guidance, governance policies, coding rules, skills, templates, and audits.
It does not contain any project-specific instructions, code, or configuration.

## How projects consume it
Each project maintains a local mirror at `<repo>/ai/core-shared/` using:
```bash
ai/scripts/sync-core-shared.sh pull   # fetch latest from hub
ai/scripts/sync-core-shared.sh push --yes  # contribute edits back to hub
```

The sync mechanism is rsync-based (local filesystem to local filesystem).
This repo on GitHub is an additional backup and version history for the hub.
It is NOT used as a git remote by any project's sync script.

## Strict isolation rules
1. **Do not add this repo as a git submodule in any project repository.**
2. **Do not add this repo as a git subtree in any project repository.**
3. Projects must sync only via the `sync-core-shared.sh` rsync script.
4. This repo must never contain project-specific data (names, endpoints, module paths, credentials).
5. Office/enterprise project repos must never reference this GitHub URL in their git history.

## Contributing
Any project may contribute improvements back to this hub:
1. Edit local `ai/core-shared/` in your project.
2. Run `ai/scripts/sync-core-shared.sh push --yes`.
3. The hub local directory is updated.
4. Commit and push to this GitHub repo manually from the hub directory.

## GitHub URL
`https://github.com/AshishPaul/ai-agent-core-android-kmp`

