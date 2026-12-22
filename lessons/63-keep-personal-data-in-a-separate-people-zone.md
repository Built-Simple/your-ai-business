# 63. Keep personal data in a separate "people zone", and collect only first-party data

**The lesson:** Keep numbers about your business in one store with no personal data, and put anything about a real person in a second, locked-down store. Collect data only on your own sites, with your own simple collector.

**Why:** This is a plan we wrote in December 2026 and had only started to build, so treat it as a design, not a tested result. Agents with full access to a computer can read any file, so a rule like "don't look in that folder" protects nothing. The only barrier that works is the query tool refusing to open the people store. We also found site-search text in our metrics store that was a phone number. A phone number someone types or searches counts as personal data, so it moves to the people zone, and the metrics side swaps it for a placeholder when loading.

**How to apply:**
- Two stores: a metrics zone (counts, no names, no emails, no IPs) and a people zone (stored outside backups, git and cloud sync, readable only by one tool).
- Make the query tool refuse the people store by path and by content, and write a test that proves it.
- Strip IPs, emails, tokens and long digit runs when loading metrics. Run an hourly check that raises an alarm naming the table, column and row number, never the value.
- Collect on your own sites only. Skip ad pixels and session recording. Honor the Global Privacy Control signal (a browser setting that says "don't track me") and publish a privacy policy first.
- Never sell or share profiles. Client sites need the client's written OK. Health data stays aggregate-only.

This is not legal advice. Check the rules where you and your visitors live.

**Example:** A visitor's browser sends the opt-out signal, so the collector counts the visit and stores no visitor id.
