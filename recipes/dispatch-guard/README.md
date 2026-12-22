Format: build recipe v1

# A guard every agent launch must pass: a stop file, a daily run cap and a budget cap

**For:** anyone who has agents starting other agents, or timers that start agents | **Time:** 20 min | **Cost:** $0 | **Needs:** no account | **Safety:** 1 | **Status:** preview

## What you get

A small guard program in your repo, a settings file that holds the limits, and a log with one line per launch. Every time anything wants to start an agent, it asks the guard first. The guard says yes or no. It only blocks launches. It never starts anything and never spends anything itself.

## How it's designed

- **One door.** Every launch path (a timer, a coordinator agent, you by hand) calls the guard first. A guard only some paths use protects nothing.
- **Three checks, in a fixed order.** (1) A stop file: if a file with an agreed name exists, refuse. You create it to stop everything, and delete it to resume. (2) A daily run cap: refuse after N launches today. (3) A daily budget cap: refuse when today's logged cost plus this run's estimate reaches the limit.
- **Limits live in a settings file, not in the code.** The stop file location, log location, run cap and budget cap sit in one small file. You change a limit by editing a number.
- **One log line per launch, and refusals logged too.** Time, a run id, the model and the cost, in a plain file you can read and add up. A refusal gets its own kind of line (marked REFUSED, with the reason), so a loop hammering the cap shows up. Only OK lines count toward the caps.
- **Fail closed.** If the settings file is missing, a number is negative or not a number, the log is damaged, or the log can't be written, the answer is no. A guard that says yes when it is confused is worse than none.
- **Two launches at once must not both slip through.** Check and write under a file lock, or two loops can each see "one run left".
- **Rejected:** a cap in each agent's own prompt (an agent can't enforce a limit on itself), and a guard that kills running agents (a different, riskier tool; see [lesson 14](../../lessons/14-stop-dangerous-automation-first.md)).

## Build it

1. Ask the person for a sensible daily launch count and daily spend. Don't guess.
2. List every place that starts an agent, in `docs/launch-points.md`.
3. Create `guard/settings.json` with four keys: the stop file path, the log path, the run cap and the budget cap in dollars. One example line: `"max_runs_per_day": 20`.
4. Write the guard in `guard/` in whatever language your repo already uses. It takes a run id, a model name and an estimated cost. It does the three checks in order, then adds one log line and prints `OK` with the counts, or prints `REFUSED` with the reason. It exits 0 for yes and 1 for no.
5. Make every failure path refuse (missing or broken settings, a bad number, a damaged log, an unwritable log folder), and lock the log while checking and writing.
6. Keep the guard out of the agents' reach. The stop file and the settings must not be editable by the agents you launch. Following the deny list in [guide 1.3](../../guide/1.3-deny-rules.md), deny those agents Edit on the guard folder and on the stop-file path, and the obvious rm and mv spellings for both. Say plainly to the person that this is a habit-stopper, not a boundary: an agent with a shell can find another way. The real fix is that the guard and its settings belong to another user, or are read-only to the agents.
7. Change each launch point to call the guard first and stop if it says no. Show the person the exact edit to each launch point and get a yes before you change it. A refusal must leave a visible note.
8. Write the tests below and run them against a temporary settings file and log, never the real ones. Commit locally.

Demo on made-up data: set the run cap to 2 and the budget to $1. Call the guard three times with an estimate of $0.30. The first two print OK, the third prints REFUSED with "daily run cap".

## Check it works

- **Right:** the stop file's presence flips an OK into a REFUSED, and deleting it flips it back. Two OK launches fill a cap of 2, the third is refused. The log has exactly one OK line per launch, and a separate REFUSED line for the refusal.
- **Planted failures, each must refuse:** delete the settings file; put a letter in a cap; add a garbage line to the log; make the log folder read-only.
- **Race test:** start ten launches at the same moment against a cap of 3. Exactly three get OK.
- **Wrong:** any planted failure that prints OK. A guard whose tests never see a refusal has not been tested.
- **Look at the log.** A cost always 0.00 means the budget check does nothing. See [lesson 33](../../lessons/33-a-sudden-zero-means-suspect-the-check.md).

## If it goes wrong

- **Everything is refused after a crash.** A half-written log line counts as damage, so the guard stops. Fix that one line with the person's yes. Don't loosen the guard.
- **Launches vanish quietly.** The caller treated "no" as an error and said nothing. Make the caller post a note the owner sees. See [lesson 29](../../lessons/29-asks-go-on-the-owners-list.md).
- **The budget never trips.** The cost is only an estimate written at launch, so the real bill can differ. Treat the cap as a smoke alarm and check the provider's usage page too. Re-check on your setup.
- **The day rolls over at a surprising hour.** We used UTC; tell the owner which clock you used.
- **An agent deletes the stop file.** An agent that can edit its own guard can switch it off. Deny rules only stop habits; put the guard and settings under another user or make them read-only to the agents (build step 6), and let only the owner remove the stop file. See [lesson 3](../../lessons/03-never-achieve-a-refused-step-another-way.md).

## What changed

- 2026-12-21: first version.
