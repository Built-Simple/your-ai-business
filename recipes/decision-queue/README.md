Format: build recipe v1

# A decision queue and a fast sit-down routine

**For:** owners who give their agents a few focused minutes at a time | **Time:** 5 min | **Cost:** $0 | **Needs:** no account | **Safety:** 1 | **Status:** preview

## What you get

`team/decision-queue.md`: one ranked list of the decisions only you can make, each with the one question, the exact
words or taps that answer it, and the work an agent starts the moment you answer. Plus a short routine your agent
follows when you sit down, so ten minutes of your time moves five things instead of one. Nothing is sent or spent.

## How it's designed

- **One question per row.** A row that needs two answers is two rows. Short rows can be answered in a single reply.
- **The ready brief is part of the row.** The slow part of a sit-down is never your answer; it's the agent
  researching afterward while you wait. So each row carries the context already gathered and a written instruction
  (the **brief**) for the helper agent, or worker, who acts on your answer. Answer, pass it on, next question.
- **Rank by money and deadlines first, then by what an answer unblocks.** Quick yes-or-no rows are batched, three to
  five at a time, when they don't depend on each other.
- **The agent does no research while you're in the room.** We tried looking things up between answers. Each item
  took minutes of the owner's attention instead of seconds. Prepare before; record, hand off and ask after.
- **Every row says what happens on each answer,** including "not now" (put a date on the calendar, no work started).
- **It never sends, pays or signs in.** Rows that need your login, your money or your word to a person are written
  as steps you do, with the clicks. The agent starts only the safe follow-up work.
- **Rejected:** a chat-only queue (it scrolls away), and one big weekly questionnaire (answers go stale, and a long
  list gets skimmed).

## Build it

1. Create `team/decision-queue.md`. Put a one-line purpose at the top: "Decisions only the owner can make, ranked,
   each ready to hand off."
2. Ask the person for everything they are currently waiting to decide, plus anything you have been waiting on them
   for. Check their to-do list and your open hand-offs too, so nothing is missed.
3. Write each as a row with these labels: rank, time to answer, **Question** (one sentence), **Answers** (the exact
   words they can reply, such as `yes`, `no`, `not now`), **If yes / if no** (what happens next), **Brief** (the
   instruction a worker gets, with the context already gathered), **Deadline** (or "none").
4. Rank by money and deadline first, then by what unblocks the most. Mark quick yes-or-no rows as a batch.
5. Write the sit-down routine at the bottom of the file, in five lines: (a) say the top three, quickest first, in one
   short message; (b) take the answer; (c) write it into the queue with the date and start the brief with a worker (only safe follow-up work);
   (d) ask the next question in the same reply; (e) do other work between sit-downs, never instead
   of the next question. End every reply with the single next thing to do, per
   [give the next task](../../rules/give-the-next-task.md), and keep unanswered asks listed per
   [waiting on you](../../rules/waiting-on-you.md).
6. Mark answered rows "done" with the date instead of deleting them. Move them to a "Done" heading.
7. Write the checks (next section), run them, then commit: "docs: decision queue".
8. Demo on made-up data, using a small bike shop: add three rows (renew the shop insurance, due Friday; approve a
   quote reply, yes or no; pick a supplier for chains, A or B). Run the routine as if the owner just sat down.

## Check it works

- The agent opens a sit-down with three rows, quickest first, each with the exact words that answer it.
- After you answer one, the row is marked done with today's date and the brief is handed off before the next question.
- A wrong build looks like a list of topics ("insurance stuff") with no question, or an agent that goes off to
  research while you wait.
- **Row check:** every open row has a question, answers, a brief and a deadline or "none". Plant a failure: delete the
  brief from one row and confirm the check names that row. A check that never fails proves nothing.
- **Order check:** rows with a deadline come before rows without one. Plant a failure by moving a dated row to the end.

## Agent work vs human work

Human steps: 3

| Human work | Agent work |
|---|---|
| Sit down and answer the top rows | Keeps the queue ranked and each row ready |
| Say `not now` or give a date when it's wrong | Starts work on each answer, schedules the follow-up |
| Do the clicks only you can do (logins, payments, calls) | Writes those clicks out; does everything around them |

## If it goes wrong

- **The owner skims and misses asks.** What happened: a question sat unanswered for days inside a long status
  message. Fix: keep asks only in the queue, repeat open ones until answered, and put anything open past a day on
  the owner's list. See [asks go on the owner's list](../../lessons/29-asks-go-on-the-owners-list.md).
- **The queue goes stale.** What happened: rows outlived the facts they were written from. Fix: date every row and
  re-read the source (the email, the page) before asking again, not the summary of it.
- **A batch of ten feels like a chore.** Fix: cap a sit-down message at three to five rows and keep each to one
  reply. More than a few clicks in a row means split it or hand the steps to an agent.
- **Hand-offs get lost.** Fix: give each brief an id and quote it in the message to the worker. See
  [hand-offs need ids](../../lessons/08-handoffs-need-ids.md).
- **A helper's report isn't proof.** Check a helper's result yourself before telling the owner it's done.

## What changed

- 2026-12-21: first version.
