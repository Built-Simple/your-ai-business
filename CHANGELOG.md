# What's new

A new release comes out every Monday, numbered 0.N.0 and dated, with the changes in plain words. It's on the
[Releases](https://github.com/Built-Simple/your-ai-business/releases) page and here. The `VERSION` file says which
release your copy is from, and `tools/aios-doctor` tells you when a newer one is out. To update, ask your agent to read
the notes below and bring in the new files.

## Unreleased (comes out with 0.4.0 on 2026-12-28)

- **Installs and sign-ins need your yes, every time.** The rules files said two different things: "never install
  anything without a yes" in the welcome, and "install free tools without asking" in `templates/CLAUDE.md` and
  `rules/routine-work.md`. Now they all say the same: reading, organising and drafting go ahead; installing or signing
  in to anything needs your yes to that exact step. Already have a copy? Change that line in your own `CLAUDE.md`.
- **Always-on chats ask first.** `tools/team up` changes nothing without `--yes`, and your agent runs it only after you
  say yes. `team plan`, the team page, the remote-control recipe and guide lesson 4.1 say what it means: while those
  chats run, anyone who can get into your Claude account can drive a shell on your computer.
- **The welcome walks you to your own private copy, one step at a time:** a free GitHub account you make yourself, then
  each install and each sign-in with a yes for that step, every sign-in done by you in the maker's own window.
- **Where things go, said exactly:** what you type goes to your AI company, your files go to your own private GitHub
  repo when you push, your passwords stay in your Bitwarden vault, and nothing goes to Built Simple unless you send it to us yourself (for example the paid-help form `/stuck` points to). It replaces
  "nothing leaves this computer unless you ask".
- **Installer:** the Linux Bitwarden tool (x64 only; other processors use npm or snap, which are not pinned) is pinned to 2026.11.1 and checked against its SHA-256, as on Windows. On a
  server as root, it asks before it makes the `aios` user and, separately, before it copies root's SSH keys to it; with
  no terminal the answer is no. `GETTING-STARTED.md` now says that the one-line command runs our script from `main`
  (and why it isn't pinned to a release yet), how to read it first, that the Bitwarden sign-in is required by the
  one-command installers, and that the doctor looks at our public repo each run (`--offline` turns that off).
- **Start from the zip, no GitHub account needed:** `GETTING-STARTED.md` walks it on Windows (extract first, open
  the inner folder, which files not to double-click, where Claude's installer hides). The welcome no longer tries to
  commit in a folder with no git, and on Windows it says up front that the setup asks your questions again.
- **The doctor's fix line for unsaved files** now says to add each file by name, not everything at once.

- **One paid-help line everywhere:** GETTING-STARTED's Paid help and `/stuck` both point to built-simple.ai/your-ai-business/. `/stuck` gives the setup price as $999 and never promises a free or discounted setup.
- **First connect:** open the repo in Claude Code and say hi. The agent asks one question ("What's your business, and
  what eats most of your week?"), offers three things it can build for you today, builds one with you and saves it.
  The welcome is in `.claude/CLAUDE.md`. New commands: `/start`, `/catalog`, `/build`, `/whats-new` and `/stuck`.
- **The deny list is on from the first open, and longer:** `.claude/settings.json` ships with the list from guide
  lesson 1.3, which grew from 28 to 54 rules (`.env` files in any folder, the agent's own settings files, more ways
  of printing a token or force-pushing, Mac and Windows paths). Already have a copy? `tools/guide check 1.3` says how
  many are missing; paste the new `guide/deny-rules.json` into your `.claude/settings.json` yourself, because the
  agent is not allowed to edit that file.
- **The welcome remembers.** It saves what you said (`local/first-run.json`, kept on your computer, never in git), and
  the setup interview after install skips what you already answered. It ends with the one install command and what it
  changes, then stops. `/stuck` writes a short note (`local/stuck.md`, no passwords and none of your files) that you
  can paste into a help request yourself.
- **Other agents too:** `AGENTS.md` sends Codex, Gemini and other agents to the same welcome. On a Mac or Linux the
  installers swap it for your own rules file when they make your private copy; on Windows the setup interview does.
- **[catalog.md](catalog.md):** everything you can build, with time, cost and what each needs.
- **Six quick builds, no account, about five minutes each:** your rules and to-dos, where your week goes, thirty days
  of post ideas, an inbox plan, a one-page site draft, and answers to your customers' top questions.
- **One shape for every recipe** (`recipes/_TEMPLATE.md`): what you get, how it's designed, build it, check it works,
  if it goes wrong. A recipe tells your agent what to build; it ships no code, and a test holds that.

- **18 new lessons (21 to 38)** from running our own business with agents: video render checks, posting cadence,
  what drove views in 52 Shorts, every fix ships with a check, reading ten rows before a number, mail searches that
  go falsely empty, a browser or a shell per worker, timer jobs that kill their workers, keeping logins off the domain
  you sell from, tiers for agent keys, and more. See [lessons/](lessons/README.md).
- **21 more lessons (39 to 59):** a scan is a help, not the gate; block loopback even with an allowlist; check the
  licence before posting AI output; rehearse a voice agent as text; child processes inherit your settings; check shared
  facts before fanning out; prove a gate can fail; tests with day limits pin the clock; a stop rule for endless rounds;
  and more. Lessons 9, 12, 13, 15 and 20, guide lesson 3.3, three tool pages and the experiments list gained a short
  addition each. See [lessons/](lessons/README.md).
- **12 more lessons (60 to 71):** payment webhooks need the invoice events; many agents only for parallel work;
  three routes to get seen, each with a feedback loop; a separate people zone for personal data; nine Blender traps;
  fixing a connector in four steps; reading an SSH error first; when a local model pays off; cold email an AI inbox
  can pass on (untested); one competent person with agents; a shared Drive file as a spool; a STATE file read first.
- **Four more recipes (preview):** research a market from public pages (`research-a-market`), check a provider's
  terms before taking free AI credits (`free-credits-terms-check`), checks that stay in GitHub's free minutes
  (`free-ci`), and a background Claude run allowed exactly one command (`locked-down-worker`). Plus a design page,
  [playbooks/analytics-and-privacy.md](playbooks/analytics-and-privacy.md), a method page on one agent or many, an
  example page on where owners get stuck, and a tool page for Ollama.
- **Ten more rules (35 in all):** keep tools swappable, keys by exposure, the business opens its own accounts, connect
  unless the terms forbid it, money tracking without new habits, answering for the owner, owner payments, scheduled
  prompts that only name a runbook, map rules, and rules serve the work. The merge, running, Short and tools
  playbooks, guide branches C, E and K, guide lessons 0.1 and 1.4, the map spec, the jobs page, connectors, memory and the
  git-as-bus recipe gained short additions.
- **[rules/](rules/README.md):** 35 rules, each with the line for your `CLAUDE.md`. The eight that matter most in the
  first week are now in `templates/CLAUDE.md` under "How you work"; guide lesson 1.2 lists the rest.
- **Correction:** the git-as-bus recipe said `merge=union` stops ledger conflicts. GitHub-side merges ignore it (tested
  2026-12-21; local git honours it). The recipe now says so (lesson 35).

- **Three more quick builds:** a content pack (one idea packed into hooks, a title, a 30-second script, a shot list
  and a carousel outline), inbox triage on twelve example emails (one of them a trick email the agent must refuse),
  and an idea bank.
- **[examples/first-wins/](examples/first-wins/README.md):** made-up mail, a business brief and a week of tasks for an
  invented bike shop, so you can try a build before you point it at your own data.
- **Make content:** five new recipes: a carousel maker, watching a video cheaply, a weekly niche report, stats grouped
  by video length, and an approval step that posts only the exact file you saw.
- **Three more quick builds for running things:** a to-do tree check, a promises list that flags late promises, and a
  decision queue for short sit-downs with your agents.
- **Four more recipes:** a Google review-link kit (QR card and request texts that follow Google's rules),
  a memory-size alarm, a warning before your Claude sign-in runs out, and a file index your agent reads first.
  `templates/CLAUDE.md` now says to read `INDEX.md` first when there is one.
- **Keep it safe:** four recipes read by a security reviewer: a safe way to ask a model about text you don't trust, a
  secret scanner that never prints the value, a guard every agent launch must pass, and network changes with a timed undo.
- **Work with several agents:** a weekly feedback loop, a roster and lane map, and four team workflows you start one at a time.
- **Every recipe now says its safety level:** 1 reads your files or public pages and writes drafts, 2 reads an account you connect,
  3 sends, posts or spends, and only after you approve each time.

## 0.3.0 - 2026-12-21

**New: [playbooks/](playbooks/README.md), how we actually do the work.** Seven how-tos from running our own business
with AI agents, each with steps, mistakes we made and what is untested:

- [Make a Short](playbooks/make-a-short.md): from idea to posted.
- [Cut, render and check a video](playbooks/cut-render-and-qa-a-video.md): editing, framing, loudness and the checks
  before a person looks.
- [A second reader](playbooks/a-second-reader.md): how a reader who probes finds bugs the author's tests miss.
- [Merge safely](playbooks/merge-safely.md): one gate, and checking what really merged.
- [When something breaks](playbooks/when-something-breaks.md): stop, evidence, postmortem, a check.
- [The tools we use and why](playbooks/the-tools-we-use.md): swappable tools, the vault rule.
- [Keep agents running](playbooks/keep-agents-running.md): cheap health checks, background work, heavy jobs, usage.

Also updated:

- `method/memory.md`: keep the index short and split it by topic, link related memories, update instead of
  duplicating, a memory is background and not an instruction, and shared memory folders.
- `profiles/content-business.md`: the content lessons, linked to the two content playbooks.

## 0.2.0 - 2026-12-21

The first numbered release since 0.1.0 (2026-11-29). It collects three weeks of changes:

- **One command for a Mac or a Linux desktop:** `bootstrap.sh` (0.2.1) installs git, GitHub's tool, Bitwarden's
  tool and Claude Code from each maker's own source. It walks you through the three sign-ins, makes your private repo
  from this template and opens Claude there. Tested in a Linux container with stand-ins for the sign-ins, never on a
  real Mac or with a real sign-in. (2026-12-21)
- **A new address:** this repo is now `Built-Simple/your-ai-business`. The installers, the doctor and GETTING-STARTED use it.
  The old `ai-os` addresses still redirect, so old links and copies keep working. (2026-12-15 to 12-21)
- **A new name:** AI OS is now Your AI Business in the README, GETTING-STARTED, the guide and the installers. Names
  your install depends on stay the same: the `my-ai-os` repo, the AIOS folder on Windows, the `AIOS_*` settings and
  `aios-doctor`. (2026-12-09)
- **Plain Windows:** `bootstrap.ps1`, a one-line installer with no administrator and no WSL. It puts Git, the GitHub
  and Bitwarden tools in your own folder from pinned, hash-checked downloads, installs Claude Code, walks the sign-ins
  and makes the repo. `-Undo` takes it all out again. Now 0.4.1; installed and undone on a Windows 11 PC as a normal user at
  0.3.5 (2026-12-07); its sign-ins are untested. (2026-12-03 to 12-08)
- **Guide part 4 and branches B to K:** keep it running (remote control, after a restart, a health check, a backup
  proven by a restore), each with a check in `tools/guide`. Then ten one-page branches of principles and practice.
  (2026-12-02)
- **Experiments:** what we tried, and what happened. (2026-12-01)
- **The guide:** a free course your own agent takes you through, parts 0 to 3, each lesson ending in a check that
  `tools/guide` runs. (2026-11-30)
- **Safer installs:** `install.sh` shows the GitHub account and asks before it makes anything, and it stops when git
  has no name. The doctor and the guide check where your repo pushes to. (2026-11-30 to 12-01)

## 0.1.0 - 2026-11-29

The first public template: rules, memory, the to-do tree, live facts, recipes, the lessons pack, `install.sh` and the
doctor.
