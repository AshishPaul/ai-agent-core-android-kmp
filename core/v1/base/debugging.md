# Debugging Guidelines

## Approach
- Reproduce first
- Narrow the failure boundary
- Verify assumptions with code, logs, or tests
- Fix the root cause, not just the symptom

## Preferred order
1. Confirm expected vs actual behavior
2. Identify the layer where behavior diverges
3. Inspect adjacent mapping, state, and lifecycle code
4. Patch the cause
5. Add a focused test or verification note when possible

## Anti-patterns
- Guessing based on a single stack trace
- Editing multiple layers without isolating the failure
- Introducing speculative cleanup during urgent bug fixes
