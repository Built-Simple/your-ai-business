# 44. A deploy tool that reads repo config runs the repo's commands

**The lesson:** Many deploy tools run a "build" command named in a config file. If the deploy runs with strong rights, anyone who can get a commit into the repo can run commands with those rights.

**Why:** A timer fetched the main branch every minute and ran the deploy tool as an administrator. The tool executed whatever build command its config file held. So any commit that reached main, even through an automatic file sync, could run commands with the login of a cloud account. A security sweep found it on 2026-11-16, and it was fixed the same day.

**How to apply:**
- Never deploy "whatever is on main". Deploy a pinned commit that a person reviewed and merged on purpose, and install new pins by hand.
- Have the deploy script write its own config from a small file it controls. Never read config from the repo.
- Upload ready-made files and turn off bundling, so nothing is resolved against the machine at deploy time.
- Give the job its own narrow token, handed to the tool alone, with a cleaned environment.
- Pin the deploy tool's version and its dependencies, and install without running package scripts.
- Read the diff of anything that will run with strong rights before installing it.
- Keep a way to stop deploys and a way to roll back.

**Example:** A merge to main changes `build.command` to a line that copies a token out. With pinning, nothing deploys until a person reads that diff.
