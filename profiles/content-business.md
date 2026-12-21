# Profile B: content-heavy small business

## Intake answers (short)

Marketing and content. Nothing regulated. (This includes a practice that only wants fun explainer content, such as 3D
models, and keeps patient data out entirely.)

## What it gets

> **How to read "What it gets".** Each line is tagged. **Shipped** means it is in this repo today. **Recipe, not built**
> means a written recipe or plan exists but no tool does it for you yet. **Planned** means we intend it and have not
> written it. Nothing tagged "recipe" or "planned" is something the setup does for you today.

- **Planned.** The content and render pathways (optional modules; not in this repo).
- **Planned.** More GPU render time as an add-on, where the budget allows.
- **Shipped as recipes.** Cloud-drive and mail setups: `recipes/drive-for-big-files/` and `recipes/agent-email/`.
- **Shipped.** The model provider you already pay for (you bring your own plan).
- **Shipped.** Draft-first approval for everything public (a rule in `templates/CLAUDE.md`).
- **Recipe, not built.** The content lessons below. They are habits and checks you can set up yourself, not tools
  this repo installs.

## Content lessons we learned

These come from running a content business with agents. They are practices, and most are untested outside our setup.

1. **Text, then carousel, then render.** Text posts are nearly free to test. Only a topic that beats your median
   engagement earns a carousel (a set of still slides). Only a carousel that beats the carousel median earns a full
   video render, because renders cost the most time and compute. Alternate plain-fact and hook-style versions of the
   same topic so you learn which style works.
2. **Effort follows views.** Before you start new production for a channel, compute the median views of its last few
   posts, and say which posts are too new to count. If the median is low, finish what is already made and queued, and
   test a new format before you make more of the same. Keep a steady posting rhythm while a format is being tested, and
   judge it on a fair sample, not one post. (Our own rule of "no new production under a set median" was softened once
   we saw that a test with enough posts beats a pause.)
3. **One approval, three answers.** Give the owner one approval page with one clear word per answer:
   **send** (post this exact text), **revise** (the format is right, apply the notes and bring it back; never post on
   "revise"), **drop** (this format or attempt is out; do not pitch it again in the same form). One clear go signal
   beats a vague "looks good".
4. **Loudness and true peak, checked after encode.** Measure loudness and true peak on the final file, not on the mix.
   Lossy audio encoding (such as AAC) shifts both, and a clean mix can fail after it. Limit with some headroom, encode,
   measure again, and if the peak is over your limit, lower the ceiling by the miss plus a small margin and rebuild.
   Encode the audio once and reuse it across cuts instead of re-encoding per cut. Very sharp, sparse sounds such as key
   clicks can pass through a fast limiter, so give those beds a slower attack or a soft clip.
5. **Calibrate every new check on good videos.** Before a new automatic check can block a post, run it on a known-bad
   example and on at least two posted videos you know are fine. Gate on it only if it separates them. A check that
   fires on good work teaches everyone to ignore it. If it does not separate them, keep it as a warning and say so.
6. **Measure from the platform's own numbers.** Judge a post by the views, watch time, clicks and replies the platform
   reports, taken from its own analytics or export, not from what the agent says happened. Record the numbers with
   the date, and note posts too new to count. A loop that collects data nothing acts on counts as no loop: write down
   what each metric will change.
7. **Every workflow below near-certain success gets a feedback loop.** Name the metric, where it is stored, how often
   you review it and what it changes. Human approval and real-world numbers are both valid loops.

## What it doesn't get

Nothing regulated. The intake keeps regulated data out, and the intake says to keep client or patient folders out of anything the agent reads. (A file index with a deny list is **planned**, not built.)

Which render and GPU tools to use is **to be confirmed** against the vendors' own pages.

The full how-to: [Make a Short](../playbooks/make-a-short.md) and [Cut, render and check a video](../playbooks/cut-render-and-qa-a-video.md).

## What we have not tested

- The thresholds above (what counts as a "low" median, how many posts make a fair sample) depend on your channel. Pick
  your own and write them down.
- The loudness and true-peak steps come from our own render chain. We have not checked them against every platform's
  current loudness rules, so confirm the target values on each platform's own pages.
- The ladder (text, carousel, render) is a rule of thumb. We have little proof that it raises views on its own.
