Format: build recipe v1

# A roster and a lane map so every agent knows its job

**For:** an owner running more than two or three agents who keeps losing track of who does what | **Time:** 15 min | **Cost:** $0 | **Needs:** no account | **Safety:** 1 | **Status:** preview

## What you get

Two files in your repo: `team/roster.md`, one row per agent, and `team/lanes.md`, a map of which agent owns which kind of work and who decides what. Your agents read them first when a job arrives, so work goes to the right place instead of to whichever chat you happen to be in.

## How it's designed

- **Four kinds of agent.** A **coordinator** is the one you talk to. It sets priorities, passes work on, and reports to you. **Project leads** each own one area long term (a shop's website, its supplier orders). They plan and write briefs, and do little hands-on work. **Workers** each do one bounded job, report, and are thrown away. **Staff** are optional helpers with a standing duty, such as an ideas person or a reviewer. Staff roles are new and untested on our side (2026-12-21): treat them as an experiment.
- **Leads live long, workers die young.** A lead keeps context for months and is never reset by anyone but you. A worker gets one task with a clear "done", then starts fresh next time. Fresh workers stay cheap and unconfused. See [lesson 07](../../lessons/07-one-task-per-worker.md).
- **The coordinator passes work on.** In our experience, a coordinator that does lane work by hand stops coordinating. The rule is: ask which lead owns it, send it there, and do it yourself only when no lane fits.
- **Hand-offs carry an id.** Work passed between agents gets a short number written in both the message and a shared list, so nothing is lost. See [lesson 08](../../lessons/08-handoffs-need-ids.md).
- **One lane, one owner.** Two leads who both think they own the website will overwrite each other. The map names a single owner per kind of work, and says who decides when two lanes touch.
- **Rejected: a flat pool of equal agents.** In our experience nobody owned anything, and questions went to whoever answered first.
- **Rejected: one giant agent.** In our experience its memory filled with every project and it forgot the one you asked about.
- **Not done here:** this recipe does not start, connect or reset any chat. It is a plan on paper that your agents follow.

## Build it

1. Ask the person: which agents or chats do you already have, and what does each do? Ask which projects they run. Don't guess.
2. Create `team/roster.md` as a table with columns: name, kind (coordinator, lead, staff, worker), lane, where it runs (the chat or tool name the person uses), what it may do without asking, what it must ask about, and who it reports to.
3. Use made-up names in the examples until the person supplies real ones, such as Maple (coordinator), Bridget (lead, shop website) and Orion (lead, supplier orders).
4. Create `team/lanes.md`: one section per lane with its owner, what is in it, what is out of it, and who breaks ties. Put the coordinator on top: it decides priorities and talks to the owner; the owner decides money, anything public and anything new.
5. Add three lines to the person's rules file: "Read `team/roster.md` and `team/lanes.md` before taking a job. If a lead owns it, send it there with a hand-off id. Workers do one task and report."
6. For staff, add rows only if the person wants them. For each, write its one standing duty and one thing it may never do. Mark each row "experimental".
7. Write a check script of your own: every roster row has a lane, every lane has exactly one owner, and every owner is in the roster. Run it and commit locally: "docs: agent roster".

Demo on made-up data: a small bakery with a coordinator, a website lead, an orders lead and one reviewer. Ask the agent where "the cake photos on the site look blurry" should go. It should answer: website lead, with a hand-off id, and the reviewer checks the result.

## Check it works

- **Right:** every job you test lands with exactly one owner, and the agent can say why. The check passes. Two sentences from the coordinator describe each lane without overlap.
- **Wrong:** a lane has two owners or none, a roster name has no row in the map, or the agent does the work itself without checking the map.
- **A planted failure:** give two lanes the same owner by mistake, or delete one lead's row. The check must fail. Then ask where a job that fits no lane should go; the answer must be "ask the owner", not a guess.

## Agent work vs human work

Human steps: 2 to start, 1 per change

| Human work | Agent work |
|---|---|
| Say which agents and projects you have | Draft the roster and the lane map |
| Approve the map and any new lead | Keep both files current and run the check |

## If it goes wrong

- **The coordinator does everything.** It got a request and just did it. Fix: restate the passing-on rule in your rules file.
- **A worker keeps old context.** It was reused for a second task and mixed them up. Fix: start a fresh one. See [lesson 07](../../lessons/07-one-task-per-worker.md).
- **The roster goes stale.** An agent was retired but its row stayed. Fix: date each row, and mark retired rows instead of deleting them. See [lesson 05](../../lessons/05-mark-history-dont-delete.md).
- **Unproven:** we ran this shape with our own agents, but nobody has built it from this recipe (2026-12-21). The staff idea is the least tested part.

## What changed

- 2026-12-21: first version.
