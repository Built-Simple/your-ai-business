#!/usr/bin/env bash
# Your AI Business: the installer for Mac, Linux and Windows-through-WSL: one command, then three sign-ins.
#
# It installs git, GitHub's tool (gh), Bitwarden's tool (bw) and Claude Code, walks the GitHub,
# Bitwarden and Claude sign-ins, makes the person's private memory repo from the Your AI Business template
# (or clones it if it already exists on their GitHub), then opens Claude in that repo.
#
# Safe to run again: every step checks first and skips what's done, so after any failure the
# answer is "paste the same command again". It never asks for, reads or stores a password or a
# token: each sign-in happens in the vendor's own prompt or web page. Where the programs come from: on a Mac,
# Homebrew (git with Apple's tools; gh and bw as Homebrew packages them); on Linux and WSL, the system's own apt
# for git, curl, gnupg, tmux and unzip, GitHub's apt source for gh, and bitwarden.com, npm or snap for bw; Claude Code
# everywhere from Anthropic's installer. Every installer is downloaded to a file before it runs.
#
# Never run with real sign-ins yet (2026-12-01). The command:
#   curl -fsSL https://raw.githubusercontent.com/Built-Simple/your-ai-business/main/bootstrap.sh -o aios-bootstrap.sh && bash aios-bootstrap.sh

# bash takes functions from its environment, and one called dd, printf, read or gh would do the work here in their place (it
# could make the account question's code a known one). Drop them all before anything else. In posix mode nothing can stand
# in front of unset; the backslash keeps an alias out. One that can't be dropped: stop.
POSIX_WAS="${POSIXLY_CORRECT-}"
POSIXLY_CORRECT=1
_why="Stopped: a function in this terminal's environment can't be put aside. Nothing was made. Open a new terminal and paste the command again."
\unset _none
\unset -f compgen 2>/dev/null || : "${_none:?$_why}"
LEFT_OUT=""
for _f in $(\compgen -A function); do \unset -f "$_f" 2>/dev/null || : "${_none:?$_why}"; LEFT_OUT="$LEFT_OUT $_f"; done
# the person's own POSIXLY_CORRECT (only one that was exported: bash --posix makes one for itself) goes back to Claude at the end
POSIX_SET=""
for _f in $(\compgen -e); do case "$_f" in POSIXLY_CORRECT) POSIX_SET=yes ;; esac; done
\unset POSIXLY_CORRECT _why _f

set -Eeuo pipefail

AIOS_BOOTSTRAP_VERSION="0.2.1"

# gh talks to whatever GH_HOST names. Everything here is about github.com, so say so for every call, and give the
# person's own setting back to Claude at the end.
GH_HOST_WAS="${GH_HOST-}"; GH_HOST_SET="${GH_HOST+yes}"
export GH_HOST=github.com

# Fixed on purpose (0.1.3): the template and the first prompt cannot be changed from outside. The
# prompt goes to claude (also through tmux, also from root to the normal user), so a changed one
# could become an option for claude instead of a message.
readonly TEMPLATE="Built-Simple/your-ai-business"
readonly FIRST_PROMPT="If my rules files are already filled in, say hi, show me my to-do list and offer the next job from setup/teach.md. Otherwise read local/first-run.json if it exists, then do one small real job with me first, as in The first ten minutes in .claude/CLAUDE.md (skip what first-run already answered), then read setup/intake.md, interview me and fill in my rules files, then follow setup/teach.md."
REPO_NAME="${AIOS_REPO_NAME:-my-ai-os}"
MIN_RAM_MB="${AIOS_MIN_RAM_MB:-3500}"      # a "4 GB" server reports a little under 4096 MB
MIN_DISK_MB="${AIOS_MIN_DISK_MB:-2048}"
VPS_USER="${AIOS_USER:-aios}"
BW_SERVER="${AIOS_BW_SERVER:-}"           # e.g. https://vault.bitwarden.eu for EU accounts
BW_METHOD="${AIOS_BW_METHOD:-auto}"       # auto | native | npm | snap

GH_KEYRING_URL="https://cli.github.com/packages/githubcli-archive-keyring.gpg"
# GitHub CLI's published signing-key fingerprints (cli/cli docs/install_linux.md, read 2026-11-28).
GH_KEY_FPRS="2C6106201985B60E6C7AC87323F3D4EA75716059 7F38BBB59D064DBCB3D84D725612B36462313325"
CLAUDE_INSTALLER_URL="https://claude.ai/install.sh"
HOMEBREW_INSTALLER_URL="https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh"
# Bitwarden CLI for Linux x64, pinned (the same version bootstrap.ps1 pins for Windows). Source: the release
# https://github.com/bitwarden/clients/releases/tag/cli-v2026.11.1, asset bw-bit-linux-2026.11.1.zip; the SHA-256 is
# the digest GitHub shows for that asset, read 2026-12-23 and matched against the downloaded zip (never run).
# Bitwarden's own download link (bitwarden.com/download/?app=cli&platform=linux) always sends you to the newest release
# on that page (cli-v2026.11.2 on 2026-12-23), with nothing to check it against; a newer pin is a change to these lines.
BW_LINUX_VERSION="2026.11.1"
BW_LINUX_URL="https://github.com/bitwarden/clients/releases/download/cli-v${BW_LINUX_VERSION}/bw-bit-linux-${BW_LINUX_VERSION}.zip"
BW_LINUX_SHA256="4c074b8d7a4365075d6628a224f65f29e6797d806b0896850973997464346622"

DRY_RUN=0
LAUNCH=1
INSTALL_ONLY=0
QUICK=0
REF=""
STAGE="all"            # all | user (the VPS branch re-runs itself as the normal user with --stage user)
CURRENT_STEP="starting"
SUDO=()
PLATFORM=""
ARCH=""
TMP_ROOT=""
SUDO_KEEPALIVE_PID=""
REPO_DIR=""
HOME="${HOME:-$(getent passwd "$(id -un)" | cut -d: -f6)}"   # cloud-init "user data" may not set it
export HOME

# ---------------------------------------------------------------- output

if [[ -t 1 ]]; then B=$'\033[1m'; G=$'\033[32m'; Y=$'\033[33m'; R=$'\033[31m'; N=$'\033[0m'; else B=""; G=""; Y=""; R=""; N=""; fi

step() { CURRENT_STEP="$1"; printf '\n%s==> %s%s\n' "$B" "$1" "$N"; }
ok()   { printf '%s  ok%s  %s\n' "$G" "$N" "$1"; }
skip() { printf '%s  ok%s  %s (already done)\n' "$G" "$N" "$1"; }
note() { printf '      %s\n' "$1"; }
warn() { printf '%s  !%s   %s\n' "$Y" "$N" "$1"; }

# die "what went wrong" "what to do"
die() {
  trap - ERR
  printf '\n%sStopped:%s %s\n' "$R" "$N" "$1" >&2
  [[ -n "${2:-}" ]] && printf '%sWhat to do:%s %s\n' "$B" "$N" "$2" >&2
  printf '\nNothing you already finished is lost. Paste the same command again and it picks up where it stopped.\n' >&2
  exit 1
}

on_err() {
  local code=$?
  trap - ERR
  # Inside a $(...) or ( ... ): leave the message to the main script, so it's printed once.
  if (( BASH_SUBSHELL > 0 )); then exit "$code"; fi
  printf '\n%sStopped:%s the step "%s" did not finish (error %s).\n' "$R" "$N" "$CURRENT_STEP" "$code" >&2
  printf 'Nothing you already finished is lost. Paste the same command again; it skips what is done.\n' >&2
  printf 'If it stops at the same step twice, copy everything above this line and send it to whoever helps you with Your AI Business.\n' >&2
  exit "$code"
}
trap on_err ERR

