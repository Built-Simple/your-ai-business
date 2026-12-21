Format: build recipe v1

# A weekly report that groups your videos by length

**For:** anyone who posts short videos and exports the platform's own numbers | **Time:** 20-30 min | **Cost:** $0 | **Needs:** no account (you export the stats file yourself) | **Safety:** 1 | **Status:** preview

## What you get

A small script in your repo and a dated report file each week. The report sorts your videos into length groups (cohorts) and shows, for each group, how many videos it holds, the median views, the median average-viewed percentage, how many were rewatched, and new subscribers per 1,000 views. It is good for one thing: deciding what to change in next week's plan, from groups instead of single videos.

## How it's designed

- **Cohorts and medians, never single videos.** One video can flop or spike for reasons nobody can see. The middle value of a group (the median) shrugs that off. An average does not.
- **Length groups:** 15 seconds or less, 16-30, 31-60, 61-120, over 120. The owner can change the edges. Keep them few, because every extra group makes each one smaller.
- **Rewatch rate.** Some platforms report an average viewed percentage over 100%, which means people watched it more than once. The report counts how many videos in the group are above 100%.
- **Subs per 1,000 views.** Longer videos can turn a viewer into a subscriber a bit more often, but get far fewer views. Showing both columns stops you from picking a winner on one number.
- **A minimum sample.** A group with fewer than 5 videos is printed, but marked "too few to decide". We decided to show it rather than hide it, so the owner sees what is missing.
- **One window, same for every video.** Compare 7-day numbers with 7-day numbers. Mixing a video's first day with another's first month is the most common way to fool yourself.
- **Reads a file, calls nothing.** The owner exports the stats from the platform and drops the file in a folder. We rejected pulling numbers by API: it needs an account sign-in, and the export is enough for a weekly look.
- **It reports; it does not decide.** No automatic plan changes. A person reads it and picks one change.

## Build it

1. Ask the person where their platform lets them export per-video stats (a spreadsheet or CSV file), and have them save one export in a folder such as `stats/raw/`. Ask which columns it has. You need: video id or title, length in seconds, views, average viewed percentage, subscribers gained, and the date it was posted.
2. Write a small script in `tools/` that reads the newest file in that folder. Use only the language already in the repo. Keep length-group edges and the minimum sample size (5) in a settings file the person can edit, not in the code.
3. For each video, drop it in a length group. Skip any video that has fewer days of data than the window, and say how many were skipped.
4. Per group, work out: count, median views, median average viewed percentage, how many are above 100%, and subscribers gained divided by views, times 1,000. Compute subs per 1,000 from the group's totals, not by averaging per-video ratios, because a video with 10 views would swing it.
5. Write `stats/report-YYYY-MM-DD.md` with one table, the window and export date at the top, and a "too few to decide" tag on any group under the minimum. Never overwrite an older report.
6. Under the table print three video titles from the biggest group, picked at random, so a person can sanity-check them against the platform.
7. Write the checks in the next section and run them. Show the person the demo output before you call it done. Nothing is sent or posted anywhere.
8. End the report with a line the person fills in by hand: "One change for next week, backed by this table:".

Demo on made-up data: a file of 12 invented videos, 6 under 15 seconds, 4 at 31-60 seconds and 2 at 61-120. The report should show the first group's median and a "too few to decide" tag on the other two.

## Check it works

- Run the demo file. The short-length row shows 6 videos, and the 61-120 row shows 2 with the "too few" tag.
- The person picks three videos at random from the file, and the report's numbers for their group match a hand calculation.
- Planted failures that must fire: (a) a file with a view count of text instead of a number, which must stop the script with a clear message; (b) a group of 4 videos, which must carry the "too few" tag; (c) a video posted too recently to have a full window of data, which must be skipped and counted. If a planted failure passes quietly, the check is wrong.
- A wrong build: it prints a clean table from a file that is missing the "views" column. Fix it so a missing column is an error.
- Print ten rows from the input and read them against the table, as in [lesson 25](../../lessons/25-read-ten-rows-before-reporting-a-number.md).

## Agent work vs human work

Human steps: 2

| Human work | Agent work |
|---|---|
| Export the stats file from the platform each week | Find the newest file, check its columns |
| Read the table and fill in "one change for next week" | Group, compute, tag small groups, write the dated report |

## If it goes wrong

- **A tiny group looks like a winner.** In one snapshot of our own channels (7-day windows, one week of November 2026, 72 videos on small channels; yours will differ), the 15-seconds-or-less group had a median of 1,928 views from only 8 videos and about 100.8% average viewed, with 4 of the 8 above 100%. The 31-60 second group had a median of 14 views and about 34% viewed. Every one of the top six videos was 13-19 seconds. That is a dated snapshot from a few channels, not a rule, and 8 videos is a small sample, so read it as a hint to test. The same snapshot showed the 61-120 group converting slightly better per view (about 1.26 subs per 1,000 views against 0.64 for the shortest group) on far fewer views. Fix: keep the "too few" tag, and only act on a group of 5 or more.
- **Different windows mixed.** A video's first week next to another's first month looks like a difference in length. Fix: the script refuses videos younger than the window.
- **A lone flop or spike moved the plan.** Fix: look at medians, and ignore a single video either way. See [lesson 22](../../lessons/22-a-winning-format-keeps-a-fixed-cadence.md) for judging a test against the proven format's median.
- **The numbers are noisy.** The platform's algorithm adds noise that has nothing to do with your video, and sometimes a good video just doesn't do well. The report shows a pattern; it can't prove a cause. For one worked example of checking what separates good from bad posts, see [lesson 23](../../lessons/23-what-drove-short-views-in-52-shorts.md).
- **Export columns change.** Platforms rename them. Fix: the script lists the columns it needs and stops, naming the missing one. Re-check each quarter, and date the note.
- **Deciding before measuring.** Write down which group you will compare and the minimum size before you read the result, so the table can't talk you into a story.

## What changed

- 2026-12-21: first version.
