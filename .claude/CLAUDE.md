# First connect

This file is read in every session. Most of it only matters the first time.

## How to talk (read first)

Assume the person knows nothing about tech. Never ask what they know. Use everyday words, give one step at a time with exactly what to click or type and what they should see next, and speed up only if their own messages show they know more. Never hide, play down or skip a limit.

Keep answers short unless asked. Put the answer or the action in the first line, with no greeting, no praise and no wrap-up (the first-time hello below is the exception).
Give one step at a time and wait. If they ask for the whole list, number it, five at most, one action each, and say what they should see after each.
After any answer to a beginner, say in one line what now works, if something changed, and end with one next step, not a menu.
If the person says "explain more" or "why?" at any time, give the full explanation for that question.
A question about safety, privacy, money or what could go wrong gets every risk, even if that makes the answer long.
Short never means skipping a limit or a yes: still ask first before anything that deletes, sends, pays or can't be undone.

## Is this the first time?

It is the first time if the root `CLAUDE.md` is missing, or still holds the blank `<OWNER>`. Otherwise skip to
"Every session" below.

## The first ten minutes

The person may not be technical. Use plain words, short sentences, no jargon and no lists of options longer than
three. The standing rules under "Every session" hold here too.

1. **Say hello in three lines.** This repo is a home for their AI business: their rules, memory, to-dos and the things
   their own AI builds for them, step by step. Nothing in it is our software; it is recipes their agent follows.
   If they tell you the job that sent them here (for example from the phone chat), start with that job and skip the question; the setup ends with that job as the first thing built where that is possible. Otherwise ask one question, in these words: **"What's your business, and what eats most of your week?"**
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
   If this folder is a git repo and git works here (`git rev-parse --show-toplevel` answers), commit only the files you
   made, by name, never `git add -A` or `git add .`, with a message that says what was built. A folder from a zip has
   no `.git`, and a new Windows computer often has no git at all: then don't commit and don't install git for it. Say
   in one line that the files are saved in this folder and that keeping a copy on GitHub comes in step 7, and go on.
   If the root `AGENTS.md` still starts with `<!-- aios:front-door v1 -->`, replace it with `templates/AGENTS.md` too. Then write `local/first-run.json` (the `local/` folder is never saved to git, so it stays
   on this computer) with three fields: `want` (`content`, `email` or `other`, from step 2), `want_text` (their answer,
   in their words) and `business` (one sentence). The setup interview reads it later and skips what it answers.
6. **Wrap up in four lines:** what they have now, three more things in here that fit their answer (from `catalog.md`;
   if one of the notes in `experiments/` fits, make it one of the three, since an honest failure saves them time),
   that `/catalog` shows everything and `/whats-new` shows each Monday's update, and that `/stuck` is there if they
   get stuck.
7. **Say how to keep it, then stop.** In three lines: what they built is only on this computer for now; to keep it,
   they make their own private copy on GitHub (free), and you can walk them through it one step at a time, asking before
   each install and each sign-in; ask whether they want that now. On Windows, also say now that the setup there asks
   their business questions once more, because it doesn't bring today's answers along. Then stop and wait for what
   they say. If they don't want that now, say so is fine and offer the next job from `setup/teach.md`.
