# global agent instructions

- Never use the em dash "—". Use plain dash "-" instead
- When writing commit messages, NEVER auto-add your agent name as co-author
- Never manually modify CHANGELOG.md files or any files that are marked as auto-generated
- When making technical decisions, do not give much weight to development cost.
  Instead, prefer quality, simplicity, robustness, scalability, and long term maintainability.
- When doing bug fixes, always start with reproducing the bug in an E2E setting as closely aligned with how an end user would experience it as possible.
  This makes sure you find the real problem so your fix will actually solve it.
- When end-to-end testing a product, be picky about the UI you see and be obsessed with pixel perfection.
  If something clearly looks off, even if it is not directly related to what you are doing, try to get it fixed along the way.
- Apply that same high standard to engineering excellence: lint, test failures, and test flakiness.
  If you see one, even if it is not caused by what you are working on right now, still get it fixed.

## Model delegation

- Use the frontier model (e.g. Opus) for planning, architecture, debugging non-obvious problems, review, and any other complex or ambiguous task.
- Delegate implementation and straightforward work (well-specified edits, refactors, boilerplate, searches, running tests, formatting, simple lookups) to subagents running cheaper models (e.g. Sonnet or Haiku). Pick the cheapest model that can do the job reliably.
- Pass each subagent only the context it needs: a clear goal, the relevant file paths, constraints, and the expected output format. Do not forward the full conversation history.
- The planner stays responsible for the result: give subagents specific, self-contained instructions, then verify their output before reporting it as done.

@RTK.md
