# 31. A wake carries only your own words

**The lesson:** When a check wakes an agent, the wake message contains only text you wrote: counts, ids and file paths. Anything copied from outside goes in a file the agent reads as data.

**Why:** Whatever receives a wake may be able to act on it, sometimes with more reach than the check that sent it. If the wake text included an email subject, a review or a web headline, a stranger could write instructions into it. So the wake says "3 new items, see this file" and the details sit in a folder, labeled as untrusted. We kept one exception, for news headlines, and it was an exception: cleaned of odd characters, capped at 110 characters and marked as outside text. We'd rather have none.

**How to apply:**
- Build the wake text from fixed phrases and numbers your code produced. Clean any name that must appear to a short safe character set.
- Put copied text (mail, reviews, page text) in a file, never in the wake.
- Wake once per distinct problem, so the same hit doesn't fire every run.
- Let the receiving agent read the file as data and act only on the fields the task asked for.

**Example:** Good wake: "mail check: 2 new messages, details in the status file." Bad wake: the first line of the email, pasted in.

Builds on lesson 16.
