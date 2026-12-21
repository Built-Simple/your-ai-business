# 36. Timer jobs kill the workers they start, unless KillMode=process

**The lesson:** If a scheduled job on Linux starts long-running workers and then exits, set `KillMode=process` in its service file, or systemd will kill those workers when the job ends.

**Why:** Our dispatcher ran every two minutes on a systemd timer, started a research worker and exited. By default systemd stops every process in the job's group when the job ends, so each worker died the moment the dispatcher finished. The first two workers looked like crashes (2026-10); the cause was only that the parent had finished. Lesson 2 covers workers that wait in the foreground; this is the case where the parent can't wait.

**How to apply:**
- In the service file of any timer job that launches background workers, add the one line `KillMode=process`.
- Give each worker its own log and a way to see it's alive, since nobody is waiting on it.
- After adding it, start a test worker and confirm it survives the parent's exit.

**Example:** Service file with `KillMode=process`, then `systemctl status` shows the worker still running after the job reports done.

Related: lesson 2.
