# When something breaks

Last checked: 2026-12-21

**The idea:** stop the harm, find the cause with evidence, write it down, and add a check so it cannot happen quietly again.

This is the short version of how we handle an incident when AI agents run parts of a business.

## First minutes

1. **Stop dangerous automation first.** If something is posting, sending, spending or deleting, pause it. Disable the timer; do not delete it. Say what you did and how to turn it back on. See [Stop dangerous automation first, then report](../lessons/14-stop-dangerous-automation-first.md).
2. **Do it before the trigger, if you can see it coming.** If a person is about to do something that will wake automation you know misbehaves, such as topping up credits or restoring a key, stop it first and tell them. A warning they must act on while busy does not protect anyone. Example: we left a warning as a question instead of pausing the job. The person did the thing that woke it, and soon after the automation posted public replies it should never have sent.
3. **Then ask before anything destructive or outward-facing.** Stopping is reversible. Deleting posts or contacting customers is not.
4. **Look at the real thing.** Read the output, not a plan or a status line. See [No "fine" without a fresh look at the real output](../lessons/01-no-fine-without-a-fresh-look.md).

## Finding the cause

- **No cause without evidence.** Before you name a cause, name the evidence. Name one thing it must explain. A good one: does a sibling job with the same setup work? If not, say "cause unknown, here is the next check".
- **A wrong cause is worse than "unknown".** It stops the people who could find the real one. Once, a guessed cause went into notes as fact while the evidence already disproved it. The real diagnosis sat undone.
- **If you find you were wrong, withdraw it everywhere you copied it.**
- **Treat facts as probabilities.** Put a rough confidence on anything you have not tested lately. Say what you checked and how old it is: "about 60%: only checked the config file". Something tested today can be stated plainly, with what was tested.
- **Date what can drift.** Say "last known <time>: <what>". See [Date every claim that can drift](../lessons/06-date-every-claim.md).
- **A report of your own run is a claim.** Check outputs from the files or data, by someone else or by code.

## Writing it down

Do this the same day, while the facts are fresh.

1. **One short postmortem file per incident.** Name it by date and a short slug. Keep it to what happened, how we know, what we did, and what changes.
2. **Link it from the doc it concerns.** Put a pointer at the top of the app or process doc. The next reader should find it where they would look.
3. **Never delete history. Mark it.** If something stopped existing, put a dated banner at the top of its doc and leave the rest. See [Mark history instead of deleting it](../lessons/05-mark-history-dont-delete.md).
4. **Do not copy secrets into the postmortem.**

## Every fix ships with a check

A rule alone fails again. Prompts and rules are not enough, even with a good model.

1. Fix the problem.
2. Add an automated check that catches it next time. Use a plain script where you can and a model-based check only where you must.
3. Prove it. Show the check failing on the bad case, then passing on the fix.
4. A fix without its check is not done.

A promise to a person goes in a tracked list the moment it is made, with an owner and a due date. A script checks that list.

## Changing data? Work from a copy

- Back the file up before you mutate or test it. Mutate. Restore from the copy.
- Do not restore with `git checkout <file>` if you have uncommitted work. It throws away your fix along with the mutation.
- After any mutation loop, check `git diff --stat` still shows your edit.
- Prefer committing first.

## Deadlines that only warn once

A reminder that fires once is the only one you will ever get.

- Write the durable record first: an open task or a "needs owner" row. Then mark the reminder handled.
- Example: a warning about a login expiring was handled, filed away and forgotten. The expiry was found days later by chance with about 3 days left. The check worked. The follow-through did not.
- Prove automation end to end. See [Prove automation's first real run end to end](../lessons/17-prove-automation-end-to-end.md).

## Quick checklist

1. Is the dangerous automation paused, and is that written down?
2. Is every claim in your notes dated, with its evidence?
3. Is there one postmortem file, linked from the doc it concerns?
4. Is there a check that would catch this next time?
5. Is any one-time reminder backed by a durable record?

## Mistakes we made

- We asked instead of stopping an automation we knew was risky.
- We named a cause with no evidence and it stuck.
- We reported a plan as if it were an upload. Nothing had been uploaded for days.
- We called a PR merged from a worker's report. It was still open.
- We restored a mutated file with `git checkout` and lost the fix twice.
- We let a once-only deadline reminder be handled with no record.
- We fixed with a rule and no check, and the same slip happened again.

## What changed

- 2026-12-21: first version.
