# MVI-like UI Pattern

## Components
- `UiState` for persistent screen state
- `UiEffect` for one-time actions
- ViewModel for orchestration
- Use cases for business operations

## Flow
User intent -> ViewModel -> UseCase -> Repository -> Result -> State/Effect

## Rules
- UI reads state and renders
- UI does not own business decisions
- Effects must not be used as persistent state
