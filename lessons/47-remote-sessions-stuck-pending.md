# 47. Remote worker sessions that never start: capacity and the wrong environment

**The lesson:** A worker that shows "working" but never started may be waiting for a free slot, or for a server that isn't running. Check that it connected, not only that it was created.

**Why:** We saw two causes, and both were silent. First (seen 2026-11-15): the service that hosts remote worker sessions (the program on your machine that remote sessions connect through) serves a limited number of sessions at once, and finished workers kept their slot until someone archived them (marked them done so they stop counting). The next batch sat waiting while the status page still said working. Second (seen 2026-12-21): new sessions defaulted to an old environment (the saved setup a session runs in) that no running service was serving. Several workers sat waiting all morning. Limits and defaults change between versions, so as we saw it on those dates; re-check your own tool's help and docs.

**How to apply:**
- After you create a session, confirm it shows connected and reports a client version. Don't trust the status label by itself.
- Count how many sessions the service is holding. Near the limit, archive finished throwaway workers first, never the long-running agents you rely on.
- A waiting worker may start only once it gets a message, so send a short "start now".
- Don't restart the service just to raise the limit. That can end every running session. Look for a capacity setting in its help text.
- Name the live environment explicitly when you create sessions. If the service restarts, it may register a new one, so list the environments again.

**Example:** One minute after creation, the session details show "disconnected" and no version. You archive three finished workers and send it a message, and it starts.
