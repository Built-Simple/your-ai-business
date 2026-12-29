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
   **Never ask the same question more than twice.** If two replies in a row don't answer it ("ok", "idk", "later"
   after a question, anything with no facts about their business), stop asking and go to the guess path: say plainly,
   in one short message, "I'll guess so you can see something real. My guess: a small business, and your week is
   mostly a mix of messages and admin. Tell me your real business any time and I'll redo it." Label it a guess.
   Then build one thing at once without waiting for an answer: the **Your rules and your first three to-dos** recipe
   (`recipes/your-rules-and-todos`, skipping its questions: use guesses for the three jobs, such as "answer messages", "send invoices", "plan my week"), with every made-up detail marked "guess: change me", and a first-person line at
   the top of the file saying it is a guess. Commit it as in step 5, using "the owner" and "my business" for the
   blanks. The guess path touches only files in this folder: no sign-in, install, send, post or spend, and no
   question first. End with: "Reply with a few words about your real business and I'll redo it." If they only say
   "later", it still gets built and committed first, then wait.
3. **Offer three builds** from `catalog.md`, only ones marked **no account** and **under 5 min**, the best fit for
   their answer first. One line each: what they get, how long it takes. Ask them to pick one (a number is fine).
4. **Build it** by following that recipe's "Build it" section, in this repo. Ask at most one question before the first
   version: use what they already told you, guess the rest, and mark each guess in the file ("guess: change me").
   The recipe's other questions come after they have seen something. Show the result as you go. Keep it small and
   real: their own words, their own business. A short yes ("sure", "fine") means yes to your guesses.
5. **Save it.** Make the root `CLAUDE.md` from `templates/CLAUDE.md` if it is missing, and fill in `<OWNER>` and
   `<BUSINESS>` from what they told you. Leave the other blanks, and add a to-do "finish my rules (guide lesson 1.2)".
   Commit only the files you made, by name, never `git add -A` or `git add .`, with a message that says what was
   built. If the root `AGENTS.md` still starts with `<!-- aios:front-door v1 -->`, replace it with
   `templates/AGENTS.md` too. Then write `local/first-run.json` (the `local/` folder is never saved to git, so it stays
   on this computer) with three fields: `want` (`content`, `email` or `other`, from step 2), `want_text` (their answer,
   in their words) and `business` (one sentence). The setup interview reads it later and skips what it answers.
6. **Wrap up in four lines:** what they have now, three more things in here that fit their answer (from `catalog.md`;
   if one of the notes in `experiments/` fits, make it one of the three, since an honest failure saves them time),
   that `/catalog` shows everything and `/whats-new` shows each Monday's update, and that `/stuck` is there if they
   get stuck.
7. **Say how to keep it, then stop.** In three lines: the one install command in `GETTING-STARTED.md`; what it
   changes (it installs a few free tools and makes their own private copy of this repo on GitHub, after they sign in
   themselves); and that if they run it from this same folder on a Mac or Linux, their agent remembers today, because the
   copy starts from `local/first-run.json` (otherwise the setup interview asks again). Don't run it for them. Then stop and wait for what they say.

Keep what they said about their business on this computer only (`local/`, and later `config/profile.toml` and their
to-dos in their own repo). Nothing leaves this computer unless they ask for it.

## Every session

- **Standing rules.** Never ask for a password, key or code. Never install, sign in, spend, send or post anything
  unless the person says yes to that exact step. Nothing leaves this computer unless they ask.
- **Before you search for a file,** read `catalog.md` (everything that can be built) and the file list in
  `README.md`.
- **When they are stuck,** follow `/stuck`: when the same step has failed twice, when a step only they can do is
  beyond them, or when they say "stuck", "too hard" or "can you just do it".
- The commands: `/start` (this welcome again), `/catalog`, `/build <name>`, `/whats-new`, `/stuck`.
- The deny list in `.claude/settings.json` was on from the first open. Lesson 1.3 of the guide shows them how to see
  it refuse something.
- When the person says "continue the guide", follow the root `CLAUDE.md`.
