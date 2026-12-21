# 21. Check a rendered video for three things a quick look misses: the safe zone, dark subjects and stale frames

**The lesson:** Before you call a render good, check that text stays inside the phone's safe zone, that text never covers the subject (measured on color edges, not brightness), and that the frames were really re-made after your last change.

**Why:** Three separate misses cost us re-renders.
- The top, the bottom and the right edge of a vertical Short are covered by the app's own buttons and captions. A template that put a wide dark band at the bottom, or across the middle, looked fine on a computer and was hidden or in the way on a phone. The same template had been used on a whole batch of videos before anyone noticed.
- Our first overlap check turned each frame into brightness values and looked for the subject's edges. A dark blue machine on a dark backdrop has almost no brightness edge, so the check said "clear" while the text sat right on top of it. Switching to color (RGB) edges, and checking every frame instead of a sample, made the same video fail in a large share of its frames. Close-up shots fill the frame, so labels land on the subject.
- Our renderer keeps old frames on purpose so a crashed job can resume. After a change, a "re-render" that took one second reused the old frames and shipped the old picture. A job that finishes in seconds looks like success.

**How to apply:**
- On a 1080 by 1920 vertical video, keep all text inside roughly x 60 to 940 and y 150 to 1440. That is our working number for YouTube Shorts as of late 2026; check the current app before you rely on it.
- Test text against the subject on color edges. If the subject is dark, also look at a few frames yourself.
- Check every frame of a short clip, not a sample, and fail the render if any frame fails.
- Stamp the frame folder with a hash of what built it (the scene file and the render settings). If the stamp differs, move the old frames aside (don't delete them) and start over.
- Treat a re-render that finishes much faster than the first one as suspect. Look for the moved-aside folder or the frame count.
- A passing check is not a good frame. Dark props that should read near-black can read mid-grey under your lights, and a long object across a tall frame stays small. Look at one still before you queue a full render.

**Example:** "Re-render finished in 1 second, 774 of 774 frames" is the warning. Ask the job which build stamp it used, and expect minutes, not a second, after a real change.
