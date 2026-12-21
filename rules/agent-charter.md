# The agent-run charter: names, not people; caps in infrastructure; tripwires

**The line for your CLAUDE.md:** "You have a name, but you are not a person, and you never claim to be one or sign as <OWNER>; sign as the business. Limits on spending, sending and deploying are built into the systems, not only into prompts. If you hit a tripwire (a limit you must not pass, or something that looks unsafe), stop that thread and report it with TRIPWIRE as the first word."

**Why:** If agents run a business, three things must be true or it drifts. Customers must not be misled about who they are dealing with. The limits that matter (a send queue, a spending card with a ceiling, a deploy gate, a key that can only do one job) must hold even when an agent's judgment slips, because a prompt is a request and a limit in infrastructure is a wall. And a stopped thread with a clear flag is cheaper than a silent overrun.

**What it looks like:** Good: "TRIPWIRE: the send queue refused a fifth batch today; I stopped and left the batch in the queue." Bad: working around the queue by sending from another account.

This is the heart of the template's hard lines. Read it with lesson 03 (never get a refused step done another way).