cleanup() {
  if [[ -n "$SUDO_KEEPALIVE_PID" ]]; then kill "$SUDO_KEEPALIVE_PID" 2>/dev/null || true; fi
  if [[ -n "$TMP_ROOT" && -d "$TMP_ROOT" ]]; then rm -rf "$TMP_ROOT" || true; fi
}
trap cleanup EXIT

usage() {
  cat <<EOF
Your AI Business installer $AIOS_BOOTSTRAP_VERSION: installs git, GitHub's tool, Bitwarden's tool and Claude Code,
walks the three sign-ins, makes your private memory repo, then opens Claude in it.

  bash aios-bootstrap.sh              do everything (safe to run again)
  bash aios-bootstrap.sh --dry-run    show what it would do, change nothing
  bash aios-bootstrap.sh --no-launch  do everything but don't open Claude at the end
  bash aios-bootstrap.sh --quick      the smallest path: Claude Code from Anthropic, a folder called my-ai-os
                                      from our public template, and Claude opens in it. One sign-in (Claude).
                                      No GitHub, no Bitwarden, no git. Never overwrites an existing folder.
  bash aios-bootstrap.sh --install-only
                                      install the programs only, no sign-ins (for a server's
                                      "user data" box; paste the normal command after you connect)

Settings (optional, put in front of the command, e.g. AIOS_BW_SERVER=... bash aios-bootstrap.sh):
  AIOS_BW_SERVER   your Bitwarden server if it isn't bitwarden.com (EU: https://vault.bitwarden.eu)
  AIOS_REPO_NAME   the name of your repo on GitHub (default: my-ai-os)
  AIOS_USER        on a server run as root, the normal user to make (default: aios)
EOF
}

# ---------------------------------------------------------------- helpers

have() { command -v "$1" >/dev/null 2>&1; }

# Stop unless the settings that come in from outside are the plain shape they must be.
validate_settings() {
  [[ "$VPS_USER" =~ ^[a-z][a-z0-9_-]*$ && ${#VPS_USER} -le 32 && "$VPS_USER" != root ]] \
    || die "AIOS_USER is \"$VPS_USER\". It must be a plain user name: lower-case letters, digits, - or _, starting with a letter, at most 32 characters, and not root." \
           "Remove that setting (the default is aios) or give a plain name, then paste the command again."
  [[ "$REPO_NAME" =~ ^[A-Za-z0-9][A-Za-z0-9._-]*$ && "$REPO_NAME" != *..* ]] \
    || die "AIOS_REPO_NAME is \"$REPO_NAME\". It must be a plain repo name: letters, digits, . - or _, starting with a letter or digit, and no \"..\"." \
           "Remove that setting (the default is my-ai-os) or give a plain name, then paste the command again."
  [[ "$MIN_RAM_MB" =~ ^[0-9]+$ && "$MIN_DISK_MB" =~ ^[0-9]+$ ]] \
    || die "AIOS_MIN_RAM_MB and AIOS_MIN_DISK_MB must be plain numbers." "Remove those settings and paste the command again."
  [[ -z "$BW_SERVER" || "$BW_SERVER" =~ ^https://[A-Za-z0-9._:/-]+$ ]] \
    || die "AIOS_BW_SERVER must be a web address that starts with https://." \
           "Use the address your Bitwarden login page shows (EU: https://vault.bitwarden.eu), or remove the setting."
}

# Run a command that changes something; in --dry-run, only say what it would be.
run() {
  if (( DRY_RUN )); then printf '      [dry run] would run: %s\n' "$*"; return 0; fi
  "$@"
}

# Run a command that talks to the person (a sign-in). Keeps the keyboard attached even when this
# script itself was piped in, so the vendor's own prompt can read what they type.
interactive() {
  if (( DRY_RUN )); then printf '      [dry run] would ask you to: %s\n' "$*"; return 0; fi
  if [[ ! -t 0 ]] && { : </dev/tty; } 2>/dev/null; then "$@" </dev/tty; else "$@"; fi
}

# confirm_mine WHAT ACCOUNT RECHECK LINE HOW_TO_SWITCH [ALSO]: show whose account this is and ask, at the person's own
# terminal. Only the account typed back is a yes, and only if RECHECK still gives the same answer afterwards.
# It stops mistakes: an agent running as the same user could open a terminal of its own and answer.
# No terminal means nobody can answer. The answer is the account, a space and a code made for that one question, so nothing
# typed, pasted or piped in before can be it. Three tries, a new code each. The code goes to the terminal and nowhere else.
# No look-alikes: no 0 O, 1 I L. 256 random bytes hold about 31 of these; too few and it's no code, and we stop.
CODE_CHARS=ABCDEFGHJKMNPQRSTUVWXYZ23456789
new_code() { dd if=/dev/urandom bs=256 count=1 2>/dev/null | LC_ALL=C tr -dc "$CODE_CHARS" | cut -c1-4; }
# gh uses a token in the environment before any sign-in, so signing out and in changes nothing. Names only, never a value.
token_note() {
  if [[ -n "${GH_TOKEN:-}" ]]; then printf ' GH_TOKEN is set here and gh uses it before any sign-in: run  unset GH_TOKEN  first.'; fi
  if [[ -n "${GITHUB_TOKEN:-}" ]]; then printf ' GITHUB_TOKEN is set here and gh uses it before any sign-in: run  unset GITHUB_TOKEN  first.'; fi
}
confirm_mine() {
  set +x    # a trace (bash -x) goes to the error output, and would carry the code there
  local what="$1" acct="$2" recheck="$3" line="$4" how="$5" also="${6:+ ($6)}" before after try ended=0
  before="$("$recheck")"
  # No answer isn't an answer: two empty ones would look like "the same account". And it has to be about this account.
  # LINE is the one whole line of the answer that names it: part of a longer name is another account.
  if [[ -z "$before" ]] || ! grep -qxF -- "$line" <<<"$before"; then
    die "I asked whose $what this is ($acct) a second time and it didn't answer, or gave another account. Nothing was made or changed with it." \
        "Check that this computer is online, then paste the command again."
  fi
  note "$what signed in on this computer: $acct$also"
  if (( DRY_RUN )); then note "[dry run] would ask you to type it before using it"; return 0; fi
  # /dev/tty, or the terminal we were handed: a server's normal user runs in a session without a /dev/tty of its own.
  if { : </dev/tty; } 2>/dev/null; then exec 3</dev/tty 4>/dev/tty
  elif [[ -t 0 && -t 1 ]]; then exec 3<&0 4>&1
  elif [[ -t 0 && -t 2 ]]; then exec 3<&0 4>&2
  else
    die "There is no terminal to ask you on whether this $what is yours ($acct), and nobody else can answer that. Nothing was made or changed with it." \
        "Run the command yourself in a terminal window (on a server: connect first, then paste it)."
  fi
  unset _code _said _ans _yes      # an exported one would hand the code to every program started below
  _yes=0
  for try in 1 2 3; do
    _code="$(new_code || true)"
    case "$_code" in
      [$CODE_CHARS][$CODE_CHARS][$CODE_CHARS][$CODE_CHARS]) ;;
      *) unset _code; die "I can't make a code for the question on this computer (/dev/urandom, dd, tr or cut isn't working). Nothing was made or changed." \
           "Run the command in an ordinary terminal window." ;;
    esac
    if (( try > 1 )); then printf '      That was not the account and the code. A new code:\n' >&4; fi
    printf '      %s signed in here: %s%s\n      Is it YOURS, and the one you want to use? To say yes type that account, a space, and this code: %s\n      Your answer (anything else is a no): ' "$what" "$acct" "$also" "$_code" >&4
    _ans=""; IFS= read -r _ans <&3 || { _ans=""; try=3; ended=1; }
    # the account exactly; the code in any case
    _said="$(printf '%s' "${_ans##* }" | LC_ALL=C tr abcdefghjkmnpqrstuvwxyz ABCDEFGHJKMNPQRSTUVWXYZ || true)"
    if [[ "$_ans" == "$acct "* && "${_ans% *}" == "$acct" && "$_said" == "$_code" ]]; then _yes=1; fi
    unset _code _said _ans
    if (( _yes || ended )); then break; fi
  done
  exec 3<&- 4>&-
  (( _yes )) \
    || die "You didn't say this $what is yours ($acct), so I stopped. Nothing was made or changed with it." "$how"
  # Look once more, so the yes is about the account they saw. Three different stops, because the way out differs.
  after="$("$recheck")"
  if [[ -z "$after" ]]; then
    die "You said this $what is yours ($acct), but it didn't answer when I looked again. Nothing was made or changed with it." \
        "Check that this computer is online, then paste the command again."
  fi
  [[ "$after" == "$before" ]] \
    || die "A different $what is signed in now than the one you said is yours ($acct). Nothing was made or changed with it." "$how"
  ok "you said this $what is yours"
}

# ask_yes "WHAT IT DOES" "QUESTION": say what a step does and ask, at the person's own terminal. Only a typed yes is a yes.
# No terminal means nobody can answer, and that is a no. A dry run only says it would ask, and goes on as if told yes.
ask_yes() {
  note "$1"
  if (( DRY_RUN )); then note "[dry run] would ask: $2"; return 0; fi
  local ans=""
  if { : </dev/tty; } 2>/dev/null; then
    printf '      %s Type yes to go ahead (anything else is a no): ' "$2" >/dev/tty
    IFS= read -r ans </dev/tty || ans=""
  elif [[ -t 0 && -t 1 ]]; then
    printf '      %s Type yes to go ahead (anything else is a no): ' "$2"
    IFS= read -r ans || ans=""
  else
    note "There is no terminal to ask you on, so that's a no."
    return 1
  fi
  [[ "$(printf '%s' "$ans" | LC_ALL=C tr '[:upper:]' '[:lower:]')" == yes ]]
}

# A fresh folder for a download, under one folder that is deleted when the script ends.
tmpdir() { mktemp -d "$TMP_ROOT/dl.XXXXXX"; }

# download URL FILE "plain name of the thing"
download() {
  if (( DRY_RUN )); then printf '      [dry run] would download %s from %s\n' "$3" "$1"; : >"$2"; return 0; fi
  curl -fsSL --retry 3 --retry-delay 2 --proto '=https' --tlsv1.2 -o "$2" "$1" \
    || die "Couldn't download $3 from $1." \
           "Check that this computer is online (open any web page), then paste the command again. If you're on a work network, it may block this site."
}

# Add a line to a shell startup file once, so new terminal windows find the programs too.
remember_in_shell() {
  local file="$1" line="$2"
  if grep -qxF "$line" "$file" 2>/dev/null; then return 0; fi
  if (( DRY_RUN )); then printf '      [dry run] would add to %s: %s\n' "$file" "$line"; return 0; fi
  printf '\n# Added by the Your AI Business installer\n%s\n' "$line" >>"$file"
}

shell_rc() {
  if [[ "$PLATFORM" == mac ]]; then echo "$HOME/.zprofile"; else echo "$HOME/.bashrc"; fi
}

ensure_local_bin_on_path() {
  # A dry run changes nothing, not even this folder.
  if ! (( DRY_RUN )); then mkdir -p "$HOME/.local/bin" 2>/dev/null || true; fi
  case ":$PATH:" in *":$HOME/.local/bin:"*) ;; *) export PATH="$HOME/.local/bin:$PATH" ;; esac
  # shellcheck disable=SC2016  # the $HOME and $PATH are meant to be expanded later, by the shell
  remember_in_shell "$(shell_rc)" 'export PATH="$HOME/.local/bin:$PATH"'
}

# ---------------------------------------------------------------- checks

detect_platform() {
  case "$(uname -s)" in
    Darwin) PLATFORM=mac ;;
    Linux)
      if grep -qi microsoft /proc/version 2>/dev/null || [[ -n "${WSL_DISTRO_NAME:-}" ]]; then PLATFORM=wsl
      else PLATFORM=linux; fi ;;
    *) die "This installer runs on a Mac, on Linux, or on Windows inside WSL. This computer says it is \"$(uname -s)\"." \
           "On Windows, run this inside WSL (Microsoft's Linux for Windows)." ;;
  esac
  case "$(uname -m)" in
    x86_64|amd64) ARCH=x64 ;;
    arm64|aarch64) ARCH=arm64 ;;
    *) die "This computer's processor type ($(uname -m)) isn't one Claude Code runs on." \
           "Claude Code needs a regular 64-bit (x64) or ARM64 processor." ;;
  esac
}

