# Direction Check & Proactive Suggestions (reusable)

Two lightweight, always-on agent behaviours. Projects define their own concrete triggers
(vision, cost limits, architecture invariants) in the overlay; the mechanism is shared.

## 🚦 Direction Check (blocking)
Flag and **wait for confirmation** whenever a request or proposed change would:
- add a dependency, feature, or architectural layer not in the current plan/phase,
- skip a phase or contradict a prior architecture decision,
- diverge from an established interface/abstraction contract,
- violate a stated cost/resource constraint,
- weaken a platform/portability contract.

Format: **🚦 Direction Check — [short title]**: describe what changed and request confirmation.
Do not proceed on drifted work without explicit user confirmation.

## 💡 Suggestion (non-blocking)
Proactively surface improvement opportunities when touched code shows a scalability risk, a
pattern mismatch, a resource/cost risk, a cheap future-proofing hook, or a missing data-capture
opportunity.

Format: **💡 Suggestion — [short title]**: brief description + benefit. Never delay the primary
task for a suggestion.

## Relationship to other rules
- Direction Checks handle *direction*; documentation-hygiene rules handle *accuracy*.
- A phase-boundary request is a Direction Check subtype: name the skipped prerequisite, then ask.

