Format: build recipe v1

# An alarm that warns before your agent's memory index gets cut off

**For:** anyone whose agent keeps a memory folder with an index file | **Time:** 10 min | **Cost:** $0 | **Needs:** no account | **Safety:** 1 | **Status:** preview

## What you get

A small daily check in your own repo. It measures the size of your agent's memory index file and leaves a note for you when the file is getting close to the size where it is cut off. Nothing is shortened or deleted for you.

## How it's designed

- **The problem is silent.** The agent loads only the first part of the index at the start of a session. New lines are added at the end, so the newest rules are the first to stop loading. No error shows anywhere. The agent just behaves as if the rule was never written.
- **What happened to us.** Our index grew past the cut twice in one week, and rules written that day were missing from the chat. Nothing had been watching the size.
- **Measure bytes, not lines.** We saw the cut near **about 24,400 bytes, seen 2026-11-27/30; re-check on your version.** Your tool may cut by lines or by a different size, and it may change. The method note says the same: see [Memory format](../../method/memory.md).
- **Alarm early.** Ours fires at 22,000 bytes, about 2,400 bytes before the cut. That leaves room to tidy the index calmly. Set yours at roughly 90 percent of the limit you find.
- **Report two numbers only.** The note holds the byte count and the line count, never the index text. The index is the owner's private rules, and a note that quotes it spreads them.
- **Read only.** The check never edits the index. Shortening it is a judgment call (which lines are least useful?) that belongs to the agent with the owner.
- **Once a day, not on every run.** A note each hour while the file is over would bury the owner. One per day is enough.
- **A missing file is a failure, not a pass.** If the check cannot read the index, it says so. "No file" must never look like "small file". Three failed runs in a row should raise a note too.
- **Rejected:** a model call to judge the size (a plain count is free and exact), and auto-trimming (it can delete the one line that mattered).

## Build it

1. Find your agent's memory folder yourself. Look for the index file (usually `MEMORY.md`) and note its path. If you can't tell which folder your tool loads, ask the person; don't guess.
2. Find your tool's real cut. Make a copy of the index in a scratch folder, add a unique marker line at the very end, start a fresh session and ask what the last index line says. Pad the copy until the marker stops loading. Do this only with the person's yes on the scratch copy, never on the live index. If you can't test it, use our number and say "unverified" in the file below.
3. Write a short script in `checks/` that prints the file's byte count and line count, and exits with an error if the file can't be read. Count bytes, not characters.
4. Add the rule: if bytes are over your alarm size, append one dated line to `todo/alerts.md` (or your own alert file) holding the two numbers, how many bytes are left, and the words "shorten index lines, one short line per note". Write that line at most once per day.
5. Put the limit, the alarm size, and the date you measured them in `checks/memory-size.md`, so the next agent can re-check them.
6. Ask the person before you schedule the script. Show the exact schedule line (a daily run is fine) and wait for a yes.
7. Write tests on throwaway files: under the alarm (no note), over it (one note), a second run the same day (still one note), an empty file, and a missing file (a failure).
8. Demo on made-up data: create a scratch index of 23,000 bytes with an alarm of 22,000, run the check, and show the note. Then trim the scratch file to 10,000 and show it stay quiet.

## Check it works

- Right: over the alarm you get exactly one dated note with two numbers and no index text. Under it, nothing. A missing file gives an error.
- A check that can't fail isn't a check. Plant a failure: temporarily set the alarm to 1 byte. The note must appear. Set it back and confirm it goes quiet.
- Wrong build: it counts characters instead of bytes; it writes a note on every run; it quotes the index; or it prints "ok" when the file is missing.

## Agent work vs human work

Human steps: 2

| Human work | Agent work |
|---|---|
| Say yes to the daily schedule | Find the folder, measure, write the check and its tests |
| When a note appears, agree which index lines to shorten | Propose the shortened lines, check the new size |

## If it goes wrong

- **The index was cut and nobody knew.** That day's rules had silently not loaded. Fix: shorten the index (one short line per note, detail in the topic files, sub-indexes by topic), then confirm the new size.
- **The cut size is not what we saw.** Our number came from one tool version. Re-measure as in step 2 after any tool update.
- **A check that never ran.** Prove it end to end: see [Prove automation end to end](../../lessons/17-prove-automation-end-to-end.md).
- **Cheap check, no model.** Same idea as [Cheap checks before model calls](../../lessons/09-cheap-checks-before-model-calls.md).
- **Dates drift.** Re-date the limit each time you re-measure ([Date every claim](../../lessons/06-date-every-claim.md)).

## What changed

- 2026-12-21: first version.
