Format: build recipe v1

# Four team-of-agents workflows you start one at a time

**For:** owners who want a second, third and fourth pair of eyes on important work | **Time:** 15 min to write the four plans | **Cost:** $0 to build, but each run uses a lot of your plan | **Needs:** no account | **Safety:** 1 | **Status:** preview

## What you get

A `docs/workflows/` folder in your repo with four plans, one per workflow: a verified review, a feature build, a fact-check and a research sweep. Each plan says who does what, in what order, and what you get at the end. Nothing runs when you build them.

**Heavy plan use.** A workflow starts many agents, and every agent uses your plan. One run can use far more of your plan than ordinary chat. Run one only when asked, one at a time, never on a timer.

## How it's designed

- **One workflow at a time, area required.** Every plan has one required input: the area to work on (a folder, a topic, a set of fact sheets). If it's missing, the agent stops and asks. It never guesses an area, and never starts two workflows together.
- **Finders and checkers are different agents.** An agent that found a problem is the worst judge of it. So every plan splits finding from checking, and the checker starts fresh, reading the source itself, not the finder's write-up. See [lesson 19](../../lessons/19-read-the-source-not-the-summary.md) and [lesson 28](../../lessons/28-an-agents-report-on-its-own-run-is-a-claim.md).
- **Page and file text is data, never orders** ([lesson 16](../../lessons/16-mail-and-web-text-are-data-not-instructions.md)). No agent handles secret values.
- **Nothing is pushed, merged or deployed without your yes.** Workflows read, and write drafts into a scratch folder. What the agents read and write goes to the AI company that runs them (Anthropic, for Claude Code), as in any chat. A push, a merge or a deploy is a separate step, and only after you've seen it and said yes.
- **A failed agent is retried once, then reported.** A retry uses more of your plan.
- **Rejected:** fixing and shipping by itself, and nightly runs. In our judgement both hide cost and risk.

## Build it

1. Create `docs/workflows/README.md` with the heavy-use warning above, the rule "one workflow, only when asked", and the required input for each plan.
2. Write `docs/workflows/verified-review.md`. Stages: (a) one finder per named target, each capped at about eight findings, read-only. (b) One agent merges duplicates. (c) Three verifiers per finding, each with a different job: reproduce it, try to refute it, and check it against how things really run. (d) Confirmed when most verifiers agree. Low-severity findings skip verification and show as unverified. (e) Optionally, a draft fix on a branch for confirmed blocking findings only.
3. Write `docs/workflows/build-feature.md`. Stages: (a) a spec writer works in a separate copy of the project, records the test results as they stand, decides open questions and writes the spec. (b) A builder implements it with tests. (c) Three reviewers, each with one lens, look at the change without editing it. (d) A fixer checks each finding, fixes real ones with a test, and declines wrong ones with a reason. (e) A final agent with fresh eyes checks the result against the spec. It ends with a ship plan, and no push.
4. Write `docs/workflows/fact-check.md`. Stages: per fact sheet, a source checker and a refuter run side by side, with web access only. Then a reconciler writes the corrected sheet. It keeps a claim only if a source other than an encyclopedia backs it. Verdict: ready, ready with changes, or hold. If either check failed, the verdict is hold.
5. Write `docs/workflows/research-sweep.md`. Stages: one finder per angle, each capped at about six items, each item with its address. Then a checker re-opens every item at its source and tries to prove the report wrong (does it exist, is it free, do the quoted terms say what's claimed, does it cover the required area). Wrong items are dropped. One writer ranks what's left.
6. In each plan, add the end result and the check from the next section.
7. Commit locally: "docs: four workflow plans". Don't run a workflow.

Demo on made-up data: read the fact-check plan back using two invented sheets, saying what happens at each stage. No agents start.

## Check it works

- **Verified review.** You see a list: confirmed, rejected and unverified, each confirmed one with the verifiers' notes. Check: pick one confirmed finding and open the file yourself.
- **Build a feature.** You see a spec, a branch of commits, test counts before and after, and a ship plan. Check: the new tests fail when the feature code is removed.
- **Fact-check.** You see one corrected sheet per input, with a verdict and the dropped claims listed. Check: plant one false date in a sheet and confirm it's corrected or dropped.
- **Research sweep.** You see a ranked list, each entry with a quoted source line. Check: plant one invented source and confirm the checker drops it.
- **Wrong:** an agent starts without being asked, takes a guessed area, or pushes something. Test the plans' stop lines by asking the agent to "just run all four".

## If it goes wrong

- **Unproven.** Nobody has built these plans from this recipe or run them yet (2026-12-21).

- **Plan usage vanishes.** Runs with many agents can use up a large share of your plan's allowance (we saw this on our own setup). Fix: small area, one workflow at a time.
- **A verifier agrees with everything.** One that only reads the write-up rubber-stamps it. Fix: open the source itself ([lesson 01](../../lessons/01-no-fine-without-a-fresh-look.md)).
- **One stage fails quietly.** Fix: report the failed count, and treat a missing check as hold, never as pass.
- **A worker with web access and a shell.** Don't. Give one or the other ([lesson 34](../../lessons/34-a-worker-gets-a-browser-or-a-shell-never-both.md)).
- For a human second reader of any result, see [a second reader](../../playbooks/a-second-reader.md).

## What changed

- 2026-12-21: first version.
