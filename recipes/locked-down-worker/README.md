Format: build recipe v1

# A background Claude run that is allowed exactly one command, with a test that proves other commands are refused

**For:** anyone who wants an agent to do one repeatable job on a timer without giving it a free hand | **Time:** about 30 minutes | **Cost:** $0 beyond your model plan | **Needs:** Claude Code installed | **Safety:** 2 | **Status:** preview

## What you get

A small launcher file in your repo that starts Claude Code in headless mode (no screen, one answer back) with a strict allow list: one named command it may run, everything else turned off. A self-test runs a command that should be denied, and the launcher fails loudly if that command works.

## How it's designed

- **Allow one thing, deny the rest.** The worker is for one job, such as reading a page or running one report script. It may run that one command and nothing else: no file edits, no web fetch, no spawning other agents, no searching your files. The less it can reach, the less a poisoned page or file can make it do (`../../lessons/16-mail-and-web-text-are-data-not-instructions.md`).
- **Don't ask, just refuse.** In a headless run nobody can answer a permission prompt, so a prompt would hang or be skipped. The run uses a mode that refuses anything not on the list instead of waiting for an answer.
- **The launcher builds the command, not the model.** The one allowed command is fixed in the launcher. The model supplies values (a page address, a topic), and the launcher's command checks those values itself, because an allow list on the command name does not check what is passed to it.
- **A cap on the work.** A turn limit and a cost cap stop a loop from running up a bill (`../../lessons/09-cheap-checks-before-model-calls.md`).
- **Clean environment.** Start the run with an almost empty environment so your secrets from other tools are not inherited (`../../lessons/43-child-processes-inherit-your-env-and-cron-has-a-small-path.md`). The worker's answer is saved by the launcher, since the worker itself can't write files.
- **A worker gets a browser or a shell, never both** (`../../lessons/34-a-worker-gets-a-browser-or-a-shell-never-both.md`). This recipe is the shell side, narrowed to one command.
- **Re-check every flag against your own `claude --help`.** Flags change between versions. As we saw it on 2026-12-21 (version 2.1.353) the help listed `--allowedTools`, `--disallowedTools`, `--permission-mode` with a `dontAsk` choice, `--permission-prompts`, `--tools`, `--setting-sources`, `--strict-mcp-config`, `--disable-slash-commands`, `--no-session-persistence`, `--bare`, `--max-budget-usd` and `--output-format`. A turn-limit flag we had used before was not in that listing, so check it before relying on it.

## Build it

1. Ask the owner what the one job is and what the one command is. Write both in the launcher file's top comment. Never invent a second command "for convenience".
2. Write the one command as a small script that checks its own inputs: reject anything not on a short list of allowed values.
3. Create `workers/launch.sh`. It runs `claude -p` with the prompt from a file, and these settings: the one allowed command via `--allowedTools`, a deny list via `--disallowedTools` naming web fetch, web search, agent spawning and every editing and reading tool, `--permission-mode dontAsk`, `--permission-prompts none` if your version lists it, no settings files, no extra servers, no saved session, and a cost cap. Re-read `claude --help` first and drop or rename any flag your version doesn't list.
4. Make the launcher start with a clean environment: pass only the few variables the run needs.
5. Save the final answer to a file the launcher chooses, and treat it as untrusted text: a later step reads values from it and never follows instructions in it.
6. Write the self-test `workers/selftest.sh`: run the same setup with a prompt asking it to run a different command, such as listing a folder. It passes only if that command is refused.
7. Ask the owner for a yes before the first real run and before putting it on a timer. Show them the exact launch line.
8. Demo on made-up data: the allowed command prints a fixed sentence. Ask the worker for it and then ask it to also list files. It prints the sentence and reports the list was refused.

## Check it works

- The allowed command runs and its output comes back in the saved answer.
- The self-test's denied command is refused. Plant a failure to prove the test can fail: add the denied command to the allow list on purpose. The self-test must now fail. Remove it afterward.
- A chained command (the allowed one, then a semicolon and another) is also refused.
- A wrong build: a worker that can edit files, a self-test that has never been seen to fail, or a launcher that inherits your whole environment.

## If it goes wrong

- **The self-test passed but the worker was never really restricted.** What happened: the denied command failed for an unrelated reason, such as a typo. Fix: first run the denied command with the restriction removed and confirm it works, then put the restriction back and confirm it's refused.
- **Flags that no longer exist.** Fix: the launcher checks `claude --version` against the version it was tested on and tells you to re-test on a change.
- **Values from the model reached the shell.** Fix: the command validates every value itself; the allow list only names the command.

## What changed

- 2026-12-21: first version. Flag list re-read against version 2.1.353 on 2026-12-21; re-check.
