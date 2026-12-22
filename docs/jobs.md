# Jobs

What is running now, who owns it, and when it last proved itself. One row per job. A job with no recent evidence is
"last known", not "running".

| Job | What it does | Owner | Started | Due / schedule | Evidence of last good run | Status |
|---|---|---|---|---|---|---|
| nightly-backup (example) | Copies `memory/` and `docs/` to the second disk | agent | 2027-02-01 | daily 02:00 | `/backup/latest` dated 2027-03-01 02:00 | running |
| newsletter-draft (example) | Writes the weekly newsletter draft | agent | 2027-03-01 | Fri 09:00 | none yet | not yet run |

## Rules

- **A job's prompt only says "Follow `<runbook>`".** The rules live in the runbook in git, not in the scheduler's prompt. A job whose prompt still holds its own rules is marked `convert` in the table. Add a "Runbook" column to the table, and when a rule changes, tell each affected owner and have them confirm. See [the rule](../rules/scheduled-task-prompt.md).
- **Evidence, not intent.** "Running" needs movement since the last look: a timestamp, a file, a changed counter.
- **Give every job a due time.** An overdue job is a flag, not a surprise.
- **A job a worker runs in the background dies when the worker ends.** Long jobs run on a timer.
- Remove a row only when the job is gone; mark it `retired <YYYY-MM-DD>` first.
