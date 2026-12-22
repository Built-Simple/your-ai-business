# 45. Google Places at near-zero cost

**The lesson:** Ask the places service for the cheapest thing first, cache every answer, and stop at a call budget. Done that way, a local-business survey cost almost nothing.

**Why:** Prices depend on which fields you ask for, so one extra field can move a call to a paid tier. As read on 2026-11-10 (check the provider's page before you rely on it): a text search that returns only place IDs was free and unlimited. Asking for any more fields, even a name, moved it to a capped tier. A details call with reviews had a free monthly allowance. Our first survey used under a hundred calls, all inside the free tier.

**How to apply:**
- Search for IDs only. Then fetch details once per business, with one fixed list of fields.
- Save every raw response to disk, keyed by a hash of the request, and read the cache before any network call.
- Set a hard cap on calls and raise it deliberately for each run, with the owner's yes. Log each network call with the time and cache name.
- Read the API key from the environment. Never write it to a file or a log.
- Mark unmatched businesses as blank, not guessed.
- Re-read the pricing page each month. Free tiers change.

**Example:** `PLACES_MAX_CALLS=140` stops the run at 140 network calls. A repeat run costs zero, because every answer is already in the cache.