ram_mb() {
  if [[ "$PLATFORM" == mac ]]; then echo $(( $(sysctl -n hw.memsize) / 1024 / 1024 ))
  else awk '/^MemTotal:/ {print int($2/1024)}' /proc/meminfo; fi
}

# curl may not be here yet (a bare server image); bash can open the connection by itself.
online() {
  if have curl; then curl -sS -o /dev/null --max-time 20 https://github.com 2>/dev/null
  else timeout 20 bash -c ': </dev/tcp/github.com/443' 2>/dev/null; fi
}

check_machine() {
  step "Checking this computer"
  local mem; mem="$(ram_mb)"
  if (( mem < MIN_RAM_MB )); then
    die "This computer has about $(( (mem + 512) / 1024 )) GB of memory. Claude Code needs about 4 GB to run." \
        "Use a computer with 4 GB of memory or more. On a DigitalOcean server, pick the 4 GB size or bigger (8 GB if you'll run bigger jobs)."
  fi
  ok "memory: about $(( (mem + 512) / 1024 )) GB"

  local free_mb; free_mb="$(df -Pk "$HOME" | awk 'NR==2 {print int($4/1024)}')"
  if (( free_mb < MIN_DISK_MB )); then
    die "There's only about ${free_mb} MB of free disk space. The programs need about 2 GB." \
        "Free up some space (empty the trash, delete big downloads), then paste the command again."
  fi
  ok "free disk: about $(( free_mb / 1024 )) GB"

  if [[ "$PLATFORM" == mac ]]; then
    local major; major="$(sw_vers -productVersion | cut -d. -f1)"
    (( major >= 13 )) || die "This Mac runs macOS $(sw_vers -productVersion). Claude Code needs macOS 13 (Ventura) or newer." \
                             "Update macOS in System Settings > General > Software Update, then paste the command again."
    ok "macOS $(sw_vers -productVersion)"
  else
    have apt-get || die "This installer knows Ubuntu and Debian, and this Linux doesn't have apt-get." \
                        "Use Ubuntu 22.04 or newer (on DigitalOcean, pick the Ubuntu image), or install git, gh, bw and Claude Code by hand."
    local id ver
    # shellcheck disable=SC1091
    id="$(. /etc/os-release && echo "${ID:-}")"
    # shellcheck disable=SC1091
    ver="$(. /etc/os-release && echo "${VERSION_ID:-}")"
    case "$id" in
      ubuntu) [[ -z "$ver" || "${ver%%.*}" -ge 20 ]] || die "This is Ubuntu $ver. Claude Code needs Ubuntu 20.04 or newer." "Use a newer Ubuntu image." ;;
      debian) [[ -z "$ver" || "${ver%%.*}" -ge 10 ]] || die "This is Debian $ver. Claude Code needs Debian 10 or newer." "Use a newer Debian image." ;;
      *) warn "this looks like $id $ver; the installer is tested on Ubuntu, so it will try anyway" ;;
    esac
    ok "$id $ver ($PLATFORM, $ARCH)"
  fi

  online || die "This computer can't reach github.com." \
           "Check that it's online (open any web page). If you're on a work network, it may block GitHub."
  ok "online"
}

