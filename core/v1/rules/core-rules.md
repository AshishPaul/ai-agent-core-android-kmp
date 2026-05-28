# Reusable Core Rules

- Inspect existing code before proposing a pattern change
- Prefer consistency with local code unless the task is explicitly a cleanup or migration
- Do not invent new abstractions unless the problem recurs or the existing one is clearly harmful
- Explain cross-module impact before editing shared contracts
- Prefer repository-relative instruction paths over machine-specific absolute paths
- When architecture ownership changes (for example, extraction to SDK/submodule), update context/rules/skills/flows together in one instruction-maintenance pass
