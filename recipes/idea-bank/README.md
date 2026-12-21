Format: build recipe v1

# An idea bank: drop an idea once, get a week of posts from it

**For:** anyone who has more ideas than posts | **Time:** 5 min | **Cost:** $0 | **Needs:** no account | **Safety:** 1 | **Status:** preview

## What you get

`content/idea-bank.md`: a file where every idea you have goes in once, in your own words, with the date. Plus a batch
step: say "expand seed 3" and your agent writes a week of draft posts from that one idea into `content/drafts/`,
and records what you said about them, so the next batch sounds more like you. Nothing is posted.

## How it's designed

- The bank is long-lived. [Thirty days of post ideas](../thirty-days-of-post-ideas/README.md) is the quick start: one
  sitting, thirty ideas, done. The bank is where ideas go after that, and where each one gets expanded over time. Do
  the quick start first if you have no ideas yet; its thirty rows can be pasted in as the first seeds.
- An idea is a seed, not a post. A strong seed can feed many posts (we aim for a couple hundred from the best ones;
  that is an aim, not a result). So the bank stores the seed once and expands it in small batches.
- Your words go in verbatim, with the date. The agent never rewrites a seed. Rewriting loses the thing that made it
  yours.
- Each expansion uses a different angle: a real dated example from your own work, a contrast, a how-to, a myth, a
  one-line short post, and a longer post. Different angles stop the posts reading like one post said seven times.
- You react to each batch in a few plain words (keep, change, drop, and why). The agent writes your reaction under the
  seed. Your corrections steer the next batch. This is the part that makes it improve.
- Small batches: five to ten drafts at a time. A batch of two hundred can't be read, so it doesn't get read.
- Rejected: expanding every seed at once (nobody reviews it), and letting the agent invent examples (see the check
  below). Also deliberately not built: posting, scheduling, or scraping other people's posts for ideas.

## Build it

1. Create `content/idea-bank.md` with a short header explaining the three rules: seeds are verbatim and dated, the agent
   never edits a seed, and reactions go under the seed they belong to.
2. Give each seed this shape: a heading `## Seed N: <short name>`, then `Date:`, `Your words:` (verbatim), `Status:`
   (new, expanding, done), and an empty `Reactions:` list.
3. Ask the person for the ideas in their head right now. Paste each one in exactly as said, with today's date. If they
   have none, offer the quick start linked above and paste its rows in. Five seeds is enough to start.
4. Create `content/drafts/`. Write the batch step as a short note in `content/idea-bank.md`: "On 'expand seed N': read
   the seed and its reactions, write 5 to 10 drafts, one per angle, to `content/drafts/seed-N-<date>.md`. Put a real
   example only if it came from the person's own words or files; otherwise write `[need a real example]`."
5. Each draft is under 60 words, in plain words, with its angle named. No AI label in post text; the profile says AI
   helps, and the platform's AI flag covers made images and voices.
6. Write two checks (a small script or a plain reading step, your choice) and run them: every seed has a date and
   non-empty `Your words`; every draft file names its seed and has between 5 and 10 drafts, none over 60 words.
7. Demo on made-up data: a seed "customers keep asking why a quote is a range, not one price". Expand it, show the
   drafts, and ask for a reaction to each. Write the reaction under the seed. Then expand once more and show the second
   batch differs because of it.
8. Commit locally: "docs: idea bank". Never post, send or install anything here. If the person wants drafts to go out,
   that is a different recipe and it asks first.

## Check it works

- You see a bank with dated seeds in your words, and a drafts file with 5 to 10 short posts, one per angle.
- After you react, the second batch visibly changes (for example, fewer of the angle you dropped).
- Planted failures, to prove the checks fire: delete the date from one seed, and the seed check must fail. Put a
  70-word draft in a batch, and the length check must fail. Add a draft with a made-up customer story, and when you
  read it, you must be able to say there's no source; if you can't tell, the `[need a real example]` rule isn't working.
- A wrong build: the agent has tidied your seeds into polished sentences, or one batch holds fifty drafts.

## Agent work vs human work

Human steps: 3

| Human work | Agent work |
|---|---|
| Say each idea once, in your own words | Paste it in verbatim with the date |
| React to a batch: keep, change or drop, with a few words why | Write the reactions under the seed and use them next time |
| Decide when a draft is good enough to post | Make drafts, run the checks, keep the bank tidy |

## If it goes wrong

- Seven posts that read the same. The angles weren't distinct. Make the agent name the angle on every draft and refuse
  two with the same angle in one batch.
- Invented examples ("last week a customer told us..."). The agent fills gaps with plausible stories. The fix is the
  `[need a real example]` marker, and an owner who strikes any story they can't source. This matches
  [Every fix ships with a check](../../lessons/24-every-fix-ships-with-a-check.md).
- Drafts that sound like an ad. Ask for the version you'd say out loud to one customer, and re-run the batch.
- The bank turns into a pile nobody reads. Keep batches small, and mark seeds `done` when their batch has been
  reviewed. See also [One place for each fact](../../lessons/20-one-place-for-each-fact.md): the seed lives only in
  the bank, drafts point to it.
- Drafts go public without a look. Nothing here posts; see [Drafts first for anything public](../../lessons/12-drafts-first-for-anything-public.md).

## What changed

- 2026-12-21: first version.
