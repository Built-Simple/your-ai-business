# Your AI Business, a Built Simple product

**Made for people who want to take their AI past the app.**

**What you get:** an AI that knows your business, keeps your rules, memory and to-dos in plain files you own, and does
real jobs with you: replies, price lists, checklists, whatever eats your week.

**Start on your phone, with any AI app (the free plan is fine):** say **"Open built-simple.ai/free and interview me."** If your app can't open it, or the page doesn't interview you, paste the text in `chat-start/paste-in.md` instead
About ten minutes later you have one useful job done and a one-page plan. No computer, no install, no account with us
(`CHAT-START.md`).

**When you want it on your own computer:** one pasted line and one sign-in puts a folder on your computer where your
AI works and saves everything, so your data stays with you (`GETTING-STARTED.md`). It needs a computer and a paid Claude
plan or pay-as-you-go account. The install steps (folder and settings) were run on a clean Windows 11 PC; the real pasted line, Claude's sign-in and the Mac install have not been tested yet. How it was tested, and
what is still to do: `docs/install-test.md`.

This repo is the free template: the method, written down. How to give an agent rules, a memory, a to-do list, a place
to record facts that go stale, and a way to hand work over without losing it. Nobody's files are in it.

**No GitHub account? You don't need one to start:** see "Start from the zip" near the top of
[GETTING-STARTED.md](GETTING-STARTED.md) (on Windows, right-click the zip and Extract All first).

**Opened this repo in Claude Code? Just say hi.** It asks you one question and builds your first thing with you in a
few minutes. To install everything from scratch, start with [GETTING-STARTED.md](GETTING-STARTED.md).

## What's new

**0.3.0, 2026-12-21:** [playbooks/](playbooks/README.md), seven how-tos on how we actually do the work: making a
Short, cutting and checking a video, a second reader, merging safely, when something breaks, the tools we use, and
keeping agents running. 0.2.0, the same day, brought one command for a
Mac or a Linux desktop (`bootstrap.sh`). A new release comes out every Monday: see [CHANGELOG.md](CHANGELOG.md) or the
[Releases](https://github.com/Built-Simple/your-ai-business/releases) page.

## What's in here

- `catalog.md` - everything you can build, with time, cost and what each needs. Your agent reads it.
- `recipes/` - the builds: each tells your own agent what to build and why, and it builds its own version (six quick
  ones need no account and take five minutes; `recipes/_TEMPLATE.md` is the shape).
- `templates/` - starter `CLAUDE.md` and `AGENTS.md`, and how to keep the rules
  files of several agent programs as one source. You or your agent write each file.
- `playbooks/` - how we actually do the work: seven how-tos, updated as we learn (see the list inside).
- `method/` - how memory, the to-do tree and live facts work.
- `memory/` - the memory folder, with three made-up examples and an index.
- `todo/` - the goal -> project -> sub-project -> task skeleton.
- `docs/` - live facts, jobs and needs-owner files, plus postmortem, runbook
  and plan templates.
- `lessons/` - 38 short lessons on running agents safely, each from something that went wrong for us.
- `examples/` - made-up data to try a build on before you use your own.
- `rules/` - one rule per file: the line for your `CLAUDE.md`, why, and a good and a bad example.
- `guide/` - the free course your own agent takes you through: the trunk, lessons 0.1 to 4.4, each with a check that has to pass (`tools/guide`), then ten branches (B to K) of principles and practice that you read and do with your agent, with no check.
- `setup/` and `profiles/` - the intake questions and four example profiles.
- `install.sh` and `tools/aios-doctor` - the one install command, and a plain-words health check.
- `workflows/` - starter workflows: none is ready yet. Five are in `not-ready-yet/`, each with a Proof that says what went wrong.
- `tools/run-tests` - runs every test suite (root `tests/` and each recipe) and fails on an empty run, an all-skipped run, or a missing runner or package. Run it before you open a PR to this repo (first `python3 -m pip install pytest` and each `recipes/*/requirements.txt`; without them it fails and names the package). The suites test the template as it ships: in your own repo, once you use it, some will fail, and that says nothing about your repo (`tools/aios-doctor` is the check for that).
- `experiments/` - things we tried and what happened, the failures too, grouped by what you want to do. Written by `tools/build-experiments` from one data file.
- `tool-library/` - every tool we tried, with the verdict (keep, maybe, dropped) and what we learned, dropped ones included. Start at `tool-library/index.md`.
- `connectors.md` - pointers to install the tools you will want, with links to
  their own docs. Nothing is copied.

## What this is not

It is not an app, and it is not compliance advice. Running without a security
boundary means an agent with a shell can reach any key that is not kept out of
its reach. The lessons pack explains how to limit that.

## Get involved

Questions: open an issue.

## License

MIT. See `LICENSE`.
