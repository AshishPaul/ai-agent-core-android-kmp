# AI Core Changelog

## 2026-07-17
- Added reusable skill `v1/skills/instruction/context-freshness.md` — a zero-LLM-token
  context-freshness check for actively-developed repos. Ships a generic, config-driven
  `check-context-freshness.sh` (env-overridable `CONTEXT_MANIFEST` / `CONTEXT_BASELINE`) and a
  `context-manifest.sample.conf` anchor-map template.
- Extended `v1/base/instruction-maintenance.md` with a "context-freshness check" gate that
  complements the reference-integrity (link) check with a content-drift check.

## 2026-07-16
- Promoted reusable governance/patterns from a project overlay into core (project-agnostic):
  - `v1/rules/completion-governance.md` — dual-validation + doc-sync definition of done.
  - `v1/rules/deferral-governance.md` — evaluate-before-defer protocol.
  - `v1/rules/direction-check.md` — 🚦 direction-check + 💡 suggestion mechanism.
  - `v1/rules/git-workflow.md` — epic/branch/commit convention.
  - `v1/architecture/ai-provider-abstraction.md` — interface-first AI/provider layer.
  - `v1/platform/kmp/sqldelight-rules.md` — migration/access/data-preservation guardrails.
- Extended `v1/base/instruction-maintenance.md` with documentation hygiene, a reference-integrity
  check gate, decisions-log hygiene, and a context-retrieval protocol.
- Adopted mount-agnostic path convention (`<core>/`, `<overlay>/`) so references survive any mount
  point (e.g. `.ai/shared/`, legacy `{core}/`).

## 2026-05-16
- Added reusable instruction-maintenance playbook: `v1/base/instruction-maintenance.md`.
- Added new-project bootstrap template: `v1/templates/project-overlay-bootstrap-template.md`.
- Updated `v1/AGENT_CORE_GUIDE.md` with explicit maintenance/bootstrap operations.
- Updated core rules to favor repository-relative paths and architecture-ownership sync updates.

## v1
- Initial reusable core pack for engineering workflow
- Includes KMP, Compose, Ktor, clean architecture, MVI, generic skills, and audits
