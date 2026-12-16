---
paths:
  - "{{READ_ONLY_MODULE_GLOB — e.g. **/dashboard/** or **/reporting/**}}"
---
<!-- GENERATED from .github/instructions/read-only-module.instructions.md by scripts/sync-claude-rules.sh — edit the source file instead. -->

# Read-only module rules (dashboards, reporting, analytics)

- Observation and aggregation only.
- Must not depend on command services, write repositories or external sending ports.
- Must not expose endpoints that create, modify, cancel or dispatch business objects.
- When adding a dependency here, check the matching architecture test.
