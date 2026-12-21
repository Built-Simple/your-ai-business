Format: build recipe v1

# Let your agent watch a video for pennies

**For:** anyone whose agent needs to know what is in a video (a clip you made, a call recording, a competitor's short) | **Time:** 30 min | **Cost:** $0 (free tools, all run on your computer) | **Needs:** no account; free tools the agent asks about first | **Safety:** 1 | **Status:** preview

## What you get

A small tool in your repo. You give it a video file. It gives back a "digest": one or two contact sheets (a grid of small frames, each stamped with its time) and a text transcript of what was said. Your agent reads the transcript and looks at a sheet, so a whole video costs about as much as one or two pictures and a page of text.

## How it's designed

- **A video is too big to read directly.** Read frame by frame, even a short clip costs far too many tokens. A digest turns it into one or two images and some text.
- **Read the transcript first.** For a talking head, a call or a voice-over, the words often answer the question alone, and that part costs no model tokens. Look at the frames only when the question is about what is on screen.
- **Time stamps on everything.** Each frame carries its time in the corner, and each transcript line starts with a time. The agent can tie picture to words and answer "at 0:42".
- **Frames are spread evenly, not smartly.** We picked a simple rule: roughly one frame every 8 seconds, never fewer than 6, never more than 32, 16 per sheet. Smart scene detection was an option we left out; even spacing is easy to explain and to test.
- **The transcript runs on your own computer** with a small open speech model. No audio leaves the machine, and there is no per-minute fee. It is slow on a plain processor (a fraction of the video's length), which is fine for occasional use.
- **A failed transcript must never lose the frames.** The two jobs are separate. If speech recognition breaks, you still get the sheets and a clear note.
- **What it does not do:** it does not download videos (you supply the file), it does not post or send anything, and it does not judge quality. If the video is on a site that publishes its own transcript, read that first; it needs no download at all.

## Build it

1. Ask the person which videos they want read (their own clips, recordings, something else) and where they keep them. Tell them the tool only reads files on their computer.
2. Check what is installed: does the computer have `ffmpeg` (a free video tool), and a Python with the Pillow image library and the `faster-whisper` speech library? Report what is missing. Do not install anything yet.
3. Show the person the exact install commands for what is missing, say each is free and what it adds, and wait for a yes. Install only what they approve. The speech model downloads once on first use (a few hundred megabytes for the "small" size); say so before it happens.
4. Create `tools/video-digest/` with one script and one test file. The script takes a video path and these options: number of frames, skip frames, skip audio, language, speech model size, output folder, sheet image format and quality.
5. The script's steps, in this order:
   - Ask `ffprobe` for the length, picture size and whether there is an audio track. Stop with a clear message if there is no video track or the length is zero.
   - Choose the frame count (the rule in "How it's designed"), take each frame from the middle of its slice of the video, and shrink it to about 320 pixels wide.
   - Paste the frames into a grid, 4 across, 16 per sheet, at most two sheets, each frame stamped with its time on a black label. Save the sheets as `sheet-1`, `sheet-2`.
   - If there is audio, have `ffmpeg` turn it into plain mono 16 kHz samples and hand those to the speech model directly. Write `transcript.txt` with one line per phrase, starting with its time.
   - Print one short digest: file name, length, size, audio yes or no, the output folder, the sheet paths with the time range each covers, and the transcript. If the transcript is longer than about 60,000 characters, print the start and end, mark the gap, and say where the full file is.
6. Save output under a folder named from the file name plus a short hash of its path and size, so two videos with the same name never overwrite each other. Put that parent folder in `.gitignore`: digests are scratch work.
7. Add a short note to your `CLAUDE.md`: to read a video, run the tool, read the transcript, look at a sheet only with a specific question, and answer with times. For one small moment, pull a single full-size frame at that second instead of squinting at a thumbnail.
8. Write the tests (next section) and run them. Then do the demo.

**Demo on made-up data:** make a 20-second test clip with `ffmpeg`'s built-in test pattern (a one-line command with `-f lavfi -i testsrc`), run the tool on it, and show the person the sheet. They should see a grid of small frames labeled 0:00-ish up to 0:20-ish, and the digest should say "audio: no" and "no speech found" or skip the transcript.

## Check it works

What the person sees when it is right: one sheet, frames in time order, a readable time on every frame, and a printed digest naming the folder. On a clip with speech, a transcript whose times match what they hear.

Write these checks, and make each fail once on purpose so you know it can fire:

- **Frame count.** A 4-second test clip gives exactly one sheet. Plant a failure: change the rule to 20 per sheet and see the test go red.
- **No-frames mode creates no sheets and runs no `ffmpeg` frame calls.** Plant a failure by ignoring the flag.
- **Quality setting changes file size.** A low-quality sheet must be smaller than a high-quality one. A setting outside 1-100 must be refused.
- **Missing file.** The tool exits with a plain message, not a stack trace.
- **A broken speech step still returns frames.** Make the transcript function raise on purpose and confirm the sheets are still written.

A wrong build looks like: a sheet with no time stamps, frames all from the first few seconds, a transcript with no times, or a run that prints nothing when speech recognition fails.

## Agent work vs human work

Human steps: 2

| Human work | Agent work |
|---|---|
| Say yes to the installs (once). | Check what is missing and show the commands. |
| Name the video to read, each time. | Build the digest, read it, and answer with times. |

## If it goes wrong

- **Speech recognition crashed when given the file path directly.** Seen 2026-12 on one version of the audio library we used; re-check on yours. The fix was to have `ffmpeg` decode the audio to raw samples and pass those in.
- **Something on screen for a second was missed.** Even spacing can skip it. Pull the single frame at that second at full size and look at it.
- **Small text is unreadable on a thumbnail.** Same fix: one full-size frame, not a bigger grid. See [cheap checks before model calls](../../lessons/09-cheap-checks-before-model-calls.md): spend the cheap look first, the full-size look only when needed.
- **A long video's transcript flooded the agent's reading.** We cap what is printed and keep the whole text in a file.
- **The digest looked fine but was wrong.** Always run the demo and the planted failures end to end before you trust it; see [prove automation end to end](../../lessons/17-prove-automation-end-to-end.md).
- **"No speech found" on a video that clearly talks.** Suspect the check before the video: wrong language setting, or silence filtering too strict. See [a sudden zero means suspect the check](../../lessons/33-a-sudden-zero-means-suspect-the-check.md).
- **Slow on a plain processor.** Expect minutes for a long video. Use a smaller speech model or skip audio when only the picture matters.

## What changed

- 2026-12-21: first version.
