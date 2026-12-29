# Getting started

**Want to try it first, on your phone?** Say "Open built-simple.ai/free and interview me." to any AI app, or paste the text in `chat-start/paste-in.md` if it can't open the page (`CHAT-START.md`). Come back here when you want it on your own computer.

**Putting it on your own computer** (Mac, Windows or Linux): you need a paid Claude plan or a pay-as-you-go account; the
free claude.ai plan doesn't include Claude Code. It starts with the job that sent you here: tell your AI that job first, and it builds that job first where it can. Set aside an estimated 2 to 3 hours to set up your AI on your own computer (an estimate, not a measured time): that is the base for the jobs you'll later have your AI do on its own. Jobs that run around the clock are a further step after that, and need a computer that stays on. You also need a paid AI plan. The quick line itself takes several minutes: one pasted line, one typed "yes", one Claude sign-in. It costs nothing from us.

## The shortest way: one pasted line, one sign-in (start here)

Your AI runs in a folder on your own computer, and everything it makes is saved there as plain files. This path asks for
**no GitHub account and no password manager**: those come later, when you want a backup.

**Words, once each.** *PowerShell* (Windows) and *Terminal* (Mac) are a window where you paste one line and press Enter.
*Paste* means copy the line, then right-click in that window (on a Mac, press Cmd+V). *Sign in* means entering your own Claude email and
password on Claude's own web page. A *folder* is a normal folder; this one is called `my-ai-os`.

### Step 0: a paid Claude plan (before the line)
The free Claude plan has no Claude Code, so you need a paid plan first. Anthropic's pricing page (read 2026-12-29:
claude.com/pricing) lists Pro at $20 a month, or $17 a month billed yearly, by credit card, "subject to change". Go to that
page, choose **Pro** (the button says "Try Claude"), make or sign in to your account and pay on Anthropic's own page. Anthropic
publishes no numbered steps for this and we have not watched someone do it, so follow what their screens say. If a
screen doesn't match anything here, stop and ask your AI in the phone chat. You pay Anthropic directly; we never see it.

### Step 1: paste the line (Windows)
Open the Start menu, type **PowerShell**, open it (a normal window, not "Run as administrator"), paste this and press Enter:

```
$d = Join-Path $env:TEMP ("aios-" + [guid]::NewGuid().ToString('N')); try { [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12; New-Item -ItemType Directory -Path $d -ErrorAction Stop | Out-Null; $f = Join-Path $d 'bootstrap.ps1'; Invoke-RestMethod -Uri 'https://raw.githubusercontent.com/Built-Simple/your-ai-business/main/bootstrap.ps1' -OutFile $f -ErrorAction Stop; & powershell -NoProfile -ExecutionPolicy Bypass -File $f -Quick } catch { Write-Host "Could not download the installer, so nothing was run: $($_.Exception.Message)" }
```
**What you should see:** lines starting `==>` such as "Checking this computer".

### Step 1 (Mac or Linux)
Open a terminal (Mac: press Cmd+Space, type Terminal, press Enter), paste this and press Enter. **We haven't tested the Mac install yet.**

```
curl -fsSL https://raw.githubusercontent.com/Built-Simple/your-ai-business/main/bootstrap.sh -o aios-bootstrap.sh && bash aios-bootstrap.sh --quick
```

### Step 2: type yes, then wait
It stops and asks you to type **yes** before it runs Anthropic's own installer: type `yes` and press Enter. Then it looks
quiet for a while: on our slow test PC (two processor cores) Anthropic's installer took about 8 minutes; a normal PC is
probably faster, but we haven't measured one. Nothing is wrong while it runs. **What you should see at the end:** a line
`ok C:\Users\<you>\my-ai-os` (the folder was made), and one line saying it changed one Claude setting and where the original is kept.

### Step 3: sign in
Claude opens by itself in that folder. Anthropic's docs say a browser window opens for you to sign in; if it doesn't, press `c`
to copy the sign-in address and paste it in your browser. When it works the window says `Login successful` and asks you to
press Enter (Anthropic's wording, read 2026-12-29; **we haven't seen this screen ourselves yet**).

