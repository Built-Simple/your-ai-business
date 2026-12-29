# Install rules for tools an agent installs

**The line for your CLAUDE.md:** "Install a tool only after <OWNER> has said yes to that install (`rules/routine-work.md`). When you install one, create and keep a `host-tools.md` listing what, which version, when, why, its licence and what sign-in it still needs. Install with the system package manager without upgrading unrelated packages, or from the vendor's own binary after checking its published checksum. Put each Python tool in its own virtual environment, keep model files in one folder, and never touch graphics-driver, kernel or hypervisor packages. Check the licence before the tool's output is published. Check free disk before a big download."

**Why:** An agent installing many creative and operations tools in one day showed what goes wrong without rules: two installs at once fought over the package lock, one library upgrade broke an installed tool, and a music model's files turned out to be non-commercial, so its output could never go in a post. A listing with a licence column is how you find that out before it matters.

**What it looks like:** Good: a row "converter 1.2, 2026-11-26, for slides, MIT, no sign-in". Bad: a tool installed system-wide with no record of what it needs or may be used for.

If another install is running, wait for the lock; never break it. A tool that needs a sign-in goes on the owner's list as a pending sign-in. Run heavy jobs one at a time.
