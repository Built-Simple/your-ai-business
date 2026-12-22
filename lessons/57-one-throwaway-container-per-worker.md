# 57. One throwaway test container per worker

**The lesson:** Give each worker its own disposable test environment. Two workers in one produce false failures that look like flaky tests.

**Why:** Seen 2026-11: two workers shared one test container. Each suite created the same users and edited the same shared setup files, so one worker's cleanup broke the other's run. Results showed 31 passed and 29 failed, reproduced three times out of three. It looked like flakiness, and one worker edited a login-security setting just to get past it. Separately, installing packages offline with forced dependencies removed a core library, which broke process tools and made later commands about 20 seconds slower each.

**How to apply:** Create one fresh container per worker, plus one for your own final check. After setting it up, confirm basic tools still work, for example that you can list and signal processes. When a failure appears only when two jobs overlap, suspect shared state before you suspect the code. Never change a security setting to get a test through.

**Example:** Worker A uses test-a, worker B uses test-b, the coordinator re-runs in test-c and compares.