# Get the machine's own password asked once, up front (Mac: Homebrew; Linux: apt). The password
# goes to the operating system's own prompt; this script never sees it.
need_sudo() {
  (( ${#SUDO[@]} )) && return 0
  if [[ "$(id -u)" -eq 0 ]]; then return 0; fi
  have sudo || die "Installing programs needs administrator rights, and this computer has no sudo." \
                   "Log in as an administrator (on a server: as root) and paste the command again."
  SUDO=(sudo)
  if sudo -n true 2>/dev/null; then return 0; fi
  if (( DRY_RUN )); then note "[dry run] would ask for this computer's password once (to install programs)"; return 0; fi
  printf '\n%sYour computer will now ask for its own password%s (the one you log in with), once.\n' "$B" "$N"
  printf "It is used to install programs. You type it into the computer's own prompt; this script never sees it.\n"
  interactive sudo -v || die "The computer's password wasn't accepted." \
                             "Paste the command again and type the password you use to log in to this computer. On a Mac, your account must be an administrator."
  # Keep it fresh while long installs run, so it isn't asked twice.
  ( while sleep 50; do sudo -n true 2>/dev/null || exit; kill -0 "$$" 2>/dev/null || exit; done ) &
  SUDO_KEEPALIVE_PID=$!
}

# ---------------------------------------------------------------- installs: Mac

brew_path() {
  if [[ -x /opt/homebrew/bin/brew ]]; then echo /opt/homebrew/bin/brew
  elif [[ -x /usr/local/bin/brew ]]; then echo /usr/local/bin/brew
  else echo ""; fi
}

install_mac() {
  step "Installing Homebrew (the Mac's installer for developer tools)"
  local brew; brew="$(brew_path)"
  if [[ -n "$brew" ]]; then
    skip "Homebrew"
  else
    if ! groups | grep -qw admin; then
      die "Homebrew needs an administrator account on this Mac, and you're logged in as a standard user." \
          "Log in with an administrator account (System Settings > Users & Groups shows which ones are), then paste the command again."
    fi
    need_sudo
    local d; d="$(tmpdir)"
    download "$HOMEBREW_INSTALLER_URL" "$d/brew-install.sh" "Homebrew's installer"
    note "this also installs Apple's command line tools (git comes with them); it can take 5-15 minutes"
    run env NONINTERACTIVE=1 /bin/bash "$d/brew-install.sh"
    brew="$(brew_path)"
    if (( DRY_RUN )) && [[ -z "$brew" ]]; then brew=/opt/homebrew/bin/brew; fi
    [[ -n "$brew" ]] || die "Homebrew's installer finished but brew isn't there." "Paste the command again. If it fails twice, send the lines above to whoever helps you."
    ok "Homebrew"
  fi
  if [[ -x "$brew" ]]; then eval "$("$brew" shellenv)"; fi
  remember_in_shell "$HOME/.zprofile" "eval \"\$($brew shellenv)\""

  step "Installing git, GitHub's tool and Bitwarden's tool"
  local pkg cmd
  for pkg in git:git gh:gh bitwarden-cli:bw; do
    cmd="${pkg#*:}"; pkg="${pkg%%:*}"
    if [[ "$cmd" == git ]] && xcode-select -p >/dev/null 2>&1 && have git; then skip "git"; continue; fi
    if [[ "$cmd" != git ]] && have "$cmd"; then skip "$cmd"; continue; fi
    run brew install "$pkg"
    ok "$cmd"
  done
}

# ---------------------------------------------------------------- installs: Linux and WSL

# A fresh server is often still running its own first updates, which lock apt. Wait for that (up to 10 minutes) instead of stopping.
APT_LOCK=(-o DPkg::Lock::Timeout=600)
apt_get() {
  local n
  if (( DRY_RUN )); then run "${SUDO[@]}" env DEBIAN_FRONTEND=noninteractive apt-get "$@"; return 0; fi
  if [[ "${1:-}" == update ]]; then
    # the package-list lock has no wait option in apt, so try again while something else holds it
    for n in $(seq 1 60); do
      if "${SUDO[@]}" env DEBIAN_FRONTEND=noninteractive apt-get "${APT_LOCK[@]}" "$@" 2>"$TMP_ROOT/apt.err"; then return 0; fi
      grep -qiE 'could not get lock|unable to lock' "$TMP_ROOT/apt.err" || { cat "$TMP_ROOT/apt.err" >&2; return 1; }
      (( n == 1 )) && note "this computer is still doing its own first updates; waiting for them to finish"
      sleep 10
    done
    cat "$TMP_ROOT/apt.err" >&2; return 1
  fi
  "${SUDO[@]}" env DEBIAN_FRONTEND=noninteractive apt-get "${APT_LOCK[@]}" "$@"
}

apt_install() {
  local missing=() p
  for p in "$@"; do dpkg -s "$p" >/dev/null 2>&1 || missing+=("$p"); done
  if (( ${#missing[@]} == 0 )); then skip "$*"; return 0; fi
  need_sudo
  apt_get update -qq
  apt_get install -y -qq "${missing[@]}"
  ok "${missing[*]}"
}

install_gh_apt() {
  if have gh; then skip "GitHub's tool (gh)"; return 0; fi
  need_sudo
  local d; d="$(tmpdir)"
  download "$GH_KEYRING_URL" "$d/gh.gpg" "GitHub's signing key"
  if ! (( DRY_RUN )); then
    # apt trusts every key in this file, so every primary key in it must be one GitHub publishes (one match isn't enough).
    have gpg || die "The program that checks GitHub's signing key (gpg) isn't here, so I didn't install from GitHub's source." \
                    "Paste the command again; it installs gpg first. If it repeats, send the lines above to whoever helps you."
    local home fprs f bad=0
    home="$(mktemp -d "$TMP_ROOT/gpg.XXXXXX")"
    fprs="$(GNUPGHOME="$home" gpg --batch --show-keys --with-colons "$d/gh.gpg" 2>/dev/null | awk -F: '/^pub/ {p=1} /^fpr/ && p {print $10; p=0}' || true)"
    [[ -n "$fprs" ]] || bad=1
    for f in $fprs; do case " $GH_KEY_FPRS " in *" $f "*) ;; *) bad=1 ;; esac; done
    (( bad == 0 )) || die "GitHub's signing key didn't match the one GitHub publishes, so I didn't install from it." \
                          "This is rare. Wait a few minutes and paste the command again; if it repeats, send the lines above to whoever helps you."
  fi
  run "${SUDO[@]}" install -d -m 755 /etc/apt/keyrings
  run "${SUDO[@]}" install -m 644 "$d/gh.gpg" /etc/apt/keyrings/githubcli-archive-keyring.gpg
  local line
  line="deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main"
  if (( DRY_RUN )); then note "[dry run] would add GitHub's package source: $line"
  else printf '%s\n' "$line" | "${SUDO[@]}" tee /etc/apt/sources.list.d/github-cli.list >/dev/null; fi
  apt_get update -qq
  apt_get install -y -qq gh
  ok "GitHub's tool (gh)"
}

# install_bw DEST_DIR (DEST_DIR must be on PATH; /usr/local/bin for everyone on a server, ~/.local/bin otherwise)
install_bw() {
  local dest="$1"
  if have bw; then skip "Bitwarden's tool (bw)"; return 0; fi
  local method="$BW_METHOD"
  if [[ "$method" == auto ]]; then
    if [[ "$ARCH" == x64 ]]; then method=native
    elif have node && (( $(node -p 'process.versions.node.split(".")[0]' 2>/dev/null || echo 0) >= 22 )); then method=npm
    elif have snap; then method=snap
    else
      die "Bitwarden doesn't make a ready-to-run tool for ARM processors on Linux, and this computer has neither Node.js 22+ nor snap to install it with." \
          "Install Node.js 22 or newer (nodejs.org), then paste the command again; or use a regular x64 server."
    fi
  fi
  case "$method" in
    native)
      local d; d="$(tmpdir)"
      download "$BW_LINUX_URL" "$d/bw.zip" "Bitwarden's tool $BW_LINUX_VERSION"
      if (( DRY_RUN )); then note "[dry run] would check its SHA-256 ($BW_LINUX_SHA256), then unpack bw into $dest"
      else
        local got; got="$(sha256sum "$d/bw.zip" | cut -d' ' -f1)" || got=""
        [[ "$got" == "$BW_LINUX_SHA256" ]] \
          || die "Bitwarden's tool didn't match the checksum this installer expects (got ${got:-nothing}), so it wasn't installed." \
                 "Paste the command again. If it repeats, the download was changed or broken on the way: don't install it by hand from there; open an issue on the template's GitHub page."
        unzip -q -o "$d/bw.zip" -d "$d/x"
        [[ -f "$d/x/bw" ]] || die "Bitwarden's download didn't contain the bw program." "Paste the command again; if it repeats, Bitwarden changed its download and this installer needs an update."
        if [[ -w "$dest" ]]; then install -m 0755 "$d/x/bw" "$dest/bw"; else need_sudo; "${SUDO[@]}" install -m 0755 "$d/x/bw" "$dest/bw"; fi
      fi ;;
    npm)  run npm install -g @bitwarden/cli ;;
    snap) need_sudo; run "${SUDO[@]}" snap install bw ;;
    *) die "AIOS_BW_METHOD is set to \"$method\"; it can be auto, native, npm or snap." "Remove that setting and paste the command again." ;;
  esac
  ok "Bitwarden's tool (bw)"
}