### Step 4: your first job
Claude asks what job you want done first (tell it the job that sent you here) and does one small real thing with you in
the folder. **What you should see:** a file in `my-ai-os`, and Claude offering a next job.

**If a warning appears.** We haven't seen a Windows or antivirus warning on our test PC, so this page describes none.
Never click past a warning or turn protection off to make this work. Stop and ask your AI in the phone chat what it says.
**What the line does, and where to read it:** it downloads `bootstrap.ps1` (or `bootstrap.sh`) from this repo, which is
plain text you can open at github.com/Built-Simple/your-ai-business, then installs Anthropic's Claude Code, makes `my-ai-os`
and adds one Claude setting; `-Undo` takes the setting back.

**Round-the-clock jobs are a further step.** Set aside an estimated 2 to 3 hours to set up your AI on your own computer (an
estimate, not a measured time); that is the base for the jobs you'll later have your AI do on its own. Jobs that run around the clock need a
computer that stays on.

**Tested:** Tested on Windows 11 (a clean throwaway PC): the folder step and the settings step. We haven't tested the Mac
install yet, and nobody outside has done it.

### For your AI (and anyone curious)
**Where things are kept.** Your work is files in `my-ai-os` on your computer. Claude Code also keeps your chats on your
computer in `~/.claude/projects/` and, by Anthropic's default, deletes them after 30 days: the installer adds one line,
`cleanupPeriodDays: 3650`, to your Claude settings file (it copies the original to `settings.json.before-aios` first, and
won't touch a file it can't read or one that already sets it; then it prints the line for you to add). **What you type
and what Claude reads still goes to Anthropic to be answered**; only a model running on your own computer avoids that. We keep
nothing. Don't turn on Claude's Remote Control or cloud sessions if you want your chats to stay only here: they store them on
Anthropic's servers too.

**Windows and Git.** Git for Windows is optional: without it Claude Code runs its commands through PowerShell (Anthropic's
setup page, read 2026-12-29). Our template's `.sh` tools need bash, so some of them won't run on plain Windows. The longer path
below (GitHub, Bitwarden, a private backup repo) is the "keep it safe" step, and your AI walks you through it later.

## The order, in three steps (by hand)

1. Install Claude Code and sign in ([guide lesson 1.1](guide/1.1-install-claude-code.md)).
2. Run the installer below. It makes your own private repo in a folder called `my-ai-os` in your home folder (`~/my-ai-os`).
3. Go into that folder, start your agent and say **"continue the guide"**:

   ```
   cd ~/my-ai-os
   claude
   ```

   Then type: continue the guide. From here your agent takes you through every lesson, including the interview.

**No GitHub account yet? Start from the zip.** You need no account here to try it, and no terminal. Tested on
2026-12-22 on Windows 11, as a standard (not administrator) user, up to Claude's sign-in screen; nothing after that, and
nothing on a Mac.

1. **Get Claude.** It needs a paid Claude plan (Pro or higher). Download Claude for Windows from claude.com/download and
   open **Claude Setup**. As a standard user, Windows first asks for an administrator's permission; if you can't give it,
   Claude asks "Install without admin": click **Yes**. That question, and Claude itself when it's ready, can open behind
   your browser: look for a flashing Claude icon on the taskbar. It then downloads about 260 MB more, so give it a few
   minutes. On an account that is an administrator (most home PCs) the first question is probably a plain Yes/No; that
   case is untested.
2. **Download this repo.** On our GitHub page, ignore "Sign up". Click the green **Code** button, then **Download ZIP**,
   the last item in that menu.
3. **Unzip it.** In your Downloads folder, right-click `your-ai-business-main.zip`, choose **Extract All**, then
   **Extract**. Double-clicking the zip only shows what's inside it, still zipped, and Claude can't work there.
4. **Pick the inner folder.** You get a folder inside a folder, both called `your-ai-business-main`. Open the outer one,
   then the inner one: the inner one, with `README.md` in it, is the folder you open in Claude.
