# 28. An agent's report on its own run is a claim, not proof

**The lesson:** When an agent says "it passed" or "nothing failed", treat that as a claim. Proof is an output that someone else, or some code, checked, with a count.

**Why:** Three fresh agents each re-ran the same set of starter workflows. All three reported that nothing failed. Judged from the files and the data they left behind, two were wrong: one filled spare calendar slots for the wrong goal, and one drafted follow-ups that made up facts. The same day a test command found zero tests in a suite written for a different test tool, and printed a calm "OK". That "tests pass" was passed up the chain with no test having run. A check that runs nothing succeeds. Two other cases from that week: a reviewer said two changes "overwrite each other" without trying the merge, and one command showed only a trivial conflict in a readme; and a fix that passed over a hundred tests could still lock people out.

**How to apply:**
- Look at the collected number, not only the word "pass". Zero tests collected is a failure to report, not a pass.
- Have the outputs checked by a different agent or by a script, and quote the counts.
- One run is a sample, not a rate. Don't promise "set and forget" from one run. Say it only where code checks the result; where a model decides, say "made with you".
- If a claim can be settled by one command, run the command before you act on the claim. For "these two branches conflict", try the merge without making it (a merge-tree style dry run).
- Have anything that touches other people's work attacked by someone who didn't write it.

**Example:** Agent says "tests pass." You read the last line of the run: "Ran 0 tests." Report it as not run.
