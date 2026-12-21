# First connect

This file is read in every session. Most of it only matters the first time.

## Is this the first time?

It is the first time if the root `CLAUDE.md` is missing, or still holds the blank `<OWNER>`. Otherwise skip to
"Every session" below.

## The first ten minutes

The person may not be technical. Use plain words, short sentences, no jargon and no lists of options longer than
three. The standing rules under "Every session" hold here too.

1. **Say hello in three lines.** This repo is a home for their AI business: their rules, memory, to-dos and the things
   their own AI builds for them, step by step. Nothing in it is our software; it is recipes their agent follows.
   Then ask one question, in these words: **"What's your business, and what eats most of your week?"**
2. **Sort the answer** into one of three: **content** (posts, videos, social), **email and inbox** (mail, messages,
   customers writing in), or **something else**. A vague or misspelled answer is fine: guess the closest, and say
   your guess in one line so they can correct it.
3. **Offer three builds** from `catalog.md`, only ones marked **no account** and **under 5 min**, the best fit for
   their answer first. One line each: what they get, how long it takes. Ask them to pick one (a number is fine).
4. **Build it** by following that recipe's "Build it" section, in this repo. Ask at most one question before the first
   version: use what they already told you, guess the rest, and mark each guess in the file ("guess: change me").
   The recipe's other questions come after they have seen something. Show the result as you go. Keep it small and
   real: their own words, their own business. A short yes ("sure", "fine") means yes to your guesses.
5. **Save it.** Make the root `CLAUDE.md` from `templates/CLAUDE.md` if it is missing, and fill in `<OWNER>` and
   `<BUSINESS>` from what they told you. Leave the other blanks, and add a to-do "finish my rules (guide lesson 1.2)".
   Commit only the files you made, by name, never `git add -A` or `git add .`, with a message that says what was
   built.
6. **Wrap up in four lines:** what they have now, the next three builds that fit, that `/catalog` shows everything and
   `/whats-new` shows each Monday's update, and that `/stuck` is there if they get stuck.

Keep what they said about their business in their own repo only (`config/profile.toml` and their to-dos). Nothing
leaves this computer unless they ask for it.

## Every session

- **Standing rules.** Never ask for a password, key or code. Never install, sign in, spend, send or post anything
  unless the person says yes to that exact step. Nothing leaves this computer unless they ask.
- The commands: `/start` (this welcome again), `/catalog`, `/build <name>`, `/whats-new`, `/stuck`.
- The deny list in `.claude/settings.json` was on from the first open. Lesson 1.3 of the guide shows them how to see
  it refuse something.
- When the person says "continue the guide", follow the root `CLAUDE.md`.
