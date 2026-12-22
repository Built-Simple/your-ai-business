# 55. Check the bytes after you write a file

**The lesson:** Special characters you type through a tool can arrive as different characters than you meant. After writing, check the bytes.

**Why:** Seen 2026-11: an agent wrote escape sequences for symbols into a Windows installer through a shell command. They were converted to real characters before the shell saw them, and the file had no byte-order mark, so older Windows PowerShell misread them. The release died on a clean Windows machine, after all 157 tests passed on another system. Quoting the text doesn't help, since the change happens earlier.

**How to apply:** Build unusual characters from their numbers in code. After writing a file, search it for anything outside plain ASCII and look at each hit. Test on the oldest runtime you support, because a pass on a newer one proves nothing about it. Remember that a coordinator's message can be decoded the same way.

**Example:** `LC_ALL=C grep -nP '[^\x00-\x7f]' installer.ps1` lists every non-ASCII line; expect none, or only ones you meant.
