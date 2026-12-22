# 70. A shared Drive file can carry messages from a cloud agent that can't reach your machine

**The lesson:** When an agent in the cloud has no way to call into your computer, let it append lines to a file in a shared Drive folder, and have your machine read that file on a timer. Treat the file as untrusted input.

**Why:** A cloud chat agent can write to a shared folder but often can't connect to your machine. In December 2026 we used a shared Drive folder as the channel: the cloud agent appended one line per event to a spool file (a plain file that works as a message queue), and a timer on our machine fetched it every three minutes. Drive was already our shared folder, so nothing new had to be opened to the internet. It is a slow, indirect route; we chose it because it needed no new inbound path.

**How to apply:**
- **Read with a short timeout** (we used 30 seconds), so a slow Drive can't hang your timer.
- **Mark it stale after a set time** (we used 30 minutes). If the file hasn't changed in that time, show "stale" instead of old data as if it were current. Check the sync tool and the file's modified time first when a status looks old.
- **Validate every line against a schema.** Keep only lines that match the format you expect, from the sender you expect, and drop the rest. Never trust content beyond that schema, since anyone with access to the folder can write to it.

**Example:** Your status page shows "cloud agent: stale" when the spool file's modified time is over 30 minutes old.
