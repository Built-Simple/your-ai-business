# Using OpenAI Codex with this template (preview, held draft, not tested by a person)

For owners who already pay for ChatGPT. **Nobody has signed in to Codex with this template yet.** Do not say it works
until a person has run `docs/codex-test.md`. Terms read 2026-12-30 (our register: ST-30, gray): attended use only, and we
never hold your sign-in. Do not set up timers or overnight jobs with Codex on a personal sign-in; OpenAI's pages don't say it is allowed.

## What is in the folder

- `AGENTS.md` (front door): Codex reads it. It sends the agent to `.claude/CLAUDE.md` for the welcome, and to
  `.claude/commands/*.md` when you type /start, /build and the rest (typed words, not a slash menu).
- `.codex/config.toml`: the safety settings. Codex loads it **only after you trust this folder**. If it never asked you,
  these rules are not on (see the check in `docs/codex-test.md`).
- `.codex/rules/aios.rules`: commands Codex may not run.

## Safety rules: what was tested (Codex 0.180.0, Linux, 2026-12-30, with `codex sandbox` and `codex execpolicy check`; no sign-in)

Codex has two separate tools. Neither is a wall against a person who tells it to break out. The file profile was seen refusing in a sandbox test; the rules file was only checked with the policy evaluator.

**1. Files it cannot read or change (the permission profile in `.codex/config.toml`).** Tested refused:

| Tried | Result on Linux |
|---|---|
| read `.env`, `sub/.env`, `sub/.env.local` in the folder | Permission denied |
| read `~/.ssh/...` | Permission denied |
| write a file in the folder | allowed (that is the job) |
| write outside the folder (home) | read-only file system |
| write into `.codex/` or `.git/` | read-only file system |
| edit `~/.codex/config.toml` | read-only file system |
| reach the internet (`curl`) | failed (network is off) |

The other denied folders (`~/.aws`, `~/.gnupg`, `~/.netrc`, `~/.git-credentials`, the GitHub and Bitwarden sign-in folders) are
in the file; only `~/.ssh` and `.env` were tried. **Windows and Mac were NOT tested.** OpenAI says Windows enforces this only
with its newer sandbox ("MXC") or "elevated" mode, and that "unelevated" may refuse the profile. The first Windows run checks it.
OpenAI says a profile the sandbox can't enforce is refused (ST-30; we saw one error, for a profile naming a missing `[permissions]` table, and nothing else). A folder you have **not trusted** loads no profile at all.
Codex's own sign-in file (`~/.codex/auth.json`) and Claude's (`~/.claude/.credentials.json`): under the profile the home folder was not visible to the sandbox at all (fake files in a throwaway home were "No such file"), and both folders are denied by name in the file as well. `.git/` is read-only inside the sandbox, so Codex cannot commit or change git settings without asking you to let it out: that is not broken, it is the guard.

**2. Commands it may not run (`.codex/rules/aios.rules`).** Checked with `codex execpolicy check` (the policy evaluator): **not yet seen refusing in a live Codex session**:

- Refused by the evaluator: `git push --force`, `-f`, `--force-with-lease` (also with `origin`, or `origin main`, before the flag), `gh repo delete`,
  `gh repo edit`, `gh auth token`, `bw get|list|export|unlock`, `sudo`.
- **NOT caught, by design of the rule type (it matches only the start of a command):** `git -C folder push --force`,
  `git push origin otherbranch --force`, the same command inside `bash -lc "..."` or `powershell -Command "..."` (the check
  returned no match for these), and any program that does the same by another name.
- OpenAI's page says rules govern commands that run **outside** the sandbox. We have not seen them stop one inside it. What
  actually stops a push in practice is that the sandbox has no network until you approve a request, and `approval_policy = "on-request"`
  asks you first. **Your "no" to an approval request is the real guard.** An agent that asks to leave the sandbox is asking you.
- `rm`, deleting local files, and `git push` without a force flag are not blocked: Codex asks first only when it wants to leave
  the sandbox, and a push needs the network.

Compared with Claude Code's `.claude/settings.json` list: reading secrets and editing its own settings are blocked in both (tested for
Codex on Linux only); the `bw`, `gh` and force-push lines are weaker here (start-of-command match only).

## Free plan or not

Three OpenAI pages, read 2026-12-30 (a worker, no sign-in): the GitHub README recommends signing in "as part of your Plus, Pro, Business,
Edu, or Enterprise plan" (Free not named, not excluded); the help page 11369540 says "Codex is included across ChatGPT plans,
including Free and Go" and lists the CLI as a client; the pricing page shows Free with "quick coding tasks" and names only the desktop app.
They don't clearly conflict, and none confirms the CLI on Free. **Settled only by a person signing in on a blank free account**
(step 2 of the test script). Until then say "Plus or higher" and nothing about Free.

## Not done yet

- `-Harness codex` in the Windows installer with undo: **not built**. It will go into the one installer after #44 lands (the line's ruling, 2026-12-30), not into a separate script.
  Until then the person installs Codex with OpenAI's own one-liner, shown in the test script.
- Data note: what OpenAI keeps or trains on for a ChatGPT sign-in was not read (the privacy page). Say nothing about it.
- Guides and free-page text still say Claude. Nothing public changes in this PR.
