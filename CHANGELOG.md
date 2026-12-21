# What's new

A new release comes out every Monday, numbered 0.N.0 and dated, with the changes in plain words. It's on the
[Releases](https://github.com/Built-Simple/your-ai-business/releases) page and here. The `VERSION` file says which
release your copy is from, and `tools/aios-doctor` tells you when a newer one is out. To update, ask your agent to read
the notes below and bring in the new files.

## 0.2.0 - 2026-12-21

The first numbered release since 0.1.0 (2026-11-29). It collects three weeks of changes:

- **One command for a Mac or a Linux desktop:** `bootstrap.sh` (0.2.1) installs git, GitHub's tool, Bitwarden's
  tool and Claude Code from each maker's own source. It walks you through the three sign-ins, makes your private repo
  from this template and opens Claude there. Tested in a Linux container with stand-ins for the sign-ins, never on a
  real Mac or with a real sign-in. (2026-12-21)
- **A new address:** this repo is now `Built-Simple/your-ai-business`. The installers, the doctor and GETTING-STARTED use it.
  The old `ai-os` addresses still redirect, so old links and copies keep working. (2026-12-15 to 12-21)
- **A new name:** AI OS is now Your AI Business in the README, GETTING-STARTED, the guide and the installers. Names
  your install depends on stay the same: the `my-ai-os` repo, the AIOS folder on Windows, the `AIOS_*` settings and
  `aios-doctor`. (2026-12-09)
- **Plain Windows:** `bootstrap.ps1`, a one-line installer with no administrator and no WSL. It puts Git, the GitHub
  and Bitwarden tools in your own folder from pinned, hash-checked downloads, installs Claude Code, walks the sign-ins
  and makes the repo. `-Undo` takes it all out again. Now 0.4.1; installed and undone on a Windows 11 PC as a normal user at
  0.3.5 (2026-12-07); its sign-ins are untested. (2026-12-03 to 12-08)
- **Guide part 4 and branches B to K:** keep it running (remote control, after a restart, a health check, a backup
  proven by a restore), each with a check in `tools/guide`. Then ten one-page branches of principles and practice.
  (2026-12-02)
- **Experiments:** what we tried, and what happened. (2026-12-01)
- **The guide:** a free course your own agent takes you through, parts 0 to 3, each lesson ending in a check that
  `tools/guide` runs. (2026-11-30)
- **Safer installs:** `install.sh` shows the GitHub account and asks before it makes anything, and it stops when git
  has no name. The doctor and the guide check where your repo pushes to. (2026-11-30 to 12-01)

## 0.1.0 - 2026-11-29

The first public template: rules, memory, the to-do tree, live facts, recipes, the lessons pack, `install.sh` and the
doctor.
