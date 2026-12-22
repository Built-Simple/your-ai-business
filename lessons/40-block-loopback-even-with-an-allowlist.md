# 40. Block loopback even when you use an allowlist

**The lesson:** If an agent drives a browser and you limit it to a list of sites, also refuse your own computer's addresses and private networks, whatever the list says. The list by itself isn't the fence.

**Why:** A red team tried a browser-driving worker with no list, and with a sloppy entry that matched too much. It opened the browser's own control page on a local debugging port, listed every open tab, and could have closed or scripted any of them, including tabs that belonged to the owner. Seen 2026-11-26. It was fixed the same day, and each fix got a test.

**How to apply:**
- Require an allowlist. No list means no run.
- Match domains by name (with their subdomains). Match an IP only exactly, never by a suffix or a prefix.
- Always refuse: loopback, "localhost", private ranges, link-local, the debugging ports, IPv6 literals, and number-style hosts such as a bare integer or "127.1".
- Check inside the browser, per request, including redirects and frames. A page can pass the first check and then bounce to a local address.
- Re-run the probes live after the fix. A unit test of the rule isn't a probe of the browser.
- Keep a browser worker to the browser tool only (lesson 34).

**Example:** A worker is allowed `example.com`. A page there redirects to `http://127.0.0.1:9222/json/list`. The request is refused before it leaves the browser, and the refusal is logged.
