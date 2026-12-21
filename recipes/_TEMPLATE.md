# Recipe template (build recipe, v1)

Every new recipe uses this shape. A recipe is not software: it tells **your** agent what to build and why, and your
agent builds its own version on your computer. `tests/test_first_connect.py` checks the shape: the line below, every
section heading, and no code block longer than five lines. If a recipe needs an exact line (a setting name, a command
flag), write it as a one-line example inside "Build it".

**Safety** says how far it reaches: 1 reads your files or public pages and writes drafts, with no account; 2 reads
an account you connect; 3 sends, posts or spends, or guards that step, and only after you approve each time.
**Status** is `preview` until a fresh agent has built it from these steps in a clean sandbox and its checks passed;
then it is `tested <date>`.

Copy from the next line down into `recipes/<name>/README.md`:

Format: build recipe v1

# <What you get, in plain words>

**For:** <who it helps: anyone, a business already running, someone starting one> | **Time:** <minutes> |
**Cost:** <$0, or what costs money> | **Needs:** <no account, or which account> | **Safety:** <1, 2 or 3> |
**Status:** <preview, or tested YYYY-MM-DD>

## What you get

<Two or three sentences: what exists in their repo afterwards, and what it is good for.>

## How it's designed

<The decisions and why: what it does, what it deliberately does not do, what is kept where. This is the part that
saves people from our mistakes.>

## Build it

<Numbered steps written TO the agent, in plain words. It should be possible to follow them with no other file open.
Say where each file goes, what goes in it, and what to ask the person. Ask before any account, sign-in, install, schedule or
spend, and show the exact command first. End with a short demo on made-up data.>

## Check it works

<Steps anyone can do to see it working: a file that exists, a thing they can open, a question the agent answers from
it. A check that cannot fail is not a check: any gate gets a planted failure that proves it fires.>

## Agent work vs human work

<Optional, only for a workflow that runs again and again: one line "Human steps: N", then a two-column
table (Human work | Agent work). See `docs/templates/agent-vs-human.md`.>

## If it goes wrong

<The mistakes we made or expect, and the fix for each.>

## What changed

- <YYYY-MM-DD>: first version.
