# Testing Principles

- Prefer tests near the behavior being changed
- Use `commonTest` for shareable KMP logic where practical
- Add tests for business logic and mappers before testing UI rendering details
- Favor focused tests over large scenario tests unless the flow is integration-heavy
- When no test harness exists for the touched code, document the intended manual verification steps
