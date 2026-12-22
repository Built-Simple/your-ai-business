Format: build recipe v1

# A warning before your Claude sign-in runs out

**For:** anyone whose agent runs unattended on their own computer | **Time:** 20 min | **Cost:** $0 | **Needs:** no account (Claude Code already installed) | **Safety:** 1 | **Status:** preview

## What you get

A small daily check in your repo. It looks at when your Claude sign-in ends, and when it gets close it adds a row to your to-do list: "Your sign-in ends on <date>. Type `/login` in Claude Code." You find out days ahead, not when the phone sessions go quiet.

## How it's designed

- **Two logins, two clocks.** Claude Code can hold a sign-in (made with `claude auth login`) and, separately, a long-lived setup token (made with `claude setup-token`). The sign-in is the short one: for us it ended about once a month, with a hard end date. The setup token lasted a year. We saw this; yours may differ, so use the end date the CLI reports. Warn about both, with different lead times: 5 days for the sign-in, 30 for the token.
- **Why it matters (as we saw it, 2026-12).** When the sign-in ended, the cloud-side features (remote control from the phone, scheduled tasks) stopped. Plain command-line jobs on the setup token kept running. So the failure looks like "everything is fine but I can't reach it". Re-check this on your version.
- **The check never reads the token.** It uses only two things: the modification time of the token file (a token's end is that time plus the lifetime, treating a rewrite as a new token), and the expiry date the CLI itself reports for the sign-in. It never opens, prints or copies the contents of any credentials file, and it never logs a token.
- **The expiry field: re-verify on the current CLI (seen 2026-12-17; confirm on your version).** We read a field named `loginExpiresAt` from the CLI's own status command, which prints JSON. Field names can change between versions. Your agent must run the status command once, look only at the key names and the date, and write down what it found.
- **Renewal is `/login`, typed in Claude Code, by the owner.** No password and no web page. Only a person with no terminal (away, on a phone) needs a web-based route, and that is a separate, bigger build. This recipe does not build it.
- **Deliberately not done:** no automatic renewal (the person approves the sign-in), no email or message (that would be Safety 3), no waking a model to look at it. The check is plain code that costs nothing.
- **Rejected:** warning on every run. We warn once per end date, so a renewed sign-in resets it and an unrenewed one doesn't nag hourly.

## Build it

1. Ask the person two things in plain words: "Do you run Claude Code on a schedule or from your phone?" and "Do you have a setup token?" If no to both, tell them this recipe isn't needed yet and stop.
2. Run the status command once yourself (`claude auth status`) and look only at the key names, whether you're signed in, and the end date. Don't print anything else. Note what the end-date field is called in `notes/sign-in-check.md`, with today's date.
3. Write a small script in `checks/` (any language the person already has). It does four things: runs the status command and reads the signed-in flag and the end date; asks Claude Code's own docs or help where the setup token file lives (never by searching the whole disk) and reads only that file's modification time, never its contents; works out days left for each; writes the result to `state/sign-in.json` (dates and counts only).
4. Add the rules: if signed out, add a to-do row today. If the sign-in ends within 5 days, add one row per end date. If the token ends within 30 days, add one row per end date. Rows say the date and `/login` for the sign-in, or "make a new setup token" for the token. Never put a token in a row.
5. If the status command fails or the field is missing, record "unreadable" and add a row saying so. Never treat that as "fine".
6. Show the person the exact command that runs the check, and ask before you schedule it (a daily timer or cron entry). Don't schedule without a yes.
7. Write the tests below. Then run the demo.

**Demo on made-up data:** point the script at a fake status reply that ends in 3 days and a fake token file dated 340 days ago. It should add two rows and print "sign-in 3 days, token 25 days". Run it again: no new rows.

## Check it works

- Fake status ends in 3 days: one to-do row, with the date and `/login`. Run twice: still one row.
- Fake status ends in 40 days and a fresh token file: no rows.
- **Planted failures (each must be caught):** a fake status with no end-date field gives an "unreadable" row, not silence. A fake "signed out" gives a row. A missing token file gives an "unknown" note, not a crash.
- **Proof it never reads the token:** make the fake token file unreadable to your own user. The check must still work, because it only asks for the modification time. If it breaks, it was reading the contents.
- A wrong build: it says "fine" when the field is missing, nags every run, or its state file contains anything token-like.

## Agent work vs human work

Human steps: 1 (about once a month)

| Human work | Agent work |
|---|---|
| Type `/login` in Claude Code and approve in the browser when a to-do row says so | Run the check daily, add the row, remove it once the new date is seen |
| Say yes to scheduling the check, once | Re-run the check after the renewal and confirm the date moved |

## If it goes wrong

- **The warning never fires.** Nothing checked the checker. Do the planted failures above, and read the state file once a month. See [A sudden zero means suspect the check](../../lessons/33-a-sudden-zero-means-suspect-the-check.md) and [Prove automation end to end](../../lessons/17-prove-automation-end-to-end.md).
- **The end date didn't move after a renewal (seen 2026-12-17).** Refreshing the sign-in did not change the end date; only a full `/login` did, and then it moved about a month. Trust the date the CLI reports after renewing, not a guess.
- **A to-do row says the end is soon, but you already renewed.** Re-run the check right after renewing so the row clears. A stale row teaches you to ignore the real one.
- **A scheduled run fails and says the setup token can't be used for that (seen 2026-12).** The setup token works for plain command-line jobs only. Cloud features need the real sign-in. Re-check on your version.
- **The status field is gone after a CLI update.** That is what step 5 is for. Re-do step 2.
- Where the check sits in your day-to-day: [Your rules and to-dos](../your-rules-and-todos/README.md).

## What changed

- 2026-12-21: first version.
