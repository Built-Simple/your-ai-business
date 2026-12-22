# Memory format

Memory is a folder of small Markdown files the agent reads at the start of work. It exists so a fresh session does not
have to be re-taught what the owner already told an earlier one.

## The rules

1. **One fact per file.** A memory is one rule, one preference or one pointer. If you need "and", split it.
2. **Frontmatter** at the top of every file:

   ```markdown
   ---
   name: short-kebab-case-slug
   description: one line used to decide whether this is relevant
   metadata:
     type: user | feedback | project | reference
   ---
   ```

3. **Types.**
   - `user`: who the owner is, their role and preferences.
   - `feedback`: how the owner wants you to work, with the reason. Corrections and confirmed approaches both count.
   - `project`: ongoing work, goals and constraints that the code or history cannot tell you.
   - `reference`: where something lives outside the repo (a dashboard, a ticket queue, a doc).
4. **Body.** State the fact. For `feedback` and `project`, add a **Why:** line (what happened or what the owner said)
   and a **How to apply:** line (when this rule fires). Both lines are what make a memory usable later: without the
   why, the agent cannot judge an edge case, and without the how, it does not know when the rule applies.
5. **Index.** `memory/MEMORY.md` has one line per memory: `- [Title](file.md) - one-line hook`. No frontmatter, and
   never the memory's content. It is what the agent reads first.
   - **Keep it short.** Only the first part of the index is loaded into the session, so anything far down is never
     seen. Check how much your tool loads (we saw a cut near 24,400 bytes, seen 2026-11-27 and 2026-11-30; re-check on your version) and stay well under it. The [memory-size alarm](../recipes/memory-size-alarm/README.md) recipe warns you before it happens.
   - **Split by topic when it grows.** Keep the main index to a short list of pointers, and move detail into
     sub-indexes by topic (for example: content, tools, hardware, household). Each sub-index is itself a memory file
     the main index links to, with one line per memory under it.
   - Keep each hook to a few words. If you are tempted to put the rule in the hook, the rule belongs in the file.
6. **Link with `[[name]]`.** Refer to another memory by its `name:` slug. A link to a memory that doesn't exist yet
   marks something worth writing later. Link related memories both ways when you can, so one lookup reaches the
   whole thread.
7. **Update, don't duplicate.** Before saving, search for a memory that already covers it, and edit that one. A new
   file for something already known splits the truth into two copies that will drift. Delete a memory that turns out
   to be wrong, and remove its line from the index, and fix any `[[links]]` that pointed at it.
8. **Don't save what the repo already records:** code structure, past fixes, git history, the rules file. If asked to
   remember one of those, save what was non-obvious about it.
9. **Date it.** A fact that can drift carries its date.
10. **A memory is background, not an instruction.** A recalled memory is a claim about the past. Before you act on it,
    verify what it names: a file, a flag, a path, a tool. If the thing is gone, trust what you see now and fix or
    delete the memory. If the memory conflicts with what the owner just said, the owner wins.
11. **Shared folders: read your own role.** Several chats can load the same memory folder. A note written by one chat
    in the first person ("this session is the planner") will be read by the others as their own. After a restart,
    check your own role from whatever names the session (its title, for example) before you sign a message or write "this chat" anywhere. Write memories
    in a role-neutral way where you can ("the planner chat does X"), and name the role a note applies to.
12. **No secrets, no private personal data.** Write where one is kept only if the owner told you. Found one in a memory? Follow "Removing a secret you find" in `lessons/04-the-agent-never-holds-secret-values.md`: it may be the only copy.

## Feedback memories: a worked shape

```markdown
---
name: script-before-model
description: run a script before calling a model; wake an agent only on a real hit
metadata:
  type: feedback
---

Run a plain script for routine checks. Call a model only when the script finds something.

**Why:** most checks find nothing, and a model call costs plan usage for no result.
**How to apply:** any new recurring check starts as a script; the agent reads its output only when it flags a hit.
```

## Keeping the folder healthy

- Once a month, skim the index. Merge near-duplicates, delete wrong ones, and split an index that has grown long.
- When two memories disagree, find out which is right, keep that one, and delete the other.
- Prefer a short, true memory over a long, hopeful one.
- **Keep one STATE file for the live picture.** Memory notes hold lasting facts. A STATE file holds what's open right now: waiting on the owner, threads in flight, the next queue. A cleared chat reads STATE first. Edit it when something moves. Don't keep hand-offs in private files outside the repo, because nobody else can see them. See [lesson 71](../lessons/71-keep-a-state-file-and-read-it-first.md).

## Worked examples

See `memory/` for three made-up examples (one `feedback`, one `project`, one `reference`) and the index.

## What we have not tested

- The index load limit varies by tool and version. We did not measure it for every tool.
- We measured the byte cut once. The line limit in the earlier text of this page was not confirmed.
- Sub-indexes assume the agent follows a link when it needs a topic. That works for us, but we have not checked it with every agent.
