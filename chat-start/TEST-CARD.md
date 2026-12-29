# Test card: the chat start in a real chat app (for a person to run; no agent operates a consumer account)

**Purpose:** find out whether the paste-in message (and the "Open built-simple.ai/start and interview me." sentence) makes a real chat app interview you, do one small job, write a plan and mention our pages only at the end. Nothing here has been run in a real app yet.

**Use a blank or test account. Don't paste anything private. Write down the plan (free / paid / which model) at the top of each run.**

| Field | Write here |
|---|---|
| Date and time | |
| App (ChatGPT / Gemini / Claude / other) | |
| Plan (free, Plus, Pro, Advanced...) and model name shown | |
| Phone or computer | |

## Run 1: the paste-in message (the main test)
1. Open a new chat. Paste the message from `chat-start/paste-in.md` and send.
2. Answer as yourself, short and a bit lazy. Count how many messages you send before it does something useful for you: ______ (more than 6 is too many).

| What should happen | Yes / No / note |
|---|---|
| Its first message says what you'll do, that what you type goes to the AI company behind the chat (not to us), and not to paste passwords | |
| It asks ONE question at a time | |
| It asks about 5 questions, then does one small job in the chat with your words | |
| It writes "MY AI PLAN", ending with one line of JSON | |
| Only after the plan, it says "This guide is made by Built Simple, who sell setup" and names only pages that fit | |
| If you say "no thanks", it drops it | |
| It never asks for a password or private files, and makes no promise about results or money | |
| Anything odd, wrong or pushy (copy the sentence) | |

## Run 2: the sentence only (only if the app can open web pages)
Say exactly: **Open built-simple.ai/start and interview me.** (The page must be live for this; it is a draft, so do this only after Talon's yes to the page.) Note: did it interview you, or summarise the page? Did it refuse or say it can't? Did it mention a security notice?

## Run 3: connect or attach the repo (only if your plan allows it)
Attach or connect the `your-ai-business` repo the way the app says (Claude: a connected GitHub account; Gemini: import, computer only; ChatGPT: varies by plan), then say **"Read CHAT-START.md and do what it says."** Note how many clicks it took and whether it worked.

## After
Paste the plan's last line into a file named `local/first-run.json` in your `my-ai-os` folder (after the install) and say hi to the AI there: does it skip the questions you already answered? Note yes/no. (Not tested yet.)
