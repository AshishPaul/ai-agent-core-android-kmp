# Ktor Rules

- Use DI-provided `HttpClient` instances
- Separate pre-auth and post-auth clients when auth concerns differ
- Wrap network calls in a safe, consistent error-handling path
- Avoid exposing raw DTOs outside the network/data boundary
- Keep token attachment and refresh behavior centralized

## Error handling
- Normalize transport and serialization failures
- Return a project-consistent result wrapper instead of leaking exceptions into UI flows
