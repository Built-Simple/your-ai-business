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


if __name__ == "__main__":
    unittest.main()