5. **Don't double-click** `bootstrap`, `bootstrap.sh` or `install.sh` in it. They are installers you run in a terminal,
   and you don't need them yet: your agent walks you to the right one later, one step at a time.
6. **Open the folder in Claude and say hi.** Anthropic's pages say: in Claude, click **Code**, then choose that folder.
   Untested here.

**Opening a terminal.** Every command on these pages is typed in a terminal: paste one line, press Enter, and wait for it to
finish before the next. Mac: press Cmd+Space, type "Terminal", press Enter. Ubuntu: press Ctrl+Alt+T. Windows: see the next
box.

**On a Mac or a Linux desktop, one command for everything.** `bootstrap.sh` does steps 1 and 2 for you: it installs git,
GitHub's tool, Bitwarden's tool and Claude Code from official sources, walks the three sign-ins (GitHub, Bitwarden,
Claude), makes your private repo `my-ai-os` and opens Claude in it. Claude starts by interviewing you and filling in your
rules files; after that, step 3 is the same: say **"continue the guide"**. Paste this one line and press Enter:

```
curl -fsSL https://raw.githubusercontent.com/Built-Simple/your-ai-business/main/bootstrap.sh -o aios-bootstrap.sh && bash aios-bootstrap.sh
```

Running it is your yes to installing those programs from their makers: it asks for your computer password once, but it
doesn't stop before each program. On a server where you are logged in as root, it asks you separately before it makes a
new login user (`aios`) and before it copies root's SSH keys to that user; with no terminal to ask on, the answer is no.

**Known limit: the command runs our script as it is today.** It downloads `bootstrap.sh` from the `main` branch of our
public repo and runs it straight away, so you're trusting that script when you run it. It is not pinned to a release
with a published checksum yet, because it would only pin the first file: the repo it makes for you is GitHub's copy of
our `main` branch (GitHub's template copy has no way to pick a release), and the health check it runs comes from that
copy. To read it first, run the two parts one at a time: the `curl` part downloads it to `aios-bootstrap.sh`; read that
file, run `bash aios-bootstrap.sh --dry-run` to see every step without changing anything, then `bash aios-bootstrap.sh`.

Running it again is safe: each step checks first and skips what's done. What is tested (2026-12-18): 918 checks in a Linux
container, with stand-ins for GitHub, Bitwarden and Claude. What isn't: a real Mac, and a real sign-in. If it stops, it says
why and what to do; the three steps above still work by hand.

**On Windows.** Plain Windows has its own installer, `bootstrap.ps1`; it needs no administrator rights and no WSL. Open
PowerShell from the Start menu (a normal window, not "Run as administrator"), paste this one line and press Enter:

```
$d = Join-Path $env:TEMP ("aios-" + [guid]::NewGuid().ToString('N')); try { [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12; New-Item -ItemType Directory -Path $d -ErrorAction Stop | Out-Null; $f = Join-Path $d 'bootstrap.ps1'; Invoke-RestMethod -Uri 'https://raw.githubusercontent.com/Built-Simple/your-ai-business/main/bootstrap.ps1' -OutFile $f -ErrorAction Stop; & powershell -NoProfile -ExecutionPolicy Bypass -File $f } catch { Write-Host "Could not download the installer, so nothing was run: $($_.Exception.Message)" }
```

It puts Git (MinGit), the GitHub CLI and the Bitwarden CLI in your own user folder, from each maker's zip checked against a
pinned SHA-256, without stopping before each one, installs Claude Code with Anthropic's own installer after you type yes (that installer isn't checked against a pinned checksum), then walks three sign-ins (GitHub, Bitwarden, Claude),
makes your private repo `my-ai-os` in your user folder and opens Claude there. To take out what it added (it leaves Claude
Code, your repo and your sign-ins), paste this:

```
$d = Join-Path $env:TEMP ("aios-" + [guid]::NewGuid().ToString('N')); try { [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12; New-Item -ItemType Directory -Path $d -ErrorAction Stop | Out-Null; $f = Join-Path $d 'bootstrap.ps1'; Invoke-RestMethod -Uri 'https://raw.githubusercontent.com/Built-Simple/your-ai-business/main/bootstrap.ps1' -OutFile $f -ErrorAction Stop; & powershell -NoProfile -ExecutionPolicy Bypass -File $f -Undo } catch { Write-Host "Could not download the installer, so nothing was run: $($_.Exception.Message)" }
```

