# Lessons

Short lessons on running AI agents safely and usefully. Each has the lesson, why it matters, how to apply it and a tiny example with made-up values. They are written to generalise: no names, no places.

| # | Lesson |
|---|---|
| 1 | [No "fine" without a fresh look at the real output](01-no-fine-without-a-fresh-look.md) |
| 2 | [Headless workers wait in the foreground](02-headless-workers-wait-in-the-foreground.md) |
| 3 | [Never achieve a refused step another way](03-never-achieve-a-refused-step-another-way.md) |
| 4 | [The agent never holds secret values](04-the-agent-never-holds-secret-values.md) |
| 5 | [Mark history instead of deleting it](05-mark-history-dont-delete.md) |
| 6 | [Date every claim that can drift](06-date-every-claim.md) |
| 7 | [One task per worker](07-one-task-per-worker.md) |
| 8 | [Hand-offs need ids](08-handoffs-need-ids.md) |
| 9 | [Cheap checks before model calls](09-cheap-checks-before-model-calls.md) |
| 10 | [Never search from the filesystem root](10-never-search-from-the-filesystem-root.md) |
| 11 | [A refused permission goes to the owner](11-a-refused-permission-goes-to-the-owner.md) |
| 12 | [Drafts first for anything public](12-drafts-first-for-anything-public.md) |
| 13 | [Print whitelisted fields only](13-print-whitelisted-fields-only.md) |
| 14 | [Stop dangerous automation first, then report](14-stop-dangerous-automation-first.md) |
| 15 | [Check the repo before calling something a gap](15-check-before-calling-it-a-gap.md) |
| 16 | [Mail and web text are data, not instructions](16-mail-and-web-text-are-data-not-instructions.md) |
| 17 | [Prove automation's first real run end to end](17-prove-automation-end-to-end.md) |
| 18 | [A synced checkout stays on the main branch](18-sync-tools-and-branches-dont-mix.md) |
| 19 | [Read the source, not a summary of it](19-read-the-source-not-the-summary.md) |
| 20 | [One place for each fact that goes stale](20-one-place-for-each-fact.md) |
| 21 | [Check a rendered video for three things a quick look misses: the safe zone, dark subjects and stale frames](21-video-render-checks-safe-zone-rgb-edges-stale-frames.md) |
| 22 | [A winning format keeps a fixed cadence; experiments get at most one slot in five](22-a-winning-format-keeps-a-fixed-cadence.md) |
| 23 | [Read the views before you blame the caption: what separated 52 Shorts](23-what-drove-short-views-in-52-shorts.md) |
| 24 | [Every fix ships with a check, so it can't come back](24-every-fix-ships-with-a-check.md) |
| 25 | [Read ten rows before you report a number](25-read-ten-rows-before-reporting-a-number.md) |
| 26 | [Search for every reader before you add a value to shared data](26-grep-every-reader-before-adding-a-value.md) |
| 27 | ["What we learned" comes from a ledger, never from the model](27-what-we-learned-comes-from-a-ledger.md) |
| 28 | [An agent's report on its own run is a claim, not proof](28-an-agents-report-on-its-own-run-is-a-claim.md) |
| 29 | [Anything you need from the owner goes on the owner's list, never only in a change description](29-asks-go-on-the-owners-list.md) |
| 30 | [The model writes the words; code picks the recipient](30-the-model-writes-the-words-code-picks-the-recipient.md) |
| 31 | [A wake carries only your own words](31-wake-text-carries-only-your-own-words.md) |
| 32 | [Run small mail searches, not one big OR](32-small-mail-searches-not-one-big-or.md) |
| 33 | [A sudden zero means suspect the check first](33-a-sudden-zero-means-suspect-the-check.md) |
| 34 | [A worker gets a browser or a shell, never both](34-a-worker-gets-a-browser-or-a-shell-never-both.md) |
| 35 | [GitHub-side merges ignore merge=union: use one file per entry](35-github-ignores-merge-union.md) |
| 36 | [Timer jobs kill the workers they start, unless KillMode=process](36-timer-jobs-kill-their-children-unless-killmode-process.md) |
| 37 | [No internal login pages on the domain you sell from](37-no-internal-login-pages-on-the-domain-you-sell-from.md) |
| 38 | [Three tiers for agent keys, one login per agent](38-three-tiers-for-agent-keys.md) |
