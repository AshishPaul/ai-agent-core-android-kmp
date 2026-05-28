# Compose Multiplatform Rules

- Prefer stateless composables
- Hoist state to the ViewModel
- Keep business logic out of composables
- Render from immutable UI state
- Use one-shot effects for navigation, snackbar, and transient actions

## UI shaping
- Stable state -> `UiState`
- One-time action -> `UiEffect`
- User action -> event or function on ViewModel

## Caution
- Avoid long imperative branches directly in UI code when the state model can express the modes more clearly
