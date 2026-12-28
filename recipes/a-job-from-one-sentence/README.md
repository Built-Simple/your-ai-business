Format: build recipe v1

# Say what your office does over and over; get a small working job that runs by itself

**For:** a business already running | **Time:** 5-10 minutes | **Cost:** $0 | **Needs:** no account | **Safety:** 1 |
**Status:** preview

## What you get

One sentence from you ("every month I remind customers their plan is renewing") becomes a small working job in your
folder: a short plan in plain words, a script that works on sample data labelled SAMPLE, a runbook, a row in your
jobs list, and a timer that runs it by itself, with proof of each run. You change it afterwards just by asking.

## How it's designed

- **Plain words in, plain plan out.** The agent says back what it will build in three lines before it builds anything,
  so a wrong guess costs ten seconds.
- **Sample data first, and labelled.** Nothing of yours is typed in or uploaded to start. Every sample row and every
  output says SAMPLE. Real files come later, one folder at a time, when you say so.
- **Output to a file, never to a person.** The first version writes a report, a list or a draft into `output/`. It
  does not send email, post, pay or call anyone. A job that sends is Safety 3 and needs your yes each time (see
  `recipes/inbox-plan` and `recipes/promises-list` for the draft-then-approve pattern).
- **The timer is the product.** The job is not done until it has run once on its own and `schedule list` shows the
  time. For a demo the timer can run every minute; the real schedule replaces it afterwards.
- **One owner, one runbook.** The timer's command only says "follow `runbooks/<name>.md`"; the rules live in that file
  (`rules/scheduled-task-prompt.md`).

## Build it

1. Ask the person one question if their sentence is unclear: what goes in (a list, a sheet, a folder), what comes out
   (a list, a report, a draft message), and how often. Do not ask more than that.
2. Say back, in three lines: what you will build, which sample data you will use, and when it will run. Wait for a yes
   or a change.
3. Make `jobs/<name>/` with: `sample/` (made-up input, every row marked SAMPLE), `<name>.py` (standard library only,
   reads `sample/` or the folder given as the first argument, writes `output/<name>-YYYY-MM-DD.md`, first line of
   every output says "SAMPLE" when it read sample data) and `runbooks/<name>.md` (what it does, what it never does,
   what to check). Run it once by hand and show the output.
4. Turn it on with the schedule tool (see `recipes/run-it-by-itself`): `tools/schedule/schedule add <name> "<when>"
   "python3 jobs/<name>/<name>.py"`. For a demo use "every minute". Add the printed row to `docs/jobs.md`.
5. Show proof: wait for the first run, then `tools/schedule/schedule list` and open the newest file in `output/`.
6. Offer one change ("want it weekly instead? a different column?") and make it from the person's words. Show the new
   output.
7. Commit only the files you made, by name.

## Check it works

1. `tools/schedule/schedule list` shows the job with a last-run time and `exit=0`.
2. The newest file in `output/` exists and its first line says SAMPLE.
3. Planted failure: rename `sample/` for a minute; the next run must exit non-zero and `list` must show it.
   Then rename it back.

## Agent work vs human work

Human steps: 2 (say what repeats; say yes to the three-line plan). Agent work: the plan, the script, the runbook, the
jobs row, the timer, the proof, and any change asked for.

## If it goes wrong

- **The sentence is too big** ("run my whole office"). Pick the one repeating thing with the most hours in it and say
  so.
- **It needs a real account** (mail, calendar, accounting). Stop at the sample version, say which account the real
  one needs, and ask before any sign-in.
- **The timer didn't fire.** Check `.schedule/logs/<name>.log` and `schedule list` for "[timer missing]".

## What changed

- 2026-12-28: first version.
