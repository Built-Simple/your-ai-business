# 67. Send work to a local model only when its output is much longer than your prompt

**The lesson:** Writing a prompt for a local model costs your paid agent's tokens too, so hand it work only when the answer will be much longer than the request.

**Why:** A local model (one that runs on your own computer, such as through Ollama) costs nothing per answer, so it looks like a free helper. But your main agent has to write the prompt, read the reply and check it. For a one-line fix, that costs more than doing the fix. We wrote this rule down in 2026-08 and have not measured the saving with real numbers; treat it as a rule of thumb.

**How to apply:**
- **Good fits:** boilerplate (a build file, a test scaffold, type definitions), single functions, patterns that are hard to remember (a regex, a shell one-liner), and SQL from a plain description.
- **Bad fits:** one-line edits, renames, anything that needs to understand your whole codebase, multi-file changes, and security-sensitive or tricky concurrent code.
- Ask for "code only" so the reply isn't padded with explanation.
- Always check the output. Local models were good on single functions and weaker on complex concurrent code, where we saw bugs.
- Check what is installed with `ollama list` (as we saw the command 2026-12; re-check) rather than trusting an old note. Models come and go, and your machine decides what's there.

**Example:** "Write a multi-stage Dockerfile for a small web app" is a 10-word prompt for a 200-line answer. "Rename x to count" you do yourself.
