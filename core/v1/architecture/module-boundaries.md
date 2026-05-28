# Module Boundary Guidance

- Contracts should point inward toward stable abstractions
- Implementations should depend outward on integration details
- Do not leak DTOs, storage models, or platform types across stable boundaries
- Shared modules should stay intentionally small and reusable where possible
