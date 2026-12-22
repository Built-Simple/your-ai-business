Format: build recipe v1

# A file index your agent reads before it searches

**For:** anyone whose repo has grown past what one person remembers | **Time:** 20 min | **Cost:** $0 | **Needs:** no account, git | **Safety:** 1 | **Status:** preview

## What you get

`INDEX.md` at the top of your repo: every file, grouped by folder, with a one-line purpose beside each. A small script
you own makes it, and a check mode fails when the list has gone stale. It's good for two things: your agent finds the
right file without grepping the whole repo, and you can see what exists at a glance.

## How it's designed

- **The script reads, the list is generated.** Nobody edits `INDEX.md` by hand. A hand-edited list drifts within a
  week, and then the agent trusts a wrong map. The top of the file says "generated, don't edit" and names the command.
- **Only files git tracks.** That gives a free answer to "what is part of the project", with no ignore list to
  maintain. The catch is in "If it goes wrong".
- **The purpose comes from the file itself**, never from a second file that must be kept in step: the first heading
  of a Markdown file, the first line of a script's header comment, or a skill's description. A file with none is
  listed without a purpose. That's honest, and it's a nudge to add a heading.
- **Banners show.** If a doc's top carries a "not deployed" or "stale" banner, mark the line with a symbol. A map
  that sends the agent to dead docs is worse than none.
- **A check mode.** One flag compares the file with what git tracks and lists what's missing or gone. It exits with
  an error if there's a difference, so it can sit in your merge check.
- **Not built, on purpose:** collapsing busy folders, per-folder purpose tables, pinned copies for automation, and
  hooks that rebuild on every save. Add collapsing only when a folder of machine output (reports, logs, saved
  posts) makes the list too long to read. Then you pick which folders, one line each.

## Build it

1. Write a small script, for example `tools/make-index` (any language you can run; plain Python with only the standard library
   is easiest). It lists tracked files with git, sorts by folder, and writes `INDEX.md`. Each line: link, dash, purpose.
2. Put a "generated, don't edit" banner and the rebuild command at the top of the output.
3. Add the purpose rules above. Cut a purpose at about 120 characters. A path with spaces or brackets can't sit in a
   link, so show it as plain code text.
4. Add `--check`: rebuild in memory, compare with the file on disk, print each missing or gone path, exit 1 on any.
5. Make the script warn when git has new files that aren't added yet, because they won't be listed. Make it refuse
   to run during an unfinished merge: a conflict makes git report one file several times.
6. Write tests with a throwaway git repo built in a temp folder: titles and the banner symbol, a path with a space,
   the check finding a new file, and the warning for an unadded file.
7. Tell the person the one command you'll run to build it and ask yes. Run it, then run the tests.
8. Add one line to `CLAUDE.md` under the list of files it reads first ("Orient first" in the template): "Read `INDEX.md` before you search for a file." Put the
   rebuild command in the rules for adding or moving a file. Don't run the check on every commit unless the person
   says yes; offer it as a merge check.
9. Demo on made-up data: create a repo with a `notes/a.md` titled "Supplier list" and `tools/run.py` with a header
   comment. Build, open `INDEX.md`, see both with their purposes.

## Check it works

- Every tracked file has a line, in folder order, with a purpose where the file has one. Build twice and the file is
  identical (no timestamps).
- Planted failure 1: add a file, `git add` it, run the check. It must print the path and exit 1. After a rebuild it
  must exit 0.
- Planted failure 2: add a "not deployed" banner to a doc and rebuild. The line must gain the symbol.
- Planted failure 3: create a file and don't add it. The build must warn that it isn't listed.
- A wrong build exits 0 with a stale list, lists untracked clutter, or puts a timestamp in the output.

## Agent work vs human work

Human steps: 2

| Human work | Agent work |
|---|---|
| Say yes to building and running the script | Write the script, tests and the `CLAUDE.md` line |
| Say yes to adding the check to the merge step (optional) | Rebuild whenever a file is added, moved or removed |

## If it goes wrong

- **The index was run before `git add`, so new files were missing and a merge check refused the change several
  times.** Fix: warn about unadded files (step 5) and add before building.
- **A merge conflict made the list repeat a file.** Fix: refuse to build until conflicts are resolved.
- **Someone fixed a line by hand and the next build erased it.** Fix: change the file's own heading instead. See
  [One place for each fact](../../lessons/20-one-place-for-each-fact.md).
- **Two lists that must agree** (for example, the folders the index covers and the folders a check expects it to cover)
  **drifted apart, and changes in one folder started failing.** Fix:
  a test that reads both and fails when they differ. See
  [Every fix ships with a check](../../lessons/24-every-fix-ships-with-a-check.md).
- **Old docs still listed.** Don't delete them. Mark them with a banner, so the index shows the symbol. See
  [Mark history, don't delete](../../lessons/05-mark-history-dont-delete.md).

## What changed

- 2026-12-21: first version.
