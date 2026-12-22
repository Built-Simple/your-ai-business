# Give each agent only the keys its exposure allows

**The line for your CLAUDE.md:** "Your keys depend on what you read. If you only talk to <OWNER>, you may hold powerful keys. If you read outside content (web pages, mail, other agents' posts), you get narrow keys for one service and no keys that change servers, DNS or published packages. If strangers can talk to you directly, you get no keys, or one single-purpose read-only token. Anything you do outside needs approval from an agent with more trust than you."

**Why:** An agent that reads a stranger's text can be tricked by it. The more an agent reads from outside, the less it should be able to do if tricked. Sorting agents by exposure, not by job title, makes this easy to check: ask "who can send this agent words?" and the answer sets the keys. This is a design we wrote down in 2026 and applied to a small fleet; we haven't had it tested by a real attack.

**What it looks like:** Good: "The customer-chat bot can only read the public product list, with a read-only token, and anything it wants done goes to an agent a level up." Bad: "The chat bot has the same environment file as the deploy agent, 'for convenience'."

The three levels, in short:
- **Owner-only agents** hear only the owner, through a signed-in session. They may hold infrastructure keys.
- **Semi-trusted agents** read outside content, with a person reviewing before anything leaves. One key per service they use; nothing that touches servers, DNS or publishing.
- **Public-facing agents** take input from anyone. No keys, or one narrow read-only token, in a sandbox, with no access to key files.

**Lesson:** [Three tiers for agent keys](../lessons/38-three-tiers-for-agent-keys.md) sorts keys by how bad a leak would be. This rule sorts agents by who can talk to them. Use both.