install_linux_system() {
  step "Installing git and the basics"
  apt_install ca-certificates curl git gnupg tmux unzip
  step "Installing GitHub's tool"
  install_gh_apt
}

# ---------------------------------------------------------------- installs: everyone

install_claude() {
  step "Installing Claude Code"
  ensure_local_bin_on_path
  if have claude || [[ -x "$HOME/.local/bin/claude" ]]; then skip "Claude Code"; return 0; fi
  local d; d="$(tmpdir)"
  download "$CLAUDE_INSTALLER_URL" "$d/claude-install.sh" "Claude Code's installer"
  # Claude's own installer, as Anthropic publishes it, run from the downloaded file (no admin needed).
  ( cd "$d" && run bash ./claude-install.sh )
  if ! (( DRY_RUN )); then
    hash -r
    have claude || [[ -x "$HOME/.local/bin/claude" ]] \
      || die "Claude Code's installer finished, but the claude program isn't there." \
             "Paste the command again. If it fails twice, run 'claude doctor' and send its lines to whoever helps you."
  fi
  ok "Claude Code"
}

# ---------------------------------------------------------------- sign-ins and the repo

signin_github() {
  step "Sign-in 1 of 3: GitHub"
  if gh auth status --hostname github.com >/dev/null 2>&1; then
    skip "signed in to GitHub"
  else
    note "GitHub's tool will show a one-time code. Press Enter, then type that code on GitHub's page"
    note "(on a server, open https://github.com/login/device on your laptop or phone)."
    # Point git at gh first, or gh stops to ask "Authenticate Git with your GitHub credentials? (Y/n)" (seen on a real VM).
    run gh auth setup-git --force --hostname github.com || true
    interactive gh auth login --web --git-protocol https --hostname github.com \
      || die "The GitHub sign-in didn't finish." "Paste the command again and type the code on GitHub's page before it expires (about 15 minutes).$(token_note)"
    ok "signed in to GitHub"
  fi
  if (( DRY_RUN )); then run gh auth setup-git --hostname github.com; return 0; fi
  # Commits need a name and email. Use their GitHub name and GitHub's private no-reply address,
  # so their real email never goes into the repo's history. Nothing is set until GitHub's answer
  # has been checked.
  load_github_identity
  confirm_mine "GitHub account" "$GH_LOGIN" github_now "account:$GH_ID:$GH_LOGIN" \
    "If it isn't yours, sign out with: gh auth logout --hostname github.com    Then paste the command again. Your browser may be signed in to GitHub as someone else: read the name on GitHub's page before you approve.$(token_note)"
  run gh auth setup-git --hostname github.com
  if [[ -z "$(git config --global user.name 2>/dev/null || true)" ]]; then
    git config --global user.name "$GH_NAME"
  fi
  local have_email; have_email="$(git config --global user.email 2>/dev/null || true)"
  # an earlier run that got an empty login may have saved "+@users.noreply.github.com": replace it
  if [[ -z "$have_email" || "$have_email" =~ ^[0-9]*\+@users\.noreply\.github\.com$ ]]; then
    git config --global user.email "${GH_ID}+${GH_LOGIN}@users.noreply.github.com"
  fi
}

# Ask GitHub who is signed in, and stop unless the answer is the plain shape it must be.
GH_LOGIN=""; GH_ID=""; GH_NAME=""
load_github_identity() {
  [[ -n "$GH_LOGIN" ]] && return 0
  local login id name
  login="$(gh_user .login)"
  id="$(gh_user .id)"
  name="$(gh_user '.name // empty')"
  [[ "$login" =~ ^[A-Za-z0-9_-]+$ ]] \
    || die "GitHub didn't give a usable user name (it said \"${login:0:40}\"). I set nothing." \
           "Check that you are signed in (run: gh auth status --hostname github.com), then paste the command again.$(token_note)"
  [[ "$id" =~ ^[0-9]+$ ]] \
    || die "GitHub didn't give a usable account number (it said \"${id:0:40}\"). I set nothing." \
           "Check that you are signed in (run: gh auth status --hostname github.com), then paste the command again.$(token_note)"
  # a display name is only used if it is one plain line
  if [[ -z "$name" || "$name" == *$'\n'* || "$name" =~ [[:cntrl:]] ]]; then name="$login"; fi
  GH_LOGIN="$login"; GH_ID="$id"; GH_NAME="$name"
}

