# Cut, render and check a video

Last checked: 2026-12-21

How we make a rendered short look edited, and how scripts check it before a person spends time on it. Our tools are Blender, ffmpeg and our own small scripts. Numbers below are the ones we use; adjust them to your platform.

## 1. Cut many shots, not one long one

A single static camera looks like a demo. An edited cut looks like a product film.

1. Keep a small library of shots: wide, close, side, top, slow orbit.
2. Decide the edit (which shot, how long) before you render, so the extra shots cost no extra render.
3. Keep the subject in frame from frame 0.
4. Check the camera on every shot, not just the first. A cut that passes as a whole can hide one shot where a part is hidden.
5. For a short, about 12 to 15 seconds is plenty.

Untested: whether more shots earn more views. It looks better to us; we have not shown it moves numbers.

## 2. Frame for a phone

- Apps draw their own buttons and name rows over a vertical video. Hide nothing important there.
- Keep hook text no higher than about 20% from the top and out of the bottom quarter.
- Keep the subject's centre at about 40 to 45% of the frame height, the whole thing between about 15% and 70%, and clear of the right-hand column of buttons.
- Feeds that crop to a centre square or to 9:16 will cut the sides. If you shoot wider, keep the subject in the middle and test the centre crop.
- A long, flat object framed across the width stays small in 9:16. Run it corner to corner.

## 3. No text over the rendered picture

Captions and labels must not cover the subject in any frame.

1. Put the caption in a band that clears the subject, or shrink the render into a window below the band.
2. Run an overlap check on clean frames (frames without text) before rendering a narrated cut. It should say, per shot, whether a top or bottom band is free, and fail if a shot has none.
3. Use colour edges, not just brightness, in the check. Brightness-only missed a dark car on a dark background.
4. For explainers, give each thing one colour, introduce it once, and keep a small legend in a corner. Do not label every part.

## 4. Voice pace

- Flag speech above about 175 words per minute. Fast speech is hard to follow.
- Trim filler words before you raise the speed.
- A script that reads over about 60 seconds should be cut before it is voiced if your platform caps shorts there.
- A new voice has a different pace. Re-measure length and pace after any voice change.
- Text-to-speech reads some things badly: numerals like decades, and words with two readings. Spell them out in the spoken line and keep the numeral on screen.
- Check what a speech-to-text pass hears in the last line. If it garbles the ending, end on a plain word.

## 5. Loudness and true peak

1. Aim for about -16 LUFS on the final mix.
2. Limit true peak to about -1.5 dBTP before encoding.
3. Encode the audio (AAC).
4. Measure again on the encoded file. The encode can push the peak back over. Ours drifted by about 0.3 LU and sometimes pushed peaks past the limit.
5. If it is over -1.0 dBTP, lower gain by the overshoot plus about 0.3 dB and encode again. Stop after 2 tries.
6. Encode the audio once and copy it into every cut (clean, text, small). Re-encoding per cut was what failed us.

Measure the file that will be uploaded, not the mix.

## 6. Scripted checks before a person looks

Run these on the finished file, in this order, and stop at the first failure:

1. Size, length and format (does it open, is it the right shape).
2. Black parts, with a short allowance at the very start.
3. Frozen parts (the same frame for too long).
4. Loudness and true peak, as above.
5. Text and spelling (OCR or a transcript compare).
6. Facts, for explainers (below).

Then a person looks at a handful of frames. The scripts catch the dull faults so the person can judge the picture.

## 7. Stale frames and black stills

- Resumable renders keep old frames so a crash does not lose work. That also means a re-render after a code change can reuse old frames and ship the old picture. Stamp the frames folder with a hash of the scene and tools. If the stamp differs, move the old frames aside (do not delete them).
- A re-render that "finishes in a second" is suspect. Look for the moved-aside folder.
- A fully black still is usually a bad number, not a bad light. In one case, shapes spun around an axis collapsed to a point, a bevel turned them into NaN, and the lights followed. Check for NaN in the vertices first, and keep spin profiles off the axis.
- Look at one early still before you start a render that takes hours.

## 8. Dark props

Under studio lights, a dark matte material at a base colour near 0.1 to 0.17 still read mid-grey. Test dark props in still frames for contrast and size before you queue a full render. A clean camera check does not mean the frame is good: one video passed and was still too small.

## 9. Hard gates first, then rework

Before you re-cut, re-title or send a held item to a reader, run the checks that will refuse it anyway: your content policy and your camera check. If a hard gate fails, mark the hold and spend nothing on it. We wasted work twice by skipping this.

## 10. Calibrate each check on videos you know are good

Before a new check can block anything:

1. Run it on the known-bad case.
2. Run it on at least two videos you already posted that were fine.
3. Gate only if it separates them.
4. If it fires on good videos, keep it out or make it a warning, and write down the numbers.

A check that fires on good posted videos trains everyone to ignore it within a week. Two of our picture checks fired many times on clean videos, so they never gated anything. Do not tune a check only to the one case you are fixing.

For every new gate, plant a known error and make sure it fails. A check that always passes is not a check.

## 11. Fact checks for explainers

1. Keep a checked fact sheet with a source for each claim.
2. Check every spoken or on-screen number, plus the title and description, against it.
3. Any fix row fails the check and stops the render from going further.
4. Remember the gap: a wrong claim that has no number slips past a number check. Read the claims too, or have a second pass compare each sentence with the sheet.
5. Dropped facts must be removed from the script, not only from the sheet.

## Stuck?

This is the step where most people get stuck. If you would rather have it set up with you, see
[built-simple.ai/your-ai-business](https://built-simple.ai/your-ai-business/).

## Mistakes we made

- Captions drawn over the subject on a whole batch, then pulled the same day.
- Hook text under the app's top row, unreadable on every phone.
- A limiter that looked fine before encoding and failed after.
- A re-render that quietly shipped old frames.
- A black still blamed on the camera when the cause was a bad number.
- Gates that fired on good videos.
- A fact check that exited fine on every error, until we planted errors and saw it pass them.
- Work spent on held items that a hard gate would refuse.

## What changed

- 2026-12-21: first version.
