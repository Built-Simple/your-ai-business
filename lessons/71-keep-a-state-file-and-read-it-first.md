# 71. Keep a STATE file in the repo, and read it first after every clear

**The lesson:** Write what's open, what's next and where things live into one STATE file in your repo, and make "read STATE first" the first thing a cleared chat does.

**Why:** A long chat gets slow and costly, so we clear it often, at least daily. A cleared chat forgets everything, and we tried three hand-off places before one worked. First we wrote a hand-off into a private file outside the repo, which nobody else could see. Next we put it in a section at the top of a long notes file, which told a new chat to "read the section at the top", but that pointed at a moving target. The real problem was that hand-offs lived in the wrong place (2026-11-28). A single file in the repo fixed it, since the repo is where everything else lives and every agent can read it.

**How to apply:**
- Keep one STATE file in the repo root or a fixed folder. Sections: waiting on the owner, open threads and their ids, what's in flight, rules saved recently, and the queue of next work.
- Edit it whenever something moves, not only at clear time.
- Open a tracked hand-off for every request to another agent, and put its id in STATE (see lesson 8).
- Start every fresh chat with "read STATE first" in your CLAUDE.md.
- An empty inbox is not a reason to stop. Work the items in STATE the owner has already approved. Anything that sends, spends or deletes still waits for a yes.
- Don't write private hand-off files outside the repo.

**Example:** Line one of your rules file: "After a clear, read STATE.md before anything else, then the open-loops list."
