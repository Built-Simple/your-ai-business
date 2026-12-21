Format: build recipe v1

# Where your week goes, and what to hand to AI first

**For:** anyone, best for a business already running | **Time:** 5 min | **Cost:** $0 | **Needs:** no account | **Safety:** 1 |
**Status:** preview

## What you get

A one-page map of your repeating work (`docs/week-map.md`): each job, roughly how long it takes a week, and whether an
agent could do it, help with it, or should stay out of it. The top three become to-dos.

## How it's designed

- Rough hours are enough. The point is the ranking, not the numbers.
- Every job gets one of three marks: **agent does it** (one right answer, easy to check), **agent drafts, you
  approve** (taste or risk involved), **you keep it** (people, money, anything you would not hand a new hire).
- The first things to hand over are frequent, boring and easy to check. Not the hardest job: the most repeated one.

## Build it

1. Ask: "Walk me through a normal week. What do you do over and over?" Let them talk. Ask "how long does that take
   in a week?" for each, and accept a guess.
2. Write `docs/week-map.md` as a table: job, hours a week, mark (one of the three above), why, in one line.
3. Sort by hours. Pick the top three marked "agent does it" or "agent drafts, you approve". If none, say so honestly
   and pick the closest.
4. For each of the three, find the matching build in `catalog.md` and add a to-do naming it. If nothing matches, add
   the to-do anyway, with "no recipe yet" in it.
5. Show the table and the three picks, then commit: "docs: where my week goes".

## Check it works

- The table has at least five jobs, each with hours and a mark.
- Three new to-dos exist, each pointing at a build or saying "no recipe yet".

## If it goes wrong

- Everything gets marked "agent does it". Ask of each: "would you let a new hire do this on day one with no one
  checking?" If not, it is "agent drafts, you approve".
- They cannot think of anything. Ask about yesterday instead of a normal week.

## What changed

- 2026-12-21: first version.
