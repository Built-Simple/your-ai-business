# The tools we use and why

Last checked: 2026-12-21

**The short version:** pay for one thing, your model provider. Everything else should be free, open, or easy to replace. We expect to swap most of it within a year.

## The choosing rules

1. **Swappable or free forever.** Before you adopt a tool, write down what replaces it and how much work the swap is. Free forever means open source, self-hosted, or a standard protocol. Swappable means a thin adapter sits between your workflow and the tool, so a swap is a config change, not a rewrite.
2. **Prefer standard interfaces.** A command line, git, plain files, IMAP/SMTP mail, rclone, and OpenAI-compatible APIs all outlive any one product.
3. **Pay only your model provider.** Most paid AI tools are thin wrappers the model provider will catch up with. Two exceptions: you can show a return in your own numbers, or the paid thing sets up an environment where the work is yours (your files, your folders, your rules). An environment you own is not a "tool" in this sense.
4. **AI is not done advancing.** Today's tools will look weak in six months. Build so any tool, model or pipeline can be replaced at any time, and treat a replacement as normal work, not a loss.
5. **Check what you already have first.** Before you brief an install or call something a gap, search your own repo and folders for the tool. It may already be in use. We once planned a "first install" of a video model that had been running for weeks. A one-line search would have caught it.
6. **Free accounts on business email, never personal.** If a job needs a free account, make it on a business address you control. Keep a row for it in your accounts list the same day. A site that bars agents or second accounts gets a human question first. A captcha, phone check or ID check goes to a human.
7. **A password vault the agent uses without reading.** The agent can fill a login or run a command with a credential injected, but it never sees the value. See "The vault rule" below.
8. **Keep your own copy.** Keep each workflow's state in files you can copy, treat a free tier as a loan, pin versions, and give any tool with no second option a dated exit note. See the rule [Keep every tool swappable](../rules/swappable-tools.md).

## The vault rule

The agent needs to log in to things. It does not need to know the passwords. We built our own small helpers for this; this repo does not ship them yet, so treat this as the design to copy.

- A search helper finds a login by site name and returns metadata only: item name, site, username, dates.
- A fill helper puts the credential into a login form in a browser tab.
- A run helper puts one credential into a single command's environment for that command only.
- The agent never prints, logs, copies or pastes a value. If a tool would return one, print only whitelisted fields.
- Before you ask a human for any password, search the vault by site name. Most of the time it is already there.
- A phone tap, text code, captcha or ID check still goes to a human with the exact prompt.

See [the agent never holds secret values](../lessons/04-the-agent-never-holds-secret-values.md) for the full rule.

Not tested by us: how well these helpers work with vaults other than the one we use. The idea (metadata search, fill, run) should carry over.

## The tools, by job

One line each. Every one has a swap path.

| Job | Tool | Why |
| --- | --- | --- |
| Agent harness | Claude Code | The agent runs commands and edits files on your machine. Swap path: any agent that can run a shell and read a rules file. |
| Repo and review | git, GitHub, `gh` | Plain history, easy undo, and a second reader before anything ships. All are standard. |
| Video | ffmpeg | Free, scriptable, does nearly every cut, encode and loudness job. |
| 3D and renders | Blender | Free, scriptable from the command line, and good enough that we have not needed a paid renderer. |
| Browser automation | Playwright and Chromium | Open source, drives a real browser from scripts, and works headless. |
| Files and cloud drives | rclone | One command line for many drive providers, so changing providers is a config edit. |
| Password vault | Bitwarden CLI | Open source, can be self-hosted, and has a command line a fill helper can wrap. |

## Before you add a tool: a short checklist

1. Search your own repo and folders. Is it already there under another name?
2. What job does it do that you cannot do today? Say it in one sentence.
3. Is it free forever, or can you name what replaces it?
4. Does it need an account? If yes, make a free one on a business address and log it.
5. Does it need a credential? Put it in the vault and use the fill or run helper.
6. Does it cost money? Then you need proof of return in your own numbers, or it must build an environment you own. If neither, skip it.
7. Where does it sit? Put a thin wrapper script around it so a swap touches one file.

## When a better tool arrives

It will. When it does:

- Try it on one real job beside the old one, and compare the outputs, not the marketing.
- If it wins, change the wrapper. Keep the old tool's name in a note so you know what it was.
- If the new tool needs a paid plan, apply rule 3 again.
- Do not feel bad about dropping a tool you set up last month. That is the plan.

## What we have not tested

- We have not compared every vault, browser driver or drive tool against the ones named here. These are the ones we use, not a ranking.
- Tool versions drift. Check a tool still behaves as written here before relying on a command from this page.

## The long list

The tool library has the longer list, grouped by job: [tool-library](../tool-library/README.md). Treat every entry the same way: name the swap path before you adopt it.

## Mistakes we made

- **We called something a gap without searching.** The tool was already running. Search first.
- **We let a login helper's output be read by the agent.** Credential-returning calls must print only a short list of safe fields.
- **We almost let a paid tool become load-bearing.** If you cannot say what replaces it, it is not safe to depend on.

## What changed

- 2026-12-21: first version.
