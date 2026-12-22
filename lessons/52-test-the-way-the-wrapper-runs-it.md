# 52. Test the way the wrapper runs it

**The lesson:** Run your test through the same launcher, flags and environment the real job uses. A test that calls the code directly can pass while the real run fails.

**Why:** Seen 2026-12: a wrapper script ran a Python helper in isolated mode, which leaves the script's own folder off the import path. Run plainly it worked, but through the wrapper the first import failed, no output was written and the job exited with an error. Another time a feature switched on by an environment variable passed hundreds of direct tests, yet the first real run recorded nothing, because the launcher passes on only a short list of variables and dropped that one.

**How to apply:** Find how the real job starts the code: the wrapper's flags, the clean-environment helper, the scheduler's limited search path. Add at least one test that starts a child process the same way. After installing, check that the first real run produced the expected output, not just that the setting exists. This is the same idea as lesson 17, applied to tests.

**Example:** `python3 -I helper.py item-1` in the test, because the wrapper uses `-I`.

**See also:** [17. Prove automation's first real run end to end](17-prove-automation-end-to-end.md).
