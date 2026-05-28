# Error Handling Philosophy

- Normalize errors before they hit the UI layer
- Preserve useful error detail without leaking transport-specific noise unnecessarily
- Reserve exceptions for exceptional control flow boundaries
- Prefer user-meaningful messages or typed error models over raw backend text when feasible
