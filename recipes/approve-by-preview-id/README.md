Format: build recipe v1

# An approval step: the owner says "post it" plus an id, and only that exact file goes out

**For:** anyone whose agent drafts posts and who wants to be sure the thing that goes out is the thing they approved | **Time:** 30 min | **Cost:** $0 to build (posting itself is a separate recipe) | **Needs:** no account | **Safety:** 3 | **Status:** preview

## What you get

A small command-line step in your repo with two parts. "Preview" freezes one draft, shows it to you, and gives it a short id. "Publish" only goes ahead when you answer with that id, and only if the files are exactly what you saw. It is rated safety 3 because it guards the send step you plug in, but it sends nothing itself in this recipe: the last step is a stub where your posting recipe plugs in.

## How it's designed

- **The id is the approval.** A bare "yes" can mean anything: last night's draft, a different one, an edited one. "post it 3fa9c1d2" can only mean one preview.
- **The id is made from a fingerprint of the content.** Take the caption, the fingerprint (hash) of each media file, the account name, the draft's name and the scheduled time. Hash those together. Then mix that hash with a random value and the creation time, and keep the first 8 characters as the id. Two previews of the same draft get different ids, so an old "yes" can't be reused on a new preview.
- **Publish rebuilds the fingerprint from the files as they are now.** If a caption edit, a re-render or a swapped video changed anything, the two fingerprints differ and it refuses. It does not try to fix it. It tells you to run preview again.
- **One approval, one use.** Publish writes a "used" mark into the preview file before it sends anything, and never removes it. If the send fails halfway, you still need a new preview and a new id. We chose a lost approval over a double post.
- **The time is part of what you approve.** If the scheduled time has passed, it refuses rather than quietly moving the post to another day.
- **It never types the approval for you.** Your agent must pass on your own words and the id, copied exactly. A reply without the id, or with another draft's id, goes back to you.
- **Not done on purpose:** no standing "approve everything" mode, no approving by title or number in a list (lists reorder), and no keeping the approval in the agent's memory.
- A hash proves the file didn't change. It does not prove the file is good. Pair it with [look at every frame](../../rules/look-at-every-frame.md), and write the look down next to the hash.

## Build it

1. Make a folder `outbox/pending/` for preview files, and a file `outbox/posted.json` listing ids already used. Put both in `.gitignore` if drafts are private.
2. Write the preview command. It takes a draft name, reads the caption and media paths, and refuses if any media file is missing or outside your `outbox/` folder.
3. In it, compute a fingerprint for each media file and one overall fingerprint over everything listed in "How it's designed". A one-line idea for the file hash: `sha256(file bytes).hexdigest()`. Build the overall one from sorted keys so the order can't change it.
4. Generate the id as described, save a preview file named by time and draft, and print the full caption, the media names and sizes, the account, the scheduled time and the line: `to publish, answer exactly: post it <id>`.
5. Write the publish command. It takes the preview file, the id, and the owner's words. Refuse unless: the words are "post it" plus that id (ignore case, extra spaces and end punctuation; accept nothing else), the id matches the file, the file has no "used" mark, the draft isn't already in `posted.json`, and the time hasn't passed.
6. Rebuild the fingerprint from the current files. If it differs from the preview's, refuse with "changed since the preview; run preview again".
7. Write the "used" mark to the preview file, flush it to disk, and only then call the stub where your posting recipe goes. Don't write any real send code here. Ask the person before anything is installed or connected, and show the exact command.
8. Log each publish: date, draft, the owner's exact words and the id.
9. Write the checks in the next section. Run them, and show the person the failures firing.
10. Demo on made-up data: a draft called "spring-sale" with a two-line caption and one small sample image. Preview it, show the id, change one letter of the caption, try to publish (it must refuse), preview again, publish with the new id (stub says "would send"), then try the same id again (it must refuse).

## Check it works

You see: a preview that prints everything and an 8-character id; a publish that says "approved, would send" once, and never twice.

Each rule needs a planted failure that proves it fires. Make the test change one thing and expect a refusal:

- Edit the caption after the preview.
- Replace the image with a different one of the same name.
- Answer "yes", or "post it" with the wrong id, or the id of an older preview.
- Reuse an id that already published.
- Run publish after the scheduled time.
- Point a media path outside `outbox/`.

If any of these goes through, the build is wrong. A test that has never failed proves nothing, so run each once and see the refusal text.

## Agent work vs human work

Human steps: 2

| Human work | Agent work |
|---|---|
| Read the preview, including looking at the media | Make the draft, run preview, print the id |
| Answer "post it <id>" in your own words | Check the words and the fingerprint, mark used, hand off to the posting step, log it |

## If it goes wrong

- **The agent approves for you.** A risk we closed with a rule (2026-11), because the code can't tell who typed the words. Put in your CLAUDE.md that approval words are only ever the owner's, copied exactly with the id.
- **An old copy of the tool ran without the new guards.** Old checkouts kept the first, looser version. Always run the step from a fresh checkout of your main branch, and say so in the brief you give any worker.
- **A send that timed out.** The "used" mark is already written, so publish refuses a retry. Check the service by hand for a post at that time before making a new preview, or you may post twice. Don't delete the mark.
- **A tidy-up script rewrote the files.** Re-rendered images with the same name produce a new hash, so publish refuses. That's correct: look at the new file, then preview again.
- **The approval was for the wrong thing.** A hash only locks what you saw. Text printed on an image isn't in the caption, so look at it. See [01: no "fine" without a fresh look](../../lessons/01-no-fine-without-a-fresh-look.md).
- **A "yes" with no id from a phone chat.** Send it back and ask for the id. Don't fill it in yourself.

## What changed

- 2026-12-21: first version.
