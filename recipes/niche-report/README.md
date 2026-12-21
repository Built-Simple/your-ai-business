Format: build recipe v1

# A weekly report of what's working in your niche

**For:** anyone who posts video and wants to see what the best creators in their field are getting views on | **Time:** 45 min | **Cost:** $0 | **Needs:** one free command-line tool, installed only after you say yes | **Safety:** 1 (public pages only, no account) | **Status:** preview

## What you get

A small program in your repo, run once a week by your computer's own scheduler. It looks at a short list of public channels in your niche, finds their recent videos that beat that channel's own normal, and saves a dated report into a folder. You read it with your coffee and borrow ideas. Nothing is sent, posted or bought.

## How it's designed

- **The folder is the output.** The report lands in a folder you choose (say `reports/niche/`). It is not emailed or pushed anywhere, so a bad week costs nothing, and your agent can read last week's file to compare.
- **Public metadata only.** Title, views, publish date, length, channel. No downloading videos, no logging in, no private data. Instagram and TikTok are left out on purpose: they have no public way to read this, and scraping them breaks their rules. Reading video pages with a tool raises the same terms question on any site, so where a platform has an official data API, that is the safer default. The report header says so, so nobody assumes they're covered.
- **You pick the channels.** A short list (five to ten) in a settings file, each with the channel's handle and its internal channel id. We tried searching by phrase first. It needs an API key and a daily quota to track, and we dropped it for a simple "watch these channels" list that needs no key.
- **Score against the channel's own normal.** Raw views favor big channels. So the score is views per day since posting (a video under one day old counts as one day), divided by that channel's median for the same kind of video in the window. A score of 3 means three times that channel's usual.
- **Shorts and long videos are scored separately.** A 40-second clip and a 20-minute talk don't compete. Call anything 180 seconds or less a Short (the platform's limit as of 2026-12); make that a setting.
- **No score without enough data.** A channel needs at least three videos of a kind in the window, or its videos show unscored. One lucky video is not a pattern.
- **Patterns are counted, not guessed.** The report may state only what the data shows: title words that appear in two or more of the top ten, and the median length of the top ten versus the rest. No model writes "insights", because they'd be invented. You (or your agent, reading it) decide what it means.
- **Be polite.** Pause half a second between video requests and a few seconds between channels, and cap one run at about 300 videos. Check each platform's terms before you rely on this, and stop if they object.

## Build it

1. Ask the person for their niche in a sentence, and five to ten public channels they'd like to learn from. Write them to `niche/niches.json`: per niche a window in days (default 14), the Short cutoff (180), the minimum videos for a score (3), and the channel list.
2. **Verify every channel before it goes in.** For each handle, fetch the channel's id and check it matches the one in the file. Our first list had a name that matched a tiny hobby channel instead of the person meant. If you can't verify one, leave it out and say so in the report notes.
3. Tell the person the one thing to install: a free open-source program that reads public video metadata (we used yt-dlp). Show the exact install command and wait for a yes. Put it in a private virtual environment, not system-wide.
4. Write a small script in `niche/`. For each channel, list the videos and Shorts tabs, newest first, read each video's metadata, and stop after two videos older than the window. Use the pauses and the cap above.
5. Write the scoring, ranking and report as separate small functions with no network calls, so they can be tested.
6. Write the report to the folder as `niche-<name>-<YYYYMMDD>.md`: top ten Shorts, top ten long videos (title, channel, views, age, score, link), three pattern lines, a per-channel table, and a notes section for skipped channels and failures. Write to a temporary file and rename it, so a crash never leaves half a report.
7. If nothing could be scored, print that and exit with an error. Don't write a pretty empty report.
8. Write the checks (below) and run them.
9. Say the schedule in words ("every Monday at 7:13 am local time, run the script"), then show the exact scheduler command or file text for their system (a systemd timer on Linux, launchd on a Mac, Task Scheduler on Windows) and wait for a yes before installing it. Add a log line so a silent failure shows up.
10. Run once by hand first. Demo on made-up data: three fake channels, twelve fake videos, one planted at ten times its channel's usual views; it must come out first with a score near 10.

## Check it works

- Tests with no network: the median math, the one-day age floor, Shorts scored apart from long videos, a channel with two videos left unscored, a video outside the window dropped, a video with no view count skipped, and an empty week producing a clear "none scored" line.
- Planted failure: change one channel id in the settings to a wrong one. The run must skip that channel and say why in the notes. If it quietly reports it, the id check is not working.
- Right looks like: a dated file in your folder, a table with plausible numbers (check ten rows by hand against the live pages), and notes listing anything skipped.
- Wrong looks like: every score is exactly 1.0 (the median is being compared with itself), a Short ranked against long videos, or a report that appears with zero rows and no warning.

## Agent work vs human work

Human steps: 2 (give the channels; say yes to the install and the schedule).

| Human work | Agent work |
|---|---|
| Name the niche and channels | Verify handles and ids, write the settings file |
| Say yes to the tool install and the weekly schedule | Build the script, tests and scheduler entry |
| Read the report when it arrives | Fetch, score, rank and write the report every week |
| Decide what to make from it | Compare with last week's file when asked |

## If it goes wrong

- **The run fails after weeks of working.** The tool that reads video pages breaks when the site changes (seen 2026-12; re-check). Fix: update the tool first, then rerun by hand.
- **The report is suddenly empty.** Don't trust it. Open one channel page and check that videos exist; compare against [a sudden zero means suspect the check](../../lessons/33-a-sudden-zero-means-suspect-the-check.md).
- **Tiny hobby channel in the list.** A wrong handle gave us a 36-subscriber channel (seen 2026-12-08). Fix: the id check in step 2.
- **Scores look wild.** A small sample. Under a handful of videos, one hit moves the median. Raise the window or the minimum.
- **The timer never ran.** We built and tested the code, but had not yet watched the weekly timer fire when this was written (untested). Follow [prove automation end to end](../../lessons/17-prove-automation-end-to-end.md): run the scheduled command by hand, then wait for one real Monday.
- **A report claims a cause.** Views beat the channel's normal; that's correlation, not cause. Thumbnails, timing and the creator's audience also matter.

## What changed

- 2026-12-21: first version.
