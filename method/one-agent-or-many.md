# One agent or many

Last checked: 2026-12-22. The figures below come from a report we were given in October 2026 and did not verify. Check the primary sources before you rely on a number.

**The short version:** the default is one capable agent. Add more only for a reason you can name.

## Three good reasons to use more than one agent

1. **Parallel work.** The pieces don't wait on each other (review forty files, research twenty topics).
2. **Protecting context.** A worker reads a lot and returns a short summary, so the main chat stays small.
3. **A different checker.** One agent produces and a different model family verifies.

## When to stay with one

- **Step-by-step work** where each step needs the last (a plan, a refactor). The report said every multi-agent setup it tested lost on this kind of work. Use one agent with a progress file.
- **Cheap or small jobs.** Teams cost several times the tokens of one agent.

## Shape and cautions

- **One coordinator and many workers** was the safest shape in the report. Independent agents amplified each other's errors the most. Treat that ranking as descriptive, not proven.
- **Same-model copies fail together.** Many identical agents picked the same names, made the same choices, and agreed with each other's mistakes. For breadth, vary the model family or the approach.
- **Ask for surprises.** A worker holding one decisive fact often doesn't report it. Every report carries what surprised it, what contradicts the plan, and a confidence.
- **A separate checker beats self-checking.** No agent should edit its own rules and then judge the result.
- **A brief for each handoff:** the goal, how you'll know it's done, which files it may change, and a budget. One writer per file.

## What we do

Review in parallel, apply fixes in order, check with another model family. The lesson: [61. Use many agents only for work that can run in parallel](../lessons/61-use-many-agents-only-for-parallel-work.md).
