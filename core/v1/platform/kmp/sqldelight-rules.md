# SQLDelight Rules (reusable, KMP)

Optional guardrails for projects using SQLDelight. Adopt in the overlay if relevant.

## Migrations
- Once a build has shipped to **any** user (including beta/friends), every schema change ships a
  versioned `.sqm` migration — no data loss, no editing shipped schema in place.
- **Dev-phase exception:** while pre-release with no external users and no data to preserve, schema
  may be changed directly in the `.sq` schema and dev data cleared once. The exception ends the
  moment any external user installs a build. Record any use of this exception in the decisions log.

## Access boundary
- All DB access goes through repository interfaces — never direct queries from ViewModels/UI.
- Keep queries named by intent (verb + noun), e.g. `selectAllX`, `insertX`, `updateXField`.

## Data preservation
- Treat raw/source captures as append-only: never delete or overwrite; soft-archive/amend instead.
- Do not add columns speculatively — add when a current, planned need justifies it.

## Platform
- Provide the DB driver via `expect/actual` (platform drivers per target); keep driver creation out
  of common code.

