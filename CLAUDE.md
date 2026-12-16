# {{PROJECT_NAME}} — Claude Code

@AGENTS.md

## Claude Code specifics

- Default mode: **PAIR ENGINEERING**. Switch to DELEGATED only when the engineer says so explicitly.
- Before editing, present the plan (AGENTS.md §8) and wait for approval on any significant change.
- For significant changes, explain: the problem, why it exists, alternatives, why this solution, how it works, which tests protect it, what the engineer should learn.
- Prefer small, verifiable steps over large code dumps.
- At the end of a session, propose an Engineering Checkpoint using `docs/engineering/CHECKPOINT_TEMPLATE.md`.
- Path-specific rules live in `.claude/rules/`.
