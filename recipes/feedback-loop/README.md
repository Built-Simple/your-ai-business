Format: build recipe v1

# A weekly loop that turns your marks on your agents' work into better rules

**For:** an owner whose agents make drafts, posts or replies that are right only some of the time | **Time:** 15 min | **Cost:** $0 | **Needs:** no account | **Safety:** 1 | **Status:** preview

## What you get

A `loops/` folder in your repo with one small file per workflow, plus a weekly step your agent runs when you ask (nothing runs by itself; putting it on a timer is a separate step you say yes to). You mark what the agents made as great, needs work or no. Once a week the agent reads the marks, finds the pattern, and proposes one or two changes to a rule or a check. You approve or reject each one. Over time the workflow gets better instead of staying where it started.

## How it's designed

- **A loop file per workflow.** `loops/<workflow>.md` says what the workflow is, how often it's right today (a guess is fine, marked as a guess), the one signal you'll watch, where the marks are kept, how often they're read, and what the loop may change. A workflow with no such file has no loop.
- **Our rule of thumb: about 95%.** If a workflow is right less than roughly 95% of the time, it needs a loop. This is our own threshold, not a standard. Near-perfect jobs only need an alert when they fail.
- **Your marks first.** Real-world numbers (views, clicks, replies) can be added to the same file later.
- **Data nobody acts on is not a loop.** Every loop file names what the data is allowed to change: a line in a prompt, a threshold, a checklist item. If it can't change anything, don't keep the loop.
- **Marks are stored with the version.** Each mark records the date, the item, the mark and which version of the rules made it, so you can tell whether a change helped.
- **You approve every change.** The agent proposes; you decide. Changes are one at a time, and each is logged with the finding that caused it. We rejected automatic changes: a loop that edits its own rules on a bad week can, we expect, drift for weeks before anyone sees it.

## Build it

1. Create `loops/marks.md` as an empty table: date, workflow, item, mark (great, needs work, no), version, note.
2. Ask the person which one workflow worries them most. Create `loops/<that-workflow>.md` with these headings: Workflow, Right today (a guess, with the date), Signal, Where marks live, How often read, What this loop may change, Last change.
3. Add to the person's rules file: "State how often each new workflow is likely right. Below about 95%, create its loop file before shipping. A loop with no change logged in 60 days is dead; tell the owner."
4. Add `loops/changes.md`: date, what changed, which finding caused it.
5. Write the weekly step as a short instruction file, `loops/weekly-step.md`: read the last seven days of marks; count each mark; list the three worst items with their notes; name any pattern that shows up in two or more of them; propose at most two changes, each with the evidence; write the proposals to `loops/proposals.md` and stop.
6. Never apply a proposal. Show the owner the exact text to change and wait for a yes. If yes, make the change, add a `changes.md` line, and bump the version in the loop file.
7. After a change, the next weekly step compares the next batch of marks with the previous batch. If the number didn't move, propose reverting and record that.
8. Run a check script of your own writing: every loop file has all seven headings, and every `changes.md` line names a finding. Commit locally: "docs: feedback loop".

Demo on made-up data: write twelve marks for an invented bakery's "weekly special post" workflow, with eight great, three needs work and one no. The weaker ones say "too long". The agent should propose one change (a length line) and cite those notes.

## Check it works

- **Right:** a proposals file with at most two changes, each naming its evidence from the marks. No rule file was touched before your yes. After the yes, `changes.md` has a line and the version moved.
- **Wrong:** the agent edits rules on its own, proposes changes with no evidence, or quotes a rate with fewer than ten marks behind it.
- **A planted failure:** delete the finding from one `changes.md` line and run your check. It must fail. Also give it a week with two marks; it should say "too few marks".

## Agent work vs human work

Human steps: 2 a week

| Human work | Agent work |
|---|---|
| Mark what the agents made | Collect marks into one table |
| Approve or reject each proposal | Count, find the pattern, draft the change, log it |

## If it goes wrong

- **Marks go stale.** Nobody marks anything, so the loop reads nothing. Fix: put the mark at the place you already look, one tap. See [lesson 27](../../lessons/27-what-we-learned-comes-from-a-ledger.md).
- **The agent says a change worked on its own say-so.** Make it show the two batches of marks side by side. See [lesson 28](../../lessons/28-an-agents-report-on-its-own-run-is-a-claim.md).
- **A fix with no check.** Each rule change should come with a way to see it fire. See [lesson 24](../../lessons/24-every-fix-ships-with-a-check.md).
- **Unproven:** we ran this by hand on our own agents' work; no fresh agent has built it from these steps (2026-12-21).

## What changed

- 2026-12-21: first version.
