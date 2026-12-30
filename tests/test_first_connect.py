"""Checks that keep first connect, the catalog and the build recipes honest. Run: tools/run-tests"""
import json
import os
import re
import unittest

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
FIRST = ["start", "catalog", "build", "whats-new", "stuck"]   # first-connect commands (not workflows)
MARK = "Format: build recipe v1"
OPTIONAL = "Agent work vs human work"
SECTIONS = ["What you get", "How it's designed", "Build it", "Check it works", "If it goes wrong", "What changed"]
LONGEST_BLOCK = 5   # lines inside one fenced block: recipes describe what to build; they don't ship our code


def read(*p):
    with open(os.path.join(ROOT, *p), encoding="utf-8") as fh:
        return fh.read()


def recipes():
    d = os.path.join(ROOT, "recipes")
    return sorted(n for n in os.listdir(d) if os.path.isfile(os.path.join(d, n, "README.md")))


def build_recipes():
    return [n for n in recipes() if read("recipes", n, "README.md").startswith(MARK + "\n")]


def fenced_blocks(text):
    """-> [number of lines inside each ``` or ~~~ block]. An unclosed block counts to the end."""
    out, inside, n, fence = [], False, 0, None
    for line in text.split("\n"):
        m = re.match(r"^\s*(```|~~~)", line)
        if m and not inside:
            inside, n, fence = True, 0, m.group(1)
        elif inside and line.strip().startswith(fence):
            out.append(n)
            inside = False
        elif inside:
            n += 1
    if inside:
        out.append(n)
    return out


