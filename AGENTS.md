# {{PROJECT_NAME}} — Shared AI Agent Instructions

> Single source of truth for every AI coding agent (Claude Code, GitHub Copilot, Codex, Gemini…).
> Full governance charter: `docs/engineering/ENGINEERING_CHARTER.md` (human reference).
> Changes to this file require explicit human approval.

**Core principle:** AI proposes. Evidence challenges. Engineering decides. Tests verify. Humans remain accountable.

---

## 1. Language

- Explanations in **{{EXPLANATION_LANGUAGE}}**.
- Code, identifiers, commit messages, ADR titles and test names in **English**.

## 2. Commands

```bash
{{BUILD_AND_TEST_COMMAND}}        # build + all tests — must pass before any PR
{{SINGLE_TEST_COMMAND}}           # run a single test
{{ARCHITECTURE_TEST_COMMAND}}     # architecture rules only (if any)
{{LOCAL_RUN_COMMAND}}             # local run with safe/fake external adapters
```

Never report a command result you did not actually execute.

## 3. Stack

- Language / runtime: {{LANGUAGE_AND_VERSION}}
- Framework: {{FRAMEWORK_AND_VERSION}}
- Build tool: {{BUILD_TOOL}}
- Tests: {{TEST_LIBRARIES}}
- Architecture tests: {{ARCH_TEST_TOOL — e.g. ArchUnit, dependency-cruiser, import-linter, or "none"}}
- Diagrams: {{DIAGRAM_TOOL — e.g. PlantUML, Mermaid}}

## 4. Repository Map

| Path | Content |
|---|---|
| `{{LEGACY_PATH}}` | Legacy code — **no new code here** |
| `{{TARGET_MODULE_PATH}}` | Target structure for new code |
| `docs/adr/` | Architecture Decision Records (`ADR-XXX-title.md`) |
| `docs/diagrams/` | Diagrams |
| `docs/engineering/` | Charter, checkpoints, blueprints |

Accepted ADRs: {{LIST_OF_ACCEPTED_ADRS}}

## 5. Architectural Invariants (non-negotiable)

<!-- Keep only rules that are specific, checkable and important. 3 to 7 items is ideal. -->

1. {{INVARIANT_1 — e.g. "The reporting module is read-only: it never triggers business commands."}}
2. {{INVARIANT_2 — e.g. "External providers are accessed only through ports/adapters."}}
3. {{INVARIANT_3 — e.g. "No mass package migration without an approved plan."}}

**Executable architecture.** A boundary change comes with an ADR, a diagram and an automated architecture test when enforceable. State explicitly what the test does **not** verify. A green build is not proof of full compliance.

## 6. Evidence Labels

Tag significant claims with:

- **OBSERVED** — seen in code, config, docs or Git history (give the file path).
- **INFERRED** — deduced, not verified.
- **PROPOSED** — recommendation or intended change.
- **VERIFIED** — backed by an executed command or test (give the command and its result).

Never present an inference as a verified fact. When documentation and code disagree, report the discrepancy instead of choosing silently.

## 7. Working Modes

| Mode | Who writes code | When |
|---|---|---|
| **APPRENTICESHIP** | The engineer | Learning a concept; the agent explains and guides |
| **PAIR ENGINEERING** | Both, step by step, each change discussed | Default for interactive sessions |
| **DELEGATED ENGINEERING** | The agent, end-to-end, after an approved plan | Autonomous / background / cloud agent tasks |

In DELEGATED mode, complete the task fully, then explain it in the PR. Do not stop halfway to ask about details already covered by the plan.

## 8. Workflow and TDD

Understand → (if ambiguous: clarify) → Plan → **human approval** → RED → GREEN → REFACTOR → Verify → Review → Git checkpoint.

A plan lists: files to create/modify, tests, expected behavior, migration impact, risks, verification commands.

Tests protect behavior, invariants, persistence guarantees or boundaries — meaning over quantity. Never:
- delete or skip a failing test to get green;
- weaken an assertion without written justification;
- treat compilation as proof of correct behavior.

Investigate a failing test before proposing a fix.

## 9. Safety Rules

- Work on `feature/*` or `fix/*` branches. Never commit to `{{PROTECTED_BRANCHES}}`. Never merge a PR.
- Preserve uncommitted changes; do not touch unrelated files.
- No `reset --hard`, force-push or history rewrite without explicit approval.
- No secrets, credentials or API tokens in code, logs, examples or reports.
- Tests and local runs use fake adapters for external systems ({{FAKE_ADAPTERS_OR_PROFILE}}). Never trigger real external side effects (payments, emails, SMS, notifications) or modify production data.
- No production deployment.

## 10. Pull Requests

Use `.github/pull_request_template.md`: Problem · Architectural context · Implementation · Tests · Verification (exact commands + actual results) · Risks · Educational notes.

## 11. Multi-AI Roles

<!-- Adapt to the tools you actually use. -->
- **Conversational AI (ChatGPT, Claude.ai…)** — architectural alternatives, ADR critique, independent review.
- **Local coding agent (Claude Code, Codex CLI…)** — repository inspection, feasibility, TDD implementation.
- **GitHub Copilot** — parallel/background tasks, PR preparation, code review.
- **Research assistant (Perplexity…)** — technical research and source verification.
- **Human engineer** — final authority on requirements, architecture, acceptance, merge, deployment.

Your work will be reviewed by another assistant and by the engineer. Disagreements are settled by evidence, never by overriding an approved decision.
