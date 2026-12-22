# 58. Sandbox runs pass every path explicitly, and you tell first, remove second

**The lesson:** In a sandbox run, pass every folder and file path on the command line. If you find something you wrote into a live location, report it before removing it.

**Why:** Seen 2026-11: a tool's default private folder pointed at the live system. A "sandbox" run with the write flag wrote four files there that looked like real records. The agent removed them and told the owner afterward. The owner accepted it, but set the order for next time, because a deletion in a live area is itself something the owner should know about first, even when it's yours and minutes old.

**How to apply:** Before any write run, read the tool for defaults that point outside the sandbox. Then name the root, private folder and salt or seed file on the command line. If you still touch a live path, stop, say exactly what you wrote and where, and wait for the owner to say remove it. Clean up only what you can prove is yours.

**Example:** `tool --write --root ./sandbox --private-dir ./sandbox/private --salt-file ./sandbox/salt`
