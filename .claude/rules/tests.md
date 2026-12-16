---
paths:
  - "{{TEST_GLOB — e.g. **/src/test/** or **/*.test.ts}}"
---
<!-- GENERATED from .github/instructions/tests.instructions.md by scripts/sync-claude-rules.sh — edit the source file instead. -->

# Test rules

- Test names describe behavior, e.g. `should_reject_order_when_stock_is_insufficient`.
- One behavior per test; Given / When / Then structure.
- Mock only at module boundaries (external systems, I/O), not internal collaborators.
- Never delete, disable or weaken a failing test to get green.
- Persistence tests verify your guarantees (constraints, mappings, queries), not the framework itself.
