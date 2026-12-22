# 39. A pattern scan is a help, not the gate

**The lesson:** A scan that looks for private text before you publish catches the careless slips. It can't catch the clever or odd ones. A person still reads the whole change, and the scan runs on the exact thing you're about to send.

**Why:** We built a checker for changes going to a public repo and wrote tests for it. A second reader, who hadn't written it, got unsafe changes past the first version with every test passing. The tricks were plain: a file in an unusual text encoding, a compressed file, an address hidden in a file name, and invisible characters that split a name so the pattern never matched. A scan also can't see encoded text, a name with extra letters between its characters, an address spelled out in words, or a person described in plain sentences. Seen 2026-12-01.

**How to apply:**
- Run the scan on the exact commit you'll publish, at the moment you publish. A report saved earlier counts for nothing.
- Allow only a short list of known-safe file types and characters. Refuse the rest, instead of trying to list everything bad.
- List what the scan can't see in its own README, so nobody trusts it more than it deserves.
- Have a second reader try to break it, and add a test that fails first for every break they find.
- A person reads the full diff before anything goes public.

**Example:** The scan passes a file. You open it and find a customer described in two plain sentences with no name in them. The scan was right by its rules, and you still don't publish.

**See also:** [49. Scan every ref, identity and log before a repo goes public](49-scan-everything-before-going-public.md).