# One question to GitHub about the account. gh can print an error body where the answer should be, so what a failed
# call printed is thrown away.
gh_user() { local out; if out="$(gh api user --jq "$1" 2>/dev/null)"; then printf '%s' "$out"; fi; }
# These say something only if they got the whole answer, in the right shape; anything less is no answer.
github_now() {
  local id login
  id="$(gh_user .id)"; login="$(gh_user .login)"
  if [[ "$id" =~ ^[0-9]+$ && "$login" =~ ^[A-Za-z0-9_-]+$ ]]; then printf 'account:%s:%s\n' "$id" "$login"; fi
}
# One line: the server, a space, the address. Nothing at all unless Bitwarden named an address.
vault_now() {
  local out server email
  out="$(bw status 2>/dev/null || true)"
  email="$(grep -oE '"userEmail":"[^"]*"' <<<"$out" | head -n 1 | cut -d'"' -f4 || true)"
  server="$(grep -oE '"serverUrl":"[^"]*"' <<<"$out" | head -n 1 | cut -d'"' -f4 || true)"
  if [[ -n "$email" ]]; then printf '%s %s\n' "${server:-default}" "$email"; fi
}

wait_for_repo_content() {
  local slug="$1"
  for _ in $(seq 1 30); do
    # GitHub fills a repo made from a template a few seconds later; an empty repo has no commits.
    if gh api "repos/$slug/commits?per_page=1" --silent >/dev/null 2>&1; then return 0; fi
    sleep 2
  done
  die "GitHub made your repo $slug but it is still empty after a minute." "Wait a minute and paste the command again; it will clone it then."
}

# Stop unless GitHub says the repo is private. "Unknown" (GitHub didn't answer) also stops.
require_private() {
  local slug="$1" vis
  vis="$(gh repo view "$slug" --json visibility --jq .visibility 2>/dev/null || true)"
  vis="${vis//[^A-Za-z]/}"
  [[ "$vis" == PRIVATE ]] && return 0
  die "GitHub says $slug is ${vis:-unknown}, not private (or GitHub didn't answer). Your memory lives there, so I stopped before opening Claude." \
      "Make the repo private on GitHub (Settings > General > Danger Zone > Change visibility), then paste the command again."
}

# True if the repo on GitHub was made from our template, or has our two marker files.
remote_from_template() {
  local slug="$1" t
  t="$(gh repo view "$slug" --json templateRepository --jq '(.templateRepository.owner.login // "") + "/" + (.templateRepository.name // "")' 2>/dev/null || true)"
  # tr, not ${t,,}: a Mac's own bash is 3.2, which stops on that.
  if [[ "$(printf %s "$t" | tr '[:upper:]' '[:lower:]')" == "$(printf %s "$TEMPLATE" | tr '[:upper:]' '[:lower:]')" ]]; then return 0; fi
  gh api "repos/$slug/contents/CLAUDE.md" --silent >/dev/null 2>&1 \
    && gh api "repos/$slug/contents/setup/intake.md" --silent >/dev/null 2>&1
}

not_from_template() {
  die "$1 doesn't look like it was made from the Your AI Business template ($TEMPLATE): GitHub doesn't list the template for it, and it doesn't have CLAUDE.md and setup/intake.md." \
      "If it isn't a Your AI Business repo, choose another name with AIOS_REPO_NAME=..., then paste the command again. Nothing was copied or changed."
}

setup_repo() {
  step "Your AI Business repo (Claude's memory)"
  local dir="$HOME/$REPO_NAME"
  if (( DRY_RUN )) && ! gh auth status --hostname github.com >/dev/null 2>&1; then
    note "[dry run] would make (or clone) your private repo $REPO_NAME from $TEMPLATE into $dir"
    return 0
  fi
  load_github_identity
  local slug="$GH_LOGIN/$REPO_NAME"

  if [[ -e "$dir" ]]; then
    local url; url="$(git -C "$dir" remote get-url origin 2>/dev/null || true)"
    # exactly that repo on github.com, whole: what's in this folder is run below
    url="$(printf %s "$url" | tr '[:upper:]' '[:lower:]')"; url="${url%/}"; url="${url%.git}"
    local mine; mine="$(printf %s "$slug" | tr '[:upper:]' '[:lower:]')"
    if [[ "$url" == "https://github.com/$mine" || "$url" == "git@github.com:$mine" ]]; then
      if ! (( DRY_RUN )); then
        require_private "$slug"
        if [[ ! ( -f "$dir/CLAUDE.md" && -f "$dir/setup/intake.md" ) ]] && ! remote_from_template "$slug"; then
          not_from_template "The folder $dir"
        fi
      fi
      skip "your repo is at $dir"
      REPO_DIR="$dir"; return 0
    fi
    die "There's already a folder at $dir that isn't a Your AI Business repo." \
        "Rename or move that folder (nothing in it is touched), or choose another name with AIOS_REPO_NAME=..., then paste the command again."
  fi

  if gh repo view "$slug" --json name >/dev/null 2>&1; then
    # check before copying anything down
    if ! (( DRY_RUN )); then
      require_private "$slug"
      remote_from_template "$slug" || not_from_template "Your repo $slug on GitHub"
    fi
    note "you already have $slug on GitHub (a new computer?), so I'm copying it down"
    run gh repo clone "$slug" "$dir"
    ok "cloned $slug to $dir"
  else
    gh repo view "$TEMPLATE" --json name >/dev/null 2>&1 \
      || die "Your GitHub account can't see the Your AI Business template ($TEMPLATE). GitHub didn't find it or didn't answer." \
             "Everything else is installed and you're signed in to GitHub. Check that this computer is online, then paste the command again."
    run gh repo create "$slug" --private --template "$TEMPLATE"
    (( DRY_RUN )) || wait_for_repo_content "$slug"
    run gh repo clone "$slug" "$dir"
    ok "made your private repo $slug from the template and copied it to $dir"
    (( DRY_RUN )) || require_private "$slug"
  fi
  REPO_DIR="$dir"
}

bw_status() { bw status 2>/dev/null | grep -o '"status":"[a-z]*"' | cut -d'"' -f4 || true; }

# One spelling for one server: no slashes at the end, and bitwarden.com, vault.bitwarden.com and "not set" are the same one.
plain_server() {
  local s="$1"
  while [[ "$s" == */ ]]; do s="${s%/}"; done
  case "$s" in default|https://bitwarden.com) s=https://vault.bitwarden.com ;; esac
  printf '%s\n' "$s"
}

signin_bitwarden() {
  step "Sign-in 2 of 3: Bitwarden (your passwords)"
  local st; st="$(bw_status)"
  if [[ "$st" == locked || "$st" == unlocked ]]; then
    local seen server email; seen="$(vault_now)"; server="${seen%% *}"; email="${seen#* }"
    # Only what can be shown as it is: printable ASCII, no space, quote or backslash, and something on each side of @.
    if [[ -z "$seen" || "$(LC_ALL=C tr -d '!#-[]-~' <<<"$email")" != "" || "$email" != ?*@?* ]]; then
      die "Bitwarden is signed in but didn't say clearly whose vault it is." "Run: bw status    If it isn't yours: bw logout    Then paste the command again."
    fi
    if [[ "$(LC_ALL=C tr -d '!#-[]-~' <<<"$server")" != "" ]]; then
      die "Bitwarden is signed in but didn't say clearly which server it is on." "Run: bw logout    Then paste the command again."
    fi
    local shown="$server"; if [[ "$server" == default ]]; then shown="Bitwarden's default server"; fi
    if [[ -n "$BW_SERVER" && "$(plain_server "$server")" != "$(plain_server "$BW_SERVER")" ]]; then
      die "Bitwarden is signed in on $shown, not on $BW_SERVER, the server you asked for (AIOS_BW_SERVER)." \
          "Sign out with: bw logout    Then paste the command again, or leave AIOS_BW_SERVER out if $shown is right."
    fi
    confirm_mine "Bitwarden vault" "$email" vault_now "$seen" "If it isn't yours, sign out with: bw logout    Then paste the command again and type your own email." "on $shown"
    skip "signed in to Bitwarden"; return 0
  fi
  if [[ -n "$BW_SERVER" ]]; then
    run bw config server "$BW_SERVER" \
      || die "Couldn't point Bitwarden's tool at your server ($BW_SERVER)." \
             "Check the address (EU accounts: https://vault.bitwarden.eu). If you were signed in to another server, run 'bw logout' first. Then paste the command again."
  fi
  note "Bitwarden will ask for your email, your master password, and a two-step code if you use one."
  note "You type them into Bitwarden's own prompt; this script never sees them."
  if ! interactive bw login; then
    die "The Bitwarden sign-in didn't finish." \
        "Paste the command again. If your account is on Bitwarden's EU server, put AIOS_BW_SERVER=https://vault.bitwarden.eu in front of the command. If you use a passkey or Duo for two-step login, the tool can't take those: sign in once with 'bw login --apikey' (your personal API key, from Bitwarden's web vault), then paste the command again."
  fi
  if (( DRY_RUN )); then ok "[dry run] would lock Bitwarden after the sign-in"; return 0; fi
  # bw login prints a session key (it stays on the screen: hiding it would hide Bitwarden's own
  # prompts too, and that can't be shown safe without a real sign-in). Lock straight away so that
  # key stops working, then ask Bitwarden whether it really is locked.
  # The exit code matters too: without the session key in its settings, bw status can say "locked"
  # while the key printed above still works.
  local lock_rc=0; bw lock >/dev/null 2>&1 || lock_rc=$?
  st="$(bw_status)"
  [[ "$lock_rc" -eq 0 && "$st" == locked ]] \
    || die "Bitwarden is not locked, or I couldn't confirm it (bw lock ended with $lock_rc, status says \"${st:-unknown}\"), so the session key it printed above may still work." \
           "Run: bw lock    and check it says your vault is locked, then paste the command again."
  ok "signed in to Bitwarden (locked until you unlock it)"
}

# What install.sh does after the repo is there: the rules files, if they're missing, and the health check.
rules_and_doctor() {
  local dir="${REPO_DIR:-$HOME/$REPO_NAME}" f
  step "Rules files and a health check"
  if (( DRY_RUN )); then note "[dry run] would copy templates/CLAUDE.md and templates/AGENTS.md if they're missing, then run tools/aios-doctor"; return 0; fi
  for f in CLAUDE.md AGENTS.md; do
    if [[ -f "$dir/$f" && -f "$dir/templates/$f" ]] && head -n 1 "$dir/$f" | grep -q 'aios:front-door' && (( $(sed -n '$=' "$dir/$f") <= 10 )); then
      cp "$dir/templates/$f" "$dir/$f"; ok "$f: the welcome copy, replaced with templates/$f (blanks still to fill in)"
    elif [[ -f "$dir/$f" ]]; then skip "$f"
    elif [[ -f "$dir/templates/$f" ]]; then cp "$dir/templates/$f" "$dir/$f"; ok "$f, copied from templates/$f (blanks still to fill in)"
    else warn "there is no templates/$f in your repo, so I made no $f"; fi
  done
  if [[ -f "$PWD/local/first-run.json" && ! -L "$PWD/local/first-run.json" && ! -e "$dir/local/first-run.json" && "$PWD" != "$dir" ]]; then
    if mkdir -p "$dir/local" && cp "$PWD/local/first-run.json" "$dir/local/first-run.json" && chmod 600 "$dir/local/first-run.json"; then
      ok "local/first-run.json, copied from this folder (stays on this computer)"
    else warn "I couldn't copy local/first-run.json, so the setup interview will ask again"; fi
  fi
  if [[ ! -f "$dir/tools/aios-doctor" ]]; then warn "there is no tools/aios-doctor in your repo, so I checked nothing"; return 0; fi
  if ! python3 -c 'import sys; sys.exit(0 if sys.version_info >= (3, 7) else 1)' >/dev/null 2>&1; then
    warn "the health check needs python3 3.7 or newer, which isn't here. Install it, then run: python3 $dir/tools/aios-doctor --dir $dir"; return 0
  fi
  if ! python3 "$dir/tools/aios-doctor" --dir "$dir"; then
    note "A first run normally has things left to fix (the rules files have blanks, Claude isn't signed in yet). Later:"
    note "python3 $dir/tools/aios-doctor --dir $dir"
  fi
}

hand_off() {
  local dir="${REPO_DIR:-$HOME/$REPO_NAME}"
  step "Sign-in 3 of 3: Claude"
  if (( ! LAUNCH )); then
    ok "all set. To start: cd \"$dir\" && claude"
    return 0
  fi
  note "Claude opens in your repo now. The first time, it asks you to sign in to your Claude account"
  note "(on a server: open the link it shows on your laptop, approve, and paste the code back here)."
  note "Then it interviews you and writes your rules. That's the last thing you do by hand."
  if (( DRY_RUN )); then note "[dry run] would open Claude in $dir"; return 0; fi
  cd "$dir"
  if [[ -n "$GH_HOST_SET" ]]; then export GH_HOST="$GH_HOST_WAS"; else unset GH_HOST; fi
  if [[ -n "$POSIX_SET" ]]; then export POSIXLY_CORRECT="$POSIX_WAS"; fi
  if [[ "$PLATFORM" == linux && -n "${SSH_CONNECTION:-}${AIOS_ON_SERVER:-}" && -z "${TMUX:-}" ]]; then
    note "On a server Claude runs inside tmux, so it keeps going if your connection drops."
    note "To get back to it later: connect again, then run: tmux attach -t aios"
    exec tmux new-session -A -s aios -c "$dir" claude "$FIRST_PROMPT"
  fi
  exec claude "$FIRST_PROMPT"
}

# ---------------------------------------------------------------- the server branch

# On a server logged in as root: install the system programs, make a normal user, then re-run
# this script as that user (Claude Code shouldn't run as root, and the user's files stay theirs).
server_as_root() {
  install_linux_system
  step "Installing Bitwarden's tool"
  install_bw /usr/local/bin

  step "Making a normal user ($VPS_USER) to run Claude"
  if id "$VPS_USER" >/dev/null 2>&1; then skip "user $VPS_USER"
  elif ask_yes "Claude Code shouldn't run as root, so this makes a new login on this server, a normal user called $VPS_USER with its own home folder, and carries on as that user." \
               "Make the user $VPS_USER?"; then
    run useradd --create-home --shell /bin/bash "$VPS_USER"; ok "user $VPS_USER"
  else
    die "You didn't say yes to making the user $VPS_USER, so I stopped. Your programs are installed; no user was made." \
        "To do it yourself: make a normal user (for example: adduser $VPS_USER), log in as that user, then paste the command again. Or set AIOS_USER to a normal user you already have, and paste the command again as root."
  fi
  # Both home folders are looked up, not written out: the user's may not be under the usual place.
  local home root_keys
  home="$(getent passwd "$VPS_USER" | cut -d: -f6)" || home=""
  if [[ -z "$home" ]]; then
    (( DRY_RUN )) || die "The system has no home folder for $VPS_USER." \
      "Check the user with: getent passwd $VPS_USER. Then paste the command again."
    home="~$VPS_USER"   # a dry run before the user exists: only shown, never used
  fi
  root_keys="$(getent passwd root | cut -d: -f6)/.ssh/authorized_keys" || root_keys=""
  if [[ -s "$root_keys" && ! -s "$home/.ssh/authorized_keys" ]]; then
    if ask_yes "Every SSH key that can log in as root here ($root_keys) can be copied to $VPS_USER, so the same keys can log in as $VPS_USER too. That's every key, not only yours." \
               "Copy root's SSH keys to $VPS_USER?"; then
      run install -d -m 700 -o "$VPS_USER" -g "$VPS_USER" "$home/.ssh"
      run install -m 600 -o "$VPS_USER" -g "$VPS_USER" "$root_keys" "$home/.ssh/authorized_keys"
      note "your SSH key works for $VPS_USER too, so next time you can connect as $VPS_USER directly"
    else
      note "Not copied. To log in as $VPS_USER later, put only your own public key in $home/.ssh/authorized_keys"
      note "(folder mode 700, file mode 600, both owned by $VPS_USER). Until then, connect as root and run: su - $VPS_USER"
    fi
  fi

  local self="$home/.aios-bootstrap.sh"
  [[ -f "${BASH_SOURCE[0]:-}" ]] || die "This script needs to be saved as a file to carry on as $VPS_USER." \
    "Use the command exactly as written: it saves the script as aios-bootstrap.sh, then runs it."
  run install -m 755 -o "$VPS_USER" -g "$VPS_USER" "${BASH_SOURCE[0]}" "$self"
  local args=(--stage user)
  (( DRY_RUN )) && args+=(--dry-run)
  (( LAUNCH )) || args+=(--no-launch)
  (( INSTALL_ONLY )) && args+=(--install-only)
  local cmd
  cmd="$(printf '%q ' env AIOS_ON_SERVER=1 "AIOS_REPO_NAME=$REPO_NAME" \
          "AIOS_MIN_RAM_MB=$MIN_RAM_MB" "AIOS_MIN_DISK_MB=$MIN_DISK_MB" "AIOS_BW_SERVER=$BW_SERVER" \
          "AIOS_BW_METHOD=$BW_METHOD" "SSH_CONNECTION=${SSH_CONNECTION:-}" \
          bash "$self" "${args[@]}")"
  printf '\n%s==> Carrying on as %s%s\n' "$B" "$VPS_USER" "$N"
  if (( DRY_RUN )) && ! id "$VPS_USER" >/dev/null 2>&1; then
    note "[dry run] would carry on as $VPS_USER: install Claude Code, the three sign-ins, the repo, then Claude in tmux"
    exit 0
  fi
  trap - ERR
  local rc=0
  if [[ ! -t 0 ]] && { : </dev/tty; } 2>/dev/null; then runuser -l "$VPS_USER" -c "$cmd" </dev/tty || rc=$?
  else runuser -l "$VPS_USER" -c "$cmd" || rc=$?; fi
  exit "$rc"
}

# ---------------------------------------------------------------- the quick path (--quick)

QUICK_TEMPLATE_URL="https://github.com/Built-Simple/your-ai-business/archive/refs/heads/main.tar.gz"

# Our public template into ~/my-ai-os, from GitHub's archive of the main branch (no git, no account). Never overwrites:
# a folder that already exists, even an empty one, is left exactly as it is and Claude is opened in it.
quick_folder() {
  local dir="$HOME/$REPO_NAME" d top
  # --ref <40-hex commit> pins the template to one commit; anything else is refused.
  if [[ -n "$REF" ]]; then
    [[ "$REF" =~ ^[0-9a-f]{40}$ ]] || die "--ref must be a full 40-character commit id." "Paste the command again without it, or with the full id."
    QUICK_TEMPLATE_URL="https://github.com/Built-Simple/your-ai-business/archive/$REF.tar.gz"
  fi
  step "Putting your folder in place"
  REPO_DIR="$dir"
  if [[ -e "$dir" || -L "$dir" ]]; then note "$dir already exists, so I left it exactly as it is"; return 0; fi
  note "From $QUICK_TEMPLATE_URL (our public template; not pinned to a checksum because it is the current main branch)."
  if (( DRY_RUN )); then note "[dry run] would make $dir"; return 0; fi
  d="$(tmpdir)"
  download "$QUICK_TEMPLATE_URL" "$d/template.tar.gz" "our template"
  mkdir "$d/x"
  tar -xzf "$d/template.tar.gz" -C "$d/x" || die "The template didn't unpack." "Paste the command again."
  top="$(find "$d/x" -mindepth 1 -maxdepth 1 -type d | head -n 1)"
  [[ -n "$top" && -f "$top/README.md" && -f "$top/.claude/CLAUDE.md" ]] \
    || die "The template didn't look right (no README.md and .claude/CLAUDE.md), so I made nothing." "Paste the command again later."
  # mkdir (not mkdir -p) fails if someone made the folder in the meantime: nothing is overwritten.
  mkdir "$dir" || die "$dir appeared while I was working, so I left it alone." "Paste the command again."
  cp -R "$top"/. "$dir"/
  ok "$dir"
}

# Claude Code deletes its saved chats after 30 days unless told otherwise (Anthropic's data-usage page, read 2026-12-29).
# Anthropic's own installer makes ~/.claude/settings.json first (seen on Windows 2026-12-29), so this adds ONE key to it:
# only if the key is missing and the file is a JSON object we can read; the original is copied to settings.json.before-aios
# first (never over an existing copy); anything we can't do safely is printed as a line for the person to add.
quick_keep_history() {
  local f="$HOME/.claude/settings.json" line='"cleanupPeriodDays": 3650'
  step "Keeping your chat history on this computer"
  if [[ -e "$f" ]]; then
    if grep -q cleanupPeriodDays "$f" 2>/dev/null; then skip "your settings already say how long to keep chats"; return 0; fi
    if (( DRY_RUN )); then note "[dry run] would add $line to $f (a copy goes to $f.before-aios first)"; return 0; fi
    if have python3 && python3 - "$f" <<'PY' 2>/dev/null
import json, shutil, sys, os
f = sys.argv[1]
d = json.load(open(f))
if not isinstance(d, dict): sys.exit(1)
b = f + ".before-aios"
if not os.path.exists(b): shutil.copy2(f, b)
d["cleanupPeriodDays"] = 3650
open(f, "w").write(json.dumps(d, indent=2) + "\n")
PY
    then ok "added $line to $f, so Claude Code keeps your chats 3650 days instead of 30. The original is in $f.before-aios; to undo, copy it back over $f."
    else note "Claude Code deletes saved chats after 30 days. To keep them, add this line inside the braces of $f:  $line,"; fi
    return 0
  fi
  if (( DRY_RUN )); then note "[dry run] would make $f saying: keep chats 3650 days"; return 0; fi
  mkdir -p "$HOME/.claude"
  printf '{\n  "cleanupPeriodDays": 3650\n}\n' > "$f"
  ok "$f now keeps your chats for 3650 days (Claude Code's own default is 30). To undo: delete that file."
}

quick_hand_off() {
  local dir="$REPO_DIR"
  step "Sign-in: Claude"
  if (( ! LAUNCH )); then ok "all set. To start: cd \"$dir\" && claude"; return 0; fi
  note "Claude opens in your folder now. The first time, it asks you to sign in to your own Claude account."
  note "Then it does one small real job with you. Everything it makes is saved as files in $dir."
  note "What you type and what it reads still goes to Anthropic to be answered. Nothing goes to Built Simple."
  if (( DRY_RUN )); then note "[dry run] would open Claude in $dir"; return 0; fi
  cd "$dir"
  exec claude "$FIRST_PROMPT"
}

# ---------------------------------------------------------------- main

main() {
  while (( $# )); do
    case "$1" in
      --dry-run) DRY_RUN=1 ;;
      --no-launch) LAUNCH=0 ;;
      --install-only) INSTALL_ONLY=1; LAUNCH=0 ;;
      --quick) QUICK=1 ;;
      --ref) REF="${2:?}"; shift ;;
      --stage) STAGE="${2:?}"; shift ;;
      -h|--help) usage; exit 0 ;;
      --version) echo "$AIOS_BOOTSTRAP_VERSION"; exit 0 ;;
      *) usage >&2; die "I don't know the option \"$1\"." "Paste the command exactly as written." ;;
    esac
    shift
  done

  validate_settings

  printf '%sYour AI Business installer %s%s' "$B" "$AIOS_BOOTSTRAP_VERSION" "$N"
  (( DRY_RUN )) && printf ' (dry run: nothing will change)'
  printf '\n'
  if [[ -n "$LEFT_OUT" ]]; then note "Functions from this terminal's environment are left out here:$LEFT_OUT. They're still there when you open Claude yourself."; fi

  TMP_ROOT="$(mktemp -d "${TMPDIR:-/tmp}/aios-bootstrap.XXXXXX")"
  detect_platform
  [[ "$STAGE" == user ]] || check_machine

  if (( QUICK )); then
    [[ "$(id -u)" -eq 0 ]] && warn "you're running this as root; Claude Code works best as a normal user"
    install_claude
    quick_folder
    quick_keep_history
    quick_hand_off
    return 0
  fi

  if [[ "$STAGE" == all && "$PLATFORM" == linux && "$(id -u)" -eq 0 ]]; then
    server_as_root    # re-runs this script as the normal user and exits
  fi

  if [[ "$STAGE" == all ]]; then
    if [[ "$PLATFORM" == mac ]]; then install_mac
    else
      [[ "$(id -u)" -eq 0 ]] && warn "you're running this as root; Claude Code works best as a normal user"
      install_linux_system
      step "Installing Bitwarden's tool"
      ensure_local_bin_on_path
      install_bw "$HOME/.local/bin"
    fi
  fi
  install_claude

  if (( INSTALL_ONLY )); then
    step "Done installing"
    ok "the programs are installed. Connect and paste the normal command to do the three sign-ins."
    return 0
  fi

  signin_github
  setup_repo
  rules_and_doctor
  signin_bitwarden
  hand_off
}

main "$@"
