# 9. Cheap checks before model calls

**The lesson:** Check status with a plain script on a timer, and wake an agent only on a real hit.

**Why:** Polling with a model costs a full session per look, and most looks find nothing. The same signal costs almost nothing from a script. Over time the waste exceeds the work.

**How to apply:** Write the check as a script. Run it on a timer. Wake an agent once per distinct problem (a key), not once per check. Raise an alarm after three failures in a row, and send one "alive" line a day so silence means broken, not fine.

**Four design rules for the alarm itself (seen 2026-12).** Wake once per episode: a run of bad days or one low-disk spell sends a single wake, and it ends only when the signal clears. Compare against a baseline from before the drop. Judge each day against the days that came before it, so a long slump can't quietly become the new normal. Treat a missing day as unknown, not as zero: a day with nothing to measure neither counts toward an alarm nor breaks the run, and a baseline with too few points isn't judged at all. Clear with a margin: raise at 10 percent free and clear only at 15, so a value sitting on the line doesn't flap. Last, alert on state words ("low", "stale", "sensor missing") and not on the raw numbers. If the message text changes every time, an alert-on-change filter sends it every time. With a fixed word it sends once, repeats at most every few hours, and says "recovered" when it clears.

**Example:** A timer runs `check_orders.py` every 15 minutes. It prints nothing when the queue is empty and exits 1 with one line when an order is stuck; only that wakes an agent.
