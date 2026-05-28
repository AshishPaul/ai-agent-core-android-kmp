# Koin Rules

- Wire dependencies at composition roots and module boundaries
- Keep DI modules small and intention-revealing
- Prefer constructor injection in implementation classes
- Avoid hidden service locator style access from deep inside logic classes
- When changing wiring, explain which module owns the dependency
