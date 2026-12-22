# 53. Tests with day limits pin the clock

**The lesson:** If a rule has a day limit, such as "data older than 21 days is stale", the test must fix "today" or build its data relative to it.

**Why:** Seen 2026-12: a release gate refused data older than 21 days. A test used a made-up cache dated three weeks earlier. On the day it crossed the limit the test failed with no code change, and that day's real release was not deployed. A second case: a helper wrote a hard-coded past timestamp, and a 26-hour freshness limit made the tests fail on every machine from the following night.

**How to apply:** Give gate code a way to be told the current time, and have tests pass a fixed date. Where data must look fresh, stamp it from the clock at the start of the test. Test the stale rule on purpose, on the exact day it begins. If a gate test fails and nothing changed, check the dates in its fixtures first.

**Example:** Instead of a file dated "2026-12-01", write one dated "now minus 2 hours", and a separate test dated "now minus 27 hours" that must be refused.
