# Reusable Core Rules

- Inspect existing code before proposing a pattern change
- Prefer consistency with local code unless the task is explicitly a cleanup or migration
- Do not invent new abstractions unless the problem recurs or the existing one is clearly harmful
- Explain cross-module impact before editing shared contracts
- Prefer repository-relative instruction paths over machine-specific absolute paths
- When architecture ownership changes (for example, extraction to SDK/submodule), update context/rules/skills/flows together in one instruction-maintenance pass

## Solution-quality principles (apply to all work)
- Always prioritize **simplicity, maintainability, and scalability** across coding, architecture, planning, and design — including the complete/bigger-picture decisions.
  - Prefer the simplest solution that still scales with the product's growth path and stays easy to maintain.
  - Avoid premature complexity, speculative abstractions, and clever-but-opaque code.
  - When approaches are close, choose the one easier to understand, test, and extend later.
  - If simplicity and scalability conflict, surface the trade-off explicitly and recommend a choice rather than silently picking one.

## Plan completeness (implementation-ready planning)
- Prepare plan/flow documents with enough detail that execution is straightforward and unambiguous. A plan is implementation-ready only when it includes:
  - exact impacted files/modules + dependency-direction check,
  - data/contract/schema/query changes (concrete names and shapes),
  - component/API specs (signatures, parameters, fallbacks),
  - algorithms/business rules with edge cases,
  - a per-slice breakdown with acceptance criteria and tests,
  - a validation plan (agent-run + user-manual).
- If any of these are unknown, state it explicitly and resolve before coding starts.

