Format: build recipe v1

# A job that runs by itself, on a timer you can see

**For:** anyone | **Time:** 3 minutes | **Cost:** $0 | **Needs:** no account | **Safety:** 1 |
**Status:** preview

## What you get

A small command, `tools/schedule/schedule`, that makes any job in your folder run by itself (every few minutes, daily,
weekly or monthly) and shows proof that it ran: a time and an exit code per job. It uses your own computer's built-in
scheduler (cron), so it works on a Mac or Linux and needs nothing installed.

## How it's designed

- **A job is a plain command.** Usually a script, or a one-line prompt that says "Follow `runbooks/<job>.md`" (see
  `rules/scheduled-task-prompt.md`). The rules stay in the runbook, not in the timer.
- **Evidence, not intent.** `schedule list` shows each job's last run from a stamp the job itself writes. A job with
  no stamp says "not yet run"; a job whose timer has gone says "[timer missing]".
- **It only touches its own lines.** Everything else in your scheduler stays as it was. `schedule remove` takes the
  timer out and keeps the job's files in `.schedule/retired/`.
- **Nothing here sends, posts or spends.** A job that does is Safety 3 and needs your yes each time.

## Build it

1. Tell the person in one line what you will schedule and when, and ask before you turn the timer on.
2. Make the thing the job runs first (a script or a runbook) and run it once by hand: `tools/schedule/schedule run <name>`
   works after step 3, or just run the script yourself.
3. Turn it on: `tools/schedule/schedule add <name> "daily 09:00" "python3 jobs/<name>.py"`. Other forms:
   `"every 5 minutes"`, `"weekly mon 09:00"`, `"monthly 1 09:00"`.
4. Add the printed row to `docs/jobs.md`.
5. Show the person the proof: `tools/schedule/schedule list`. For a short demo, use `"every minute"` and show the
   second run's time, then change it to the real schedule.

## Check it works

1. `tools/schedule/schedule add demo "every minute" "echo hi >> demo.txt"`, wait 70 seconds, `cat demo.txt` shows `hi`,
   and `schedule list` shows a last-run time.
2. Planted failure: `schedule add bad "every minute" "false"`; after a minute, `list` shows `exit=1`. Then `remove` both.

## Agent work vs human work

Human steps: 1 (say yes to the schedule). Agent work: write the job, turn the timer on, add the row, show the proof.

## If it goes wrong

- **Nothing runs.** On a Mac, cron needs Full Disk Access for the first run of jobs that read Documents or Desktop; keep
  jobs in the project folder. Check `.schedule/logs/<name>.log`.
- **The computer was asleep.** Cron skips missed runs. Say so in the jobs list and ask whether a catch-up is wanted.
- **A job needs a tool the timer doesn't find.** Cron has a short PATH; use full paths in the command.

## What changed

- 2026-12-28: first version.
