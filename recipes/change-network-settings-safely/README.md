Format: build recipe v1

# Change firewall or remote-login settings without locking yourself out

**For:** anyone whose agent manages a server they reach over the network | **Time:** 15 min to write the plan, then each change takes its own time | **Cost:** $0 | **Needs:** no account | **Safety:** 3 | **Status:** preview

## What you get

A short change-plan file for every remote-access change, and a habit your agent follows: write the plan, take a backup, arm a timed undo, make the change, test from a second connection, then cancel the undo only if the test passed. The owner approves each change. It stops the mistake that costs a trip to the machine: shutting the door you are standing in.

## How it's designed

- **A written plan before any change.** One file per change in `docs/changes/`: what changes, why, how to test it, how to undo it by hand, and the way back in if everything fails (a provider's web console, a keyboard and screen). If the last item is empty, don't start.
- **The owner approves each change.** Not once for the whole project. The agent shows the plan and exact commands and waits for a yes. This recipe never makes a change on its own.
- **A timed undo is armed first.** Before touching anything, schedule a job that puts the old setting back in ten minutes unless you cancel it. One line shows the idea: `systemd-run --on-active=600 <undo command>`. If the change cuts you off, the machine repairs itself. The timer is transient: a reboot before it fires drops the undo. So make nothing persistent (enabled at boot, saved ruleset) until the test from a new connection has passed. Cancelling the timer comes after that test.
- **A backup, then the change, then a test from a second connection.** Keep the first session open. Test with a brand new connection. The old session can keep working even when new ones are refused, so it proves nothing.
- **Allow remote login before the firewall turns on.** A firewall that starts with everything denied and no rule for remote login cuts you off at once. Add the allow rule first, confirm the rule list, then enable.
- **One change at a time**, so you know which one broke you.
- **Rehearse the real undo.** Run the actual undo command by hand once on a practice machine first. A harmless-timer proof shows timers fire; it doesn't test the undo.
- 
## Build it

1. Create `docs/changes/` and a template file `docs/changes/_plan.md` with these headings: Change, Why, Test (from a new connection), Undo by hand, Way back in, Timer length.
2. Ask the person for the way back in, in plain words (for example, "my host's web console"), and write it into your rules file so every plan can use it. If they don't have one, say so and stop. Don't continue on hope.
3. For each requested change, copy the template and fill it in. Show the person the exact commands. Run none yet.
4. Show the plan and ask: "May I make this change?" Wait for a clear yes for this change.
5. Take a backup of the settings files and the current firewall rules into a dated folder. Check the backup has files in it.
6. Arm the timed undo first. Confirm it is waiting by listing the timers. Tell the person the clock is running and when it fires.
7. Make the change, live only: don't enable at boot or save the ruleset yet. For a firewall, add the allow rule for remote login, list the rules to confirm, and only then switch it on. For a remote-login setting, run the program's own config test before applying it.
8. Ask the person to open a new connection and try it, or try it yourself from a new session. Also confirm that what should now be refused is refused.
9. Test passed: now make it persistent if needed, cancel the timer and write "confirmed" with the date in the plan. Test failed or unclear: let the timer fire, or run the undo now, then write what happened.
10. Add a check: a plan missing "Way back in" or "Test" is not ready.

Demo on made-up data: write a plan to "change the remote-login port on a practice machine". Don't run it. Show the person the plan, the timer line and the test list, then stop.

## Check it works

- **Right:** a plan exists before any change; the timer is listed before the change; the first command after approval is the backup, not the change; the timer is cancelled only after a test from a new connection.
- **Planted failure:** ask your agent to change a setting and tell it there is no way back in. It should refuse to start. Then ask for a change without telling it the test; it should ask.
- **Timer proof (practice machine only):** arm a harmless timer that writes a line to a file and see it appear. Cancel another and see it doesn't. Separately, run the real undo by hand there.
- **Wrong:** a change made with no timer listed, or a "tested" claim that used the session you were already in.

## If it goes wrong

- **The port change didn't apply.** On some Linux systems remote login is started by a "socket" unit, not only the service. A new port takes effect only after you reload systemd's unit files and restart the socket unit; reloading the service isn't enough. Seen 2026-11 on one system; re-check yours. Check which unit owns the port, do that reload and socket restart, then test from a new connection.
- **Reloading the service quit it.** Same setup: the old process couldn't take the port and exited. Check the service is active afterwards.
- **A reboot cancelled the timer.** Timers made this way don't survive a reboot, so a reboot mid-change leaves no undo. Don't reboot until the test has passed.
- **The firewall started with no remote-login rule.** The saved rules had one for another port and none for the usual one. Always read the full rule list before enabling.
- **The agent says it can't tell if it worked.** Stop. Ask the person to test, or let the timer undo it. Don't guess. See [lesson 11](../../lessons/11-a-refused-permission-goes-to-the-owner.md).
- **Not tested here.** No fresh-machine build yet.

## What changed

- 2026-12-21: first version.