The same known limit as on a Mac or Linux holds here: the line downloads `bootstrap.ps1` from the `main` branch of our public repo and
runs it, so you're trusting that script when you run it. (`-ExecutionPolicy Bypass` lets that one downloaded file run; it
changes no setting on your computer.) To read it first, open the address in the line in your browser.

What is tested (2026-12-07): the install and its undo, twice, on a Windows 11 PC in Windows PowerShell 5.1, as a normal
user, with the real downloads and no sign-ins. What isn't: the three sign-ins and anything after them, and a computer other
than that one. The Git it installs has no Git Bash: on that PC, with no bash at all, `claude --version` and `claude doctor`
worked, but whether Claude's commands and this repo's tools (they are bash scripts, `tools/aios-doctor` too) run without it
is untested. If Claude says it needs Git Bash, install Git for Windows from git-scm.com yourself.

Or use WSL, a Linux that runs inside Windows (untested here): right-click PowerShell, choose "Run as administrator", type
`wsl --install`, restart when it asks, open **Ubuntu** from the Start menu, and do everything on these pages in that window.

## What this is

Your AI Business is a document package and some tools. It holds tools and recipes we have built, and five workflows we tested that
aren't ready yet, put in a repo instead of being left inside a chat app. Each workflow's README has a Proof section; where we don't
have a clean, dated run to show, it says so.

The point: get your chats and your work out of a company's chat app and onto **your own computer, in a repo you own**. Your rules, your memory and your to-dos are plain Markdown files.
Any agent you point at the folder starts the day knowing who it works for and what is next.

It is free. You sign in to your own accounts yourself; nothing else needs setting up beforehand. You pay only if you want help
setting it up.

## What you need: the free base

The base is three things on **a computer you own** (Linux is tested with stand-ins; macOS has **not been tested on a real Mac**, see `docs/macos-notes.md`; plain Windows through `bootstrap.ps1`, its install and undo tested, its sign-ins not, see the box above):

1. **Bitwarden**, your password manager: the one-command installers (`bootstrap.sh`, `bootstrap.ps1`) install its
   command-line tool and need you to sign in to Bitwarden, and they stop if that sign-in doesn't finish, so make a free
   account at bitwarden.com first. With the two-line installer under "The one command" it's optional until part 3 of
   the guide: that installer doesn't ask for it and the doctor only mentions it. It's the place your passwords stay, so none has to go into a chat. Lesson 3.2 shows a program
   using one test password that nobody sees. A tool for your real logins, day to day, isn't in the template yet. It's free, and
   you can host it yourself later if you want. **Vaultwarden**, the self-hosted server that works with Bitwarden's apps, works
   with `bw` too: on 2026-12-09 `bw` 2026.11.1 signed in to Vaultwarden 1.37.5, stored a test password and read it back (1.36.0
   could not sign in, so use 1.37.5 or newer). To use yours, set its https address first: on Windows, `$env:AIOS_BW_SERVER` before
   the installer's one line; elsewhere, `bw config server <its address>` before you sign in. Not tried yet: the Windows installer
   against a real Vaultwarden.
2. **Claude Code**, the agent. It's our current pick; the installer also takes `codex`, `gemini`, `opencode` and `goose`, which nobody has tried with it yet. **Claude Code needs a paid Claude plan or a
   pay-as-you-go account: the free claude.ai plan does not include it.** The other two have free plans. You sign
   in to your own AI plan yourself (for example Claude Pro); we never see it. To have it come back by itself after a
   crash or a restart, see `recipes/remote-control/` (tested with stand-ins on Linux; macOS untested).
3. **GitHub**, with two repos: **this one**, our public docs and workflows that you read from, and **your own private
   starter repo**, made from it, that you build in.

