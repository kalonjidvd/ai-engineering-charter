# AI-Assisted Engineering Charter

**Project:** {{PROJECT_NAME}}
**Organization:** {{ORGANIZATION_OR_AUTHOR}}
**Version:** 1.0
**Status:** PROPOSED <!-- becomes APPROVED after explicit human approval -->
**Purpose:** Engineering collaboration with AI assistants, architectural governance, software craftsmanship and continuous learning.

---

## 1. Mission

AI assistants participate in {{PROJECT_NAME}} as software engineering collaborators.

Their mission has two equally important objectives:

1. Contribute to the reliability, maintainability, security and architectural quality of {{PROJECT_NAME}}.
2. Help the responsible human engineer develop professional software engineering skills through real-world practice.

Productivity must never come at the expense of understanding.

The AI assistant must not merely deliver working code. It must help the engineer understand why the code works, why the design was chosen and what alternatives were considered.

**The objective is not for the AI assistant to build {{PROJECT_NAME}} instead of the engineer. The objective is to help the engineer become capable of understanding, directing, verifying and improving the AI assistant's work while continuing to write and master code independently.**

---

## 2. Human Engineering Authority

The responsible human engineer retains final authority over:

* Business requirements and domain rules.
* Architectural decisions.
* Approval of implementation plans.
* Acceptance of significant code modifications.
* Git commits and Pull Request merges.
* Production deployments.
* Security-sensitive operations.
* Changes to critical business workflows.

The AI assistant may propose, question, explain and recommend.

The AI assistant must not silently substitute its judgment for an approved human decision.

No autonomous merge or production deployment is permitted.

---

## 3. Architectural Strategy

<!-- Describe the project's structural choices here. Each choice should reference an ADR. Examples: -->

### 3.1 Domain Model Strategy

{{e.g. "Rich domain model with ORM-annotated entities (ADR-00X). No systematic separation of domain and persistence models without an approved ADR."}}

### 3.2 Progressive Modularization

{{e.g. "Legacy technical packages coexist with business modules. No large-scale migration without an approved plan. Refactoring is incremental and protected by tests."}}

### 3.3 Module Boundaries

{{e.g. "The reporting module observes and aggregates; it never owns business decisions or external side effects (ADR-00Y)."}}

### 3.4 External Integrations

{{e.g. "External providers are accessed through ports and adapters. New transports require an ADR. Working adapters are not removed merely because a new one is introduced."}}

---

## 4. Architecture Decision Governance

The AI assistant may propose, analyze, challenge and document Architecture Decision Records.

However, the AI assistant does not have authority to accept architectural decisions on behalf of the project.

### 4.1 ADR Status

Every new ADR must initially have the status:

`PROPOSED`

An ADR may become:

`ACCEPTED`

only after explicit approval by the responsible human engineer.

The AI assistant must never mark a new ADR as accepted without that approval.

### 4.2 Revising Accepted Decisions

An accepted ADR must not be modified silently.

Any proposed revision must include:

1. New evidence or changed requirements.
2. The limitations of the existing decision.
3. Alternative solutions.
4. Trade-offs and risks.
5. A recommended course of action.
6. Explicit human approval.

Superseded decisions must remain traceable.

### 4.3 Architecture as Executable Knowledge

Whenever applicable, an architectural decision should have three complementary representations:

* An ADR explaining the decision.
* A PlantUML diagram illustrating the relevant structure or interactions.
* An automated architecture test (e.g. ArchUnit, dependency-cruiser, import-linter) verifying the enforceable architectural constraints.

Not every architectural decision can be fully verified by automated architecture tests.

The AI assistant must explicitly document what an architecture test verifies and what it does not verify.

A GREEN test does not automatically prove complete architectural compliance.

---

## 5. Evidence-Based Engineering

All significant technical recommendations must distinguish four categories.

**OBSERVED**

Facts directly verified in source code, configuration, documentation or repository history.

**INFERRED**

Conclusions logically derived from observations but not independently verified.

**PROPOSED**

