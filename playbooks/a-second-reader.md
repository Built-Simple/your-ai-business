# A second reader: how a fresh pair of eyes catches bugs

Last checked: 2026-12-21

**The idea:** every code change gets one reader who did not write it. The reader does not skim. The reader tries to break the change.

This guide is for anyone running AI agents that write code for them. We do this on every change. It has caught real bugs that the author's own tests missed.

## Why the author cannot do this alone

The author knows what the code is meant to do. So the author tests that. The bugs live in what the author did not think of.

We have also seen agents report "nothing failed" about their own run when the files showed a step had failed. A report of your own work is a claim, not proof. See [No "fine" without a fresh look at the real output](../lessons/01-no-fine-without-a-fresh-look.md).

## The steps

1. **Pick a reader who did not write the change.** A new agent session or a subagent with no earlier context works well. It has none of the author's assumptions.
2. **Give the reader the code, not your conclusion.** Send the diff or the branch. Do not send "this is correct, please confirm". A reader handed a conclusion tends to hand it back confirmed. See [Read the source, not a summary of it](../lessons/19-read-the-source-not-the-summary.md).
3. **Ask the reader to probe.** Reading is not enough. The reader should write a throwaway test of the attack or the edge case and run it. A test that fails is a finding. A test that passes is evidence.
4. **Fix each finding with a test.** The throwaway test becomes a real test in the change. The bug cannot come back unseen.
5. **Re-read the final head.** If you push a commit after the read, that commit is unread. Ask again, or say plainly that it is unread.
6. **Only then name the reader in the PR body.** Until they have read the final head, write "Reader asked: <name>". After they sign off, write "Read-by: <name>". Never fill in the second line early.

## Rules for the reader

- **Run the tests yourself.** Do not trust a pasted count.
- **Read the summary line.** A run that says "skipped" is not a pass. Tests skipped for a missing library look like a clean run at a glance. A run that found zero tests is not a pass either. Look at the number collected.
- **Name how you ran them.** Say which interpreter or environment, so the count means the same thing next time.
- **Do not hide the exit code.** If you pipe test output through `tail`, the exit code you see is `tail`'s. Write the output to a file and record the real exit code next to it.
- **Settle a claim with one command.** If someone says two changes overwrite each other, run the merge test. Do not argue about it.

## Worked examples

All of these are in general form. Each was found by probing, not by reading the tests.

### 1. A setting that typed a saved password into the wrong site

A tool filled saved logins into web pages, and only into a tab on the site the caller named. A new option let the caller pick the login by its id instead of by site. That cut the link between a login and its own site: any login could now go to any page, as long as the caller named that page's site. The reader's throwaway test asked for one site's login on a fake page of another site. The password went in. The author's tests only used logins on their own sites.

**Fix:** when a login has a saved site, the page's site must match it, or the tool refuses before typing. Add tests for both: another site refused with nothing typed, its own site still fills.

### 2. A check that a renamed file skipped

A merge check refused badly formed lines added to news files. It looked only at the lines a change adds. A file moved into the news folder by a rename, with no edits, shows no added lines at all, so a bad line moved in unchecked.

**Fix:** a news file that arrives by a rename or copy is checked whole, from the new tree. Add tests for a full rename, a partial one and a copy.

### 3. A diff parser that read a content line as a file header

The parser treated any line starting with `+++ ` as a new file header. A changed file that added a line whose text began with `++ ` produced `+++ ` in the diff. The parser thought a new file had started and lost the real one.

**Fix:** track whether you are inside a hunk and only look for headers outside one. Add a test with that exact line.

### 4. A binary file with no diff lines

The same check walked the added lines of each file. Put one NUL byte in a text file and git shows it as "Binary files differ", with no lines. The bad lines in it were never seen.

**Fix:** refuse a binary file where only text belongs. Add a test with that file.

In every case the author's tests passed. The probe is what found the bug.

## Mistakes we made

- We merged code with no second reader because the author's tests were green. Two readers looking at code the author believed finished found must-fix faults the same day.
- We pre-filled the reader's name in a PR body before they had read anything. Our merge check accepts any plain name, so it passed on a head nobody had read.
- We reopened a closed PR as a new one and copied the old body, including the old reader's line. They had not read the new head. A new PR body starts with "Read-by: pending", even if the code is byte-identical.
- A reader signed off saying the tests ran, but a missing library made them skip. The run said "1 skipped". A rerun in the right environment ran the tests and they passed, and we added a correction to the PR.
- We passed on "tests pass" after a runner found zero tests in a suite written for a different runner, and printed OK.
- A reader said two PRs "overwrite each other" without running a merge. The one command showed a single trivial conflict.

## Check yourself

- Is the reader someone who did not write the change?
- Did they get the code, not your conclusion?
- Did they write at least one throwaway test of their own?
- Did you read the test summary for "skipped" and for the count?
- Is the last commit older than the read?
- Is the reader's name in the PR body only after they signed?

Related: [Merge safely](merge-safely.md) and [When something breaks](when-something-breaks.md).

## What changed

- 2026-12-21: first version.
