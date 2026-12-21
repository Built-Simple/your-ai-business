# 38. Three tiers for agent keys, one login per agent

**The lesson:** Sort every key by how bad a leak would be, and give each agent access to only the tiers it needs, under its own login.

**Why:** Agents fail by leaking, getting tricked or looping. If every agent can read every key, one bad web page can take your payment keys. With tiers, the damage stops at what that agent could read, and you can cut one agent off without touching the rest.

**How to apply:**
- **Tier A, agents use freely:** low-damage keys, such as read-only tokens or a token limited to one project.
- **Tier B, needs approval:** keys that act in the world (posting, sending email). Be honest that "ask first" is a rule the agent follows, not a lock. A real lock is a small program outside the agent that holds the key and acts only after your yes. Until then, give tier B only to agents that don't read untrusted pages or messages.
- **Tier C, your machine only:** keys that spend money or break things (live payments, DNS, root access). Never copied into a container or another agent's reach.
- Give each agent its own login, limited to its tiers, so you can remove one without affecting others.
- Agents use key names, never values, and any value in output is hidden (lesson 4).
- Name keys differently across tiers, or an agent may get the wrong one.

**Example:** A research agent reads tier A. The posting agent gets tier B only after you've decided it never browses. The live payment key stays at tier C on your own machine.

Related: lessons 4 and 13.
