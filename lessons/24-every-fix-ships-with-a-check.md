# 24. Every fix ships with a check, so it can't come back

**The lesson:** When the owner gives feedback, do two things: fix the problem, and add an automatic check that catches it next time. A fix without its check isn't done.

**Why:** Rules and instructions in a prompt aren't enough, even for a good model. The same slips came back: text covering the picture in a video, a promise made to a person and never written down, a wrong camera angle. Each time the agent said "fixed", then did it again a few days later. The owner's point was that a fix should happen once, and a check should make sure nobody has to deal with it twice.

**How to apply:**
- Turn each piece of feedback into a one-line problem statement, then ask what test would have caught it.
- Prefer a plain script check (it counts, measures or compares, and fails loudly). Use a second model as a reviewer only where a script can't tell, and let the script decide pass or fail where it can.
- Keep a list of your checks with what each one catches and whether it blocks or only warns. A check nobody can find is half a check.
- Record the check in the same change as the fix.
- If a check fires on videos or pages you already know are good, fix the check before you let it block anything.
- When the owner says a doc isn't working, change the doc. Leave notes for yourself, and clean them up later.

**Example:** Feedback: "the caption is covering the machine." Fix: move the caption. Check: for every frame, test that the caption box doesn't overlap the subject's outline, and fail the render if it does.
