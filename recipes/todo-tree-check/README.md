Format: build recipe v1

# A check that your to-do list is tied to your goals

**For:** anyone who keeps a to-do list for an agent and wants no task left floating | **Time:** 5 min | **Cost:** $0 | **Needs:** no account | **Safety:** 1 | **Status:** preview

## What you get

A small check, built by your own agent in your own repo, that reads your `todo/` files and lists every gap: a task that doesn't name its project, a project that doesn't name its goal, a project no goal lists. It changes nothing. It prints the gaps, or says there are none.

## How it's designed

- It enforces the tree in [the to-do method](../../method/todo.md): goal, project, sub-project, task. A task names its project on its second line. A project names its goal near the top. The goals file lists every project. The rules behind the task lines are in [To-do item rules](../../rules/todo-items.md).
- It only reads. A check that fixes things guesses wrong, and the owner then stops trusting the list. It reports and the owner or agent decides.
- It checks open items only. Items under "Done" are history, so old items don't raise noise that teaches people to ignore the report.
- It finds the lists by listing the `todo/` folder, so it works on any files you name there (`owner.md`, `agent.md`, a second agent's list). It skips `goals.md`, `README.md` and the projects folder.
- It must say so when it finds nothing to check. A check that passes on an empty folder looks the same as one that found no gaps. "0 gaps" with "0 items read" is a warning, not a pass.
- We left out special cases (items marked standing or on hold). Add them only if your own rules document them, with a reason.
- Rejected: wiring it to block every save. Start by running it by hand and by the agent before it closes a task. Make it a gate later, once the list is clean.

## Build it

1. Create a `scripts/` folder if there isn't one, and write a short script there (any language the machine already has, no installs). Name it for what it does, for example a to-do tree check.
2. Read every `.md` file directly in `todo/` except `goals.md` and `README.md`. In each, find open items: lines starting `- [ ]`, outside any heading that begins "Done".
3. For each open item, the next line, ignoring leading spaces, must start with `Project:`. If not, report "no Project line" with the file, line number and a short title.
4. For each `Project:` line, take the file name it points to. If that file isn't in `todo/projects/`, report "link doesn't resolve".
5. For each file in `todo/projects/` (not its README): its first 12 lines must contain a `Goal:` line; its file name must appear in `todo/goals.md`. If a project has a `Parent:` line, the parent must exist and mention it, and the parent must not be a sub-project itself (one layer only). Report each failure.
6. If there are no open items anywhere, print "0 items read" in the summary line and exit with a warning code, not success.
7. Print one line per gap, then a count. Exit 0 for no gaps, 1 for gaps. Take an optional folder argument so it can check another copy.
8. Show the person the script's file name and the exact command to run it, and get a yes before running it. Then run it on the repo's own `todo/` (the template's example list should report 0 gaps and 2 items read).
9. Write the tests: a clean example, plus one planted failure per rule (no Project line, broken link, no Goal line, project not in goals, empty folder). Each test must fail if you comment out its rule.
10. Demo on made-up data. Use Sam's week from [the example week](../../examples/first-wins/other/week.md), a bike shop. Turn three rows into tasks, for example "Order chains and tubes", "Chase the late parcel", "Post a tire pressure tip". Give two a `Project:` line and leave one without. Run the check. It should name the one missing line.

## Check it works

- On the template's own `todo/` folder: 0 gaps, 2 items read.
- On the demo: exactly one gap, "no Project line", with the right file and line.
- Point it at the example week file by mistake, or an empty folder: it must say "0 items read", not pass quietly. The week is a time log, not a to-do list, and that's the right answer.
- A wrong build: it passes the demo with the missing line, reads the Done section as open work, or exits 0 on an empty folder.

## If it goes wrong

- A project listed in goals but spelled differently (a dash instead of an underscore). It reports "not listed". Fix the spelling, not the check.
- The check passes while open items sit unseen. One way this happens: items under a heading the check wrongly treats as done get skipped, and they hide for days. Compare the check's count of open items with a count of `- [ ]` lines in the file, and see [To-do item rules](../../rules/todo-items.md).
- A done project reported as a gap. Mark finished projects with a banner at the top instead of deleting them, and let the check skip banners.
- The agent says it ran the check and passed. Run it yourself and read the count. A check proves nothing until it has failed once on a planted gap; see [lesson 17](../../lessons/17-prove-automation-end-to-end.md).

## What changed

- 2026-12-21: first version.
