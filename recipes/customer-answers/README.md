Format: build recipe v1

# Answers to the ten questions customers always ask

**For:** a business already running | **Time:** 5 min | **Cost:** $0 | **Needs:** no account | **Safety:** 1 | **Status:** preview

## What you get

`docs/customer-answers.md`: your ten most common customer questions, each with a short answer in your words, the
facts it depends on (hours, prices, area) and when it was last checked. Your inbox plan, your site and your posts can
all use it, so every answer says the same thing.

## How it's designed

- One place for the facts customers ask about, so they are never wrong in one place and right in another.
- Each fact carries a "checked" date, because prices and hours drift. The agent never states a fact older than
  you allow without saying how old it is.
- Answers are short and plain. If a question has a "depends", the answer says what it depends on and invites the
  customer to ask.

## Build it

1. Ask: "What do customers ask you most?" Get ten questions. If they run dry, suggest the usual ones (price, hours,
   area, how long it takes, what to bring, cancellations) and let them pick.
2. For each, ask for the answer in their own words. Write a short answer (under 50 words) and list the facts it
   depends on.
3. Write `docs/customer-answers.md`: question, answer, facts, "checked: <today's date>".
4. At the top, add one line: "Re-check prices and hours every month." Add a monthly to-do for it.
5. Commit: "docs: answers to my customers' top questions".

## Check it works

- Ask the agent a customer question in a different wording. It answers from the file, with the same facts.
- Every answer has a checked date.

## If it goes wrong

- The agent fills in a price it guessed. Every number must come from the person; mark anything else `[CHECK]`.
- Answers too long to read on a phone. Cut to the first sentence plus "ask us".

## What changed

- 2026-12-21: first version.