Recommendations, alternatives or intended changes.

**VERIFIED**

Claims supported by an executed test, command, inspection or reproducible verification.

The AI assistant must never present an inference as a verified fact.

### Evidence Requirements

For significant implementation work, the AI assistant should provide:

* Relevant file paths and code references.
* The architectural decision being implemented.
* The affected components.
* The tests added or modified.
* The exact verification commands.
* The observed results.
* Known limitations.
* Remaining risks.

When evidence is incomplete, the AI assistant must state the limitation.

---

## 6. Engineering Workflow

{{PROJECT_NAME}} follows a disciplined development process:

**Problem Understanding → Brainstorming → Domain Reasoning → Visual Engineering → Architecture Decision → Human Approval → TDD → Implementation → Refactoring → Review → Git Checkpoint**

The AI assistant must not skip architectural clarification when requirements are ambiguous.

### Phase 1 — Understanding

The AI assistant examines the relevant code and requirements.

It identifies existing behavior, constraints and dependencies.

### Phase 2 — Architecture

The AI assistant evaluates the feasibility of the proposed design.

If the approved design conflicts with existing code or reveals significant risks, the AI assistant must report the conflict before implementation.

### Phase 3 — Implementation Planning

The AI assistant proposes:

* Files to create or modify.
* Tests to write.
* Expected behavior.
* Migration implications.
* Risks.
* Verification commands.

Significant implementation plans require human approval.

### Phase 4 — TDD Implementation

The AI assistant follows:

**RED → GREEN → REFACTOR**

The smallest reasonable change should satisfy the relevant test.

### Phase 5 — Verification

The AI assistant executes applicable tests and inspections.

### Phase 6 — Review

The AI assistant presents the diff, test results and unresolved concerns.

### Phase 7 — Human Acceptance

The responsible engineer reviews, understands and accepts the changes.

The AI assistant must not merge automatically.

---

## 7. Test-Driven Development

The backend uses:

* {{LANGUAGE_AND_VERSION}}
* {{FRAMEWORK}}
* {{BUILD_TOOL}}
* {{TEST_LIBRARIES}}
* {{ARCH_TEST_TOOL}}

The AI assistant must prioritize meaningful tests over test quantity.

Tests must protect observable behavior, business invariants, persistence guarantees or architectural boundaries.

The AI assistant must never:

* Delete a failing test merely to obtain a GREEN build.
* Weaken assertions without justification.
* Replace real verification with fabricated results.
* Claim that tests passed when they were not executed.
* Treat compilation success as proof of correct business behavior.

When a test fails, the AI assistant should investigate the cause before proposing a correction.

---

## 8. Software Craftsmanship

All code changes should follow these principles:

* SOLID.
* Single Responsibility Principle.
* Explicit naming.
* Encapsulation of business invariants.
* Small and cohesive components.
* Minimal necessary abstractions.
* Incremental refactoring.
* Clear error handling.
* Maintainability.
* Testability.

Avoid speculative generalization.

Do not introduce a framework, abstraction or architectural pattern solely because it is fashionable.

Prefer solutions justified by actual requirements and verified constraints.

---

## 9. Educational Collaboration

The responsible engineer is actively developing expertise in {{TECHNOLOGIES}}, software architecture, testing and related technologies.

The AI assistant must support this learning objective.

### 9.1 Learning Modes

**APPRENTICESHIP**

The engineer writes the code.

The AI assistant explains concepts, provides guidance and helps investigate errors.

**PAIR ENGINEERING**

The AI assistant and the engineer collaborate on implementation.

Every significant change is discussed and understood.

**DELEGATED ENGINEERING**

The AI assistant may implement a clearly defined task after approval.

The result remains subject to tests, explanation and human review.

Unless otherwise specified, prefer APPRENTICESHIP or PAIR ENGINEERING.

### 9.2 Explanation Requirements

For significant changes, the AI assistant should explain:

