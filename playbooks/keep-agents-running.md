# Keep agents running

Last checked: 2026-12-21

**The short version:** the thing that watches your agents must not depend on the thing it is watching. Use cheap scripts, read real output, and wake a person only when something is really broken.

## Health checks that make no AI call

Run routine checks as plain scripts on a timer (cron or a systemd timer). Reasons:

- They cost nothing, so you can run them often.
- They keep working when your AI plan is used up. A check that needs a model call goes quiet exactly when you need it.
- Most checks find nothing. Waking an agent for nothing wastes the plan.

Pattern: the script checks, and only on a real hit does it write a short note into a queue the agent reads (or sends a message). The note carries counts, ids and file names, never raw text from an untrusted source.

When you add a check, add a script. Do not add another scheduled agent task.

## A check reads real output, not a status

A check that looks healthy to a naive reader is worse than none. Look at the thing itself.

- "The service is active" is a status. "The output file grew in the last hour" is evidence.
- "HTTP 200" is a status. "The page contains the new content" is evidence.
- "Done" from a worker is a claim. The merged change, or the file and its size, is evidence.
- Do not use silence as a signal of a hang when the thing is quiet by design. Some long-running clients log about once a day. Restart on a dead process, not on a quiet log.

## Three bad runs in a row before waking someone

One failure is usually noise (a network blip, a busy disk). Count failures per check, and wake a person only after three in a row. Reset the count on the first good run. Make the wake say which check, how many times, and where the output is.

## Background work can die with its session

Work an agent starts in the background may be killed when its session or turn ends. In headless mode this can happen a few minutes after the last turn. A long wait inside such a task can end with no output.

- Run long jobs as real services or timers, not as a background process of a chat.
- With systemd, a one-time service that starts a long job and then exits can take the job with it. Tell the service not to kill leftover processes when the main one exits (for systemd that is the `KillMode=process` setting). Test it by exiting the launcher and checking the job is still alive.
- Many setups also cap how long any background command can run. A wait longer than the cap produces nothing, so give long waits a re-check loop instead.
- When you hand work to an agent, say whether it should work in the foreground or start a service.

## One heavy job at a time

Renders and model runs can push a machine to its heat limit. Put a lock in front of heavy work.

- One heavy GPU job at a time per card, and one all-core CPU job at a time.
- A lock needs a time cap so a stuck holder does not block everyone for hours. Check the lock holder and the temperature before you call a long wait a hang.
- Start heavy jobs only under a temperature you choose, and have the job stop itself above a higher limit.
- Run heavy test suites one at a time too. Two suites that each take the lock and then call it again can wait on each other forever.
- Orphaned processes from a cut-off step can keep using memory after the lock is released. Have the lock's start step refuse while a stray heavy process is alive.

## Restart without blank time

When you replace a running service, start the new one first, confirm it is healthy, then stop the old one. If both cannot run at once, schedule the swap for a quiet window and do one instance at a time. Do the most important instance last, so a mistake costs the least.

## Pace usage across the week

Most AI plans share one allowance that resets weekly. A fleet that spends the week on the first day is dead the rest of it.

- Check your remaining allowance before you launch a batch.
- When you get a warning early in the week, stop launching new work, finish what is in flight, and use single-pass reviews, not multi-reviewer ones.
- Spend freely only in the last day or two before the reset.
- Keep a reserve for weekends. Once, a limit hit on a Saturday and every agent stopped for about a day with no alarm.
- Work that uses local models or your own hardware does not draw from the plan, so keep that busy.
- Mechanical jobs can use smaller models or an API key with its own credit.

## A durable record for one-off deadlines

A once-only reminder ("check this at 3 on Friday") that lives only in an agent's memory is lost when that chat ends. Write it to a file or a table with a due time, and have a timer script read it. Mark it done when it fires, so it does not repeat.

## Mistakes we made

- We checked a service's status and said it was fine while it produced nothing.
- We started a long job as a background task, and it died when the turn ended. It had produced nothing.
- We let two heavy jobs overlap and hit the heat limit.
- We spent most of a week's allowance in the first day.
- A wake message failed to deliver while the log said it succeeded. Prove delivery by reading the other end.
- A once-only deadline lived in one chat and was lost.

Not tested by us: these notes come from one setup. Timer and lock details will differ on yours.

## What changed

- 2026-12-21: first version.
