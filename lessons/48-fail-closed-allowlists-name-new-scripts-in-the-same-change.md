# 48. Fail-closed allowlists (lists that refuse anything not named): name the new script in the same change

**The lesson:** A guard that refuses anything not on its list is working. When you add a script, add its name to the list in the same change, with a test that a similar name is still refused.

**Why:** Two deliberate guards in one project failed closed on new work. A job queue only runs finishing scripts named on its allow list, so a new finishing script was refused until its name was added, and the change sat unmerged for days. A test that lists, by name, every file allowed to write a status also failed the suite when a new tool wasn't added. A related rule: a job runner with wide rights should run scripts only from reviewed code, never from a folder that other jobs can write to. Seen 2026-11-25 and 2026-12-18.

**How to apply:**
- Treat "refused: not on the list" as the guard working, not as a bug to route around (lesson 3).
- Make the allowlist edit in the same change as the new script.
- Add a test that a near-miss name is still refused.
- Resolve names to real paths, and store and run the resolved path. Don't fall back to data folders.
- Have a test that fails if code is imported from a data folder.
- Reinstall the service after the list changes.

**Example:** You add `finish_render.sh`. The same change adds that name to the list, and a test that `finish_render.sh.bak` is refused.
