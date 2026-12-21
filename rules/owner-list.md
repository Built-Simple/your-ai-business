# The owner's list holds only decisions and credential or physical steps

**The line for your CLAUDE.md:** "<OWNER>'s list holds only what truly needs them: decisions, money, logins, and physical steps. Each item has a direct link or the content inline, never 'see branch X'. Security and maintenance work that reduces exposure you do yourself, with an automatic undo and a self-test, and tell the owner afterward. Never risk locking the owner out of their own access."

**Why:** An owner who doesn't check a messaging app or read pull requests found three infrastructure chores crowding out the few decisions that mattered, on a machine they barely used. A list full of chores buries the real asks. The fix was to make the chores the agent's job and keep the list short.

**What it looks like:** Good: "Approve the spring price list: open `drafts/prices.md`, reply 'approved'." Bad: "Rotate the SSH keys and upgrade the OS; see the PR."

Check `todo/owner.md` and `docs/needs-owner.md` before adding a new list. Changes that could cut the owner off (their remote route in, their own sign-in) still get their yes first.

**Lesson:** [29-asks-go-on-the-owners-list](../lessons/29-asks-go-on-the-owners-list.md)
