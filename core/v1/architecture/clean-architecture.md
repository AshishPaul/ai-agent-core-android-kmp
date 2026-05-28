# Clean Architecture

## Dependency direction
UI -> Domain -> Data -> External systems

## Responsibilities
- UI: rendering, user interaction, transient UI orchestration
- Domain: use cases, repository contracts, domain models
- Data: repository implementations, mapping, integration orchestration
- External: network, storage, third-party providers, platform services

## Rules
- UI must not call repositories directly
- Domain should stay free of platform and transport details
- Data implements domain contracts
- Mapping should happen near boundaries
