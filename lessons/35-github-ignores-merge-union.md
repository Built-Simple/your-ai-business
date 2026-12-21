# 35. GitHub-side merges ignore merge=union: use one file per entry

**The lesson:** Don't rely on the `merge=union` setting to stop agents' appended lines from conflicting. Give each new entry its own new file.

**Why:** `merge=union` is a git setting that keeps both sides' lines when two branches add to the same file. Local git honors it (we re-tested 2026-12-21). But the merge buttons and merge API on GitHub did not apply it: on 2026-12-21, two branches that each added a line to the same news file got a 409 conflict from GitHub's merge API. A GitHub community thread asks for the feature and we found no official statement that it exists, so treat it as unsupported. Until we changed it, nearly every merge in one day needed a hand fix, because every pull request added a line at the end of one shared file.

**How to apply:**
- Make each entry a new file with a unique name (date, time, item). Two pull requests then never touch the same file.
- Let your readers combine the files and sort by the time in each entry, not by file position.
- Keep the old shared file as history, and keep reading it.
- If you merge locally rather than through GitHub, `merge=union` still works, but the one-file rule works in both places.

**Example:** `news/20261221-1430-signup-page.md` instead of one more line at the end of `news.md`.

Related: lesson 18.