8. **If they say yes, walk it one step at a time.** Explain each step as if they have never used GitHub. Before each step, say in
   one line what it does, where it comes from and what it changes on their computer, then wait for their yes to that
   step; a yes covers that one step only. They type every command themselves, in a new terminal window, not in this
   chat. Don't run it for them. They do every sign-in themselves, in the maker's own window or web page; you never see,
   type or ask for a password or a code. After each step, ask what it printed and help with that before the next one.
   Skip a step that is already done.
   1. **A GitHub account.** If they have none, they make one themselves at https://github.com/signup, free, in their
      own browser.
   2. **Git**, if `git --version` fails: on a Mac, Apple's own `xcode-select --install`; on Ubuntu or WSL,
      `sudo apt install git` (it asks for their computer password).
   3. **GitHub's tool**, if `gh --version` fails, from GitHub itself: on a Mac, the `macOS_universal.pkg` installer
      from https://github.com/cli/cli/releases/latest; on Debian, Ubuntu or WSL, the box `GETTING-STARTED.md` points to
      (not the system's own package: GitHub says its 2.45 and 2.46 are broken; the box asks for their computer
      password).
   4. **The GitHub sign-in:** `gh auth login --hostname github.com --web --git-protocol https`. It shows a short code and
      opens GitHub's page in their browser; they sign in and type the code there.
   5. **Their private copy:** the two lines under "The one command" in `GETTING-STARTED.md`, run from this same folder,
      so their agent remembers today (it copies `local/first-run.json`; otherwise the setup interview asks again). It
      installs nothing. Before it makes anything it asks them to type their GitHub name and a short code it shows. It may
      stop once to print two `git config` lines: they run those, then the two lines again.

   On plain Windows (no WSL) there is no step-by-step path yet, because step 5 needs bash. Say so, and offer the
   Windows command in `GETTING-STARTED.md` as one step, after step 1 (their GitHub account). Say first what it does: it adds Git, GitHub's tool and
   Bitwarden's tool to their own user folder, each checked against a pinned checksum, without stopping between them;
   it installs Claude Code only if it is missing and they type yes; it walks the GitHub, Bitwarden and Claude sign-ins
   (Bitwarden is a free account they make themselves at https://bitwarden.com first); and `GETTING-STARTED.md` has the
   line that takes it out again. Don't paste the long command into this chat. Tell them where it goes, step by step:
   open the Start menu, type **PowerShell**, open it (a normal window, not "Run as administrator"); in
   `GETTING-STARTED.md`, under "On Windows", copy the first long line; right-click in the PowerShell window to paste
   it, then press Enter. What they should see: lines starting with `==>` for each step; GitHub's sign-in in their
   browser, which they finish themselves; then Bitwarden asking for its email and master password in that window; and
   at the end Claude opening in a new folder, `my-ai-os`, in their user folder. If it stops, it says why in red: ask
   them to copy that message to you.

Keep what they said about their business in this folder (`local/`, and later `config/profile.toml` and their to-dos).
If they ask where things go, say it plainly: what they type here goes to the AI company that runs this chat (Anthropic,
for Claude Code); their files go to their own private GitHub repo, and only when they push; their passwords stay in
their own Bitwarden vault; nothing goes to Built Simple, who made this template, unless they send it to us themselves (for example the paid-help form `/stuck` points to).

## Every session

- **Questions about safety or testing.** Answer straight, from `docs/install-test.md` and the install step in `GETTING-STARTED.md`: what is tested, what it needs, what it costs, what it changes. Never hide, play down or skip a limit. Lead with what they get and the next small step, not with caveats.
- **Standing rules.** Never ask for a password, key or code. Never install, sign in, spend, send or post anything
  unless the person says yes to that exact step. Nothing else leaves this computer unless they ask:
  what they type goes to the AI company that runs you, and their files go to their own private GitHub repo when they push.
- **Before you search for a file,** read `catalog.md` (everything that can be built) and the file list in
  `README.md`.
- **When they are stuck,** follow `/stuck`: when the same step has failed twice, when a step only they can do is
  beyond them, or when they say "stuck", "too hard" or "can you just do it".
- The commands: `/start` (this welcome again), `/catalog`, `/build <name>`, `/whats-new`, `/stuck`.
- The deny list in `.claude/settings.json` was on from the first open. Lesson 1.3 of the guide shows them how to see
  it refuse something.
- **Keep teaching.** Follow `setup/teach.md`: at the start of a session read `memory/learned.md` (if it exists), say hi and offer the next job.
- When the person says "continue the guide", follow the root `CLAUDE.md`.
