# 51. Deploys ship every import, and a missing gate input fails closed

**The lesson:** When code runs from a deployed copy, every file it imports or reads must be in the deploy. A gate that can't read its input must stop the work, never pass it.

**Why:** Seen 2026-11: three bugs shared one cause. A module needed a helper file that the deploy list didn't include, so every approval was refused. A path built one way pointed at the wrong folder when the program ran through a symlink. And a data file wasn't shipped at all; the gate read the missing list as "nothing to check" and quietly passed items it should have held. The checks that run before merging never ran the deployed copy, so only the live system showed it.

**How to apply:** When a deployed file gains an import or a data file, add it to the deploy list in the same change, and add a test that every sibling file the code opens is on that list. Resolve paths with the symlink-following form, and test by importing through a symlink. For any gate, treat "missing" or "unreadable" as a hold with a clear message. Also run scheduled jobs once with a minimal clean environment, since they often have a shorter search path than your shell.

**Example:** Gate message: "hero-parts list not found, holding this build" beats a silent pass.

**See also:** [43. Child processes inherit your environment, and cron's PATH is small](43-child-processes-inherit-your-env-and-cron-has-a-small-path.md).
