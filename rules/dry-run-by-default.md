# Dry run by default; one flag to act; a separate flag to pay

**The line for your CLAUDE.md:** "Every tool you build that changes something outside itself runs as a dry run by default: it prints exactly what it would do and stops. A flag such as `--execute` makes it act. Anything that costs money needs a second, separate flag such as `--yes-spend`, so one flag can never buy something by accident."

**Why:** A tool that onboards a customer touches live accounts, sends messages and can buy things. The version we use prints every call and payload first. Acting needs an execute flag, and buying needs another flag on top, so a typo or a rushed run can't spend anything. A small rehearsal script, run against made-up inputs with the cheapest model, also checks the behavior before any real customer sees it. It proves the written behavior, not the live service: say that plainly.

**What it looks like:** Good: `yourtool plan` prints every step and ends "dry run: nothing was sent". Bad: a script whose only mode sends the messages.

Add the dry run before the real run, not after the first mistake.
