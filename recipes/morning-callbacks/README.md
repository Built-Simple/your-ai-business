Format: build recipe v1

# A "today" list written for you every morning, with no AI running

**For:** a business that keeps follow-ups in a simple list | **Time:** about an hour with your AI | **Cost:** $0 | **Needs:** no account, no AI plan at run time | **Safety:** 1 | **Status:** preview

## What you get

A small plain program that your AI writes with you once. Every morning your computer's own scheduler runs it. It reads one file in your folder (who to follow up with, and by when) and writes `today.md`: who to call back and what is overdue. It sends nothing, signs in to nothing and costs nothing to run, because no AI is used while it runs.

## How it's designed

- **No AI at run time.** The AI helps you write the program once. After that your computer runs it by itself, so no AI plan, login or token is used on a schedule. We do not run an AI on a timer with a personal plan: Anthropic's Consumer Terms bar automated access to a personal plan unless it is explicitly permitted, and no page we read (2026-12-29) clearly permits it.
- **Local files only.** It reads `data/follow-ups.csv` and writes `today.md` in your own folder. It never sends, posts, spends or deletes.
- **A log you can read:** each run adds one line to `logs/morning-list.log` (when it ran, how many items, or what went wrong).
- **Never a stale list:** if the file is missing, empty of columns or broken, the program writes `today.md` as one line saying it could not read the list (see the log), instead of leaving yesterday's list looking fresh.
- **A plain off switch:** if a file called `OFF` exists in the folder, the program does nothing and logs "off". Deleting the scheduled task stops it for good.
- **Sleep, restart, missed runs:** set the scheduler to run a missed run as soon as the computer is back (Windows Task Scheduler: "Run task as soon as possible after a scheduled start is missed"). The computer must be on or asleep-then-awake at some point that day; it does not wake itself.

## Build it

1. Ask the person for the jobs they follow up on (names, what for, a due date). Make `data/follow-ups.csv` with columns `name,what,due` and a few made-up rows to test with. Mark them as made-up.
2. Write a short program in the language the computer already has (PowerShell on Windows, the shell or Python on a Mac) that reads that file and writes `today.md` with two lists: due today and overdue. Show them the file before moving on.
3. Add the `OFF` check and the log line, as above. Show the exact command and wait for their yes before creating the scheduled task.
4. Create the scheduled task with the computer's own scheduler, with the "run missed" setting on. Tell the person how to switch it off in one sentence.

## Check it works

Run the program by hand and open `today.md`: the made-up due and overdue rows appear in the right lists. Break the CSV on purpose (delete a column) and run it: `today.md` says it could not read the list and the log says why. Add a file called `OFF` and run it again: nothing changes and the log says "off". Delete `OFF`. Restart the computer after the scheduled time and confirm `logs/morning-list.log` gets a line once it is back.

## If it goes wrong

Nothing runs on a schedule yet, so there is no history. If `today.md` is empty, check the log line first, then that `data/follow-ups.csv` has the three columns. If the log has no new line after a restart, the scheduler's "run missed" setting is off.

## What changed

Preview, not run yet. Untested: the Mac scheduler (launchd), a laptop asleep at the scheduled time, and anyone but us following these steps.
