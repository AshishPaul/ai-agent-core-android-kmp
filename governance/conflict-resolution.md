# Conflict Resolution Policy

Apply instructions in this priority order:
1. Explicit user request
2. Project overlay stable files
3. Shared core stable files
4. Same-layer session files for temporary active-task context
5. Draft files only when explicitly reviewed or opted into

## Additional rules
- If project reality conflicts with a core pattern, prefer the project overlay.
  - If a core improvement is discovered, record it in `ai/core-shared/draft/` (local) and promote to hub with `aiw s push --yes` after confirmation.
- Drafts never silently replace stable guidance.
- Architecture disagreements must be surfaced explicitly; do not silently guess.

