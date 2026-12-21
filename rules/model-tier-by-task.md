# Pick the model tier by task, and check a downgraded task the next day

**The line for your CLAUDE.md:** "Choose the cheapest model that can do the task: a small model for lookups, counts and mechanical checks; a mid model for builds and renders; the large model for reviews and safety-sensitive code. After you move a task to a smaller model, read its output the next day for misfiles, missed items and bad drafts, and move it back if it slipped."

**Why:** A shared weekly plan runs out. At one point the owner was well into the week and asked the agents to try the small model for jobs it could do. Two scheduled jobs (inbox sorting, to-do intake) were switched, with a note to check their results the next morning. This is a trial, not a proven saving: we did not measure a quality difference, so the next-day check is the safeguard.

**What it looks like:** Good: a small model counts files and writes the daily report; a large one reviews the code that handles customer data. Bad: the large model sorting the inbox, or a small one deciding what gets published.

Put the tier on each task (a `Model:` line in `todo/`, mid by default). Decisions about what is published or sent stay on a stronger tier.
