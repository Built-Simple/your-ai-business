Format: build recipe v1

# Your rules and your to-do list

**For:** anyone | **Time:** 5 min | **Cost:** $0 | **Needs:** no account | **Safety:** 1 | **Status:** preview

## What you get

A root `CLAUDE.md` with your name, your business and your first hard lines, and a to-do list with your three most
important jobs at the top. Every agent that opens this repo from now on knows who it works for and what comes first.

## How it's designed

- The rules file is short on purpose. The agent reads it at the start of every session, so every line costs attention.
- Hard lines come first: no spending, no pretending to be you, no secrets in chat, drafts before anything public.
  They are the template's own lines, and you can tighten them later.
- The to-do list follows goal, then project, then task, so the agent can tell an urgent small job from an important
  big one. Only three items to start, all in your words.
- It lives in your own repo, private on GitHub once you push it. What you say in the interview goes to the AI company that runs Claude (Anthropic, for Claude Code), as in any chat; nothing goes to Built Simple unless you send it to us yourself (for example the paid-help form `/stuck` points to).

## Build it

1. If there is no root `CLAUDE.md`, copy `templates/CLAUDE.md` to `CLAUDE.md`.
2. Ask the person, one question at a time: their name, the business name (or "not named yet"), and the three jobs
   they most want help with. Accept short or messy answers and read them back in one line each.
3. Fill in `<OWNER>` and `<BUSINESS>`. Leave the other blanks as they are.
4. In `todo/goals.md`, write one goal in their words (for example "more customers without more hours"). Under it, in
   `todo/`, add one task per job they named, each with a `Project:` line second, as `todo/README.md` describes.
5. Add one more task: "finish my rules (guide lesson 1.2)".
6. Show them both files in plain words, then commit: "docs: my rules and my first to-dos".

## Check it works

- Ask the agent in a new session: "who do you work for, and what is first on my list?" It answers from the files.
- `CLAUDE.md` holds no `<OWNER>` or `<BUSINESS>` blank.

## If it goes wrong

- The agent rewrites the hard lines to be looser. Put them back: they are there for the day an email or a web page
  tries to trick it.
- Ten to-dos on day one. Keep three; move the rest to a "later" list.

## What changed

- 2026-12-21: first version.
