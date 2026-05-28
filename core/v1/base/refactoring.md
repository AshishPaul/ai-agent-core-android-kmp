# Refactoring Guidelines

## Definition
Refactoring means improving structure without intentionally changing behavior.

## Default process
1. Identify the smell or maintenance cost
2. Confirm the desired behavior
3. Make one structural change at a time
4. Validate behavior after each step

## Common triggers
- Duplication
- Unclear ownership
- Layer boundary leaks
- Overloaded classes
- Unclear naming
- Repeated conditional logic that should become a strategy or abstraction

## Guardrails
- Avoid changing public contracts unless required
- Avoid broad package moves without a migration plan
- Do not silently change architecture direction during a small task
