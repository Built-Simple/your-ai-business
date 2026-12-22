# 20. One place for each fact that goes stale

**The lesson:** Keep a stale-prone fact in one table with a read-only check, and link to it from everywhere else.

**Why:** A fact copied into five docs drifts in five ways, and nobody knows which copy is right. Acting on the wrong copy sends work to the wrong place.

**How to apply:** Keep one live-facts table with owner, check and last-verified date. Run the check before relying on a row. Update the row in the same change as the thing it describes.

**Example:** Row: "Site deploys from branch main to example.com. Check: curl -sI https://example.com. Verified 2027-03-01." Other docs say "see live-facts".

**Two more cases.** A decision for another agent goes in the repo, in the same turn you make it. Seen 2026-12: an owner gave a series of design decisions in a chat with one agent, but a second agent doing the work could only read the repo, so none of them reached it. Anything an agent can't read doesn't exist for it. And when two lists must agree, such as the folders a tool may touch and the folders an index covers, add a test that fails when they drift, and change both in the same change. Seen 2026-11: a path was added to one list and not the other, so every unattended change for it was refused until a test was added to compare the two.
