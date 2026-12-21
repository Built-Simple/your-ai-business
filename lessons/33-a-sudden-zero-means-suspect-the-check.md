# 33. A sudden zero means suspect the check first

**The lesson:** When a count that is normally above zero suddenly reads zero, look for a broken check before you believe nothing happened.

**Why:** Two of our checks went quiet this way (seen 2026-11 and 2026-12). One counted replies by reading another app's log lines. After an update the app changed its log wording, the check's pattern stopped matching, and it reported "0 replies" a day. Two replies went out unseen until we compared the count with the app's own sent count. The other counted warm-up mail with a server-side header search that, on one hosted mail provider, never matched; it read 0 every day for days. In both cases a zero looked exactly like a quiet day.

**How to apply:**
- A check that reads another program's text (a log, a page, a search) should have tests for the old and the new format.
- After any update to that program, compare the check's number with the program's own number.
- Where the server's search can't be trusted, search by date, fetch the items, and match in your own code.
- Test the check against one item you know is there. If it reports zero, the check is the problem.

**Example:** "Replies today: 0" after a deploy. Ask the app how many it sent. If it says 4, fix the pattern, then add a test for the new log line.

Related: lessons 1, 15 and 17.
