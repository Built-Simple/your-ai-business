Format: build recipe v1

# Automatic checks on your repo that don't burn your free minutes

**For:** anyone who keeps their business files or tools in a GitHub repo and wants checks to run on changes | **Time:** about 30 minutes | **Cost:** $0 on the free allowance, as long as the checks stay small | **Needs:** a GitHub account and a repo you already own | **Safety:** 2 | **Status:** preview

## What you get

One or two small check files in your repo that run only when the files they guard change, stop themselves if they hang, and cancel when a newer change arrives. You stay inside your free minutes, and a failing check shows up on the change before it merges.

## How it's designed

- **CI** (continuous integration) means a service runs your tests for you on every change. On GitHub it's called Actions, and each run uses "minutes" from a monthly allowance. As we saw it in December 2026, private repos on a free plan got a limited monthly number of minutes and public repos were free; the amounts and the rate for macOS and Windows machines differ and change, so re-check GitHub's current billing page before you plan around a number.
- **Path filters.** A check that guards the docs should not run when only a photo changed. Each workflow lists the folders and files it cares about, so a change elsewhere costs nothing. This was our biggest saver.
- **Timeouts.** Every job gets a maximum run time, set low (ten minutes is plenty for a small check). A hung job otherwise keeps billing until the platform's own limit, which is much longer.
- **Cancel the old run.** When someone pushes again to the same change, the earlier run no longer matters. A "concurrency group" with cancel-in-progress stops it. Only do this for change requests; for pushes to the main branch, group by commit so runs don't cancel each other.
- **Run on changes, not on a clock.** We stopped running checks on every automatic sync push, because nobody read those results and each one cost a minute. A check nobody acts on is a bill.
- **Small beats clever.** One check that fails on broken links or an added secret is worth ten that nobody reads.
- **Options we did not take:** paying for more minutes (the owner approves any spend), and a self-hosted runner (your own computer running the checks). That works and costs no minutes, but it means a machine that is always on, trusted by your repo; treat it as a later step and untested here.
- **A check that can't fail isn't a check** (`../../lessons/54-prove-a-gate-can-fail.md`).

## Build it

1. Ask the owner what they want guarded (for example "no broken links and no added secrets in the docs") and whether the repo is public or private. Say that checks cost minutes on a private repo, and ask for a yes before adding any workflow file.
2. Write the check as a script in the repo first and run it by hand, so the workflow only has to call it.
3. Create `.github/workflows/docs-check.yml`. Set it to run on pull requests, and include a path filter, for example this one-line key and a list under it: `paths:` followed by `docs/**` and the script's own path.
4. In the same file give the job `timeout-minutes: 10`.
5. Add a concurrency group named from the workflow and the change number, with `cancel-in-progress` true for pull requests.
6. Give the workflow read-only permissions (`contents: read`) so a bug in it can't write to the repo.
7. Open a test change that touches one guarded file. Confirm the check starts and passes. Open another that touches only an unguarded file. Confirm it does not start.
8. Demo with made-up data: a pull request that adds a link to a page that doesn't exist. The check must fail and block the merge.

## Check it works

- The workflow runs when a guarded file changes and not when an unguarded one does. Both are tested, not assumed.
- Plant a failure: a deliberately broken link must turn the check red. If it stays green, the check is empty.
- Push twice quickly: the first run shows as cancelled.
- The billing page shows minutes used, and it moves by a few minutes per change, not dozens.
- A wrong build: one workflow that runs on every push to every branch with no timeout.

## If it goes wrong

- **Minutes vanished.** What happened: automatic hourly sync pushes ran the check each time. Fix: run it on pull requests only. Seen 2026-10; re-check your own usage page.
- **A required check never reports.** If you require a check before merging but its path filter skipped it, the merge can wait forever. Fix: use a small always-run job as the required one, or run the filtered check on all changes to the protected branch. Re-check how your GitHub plan treats skipped required checks.
- **Cancelled runs look like failures.** Fix: cancelling superseded runs is expected; only the newest run counts.
- **A job hung for hours.** Fix: the timeout above.

## What changed

- 2026-12-21: first version.
