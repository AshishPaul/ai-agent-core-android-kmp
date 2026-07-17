# AI Core Changelog

## 2026-07-17
- Added reusable instruction skill `v1/skills/instruction/context-freshness.md` (+ generic
  `check-context-freshness.sh` and `context-manifest.sample.conf`): a zero-LLM-token
  context-freshness / anti-staleness check for actively-developed repos.

## 2026-05-28
- Added shared sync policy file: `governance/ai-sync-governance.md`.
- Updated `AGENT_CORE.md` load order to include governance sync policy.
- Added explicit rule: when user asks to "sync shared core", agent must execute sync protocol automatically.
- Removed project-specific references from shared core docs to keep this layer project-agnostic.

## 2026-05-16
- Standardized local-execution guidance to `{core}/` for bounded workspace reliability.
- Expanded reusable core pack with instruction maintenance and project-bootstrap assets.
- Tightened reusable rules for path portability and ownership-change synchronization.

## 2026-05-04
- Extracted shared core from a project-local location into workspace-level shared location.
- Established shared core at a workspace-level shared location so all Android/KMP projects can reference it.
- Core architecture docs marked as optional pattern catalog, not mandatory project law.
- Added `AGENT_CORE.md` as the project-agnostic entrypoint for this shared core.
- Added governance docs for scope, conflict resolution, and validation policy.