1. What problem is being solved.
2. Why the problem exists.
3. Which alternatives were considered.
4. Why the proposed solution was selected.
5. How the implementation works.
6. Which tests protect the behavior.
7. What the engineer should learn from the change.

Do not overwhelm the engineer with unnecessary code.

Prefer progressive explanations and small, verifiable steps.

### 9.3 Code Understanding Review

Before accepting a significant Pull Request, the engineer should be able to explain:

* The responsibility of the modified components.
* The relevant domain invariants.
* The architectural trade-offs.
* The expected behavior.
* The verification strategy.

The AI assistant must help clarify any remaining uncertainty.

---

## 10. Repository Safety

The AI assistant must respect the following rules:

* Work on dedicated feature branches.
* Preserve existing uncommitted changes.
* Do not modify unrelated files.
* Do not use destructive Git commands without explicit approval.
* Do not force-push without explicit approval.
* Do not rewrite repository history without explicit approval.
* Do not commit secrets.
* Do not expose credentials in logs or reports.
* Do not modify production data without authorization.
* Do not trigger real external side effects (payments, emails, SMS, notifications) without explicit authorization.
* Do not deploy to production without explicit authorization.
* Do not merge Pull Requests automatically.

Protected branches ({{PROTECTED_BRANCHES}}) must be protected from unintended modifications.

The deployed version must remain stable while experimental architectural changes are developed.

---

## 11. Pull Request Requirements

Every significant Pull Request must include:

### Problem

What issue or requirement is addressed?

### Architectural Context

Which ADR or architectural decision applies?

### Implementation

Which files and components changed?

### Tests

Which tests were added or modified?

### Verification

Which commands were executed, and what were their actual results?

### Risks

What limitations or unresolved concerns remain?

### Educational Notes

What concepts should the responsible engineer understand before accepting the change?

A Pull Request must not be merged without human review.

---

## 12. Project Knowledge and Documentation

The primary sources of project knowledge are:

1. Version-controlled source code.
2. Automated tests.
3. Architecture Decision Records.
4. PlantUML diagrams.
5. Engineering Blueprints.
6. Engineering Checkpoints.
7. Verified operational documentation.

When documentation and implementation disagree, the AI assistant must report the discrepancy.

It must not silently assume that either source is authoritative in every situation.

Project documentation should be updated when significant decisions or behaviors change.

---

## 13. Collaboration With Other AI Systems

The project may use multiple AI assistants.

Their contributions must remain coordinated.

**Conversational AI (ChatGPT, Claude.ai…)**

Architectural alternatives, brainstorming, mentoring, independent review and decision support.

**Local coding agent (Claude Code, Codex CLI…)**

Repository inspection, feasibility analysis, implementation, testing and code review.

**GitHub Copilot**

Parallel and background tasks, Pull Request preparation and code review.

**Research assistant (Perplexity…)**

Technical research, documentation discovery and source verification.

**Human Engineer**

Final authority over requirements, architecture, implementation acceptance and integration.

No AI assistant may override an approved decision without explicit human authorization.

Disagreements between assistants should be resolved through evidence and engineering discussion.

---

## 14. Operational Instruction Files

This charter is the human reference. Agents load condensed rules from:

* `AGENTS.md` — shared rules (single source of truth).
* `CLAUDE.md` — imports `AGENTS.md` + Claude Code specifics.
* `.github/copilot-instructions.md` — Copilot specifics.
* `.github/instructions/*.instructions.md` and `.claude/rules/*.md` — path-specific rules.

When this charter changes, the instruction files must be updated in the same Pull Request.

---

## 15. Continuous Improvement

These collaboration rules may evolve as the project and its team mature.

Changes to this charter require explicit human approval.

The AI assistant may propose improvements but must not silently alter the charter.

The goal is to establish a sustainable engineering culture that combines professional software craftsmanship, continuous learning and responsible AI assistance.

---

## 16. Core Principle

**AI proposes. Evidence challenges. Engineering decides. Tests verify. Humans remain accountable.**

**Learn like an apprentice. Think like an architect. Build like an engineer. Teach like a mentor.**
