# A scheduled task's prompt only says "Follow <runbook>.md"

**The line for your CLAUDE.md:** "A scheduled task's prompt contains one instruction: follow a named runbook file in the repo. The rules, steps and limits live in that file, under version control. To change how a job behaves, edit the runbook, never the prompt. Every recurring job has one row in the jobs list naming its runbook and its owner, and a rule change is sent to every affected owner, who must confirm they have seen it."

**Why:** Rules that live inside a prompt are invisible to everyone but whoever created the task, can't be reviewed, and drift away from what the repo says. We had a dozen recurring jobs, and every rule change meant hunting for which prompt held an old copy. With a one-line prompt, a rule change is one edit to one file, plus a message to each owner so nobody keeps working from memory. A task whose prompt still carries its own rules is marked "convert" in the jobs list.

**What it looks like:** Good: the prompt reads "Follow `runbooks/weekly-report.md`." and the runbook holds the steps, the limits and the stop conditions. Bad: a prompt with eight paragraphs of rules and no runbook behind it.

Your `docs/jobs.md` lists every job with its runbook.

See lesson 20, `../lessons/20-one-place-for-each-fact.md`, and lesson 08, `../lessons/08-handoffs-need-ids.md`.
