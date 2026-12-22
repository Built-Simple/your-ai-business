# 13. Print whitelisted fields only

**The lesson:** When a response contains a credential, print only named safe fields, never "everything except the secret".

**Why:** Responses repeat secrets in places you did not expect: an error message, a free-text field, a nested object. Removing the one field you know about leaves the others, and the secret lands in the transcript.

**How to apply:** Write the secret straight to a file with tight permissions, then print a fixed list of fields you chose (an id, a status). For errors print only a name and a code. To find secrets in files, use a scanner that reports path and line, never the value.

**Example:** Do: `print(resp['inbox_id'], resp['status'])`. Don't: `del resp['api_key']; print(resp)`.

**Two more places secrets hide.** Process managers can print the whole environment of every app they run, API tokens included, from their list, describe or show commands. Seen 2026-11: one such call put several tokens into a transcript and they all had to be rotated. Use the plain status view (name, state, restarts) and tell workers to do the same. Second, when you write a scrubber that removes tokens from saved logs, test it with many random, real-shaped tokens in different encodings, not a few hand-picked ones. Seen 2026-12: three scrub designs that looked fine on examples leaked in review, and the one that held was tested with seeded random tokens. Even that one has a small known miss rate (all-one-case tokens), so also avoid recording requests that carry private links at all.
