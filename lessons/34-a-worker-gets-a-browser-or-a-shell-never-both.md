# 34. A worker gets a browser or a shell, never both

**The lesson:** An agent that reads web pages gets no shell, no repo and no secrets. An agent with a shell doesn't browse. A job that needs both is split into separate workers.

**Why:** Web pages are where hostile instructions live. Browsing isn't the danger by itself; a browsing agent that can also run commands or reach keys is. A job that goes shell, then browser, then shell is three workers: the middle one writes one result file in a fixed shape, and the next worker reads that file as untrusted data and uses only the fields it needs. A red-team test of our browser setup (2026-11) found a worker with no site allowlist could reach the browser's own debugging port on the local machine and then list, close or script any open tab. The fix was a required allowlist, with local, private and debugging addresses always refused.

**How to apply:**
- Give browser workers an allowlist of sites, and refuse local and private addresses, including numeric-looking ones.
- Give them no shell, repo, secrets or messaging. One result file out.
- Label that file as untrusted browser output.
- Match tools to the model (our stance as of 2026-12): the largest models can do search and shell together on a trusted project, with pages treated as data and no secrets in queries. For smaller models, keep the strict split. We hold this by tier, and it's a judgment call.

**Example:** Instead of one worker that checks a supplier's site and then edits your price file, run a browser worker that writes "price: 12.40," and a shell worker that reads that line and edits the file.

Builds on lesson 16 and lesson 7.
