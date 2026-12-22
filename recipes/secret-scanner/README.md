Format: build recipe v1

# A scanner that stops a key from being committed, and never prints it

**For:** anyone whose agent edits files in a repo that is, or may become, shared | **Time:** 20 min | **Cost:** $0 | **Needs:** no account | **Safety:** 1 | **Status:** preview

## What you get

A pre-commit check in your repo that looks at the lines you have staged (about to be committed) and stops the commit if one looks like a real secret. The same scan also runs as a merge check over everything a branch adds. It reports the file, the line number, what kind of shape it matched and how long the value was. It never prints the value. A planted fake key proves it fires.

## How it's designed

- **Never print the value.** A scanner that prints what it found copies the secret into the terminal, the log and the agent's memory. Report file, line, kind and length only. See [lesson 13](../../lessons/13-print-whitelisted-fields-only.md) and [lesson 04](../../lessons/04-the-agent-never-holds-secret-values.md).
- **High-confidence shapes only.** Look for things that are almost never anything else:
  - a private-key header line;
  - a three-part login token (long text, a dot, long text, a dot, long text, starting with the usual encoded opening);
  - a known provider prefix followed by a long random tail (the big AI, payment, chat, code-hosting and cloud providers each have one);
  - a web address with a password inside it, between a colon and an at-sign.
  A noisy scanner gets switched off.
- **Check what you add, not the whole history.** Scan only added lines. Two moments, two scans. At commit time the commit isn't in the branch yet, so compare the staged changes (`git diff --cached`); a scan of the branch against main would miss a key you just staged. At merge or CI time, scan what the branch adds against main (`git diff main...HEAD`). Old problems get a separate report, so they don't block new work.
- **Placeholders pass.** Values that are plainly fake (`your-key-here`, a row of x's, "example", angle-bracket names, environment variable references) are ignored.
- **A visible escape hatch.** A line may carry a marker comment saying "allow", and the person must write why beside it. An allow line needs the person's yes: the agent never writes one on its own. The scan output lists every allow line it saw, so a new one is visible in review. The scanner counts them.
- **Rejected:** scanning for any word like "password" (too noisy); printing a few characters "to help find it" (even part of a key is a leak); trusting the agent's promise.

## Build it

1. Ask the person where the repo's checks live. Make `tools/scan_secrets/` with one script and one test file. Don't install anything or change git hooks without showing the exact change and getting a yes.
2. The script has two modes. Commit mode reads the staged added lines (`git diff --cached`). Merge mode reads the added lines against the main branch (`git diff main...HEAD`). Read it as text, not as a file the diff tool may hide or reformat. Handle odd bytes without crashing, and treat a diff failure as a failure, never as "no secrets".
3. For each added line, test it against the shapes above. Where two shapes match the same stretch of text, report once. Skip binary files and image files.
4. Print one line per hit: path, line number, kind, "value length N, not shown". End with a count. Exit with a failure code if the count is above zero.
5. Wire commit mode into the person's pre-commit step, and merge mode into their merge or CI check, after they say yes to each.
6. Write the tests. Build every fake key inside the test from small pieces (the prefix in one string, a made-up tail in another, joined at run time) so the test file itself never contains a complete key-shaped string and doesn't trip the scanner.
7. Run the tests. Commit locally: "docs: secret scan before commit" (the hook will scan this commit too, so it must pass).

Demo on made-up data, with no commit: in a scratch branch, add a line to a notes file holding a fake provider-prefixed value with a made-up random tail, and stage it (`git add`). Run the pre-commit hook by hand. It must refuse, with one line naming the file, the line and the kind. Unstage and delete the line when done.

## Check it works

- **Right:** the staged planted fake is reported with file, line, kind and length. The fake's text appears nowhere in the output. A line with `your-key-here` produces no report. Removing the planted line gives a clean pass.
- **Wrong:** the output includes any part of the value; the staged planted key passes (a sign it scans the branch, not the staged lines); a doc full of placeholders fails.
- **Prove the check can fail:** run it once with the shape rules emptied and confirm your planted-key test goes red. Then restore them.

## If it goes wrong

- **The scanner printed a secret anyway.** Usually a debug line or an error message that echoes the matched text. Search your script for every place that prints, and allow only the whitelisted fields. Then treat that secret as leaked (see the guide on [when a key leaks](../../guide/3.3-when-a-key-leaks.md)).
- **It missed one.** A search filter that only knew some field names let a key through once, and it was printed into a transcript. The fix was a scan by shape, not by guessing names.
- **Too many false alarms.** Tighten the shapes or add a placeholder rule. Don't turn it off.
- **A secret was added then deleted inside one branch.** It is still in the history that gets merged. Scan each commit's added lines too, not only the final diff.
- **A scanner can't un-leak.** If it fires after a push, rotate the key first. See [lesson 38](../../lessons/38-three-tiers-for-agent-keys.md).

## What changed

- 2026-12-21: first version.
