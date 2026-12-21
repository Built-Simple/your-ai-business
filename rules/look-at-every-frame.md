# Look at every frame before posting; the look counts only while the file is unchanged

**The line for your CLAUDE.md:** "Before anything is posted publicly, someone looks at every slide, or at the frames of a video (about three a second), at full size. Record the look next to the file's hash. If the file changes, the look and any approval are void and the item needs a fresh look and a fresh answer. Code can't read text printed on an image or see who is in the frame."

**Why:** A scheduling tool checked an approval right before it scheduled each post, but a check on the caption can't see what's printed on a slide. One carousel had a final slide inviting people to an event that was already over. Only a person or agent looking at the slide found it. Approvals can also go stale: if the caption or file changed after the owner said yes, the yes no longer covers it.

**What it looks like:** Good: a log line "viewed 9 slides at full size, no people, no dates, file hash `ab12...`", and a refusal to post when the hash differs. Bad: approving the thumbnail, then swapping the video.

Also refuse files with location data. Add a label when any part is AI-made or a composite. Lesson 01 is the same idea for status checks.

**Lesson:** [01-no-fine-without-a-fresh-look](../lessons/01-no-fine-without-a-fresh-look.md)
