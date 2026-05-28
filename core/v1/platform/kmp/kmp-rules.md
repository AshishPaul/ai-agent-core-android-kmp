# Kotlin Multiplatform Rules

- Keep `commonMain` free of platform-specific APIs
- Use `expect/actual` only when platform divergence is real and unavoidable
- Prefer shared business logic over repeated per-platform logic
- Isolate platform glue in the smallest reasonable boundary

## Module guidance
- Common contracts belong in shared modules
- Platform wiring belongs in platform source sets or platform-specific modules
- Avoid leaking platform-specific types across shared boundaries
