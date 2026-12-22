# 41. Check the licence before you post AI output

**The lesson:** A free download isn't a free licence for what you make with it. Read the terms on the model's weights, not only on its code, before anything it makes goes into a post, an ad, or client work.

**Why:** Tools often split their terms. One music model had MIT code but non-commercial weights (read 2026-11-26), so its output couldn't go in anything monetized. Another asked you to register, accept a gate, and stay under a revenue ceiling before commercial use, and it limited what you could do with the outputs. Teams that assume "open" means "usable" find out after the video is live, when it's costly to pull.

**How to apply:**
- For each tool, write down the licence for the code, the weights and the outputs, and the date you read it.
- Mark each tool: fine for published work, tests only, or blocked until a named step is done (register, accept a gate).
- Put the warning where the agent can't miss it, such as the tool's help text and a line on each run.
- Re-read the page when you rely on it again. Terms change.
- Keep the label in your tool library (see `tool-library/README.md`, where each page records the licence you checked).

**Example:** A tool-library line reads: "Code MIT, weights non-commercial (as read 2026-11-26): tests only, no posts, no client work." The agent that sees it uses a different tool for a published video.
