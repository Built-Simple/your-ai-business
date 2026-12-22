# 61. Use many agents only for work that can run in parallel

**The lesson:** Give sequential work to one capable agent with a progress file. Use several agents only when the work splits into independent pieces, and have a different kind of model check the result.

**Why:** In October 2026 we were handed a research report on multi-agent systems. We have not verified its figures, so treat these as reported, not confirmed. It said a large study (hundreds of setups) found that adding agents helped parallel tasks (one finance task gained about 80%) but hurt step-by-step planning tasks, where every multi-agent setup lost roughly 40 to 70%. It also said teams cost several times more tokens than one agent, and that once one agent already scores well, more agents add little. Two more findings fit our own experience. Agents on the same model tend to make the same mistake together, so a second copy of the same model is a weak checker. And a worker that holds one decisive fact often doesn't mention it unless asked.

**How to apply:**
- Before you split work, ask: can the pieces run without waiting on each other? If not, use one agent and a progress file.
- Make every worker's report include what surprised it, what contradicts the plan, and how sure it is. Have the coordinator ask for these outright.
- Check work with a different model family from the one that produced it, and keep cheap free checks (tests, link checks, file sizes) in front of any model review.
- Measure a task on one agent before you parallelize it.

**Example:** Reviewing forty files in parallel is a fit. Applying the fixes is not: one agent applies them in order.

**See also:** [7. One task per worker](07-one-task-per-worker.md) and [method/one-agent-or-many.md](../method/one-agent-or-many.md).
