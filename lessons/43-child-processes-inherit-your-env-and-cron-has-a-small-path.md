# 43. Child processes inherit your environment, and cron's PATH is small

**The lesson:** Whatever secrets are in your environment can follow a command into another process. And a job started by cron or a timer doesn't have your normal PATH.

**Why:** We ran scripts through a secret runner, which puts secrets in the environment on purpose. Some container-exec tools (one hypervisor's, before its version 9) pass the caller's whole environment into the container by default. Anyone who can read that container's process details could then read every secret. Also seen: `sudo -E`, and ssh settings that send variables, do the same on purpose. (Docker's exec doesn't pass it.) Found 2026-11-15. A second problem, seen 2026-11-28: under cron a bare command name wasn't found, so a gate that called it couldn't run.

**How to apply:**
- Look up whether each tool that starts a process elsewhere passes the environment. Turn it off, and pass needed values explicitly.
- Clearing the environment also drops HOME and LANG. Scripts that fail on an unset variable need them passed.
- In anything cron or a timer runs, use full paths to commands.
- Add a plain search-based check to your tests that fails any call missing the flag.
- Run deployed programs once with cron's small PATH in a test.

**Example:** `env -i PATH=/usr/bin:/bin HOME=/tmp ./job.sh` runs your job the way cron would, with nothing from your shell.
