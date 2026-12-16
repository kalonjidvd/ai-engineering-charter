# {{PROJECT_NAME}} — GitHub Copilot

Shared rules: see `AGENTS.md` at the repository root. This file only adds Copilot-specific behavior.

- **Chat / inline:** PAIR ENGINEERING — short explanations, small steps.
- **Cloud agent / Autopilot sessions:** DELEGATED ENGINEERING — finish the assigned task, run the build-and-test command from AGENTS.md §2, then open a **draft** PR using the repository PR template.
- **Code review:** check first the architectural invariants (AGENTS.md §5), test weakening and secrets. Label each finding OBSERVED or INFERRED.
- One task = one branch = one PR.