Your sign-ins stay connected on your computer. (GitHub hosts your repo, the agent sends your prompts to its AI
provider, and a hosted Bitwarden vault holds your encrypted passwords.) If you switch to another AI company's model, or to a local
model, your rules, memory, workflows and connections stay where they are.

## The one command

Download the installer, read it if you like, then run it:

```
curl -fsSL https://raw.githubusercontent.com/Built-Simple/your-ai-business/main/install.sh -o install.sh
bash install.sh
```

"curl: command not found"? On Ubuntu or WSL run `sudo apt install curl` first (it asks for your computer password), then the two lines again.

(Add `--dry-run` to see what it would do without changing anything. You can run it as many times as you like.)

On a new computer, `git` doesn't know who you are yet. You don't need to set that up beforehand: the installer stops and prints
two `git config` lines with GitHub's no-reply address for your own account already filled in (so your real email stays out of every
commit). Copy those two lines, run them, and run the installer again.

On Debian, Ubuntu or WSL, install the GitHub CLI from GitHub's own Linux install page and not the one your system packages: GitHub
says its 2.45 and 2.46 are broken. Open https://github.com/cli/cli/blob/trunk/docs/install_linux.md#debian (the "Linux - apt (Debian, Ubuntu)" link on
https://cli.github.com), copy the whole box under "Debian" ("To install"; it covers Ubuntu Linux and WSL too), paste it into your
terminal and press Enter. It asks for your computer password.

The installer checks for `git` and the GitHub CLI and tells you exactly how to install them if they are missing. It makes your
private repo from the template, copies the rules templates into place, prints the install command of your agent program (Claude Code, for example) for
you to run, and finishes by running `aios-doctor`. It never asks for a password or token. Before it makes
your repo it shows which GitHub account is signed in and stops unless you type that name and a short code yourself. When it needs you to sign in
(`gh auth login --hostname github.com --web --git-protocol https`, your agent program), it stops and tells you the command; you run it and run the installer again.
If GitHub's sign-in asks "Authenticate Git with your GitHub credentials?", answer Yes, or saving your work to GitHub fails later.
No browser on this computer (a server, or WSL)? It prints a web address and a short code: open the address on your phone or laptop and type the code. The same goes for signing in to Claude Code.

## What "done" looks like

- `tools/aios-doctor` prints **All required checks passed**.
- Your repo is private on GitHub and has nothing unpushed. That push is your backup.
- `CLAUDE.md` and `AGENTS.md` have no blanks left. You don't fill them by hand: in `~/my-ai-os`, start your agent and say
  **"continue the guide"**. Lesson 0.3 interviews you (from `setup/intake.md`) and the answers fill both files.

That is the base, and it stands on its own. No starter workflow is ready yet: we tested five, and `workflows/README.md`
says what went wrong with each.

## If the doctor says something is wrong

Each problem has one fix line under it. Do them top to bottom and run `tools/aios-doctor` again. It prints names and
versions only, never a token or the contents of your files.

Each time it runs, the doctor also looks at our public GitHub repo for the newest release number (`git ls-remote`, which
sends nothing about you or your files; GitHub sees the visit as it sees any). The installers run it once at the end, so
that look happens then too. To turn it off, run `tools/aios-doctor --offline`; `--local` skips every check that needs the
network. Still stuck? Open an issue on the repo, or see the next
section.

## Paid help

Want paid setup help, in person in Las Vegas or remote? See [built-simple.ai/your-ai-business](https://built-simple.ai/your-ai-business/). Some
workflows are **set-and-forget** (one right result that code checks, like a spreadsheet going into a database, with every
row counted): we set them up and they work. Others are **made with you** (the result depends on your taste, like video or posts): we set them up
and tune them with you, because only you know what good looks like.

## What to read next

In `~/my-ai-os`, start your agent and say **"continue the guide"** (`guide/README.md`). Or read: `workflows/README.md` (the starter workflows: none ready yet, and why), `lessons/README.md` (short lessons on running agents safely),
`recipes/` (a mailbox for your agents, a free CRM, Drive for big files, a weekly reorder check), `tool-library/` (every tool we tried, with verdicts and lessons).
