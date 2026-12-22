# 54. Prove a gate can fail, and that it doesn't fail good work

**The lesson:** A new check isn't done until you have shown it rejects a deliberately bad input and accepts known good ones.

**Why:** Seen 2026-12: reviewers kept finding cheating inputs for a quality gate. A size check that measured width only passed cameras far too distant, and a motion check passed a static camera because other parts moved. Separately, a new video read fired many times on clean, already published videos. A check that fires on good work teaches people to ignore it within a week.

**How to apply:** For each gate, write the cheating input as a test that must fail. Then remove each clause of the gate once and confirm some test fails. Finally run the check on the known-bad case and on at least two known-good ones. Gate only if it separates them; otherwise make it a warning, or leave it out, and say so with the numbers. This also belongs in the Checks part of a recipe.

**Example:** "Remove the width clause: test_far_camera now passes, so the clause was needed. Gate also fired on 0 of 3 published videos."

**See also:** [24. Every fix ships with a check, so it can't come back](24-every-fix-ships-with-a-check.md).
