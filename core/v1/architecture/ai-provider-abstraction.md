# AI / Provider Abstraction Layer (reusable pattern)

Optional architecture pattern for apps that call AI or other swappable providers (cloud model,
rules engine, on-device model, external API). Adopt it in a project overlay if relevant.

## Principle: depend on interfaces, not providers
- Define capability **interfaces** in the shared/domain layer (e.g. a parser, a categorizer, an
  insight/generator, a recommender).
- Concrete providers implement those interfaces (e.g. `Cloud*`, `Rules*`, `Local*`).
- UI/ViewModels/UseCases call the **interface only** — never a concrete provider directly.

## Provider selection
- Route through a single selector/factory that picks an implementation per feature
  (e.g. priority order: rules → cloud → local fallback).
- Keep provider-specific concerns (prompts, endpoints, model IDs, request shape) isolated inside
  that provider's implementation file.

## Cost / quota discipline
- Prefer cheaper strategies first (local rules, prompt/context engineering) over more calls.
- If a change increases paid/quota'd call frequency per user action, raise a **🚦 Direction Check**.

## Learning / correction capture (optional but recommended)
- If the product improves from user corrections, persist every correction (diffs, aliases,
  canonical mappings) so it can feed prompts now and train local models later. Treat "save that
  skips correction capture" as incomplete.

## Testability payoff
- Interfaces make providers mockable; selection logic and fallbacks become unit-testable without
  network or device access.

