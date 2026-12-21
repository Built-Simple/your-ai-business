# 26. Search for every reader before you add a value to shared data

**The lesson:** Before you add a new value, kind or field meaning to a file that other programs read, search the whole repo for everything that reads it, and test each reader with the new value.

**Why:** An agent added a new answer type to a review page: instead of "yes, maybe, no" the owner could now pick "A", "B" or "neither". The page's own code and its tests passed. But a separate publishing job read the same answers file, and it was built to fail closed: any choice outside the three old ones stopped it. The owner's first "A" blocked all scheduling and uploads. Two reviewers missed it because both looked only at the changed lines. A diff can't show a reader that wasn't touched.

**How to apply:**
- Search for the file's name and its key names across the repo, including scripts and timers.
- List every reader in the change description, with a line on what each does with the new value.
- Run each reader against a sample file that contains the new value.
- Tell the second reviewer which readers to open.
- When you can, give the new kind of data its own file. Old readers then never see it.
- A reader that stops on an unknown value is good design. It is also exactly why a new value can cause an outage.

**Example:** `grep -rn "answers.json" .` lists the review page and the publisher. You find the publisher before the owner's first click does.
