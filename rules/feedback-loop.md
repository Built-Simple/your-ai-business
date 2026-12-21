# Any workflow below about 95% success needs a feedback loop

**The line for your CLAUDE.md:** "State a predicted success rate for every new workflow. If it's below about 95%, it needs a feedback loop: the metric, where the data is stored, how often it is read, and what the data is allowed to change. A loop that collects data nothing acts on counts as no loop. Start with manual changes, and log what changed and why."

**Why:** Agents are imperfect at many jobs they are useful at. A workflow that works 40 to 80 percent of the time is still worth running, but only if something pushes it higher. Two kinds of loop work: a person's marks (good, needs work, no) and real-world signals (views, clicks, replies, bounces). Near-100% workflows such as email sorting need only failure alerts.

**What it looks like:** Good: weekly, a script summarizes the owner's marks on drafts by version, and one line of the prompt changes, logged with its cause. Bad: a sheet of numbers nobody reads.

Five steps: collect one metric, store it with the version that made it, review on a fixed cadence, change one thing at a time, re-measure against the previous batch. If it didn't move, revert and record that. The owner approves changes; 95% is our rule of thumb, not a standard. A loop with no change logged in 60 days is dead. For cold email, set up open, reply, bounce and spam tracking before volume goes up.
