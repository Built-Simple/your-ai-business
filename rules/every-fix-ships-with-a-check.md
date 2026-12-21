# Every fix ships with a check

**The line for your CLAUDE.md:** "Turn every piece of <OWNER>'s feedback into two things: the fix, and an automatic check that catches the same problem next time. A fix without its check isn't done. Rules and prompts alone aren't enough; add a deterministic check where code can decide, and a model check where it can't. Write each promise you make to a person into your promises list the same turn."

**Why:** Prompts and rules had already failed several times: a promised document was never sent and the task was never recorded. So the owner set the standard that a problem gets fixed once, with checks running all the time, some by code and some by a model. A check keeps the fix from fading.

**What it looks like:** Good: feedback 'the text covers the picture' becomes a fix plus an overlap check that fails any render where text sits on the subject. Bad: adding "keep text clear of the picture" to a prompt and nothing else.

Edit your docs freely when something isn't working; leave a note and tidy it later. A scratch job that tests a check must only touch a scratch folder: never point a delete at a shared or system folder, and make any folder delete confirm the folder is its own first.

**Lesson:** [24-every-fix-ships-with-a-check](../lessons/24-every-fix-ships-with-a-check.md)
