# Merge safely

Last checked: 2026-12-21

**The idea:** nothing reaches the main branch except through one gate, and you check afterwards that it really did.

This guide covers how we merge changes made by humans and agents. It uses git and GitHub, and the `gh` command line tool. The gate described here is our own script; this repo does not ship it, so treat the rules as the design to build.

## The rules

1. **Never push to main.** Every change goes through a pull request.
2. **Merge with one script.** One script is the only way we merge. It is the gate. Do not run a bare `gh pr merge`.
3. **The gate runs the checks on the PR head.** It runs the docs and to-do checks on the exact commit being merged. It refuses a PR that adds a problem the base branch does not already have. Old problems do not block new work, and new ones do.
4. **The gate refuses while checks are not green.** It refuses while any check is queued or running, and when any check failed or was cancelled. A check that has not finished is not a pass.
5. **The gate merges the exact head it checked.** It passes that commit to GitHub. If someone pushes after the check, the merge fails instead of landing unchecked code.
6. **Code needs a second reader.** The gate refuses a code change whose body has no named reader. See [A second reader](a-second-reader.md). The line is an honour line, so it has to be true.
7. **Squash merge by default.** A squash merge gives one parent. Files that need a merge commit for a separate review step are the one exception, and the script handles that.
8. **Emergency skip exists and is logged.** A skip needs a written reason and leaves one line in a log anyone can read. It is for emergencies only.

## After the merge: check the commit shape

A "merged" message is not proof the gate passed. A script that asks GitHub to merge an already-merged PR gets a success answer and prints "merged". So that message only means the PR is merged. It does not mean we merged it. It does not mean the gate was satisfied.

So after every merge:

1. Look at the commit on main.
2. A squash merge has **one parent**.
3. A two-parent merge commit means something else merged it, using the default method. Find out what. Check automations, other sessions, and any token or app with merge rights.
4. If the gate refused and the PR merged anyway, treat that as an incident. See [When something breaks](when-something-breaks.md).

## When the gate refuses

- **Report it. Do not route around it.** Say what was refused and why. See [Never achieve a refused step another way](../lessons/03-never-achieve-a-refused-step-another-way.md).
- **An honest retry is fine for ordinary work.** Fix what caused the refusal and try again. A common cause is a reader line written before the read. Say in the PR that the first try was refused and why.
- **Never retry by hiding what the change does.** Do not rename it or split it to get past the check.
- **Do not hand the refused act to another agent.** That launders the refusal.
- **If the honest retry is refused too, it goes to the owner.** See [A refused permission goes to the owner](../lessons/11-a-refused-permission-goes-to-the-owner.md).
- **Dangerous work stops at the first refusal.** That means deleting things, touching secrets, widening what an agent can reach, spending money, contacting someone outside, or changing the safety checks.

## When the normal route breaks, fix the route

A guard sized for a rare emergency fires on everything if the normal route goes down.

Our example: our hosted checks stopped starting jobs. GitHub reported each unstarted job as a failure, the same as a real test failure. The gate refused every merge, so the skip flag became the only way to merge anything. The guard that watches for skips then refused those too, correctly.

The fix was not a better way to phrase the skip. The fix was in the gate: read the run's annotations, and treat a job that never started as "not covered", not "failed". After that, merges went through with no skip.

The cost of skipping meanwhile: one change merged with a skip landed a real failing test, which is what the checks exist to stop.

Ask: what broke so that the exception became the default? Repair that.

## Branch hygiene

- **Rebase right before you call a PR ready.** Run `git fetch origin main` and `git rebase origin/main`. Rerun the checks. Push. Send the new head. This saves the merger a round trip.
- **Resolve every conflicted file.** Run `git diff --name-only --diff-filter=U`. Never run `git add -A` on a conflicted tree.
- **Look for conflict markers before you push.** Run `git grep -nE "^(<<<<<<< |>>>>>>> |=======$)" HEAD`.
- **Do not rebase after a squash merge.** The squash left main without your commits. Replaying them conflicts with their own squashed copy. Start a fresh branch from main and carry over only the diff of the new work.
- **Do not trust `git branch --no-merged`.** A squash-merged branch always reads as unmerged. Check content per branch before deleting anything.
- **Worktrees share one stash.** All worktrees of a repo share one `git stash` list. A `stash pop` in one can take another's stash. Use a work-in-progress commit or a patch file instead.
- **Open follow-up work after the merge, not before.** Wait until the script says the PR is merged.

## Quick checklist

1. Is the branch rebased on a fresh main, with the checks rerun?
2. Does the PR body name a reader who actually read the final head?
3. Did you merge with the gate script, not a bare command?
4. After the merge, does the commit on main have one parent?
5. Did anything get refused along the way? Is it reported?

## Mistakes we made

- We pushed a branch with conflict markers in several files. A loop staged every conflicted file it did not handle. Tests caught it before any PR existed. Our loop now stops on a file it does not handle.
- We read "merged" as "the gate passed". Many PRs had been merged within a minute of opening by another automation of ours, one we had forgotten could merge. Only the commit shape showed it.
- We merged with the skip flag during an outage and landed a failing test.
- We opened a follow-up task before the merge finished. The merge then conflicted.
- A worker used `git stash` and lost its changes to another worker's stash.

## What changed

- 2026-12-21: first version.
