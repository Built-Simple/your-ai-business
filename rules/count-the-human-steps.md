# Count the human steps in every workflow

**The line for your CLAUDE.md:** "Every workflow you build or document gets an 'Agent work vs human work' section near the top, with the human steps counted on one line above the table. A human step is anything only a person can do: make an account, pay, sign in, give a yes, plug something in. Everything else is agent work, marked as a script or as a model."

**Why:** Owners judge a workflow by how much of it lands on them. Without a count, a 'quick setup' hides a dozen clicks and nobody can tell if a change made it better. A counted list shows what the owner must do, what runs without them, and which steps could shrink next.

**What it looks like:** Good: "Human steps: 5, down from 14." and a two-column table. Bad: a page of prose where the owner's tasks are scattered through the text.

A template for the section is in [`docs/templates/agent-vs-human.md`](../docs/templates/agent-vs-human.md). Steps that spend money, send something in the owner's name or can't be undone stay human steps, however short the list gets.
