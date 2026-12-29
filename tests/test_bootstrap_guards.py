"""Two guards in bootstrap.sh, run on the real functions with nothing installed: a Bitwarden download whose SHA-256 is wrong
stops the install, and ask_yes with no terminal is a no. Run: tools/run-tests"""
import os
import re
import shutil
import subprocess
import tempfile
import unittest

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def harness(body):
    """Run `body` in bash with bootstrap.sh's functions loaded but its main call removed."""
    src = open(os.path.join(ROOT, "bootstrap.sh"), encoding="utf-8").read()
    src = re.sub(r'(?m)^main "\$@"\s*$', "", src)
    tmp = tempfile.mkdtemp(prefix="aios-guard-")
    path = os.path.join(tmp, "b.sh")
    with open(path, "w") as fh:
        fh.write(src + "\n" + body + "\n")
    # setsid: no controlling terminal, so /dev/tty cannot be opened; stdin and stdout are not terminals either
    p = subprocess.run(["setsid", "bash", path], stdin=subprocess.DEVNULL, capture_output=True, text=True, timeout=60,
                       env={"PATH": os.environ["PATH"], "HOME": tmp})
    p.dest_has_bw = False
    try:
        dest = open(os.path.join(tmp, "dest")).read().strip()
        p.dest_has_bw = os.path.exists(os.path.join(dest, "bw"))
    except OSError:
        pass
    shutil.rmtree(tmp, True)
    return p


class Guards(unittest.TestCase):
    @unittest.skipUnless(shutil.which("setsid") and shutil.which("unzip"), "needs setsid and unzip")
    def test_wrong_bitwarden_hash_stops_the_install(self):
        p = harness(r'''
TMP_ROOT="$(mktemp -d)"; DRY_RUN=0; ARCH=x64; BW_METHOD=native
have() { [[ "$1" != bw ]] && command -v "$1" >/dev/null 2>&1; }
download() { printf 'not the real zip' > "$2"; }
dest="$(mktemp -d)"; echo "$dest" > "$HOME/dest"
install_bw "$dest"
echo "WENT-ON"
''')
        out = p.stdout + p.stderr
        self.assertNotEqual(p.returncode, 0, out)
        self.assertNotIn("WENT-ON", out)
        self.assertIn("didn't match the checksum", out)
        self.assertFalse(p.dest_has_bw, out)

    @unittest.skipUnless(shutil.which("setsid"), "needs setsid")
    def test_ask_yes_with_no_terminal_is_a_no(self):
        p = harness(r'''
DRY_RUN=0
if printf 'yes\n' | ask_yes "a step" "Go ahead?"; then echo "ANSWER=YES"; else echo "ANSWER=NO"; fi
''')
        out = p.stdout + p.stderr
        self.assertIn("ANSWER=NO", out, out)
        self.assertNotIn("ANSWER=YES", out)
        self.assertIn("no terminal to ask you on", out)

    FAKE = r'''
TMP_ROOT="$(mktemp -d)"; DRY_RUN=0; REPO_NAME=my-ai-os
src="$(mktemp -d)"; mkdir -p "$src/your-ai-business-main/.claude"
echo hi > "$src/your-ai-business-main/README.md"; echo c > "$src/your-ai-business-main/.claude/CLAUDE.md"
tar -czf "$TMP_ROOT/t.tgz" -C "$src" your-ai-business-main
download() { cp "$TMP_ROOT/t.tgz" "$2"; }
'''

    @unittest.skipUnless(shutil.which("setsid") and shutil.which("tar"), "needs setsid and tar")
    def test_quick_folder_makes_the_folder_and_never_overwrites(self):
        p = harness(self.FAKE + r'''
quick_folder
[[ -f "$HOME/my-ai-os/.claude/CLAUDE.md" && -f "$HOME/my-ai-os/README.md" ]] && echo MADE
echo mine > "$HOME/my-ai-os/mine.txt"; echo changed > "$HOME/my-ai-os/README.md"
quick_folder
[[ "$(cat "$HOME/my-ai-os/README.md")" == changed && -f "$HOME/my-ai-os/mine.txt" ]] && echo KEPT
rm -rf "$HOME/other"; mkdir "$HOME/empty"; REPO_NAME=empty; quick_folder
[[ -z "$(ls -A "$HOME/empty")" ]] && echo EMPTY-LEFT
''')
        out = p.stdout + p.stderr
        for want in ("MADE", "KEPT", "EMPTY-LEFT"):
            self.assertIn(want, out, out)

    @unittest.skipUnless(shutil.which("setsid") and shutil.which("python3"), "needs setsid and python3")
    def test_quick_keep_history_adds_one_key_and_keeps_a_copy(self):
        p = harness(r'''
DRY_RUN=0
quick_keep_history
grep -q '"cleanupPeriodDays": 3650' "$HOME/.claude/settings.json" && echo WROTE
echo '{"theme": "x"}' > "$HOME/.claude/settings.json"
quick_keep_history
python3 -c "import json,os;d=json.load(open(os.environ['HOME']+'/.claude/settings.json'));assert d=={'theme':'x','cleanupPeriodDays':3650},d" && echo ADDED
[[ "$(cat "$HOME/.claude/settings.json.before-aios")" == '{"theme": "x"}' ]] && echo COPY
echo 'not json' > "$HOME/.claude/settings.json"
quick_keep_history
[[ "$(cat "$HOME/.claude/settings.json")" == 'not json' ]] && echo UNREADABLE-UNTOUCHED
echo '{"cleanupPeriodDays": 7}' > "$HOME/.claude/settings.json"
quick_keep_history
[[ "$(cat "$HOME/.claude/settings.json")" == '{"cleanupPeriodDays": 7}' ]] && echo THEIRS-KEPT
''')
        out = p.stdout + p.stderr
        for want in ("WROTE", "ADDED", "COPY", "UNREADABLE-UNTOUCHED", "THEIRS-KEPT", "add this line"):
            self.assertIn(want, out, out)

    @unittest.skipUnless(shutil.which("setsid") and shutil.which("tar"), "needs setsid and tar")
    def test_quick_ref_must_be_a_full_commit_id(self):
        p = harness(self.FAKE + r'''
REF="main"; (quick_folder) && echo WENT-ON
[[ ! -e "$HOME/my-ai-os" ]] && echo NOTHING-MADE
REF="0123456789abcdef0123456789abcdef01234567"; download() { echo "$1" > "$HOME/url"; cp "$TMP_ROOT/t.tgz" "$2"; }
quick_folder; grep -q "archive/0123456789abcdef0123456789abcdef01234567.tar.gz" "$HOME/url" && echo PINNED
''')
        out = p.stdout + p.stderr
        self.assertNotIn("WENT-ON", out, out)
        for want in ("NOTHING-MADE", "PINNED", "40-character"):
            self.assertIn(want, out, out)


if __name__ == "__main__":
    unittest.main()
