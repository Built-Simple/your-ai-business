Format: build recipe v1

# A clause checklist your agent fills from a provider's terms before you take free AI credits

**For:** anyone offered free credits, a startup program or a "builder" plan by an AI or cloud provider | **Time:** about 20 minutes to build, 15 minutes per provider | **Cost:** $0 | **Needs:** no account | **Safety:** 1 | **Status:** preview

## What you get

A short checklist file and one filled-in record per provider. Before you sign up for anything, your agent reads the provider's public terms and fills each line with a quote and a link. You get a plain verdict: take it, skip it, or ask first. Nothing is signed up for by the agent.

## How it's designed

- **Free credits come with terms, and the terms decide.** We were offered a builder program with free inference credit. The program's own terms barred using the credit for "production workloads" or "any revenue-generating activity beyond prototyping", and barred automated signups. The only use we had in mind was exactly the barred one. We skipped it. That is a terms refusal, not a missing feature, and the record says so, so nobody re-reads the same pages in three months.
- **Quote, do not paraphrase.** A summary of a legal clause drifts. The record holds the exact words, the clause number and the link.
- **Dated and honest.** Terms change. Every record says "as we saw it 2026-12-21; re-check", and the program page may end or change the offer at any time.
- **Three questions matter most:** can I use it for the thing I actually want to do, what happens when the credit runs out, and does a person have to sign up? Everything else is a detail.
- **Not verified is a real answer.** We could not confirm who owns the output of the service. The record says "not verified" and that this must be settled before signing. It does not guess.
- **Deliberately not built:** the agent never creates the account, never ticks "I accept", and never adds a card. Signing up, accepting terms and any card go to the owner. Some providers require a real person who is over 18 and can bind the business, so an agent could not do it anyway.

## Build it

1. Create `money/credits/_checklist.md` with these lines, each with room for a quote, a clause number, a link and a date read:
   - What the credit is worth and when it expires, and whether unused credit is forfeited.
   - Allowed use: is production or revenue-making use allowed, or only testing?
   - After the credit: does use carry on at a price, and can a card on file be charged without a new yes?
   - Is a card needed at sign-up?
   - Who signs up: is automated sign-up barred, and what must the person confirm (age, authority to bind a business)?
   - Who owns the output, and what may the provider do with your inputs, your feedback and your data?
   - Can the provider change or end the offer, and is there a deadline?
   - Can you swap to another provider later without rewriting your tools (an OpenAI-compatible interface helps)?
2. For one provider, have the agent read the public pages only: the program page, the program terms, the main service agreement and the acceptable use policy. Each is a link the owner can open.
3. Write `money/credits/<provider>-<date>.md`: one row per checklist line, then the verdict and its one-sentence reason, then "not verified" for anything the pages did not settle.
4. Compare the verdict with your real use. If the real use is barred, the verdict is skip. If the credit is allowed but a card is silently chargeable afterward, the verdict is ask first.
5. If the verdict is "take it", the sign-up, the acceptance of terms and any card are listed for the owner as one ask, with the direct link. Do not do them yourself.
6. Demo with made-up terms: invent a program that gives $25 credit for 90 days, bars "revenue-generating use", and may charge a card on file. The record should say skip, quote the bar, and mark output rights as not verified.

## Check it works

- Every checklist line has a quote and a link, or says "not verified".
- Plant a wrong one: delete the link on one line. A reviewer (or a simple check for empty link cells) must flag it.
- The verdict matches the clauses: a barred use never ends in "take it".
- No account exists. If one does, the build is wrong.

## If it goes wrong

- **The offer page and the legal terms disagree.** What happened: the marketing page did not mention the production-use bar that the program terms did. Fix: the terms win, and the record notes the mismatch.
- **Silent billing.** Credit ended, use continued as pay-as-you-go. Fix: treat "card chargeable after credit" as a risk even if no card is needed at sign-up, because a later agent or person could add one. See `../../lessons/38-three-tiers-for-agent-keys.md` for limiting what a key can spend.
- **A page needed a sign-in to read.** Fix: write "not read" on that line and do not log in to read it.

## What changed

- 2026-12-21: first version. Clause shape as we saw it 2026-12-21; re-check before relying on it.
