---
paths:
  - "{{INTEGRATIONS_GLOB — e.g. **/integration/** or **/adapters/**}}"
---
<!-- GENERATED from .github/instructions/external-integrations.instructions.md by scripts/sync-claude-rules.sh — edit the source file instead. -->

# External integration rules (payments, email, SMS, third-party APIs)

- Every external system is accessed through a port (interface) and an adapter (implementation).
- A new transport or provider requires an ADR. Never remove a working adapter just because a new one is added.
- Keep separate: connectivity, commercial/quota limits, and delivery/status tracking.
- Tests and local runs use a fake adapter; never call a real provider.
- Never log credentials, tokens or personal data (phone numbers, emails) in clear.
- Propose an architecture test rule when a new port or adapter is introduced.