class FirstConnect(unittest.TestCase):
    def test_welcome_is_where_claude_code_reads_it_and_asks_one_question(self):
        t = read(".claude", "CLAUDE.md")
        self.assertIn("What's your business, and what eats most of your week?", t)
        for pile in ("**content**", "**email and inbox**", "**something else**"):
            self.assertIn(pile, t)
        always = " ".join(t.split("## Every session", 1)[1].split())     # the rules hold after the welcome too
        for never in ("Never ask for a password, key or code.", "Never install, sign in, spend, send or post anything",
                      "unless the person says yes to that exact step"):
            self.assertIn(never, always)
        self.assertNotIn("<OWNER>", t.replace("`<OWNER>`", ""))   # the blank is named, never left in

    def test_other_agents_get_the_same_welcome_and_installers_replace_it(self):
        a = read("AGENTS.md")
        self.assertTrue(a.startswith("<!-- aios:front-door v1 -->\n"))
        self.assertIn("`.claude/CLAUDE.md`", a)
        self.assertLessEqual(len(a.strip().splitlines()), 8)
        self.assertIn("aios:front-door v1", read(".claude/CLAUDE.md"))   # the welcome replaces it at step 5 too
        for p in ("install.sh", "bootstrap.sh"):
            self.assertIn("aios:front-door", read(p), p)

    def test_first_run_answers_are_kept_local_and_read_by_the_interview(self):
        w = read(".claude/CLAUDE.md")
        for field in ("`want`", "`want_text`", "`business`", "local/first-run.json"):
            self.assertIn(field, w)
        self.assertIn("local/", read(".gitignore").splitlines())
        self.assertIn("local/first-run.json", read("setup/intake.md"))
        prompts = [re.search(r"FIRST_PROMPT=\"([^\"]+)\"", read("bootstrap.sh")).group(1),
                   re.search(r"\$script:FirstPrompt = '([^']+)'", read("bootstrap.ps1")).group(1)]
        self.assertEqual(prompts[0], prompts[1])
        self.assertIn("local/first-run.json", prompts[0])

    def test_stuck_note_stays_local_and_holds_no_secrets(self):
        s = read(".claude/commands/stuck.md")
        self.assertIn("local/stuck.md", s)
        self.assertIn("Never a password", s)
        self.assertIn("never the contents of their files", s)
        self.assertIn("Never send anything for them", s)
        self.assertIn("follow `/stuck`", read(".claude/CLAUDE.md"))

    def test_the_welcome_ends_with_how_to_keep_it_and_stops(self):
        w = read(".claude/CLAUDE.md")
        self.assertIn("GETTING-STARTED.md", w)
        self.assertIn("Don't run it for them", " ".join(w.split()))
        self.assertIn("experiments/", w)
        flat = " ".join(w.split())
        for must in ("a yes covers that one step only", "They do every sign-in themselves", "https://github.com/signup"):
            self.assertIn(must, flat)

    def test_no_rule_lets_the_agent_install_or_overclaims_where_things_go(self):
        # The welcome's standing rule (a yes for every install) and the rules the installers copy in must agree.
        for p in ("templates/CLAUDE.md", "rules/routine-work.md"):
            t = " ".join(read(p).lower().split())
            self.assertNotIn("install free tools", t, p)
            self.assertIn("yes to that exact step", t, p)
        w = " ".join(read(".claude/CLAUDE.md").split())
        self.assertNotIn("Nothing leaves this computer unless they ask.", w)
        for must in ("goes to the AI company that runs", "own private GitHub repo", "Bitwarden vault", "nothing goes to Built Simple"):
            self.assertIn(must, w)

    def test_no_doc_says_nothing_leaves_the_machine(self):
        # A stranger's assistant reads these files as rules: chats go to the AI company, so "nothing leaves" is untrue.
        import pathlib, re
        root = pathlib.Path(__file__).resolve().parent.parent
        bad = []
        for f in root.rglob("*.md"):
            if f.name == "CHANGELOG.md" or ".git" in f.parts:
                continue
            t = " ".join(f.read_text(encoding="utf-8").lower().split())
            if re.search(r"nothing (about you )?leaves (this|your) (computer|machine)", t) or \
                    re.search(r"chats themselves stay on your computer", t):
                bad.append(str(f.relative_to(root)))
        self.assertEqual(bad, [])

    def test_first_connect_commands_exist_and_describe_themselves(self):
        for n in FIRST:
            t = read(".claude", "commands", n + ".md")
            self.assertTrue(t.startswith("---\ndescription: "), n)

    def test_the_agent_cannot_loosen_its_own_settings_or_miss_a_nested_env(self):
        deny = json.loads(read(".claude", "settings.json"))["permissions"]["deny"]
        for must in ("Edit(.claude/settings*.json)", "Edit(~/.claude/settings*.json)", "Read(**/.env)", "Read(**/.env.*)"):
            self.assertIn(must, deny)

    def test_deny_list_is_on_from_the_first_open(self):
        want = json.loads(read("guide", "deny-rules.json"))["permissions"]["deny"]
        have = json.loads(read(".claude", "settings.json"))["permissions"]["deny"]
        self.assertEqual([r for r in want if r not in have], [])
        self.assertFalse(any(r.startswith("!") for r in have))

    def test_every_recipe_and_playbook_is_in_the_catalog(self):
        cat = read("catalog.md")
        for n in recipes():
            self.assertIn("(recipes/%s/README.md)" % n, cat, n)
        for f in sorted(os.listdir(os.path.join(ROOT, "playbooks"))):
            if f.endswith(".md") and f != "README.md":
                self.assertIn("(playbooks/%s)" % f, cat, f)

    def test_catalog_links_resolve(self):
        for link in re.findall(r"\]\(([^)#]+)\)", read("catalog.md")):
            if "://" not in link:
                self.assertTrue(os.path.exists(os.path.join(ROOT, link)), link)

    def test_quick_wins_need_no_account(self):
        start = read("catalog.md").split("## Start here", 1)[1].split("\n## ", 1)[0]
        rows = [l for l in start.split("\n") if l.startswith("| [")]
        self.assertGreaterEqual(len(rows), 5)
        for r in rows:
            self.assertIn("| no account |", r, r)

    def test_build_recipes_have_every_section_in_order(self):
        names = build_recipes()
        self.assertGreaterEqual(len(names), 5)
        for n in names:
            t = read("recipes", n, "README.md")
            heads = [h for h in re.findall(r"^## (.+)$", t, re.M) if h != OPTIONAL]   # optional, after Check it works
            self.assertEqual(heads, SECTIONS, n)
            if OPTIONAL in t:
                self.assertLess(t.index("## Check it works"), t.index("## " + OPTIONAL), n)
                self.assertLess(t.index("## " + OPTIONAL), t.index("## If it goes wrong"), n)
            self.assertRegex(t, r"(?s)\*\*For:\*\*.*\*\*Time:\*\*.*\*\*Cost:\*\*.*\*\*Needs:\*\*.*\*\*Safety:\*\* [123] .*\*\*Status:\*\* (preview|tested 20\d\d-\d\d-\d\d)", n)

    def test_build_recipes_carry_no_code(self):
        for n in build_recipes() + ["_TEMPLATE"]:
            t = read("recipes", n + ".md") if n == "_TEMPLATE" else read("recipes", n, "README.md")
            long = [k for k in fenced_blocks(t) if k > LONGEST_BLOCK]
            self.assertEqual(long, [], "%s has a code block over %d lines" % (n, LONGEST_BLOCK))
            d = os.path.join(ROOT, "recipes", n)
            if os.path.isdir(d):
                self.assertEqual(sorted(os.listdir(d)), ["README.md"], "%s holds more than its README" % n)

    def test_the_block_counter_counts(self):   # a check that cannot fail is not a check
        self.assertEqual(fenced_blocks("a\n```\n1\n2\n```\nb"), [2])
        self.assertEqual(fenced_blocks("~~~\n" + "x\n" * 7), [8])
        self.assertEqual(fenced_blocks("no code"), [])

    def test_phone_text_copies_agree(self):
        """CHAT-START.md and chat-start/paste-in.md carry the same box, word for word."""
        a = open(os.path.join(ROOT, "chat-start", "paste-in.md")).read()
        box = a.split("```\n", 1)[1].rsplit("\n```", 1)[0]
        b = open(os.path.join(ROOT, "CHAT-START.md")).read()
        self.assertIn(box, b)



class NoBlanketAdd(unittest.TestCase):
    def test_no_shipped_text_tells_the_agent_to_stage_everything(self):
        # a stranger's repo holds .env files, notes and exports; a blanket add is how they leak to a public repo
        bad = re.compile(r"git add (-A|--all|\.)(?=[\s`]|$)")
        found = []
        for d, dirs, files in os.walk(ROOT):
            dirs[:] = [x for x in dirs if x not in (".git", "tests", "__pycache__")]
            for f in files:
                # the doctor's fix lines are shipped text too (tools/ has no file endings)
                if f.endswith(".md") or os.path.relpath(d, ROOT) == "tools":
                    with open(os.path.join(d, f), encoding="utf-8") as fh:
                        for n, line in enumerate(fh, 1):
                            if bad.search(line) and "never" not in line.lower():
                                found.append("%s:%d" % (os.path.relpath(os.path.join(d, f), ROOT), n))
        self.assertEqual(found, [])


class RecipeLinks(unittest.TestCase):
    def test_every_relative_link_in_a_build_recipe_resolves(self):
        bad = []
        for n in build_recipes():
            d = os.path.join(ROOT, "recipes", n)
            for target in re.findall(r"\]\(([^)#\s]+)", read("recipes", n, "README.md")):
                if "://" not in target and not os.path.exists(os.path.normpath(os.path.join(d, target))):
                    bad.append("%s -> %s" % (n, target))
        self.assertEqual(bad, [])


if __name__ == "__main__":
    unittest.main()
