Format: build recipe v1

# A "today" list written for you every morning, with no AI running

**For:** a business that keeps follow-ups in a simple list | **Time:** about an hour with your AI | **Cost:** $0 | **Needs:** no account, no AI plan at run time | **Safety:** 1 | **Status:** preview

## What you get

A small plain program that your AI writes with you once. Every morning your computer's own scheduler runs it. It reads one file in your folder (who to follow up with, and by when) and writes `today.md`: who to call back and what is overdue. It sends nothing, signs in to nothing and costs nothing to run, because no AI is used while it runs.

## How it's designed

- **No AI at run time.** The AI helps you write the program once. After that your computer runs it by itself, so no AI plan, login or token is used on a schedule. We do not run an AI on a timer with a personal plan: Anthropic's Consumer Terms bar automated access to a personal plan unless it is explicitly permitted, and no page we read (2026-12-29) clearly permits it.
- **Local files only.** It reads `data/follow-ups.csv` and writes `today.md` in your own folder. It never sends, posts, spends or deletes.
- **A log you can read:** each run adds one line to `logs/morning-list.log` (when it ran, how many items, or what went wrong).
- **Never a stale list, never silent:** if the file is missing, the headers are wrong, or a row has a blank or unreadable date or a stray comma, the program still writes `today.md` with a plain line (for example "couldn't read row 4: date 'next tue'") and logs it. It writes that plain line to the log and to the top of the today list, keeps every good row, and never changes or overwrites their `follow-ups.csv`. A list with only the header row gives two empty lists and no warning line (that is what our test showed), so the program also ends `today.md` with "Read N rows", which lets a blank list mean "nothing is due" and not "nothing was read" (this last line is a design change not yet run). For a row with an unquoted comma, say "row N has too many commas: put quotes around text that has a comma" (also not yet run; our test said "couldn't read row 2: date 'then call'"). It never stops silently and never leaves yesterday's list looking current.
- **Its own folder:** a scheduled task does not start in your folder (Windows starts it in `C:\Windows\System32`). Build every path from the program's own folder (`$PSScriptRoot` in PowerShell, the script's directory on a Mac) and log which folder it used.
- **A plain off switch, checked first:** before it reads or writes anything, the program looks for a file called `OFF` in its folder; if there, it does nothing but log "off". Deleting the scheduled task stops it for good.
- **Sleep, restart, missed runs:** set the scheduler to run a missed run as soon as the computer is back (Windows Task Scheduler: "Run task as soon as possible after a scheduled start is missed"). The computer must be on or asleep-then-awake at some point that day; it does not wake itself.

## Build it

1. Ask the person for the jobs they follow up on (names, what for, a due date). Make `data/follow-ups.csv` with columns `name,what,due` and a few made-up rows to test with. Mark them as made-up.
2. Write a short program in the language the computer already has (PowerShell on Windows, the shell or Python on a Mac) that reads that file and writes `today.md` with two lists: due today and overdue. Show them the file before moving on.
3. Add the `OFF` check and the log line, as above. Show the exact command and wait for their yes before creating the scheduled task. On Windows the task's action is exactly `powershell -NoProfile -ExecutionPolicy RemoteSigned -File "<full path to the script>"` (`RemoteSigned` applies to this one task only, never the whole machine; it allows a script made on this computer, and may block one copied from a downloaded zip: if Windows blocks it, stop and tell the person what it said, don't change a machine-wide setting), with a fixed name such as `Morning callbacks`, the "run missed" setting on, and, if they say yes, battery rules switched off for this one task (Windows' default settings object does not start a task on battery power, which would silently skip a laptop that is unplugged: tell the person you are changing that setting for this task and why, and let them say no), and "Run only when user is logged on" (the other choice asks for the Windows password, and nobody gives their password to an AI). Say plainly: the list will not be made while they are signed out.
4. Create the scheduled task with the computer's own scheduler, with the "run missed" setting on. Write at the top of `today.md` or in a README in their folder how to remove it: Windows, Task Scheduler, the task, Delete, or `Unregister-ScheduledTask -TaskName "Morning callbacks"`; Mac, `launchctl bootout` plus deleting the plist (untested).

## Check it works

Run the program by hand and open `today.md`: the made-up due and overdue rows appear in the right lists. Make one bad row (a date like `next tue`) and one missing file (rename the made-up test CSV, run it, then rename it back, so nobody moves their real list): `today.md` says plainly what it couldn't read and the log says why. Add a file called `OFF` and run it again: nothing changes and the log says "off". Delete `OFF`. Restart the computer after the scheduled time and confirm `logs/morning-list.log` gets a line once it is back.

## If it goes wrong

Nothing runs on a schedule yet, so there is no history. If `today.md` is empty, check the log line first, then that `data/follow-ups.csv` has the three columns. If the log has no new line after a restart, the scheduler's "run missed" setting is off.

## What changed

Preview. Run once by us on a Windows 11 test machine (2026-12-29) with our own script, not by anyone following these steps. What that run showed: a plain scheduled `-File` is refused by the default policy ("running scripts is disabled on this system"); the `RemoteSigned` action runs a script made on that computer, and is refused for a copy marked as downloaded ("is not digitally signed"); the log shows the program's own folder, not System32; OFF (noted as "off" in the log, no new list), a bad date, a wrong header, a stray comma and a missing file all produced a plain line and never touched the person's list; a header-only list produced two empty lists and no line; a run due while the computer was off ran about four minutes after it started; the task survived a restart; the removal line deleted it. Not tested, stated plainly: "Run only when user is logged on" (the test machine had nobody signed in, so the test user used a stored password), a laptop on battery or asleep at the scheduled time, the Mac scheduler (launchd), anyone but us following these steps.
