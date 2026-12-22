# Map rules: real events only, every agent logged, "needs a log"

**The line for your CLAUDE.md:** "The live map shows only real events: a dot moves only when a logged job, message or check really happened. Never replay old trips, simulate traffic or invent a schedule to make it look busy. Every agent, chat, scheduled job or machine that joins the system gets its own station and a log source the same day. If no log can be read yet, its row says 'needs a log' and building that log goes on your to-do list. Logs hold only names, ok or failed, counts and times: never message text, file contents, paths or people's names."

**Why:** A map is only worth watching if it's honest. Our first version drew only one agent's work and called it the map, which missed the point: every AI attached to the system has to show up. The fix was a rule, not a patch: anything new gets logged when it joins, and a gap is the agent's to close, not the owner's to notice. When the map looked idle at quiet hours, replaying earlier trips was turned down. The answer was one real, read-only health check that runs on a short timer and draws a trip for each check, flashing red when one fails. Quiet is true. Fake is not.

**What it looks like:** Good: a row reading "weekly report agent: needs a log" in the map's list, and a failed health check drawn in red. Bad: looping a recording of last Tuesday so the page never looks empty, or logging what a message said.

Tune how often something is drawn to how often it happens: many items a minute become one batched dot with a count, and an event that happens a few times a day gets a light or badge instead of a vehicle. If a public copy exists, rebuild its labels from a fixed list so a stray name can't leak.

See `../guide/first-build-map-spec.md`.
