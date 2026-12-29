"""Tests for engine/decision-ids.py with a throwaway store, repository and origin.
Run: python3 -m unittest engine/tests/test_decision_ids.py"""

import importlib.util
import io
import json
import subprocess
import sys
import tempfile
import unittest
from concurrent.futures import ThreadPoolExecutor
from contextlib import redirect_stderr, redirect_stdout
from pathlib import Path

ENGINE = Path(__file__).resolve().parent.parent
SPEC = importlib.util.spec_from_file_location("decision_ids", ENGINE / "decision-ids.py")
ids = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(ids)

PROJECT = "companies/acme/projects/shop"


def git(folder, *args):
    who = ["-c", "user.name=T", "-c", "user.email=t@example.com", "-c", "commit.gpgsign=false", "-c", "core.hooksPath=/dev/null"]
    result = subprocess.run(["git", "-C", str(folder), *who, *args], capture_output=True, text=True)
    assert result.returncode == 0, result.stderr
    return result.stdout.strip()


class DecisionIdsTest(unittest.TestCase):
    def setUp(self):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        base = Path(temp.name)
        self.root, self.repo = base / "store", base / "shop"
        origin = base / "remote" / "acme" / "shop.git"
        origin.mkdir(parents=True)
        git(origin, "init", "-q", "--bare", "-b", "main")
        (self.root / "config").mkdir(parents=True)
        projects = [{"repositoryKey": "github.com/acme/shop", "status": "active", "vaultRelativePath": PROJECT}]
        (self.root / "config" / "registry.json").write_text(json.dumps({"projects": projects}))
        self.repo.mkdir()
        git(self.repo, "init", "-q", "-b", "main")
        git(self.repo, "remote", "add", "origin", str(origin))
        self.decide(5, "main")
        git(self.repo, "push", "-q", "-u", "origin", "main")

    def decide(self, number, text="x", commit=True):
        folder = self.repo / "docs" / "decisions"
        folder.mkdir(parents=True, exist_ok=True)
        (folder / f"D{number}.md").write_text(text)
        if commit:
            git(self.repo, "add", "docs")
            git(self.repo, "commit", "-q", "-m", f"D{number} {text}")

    def branch(self, name, start="main"):
        git(self.repo, "checkout", "-q", "-b", name, start)

    def run_cli(self, *args):
        out, err = io.StringIO(), io.StringIO()
        extra = ["--no-commit"] if args[0] in ("claim", "update", "release") else []
        with redirect_stdout(out), redirect_stderr(err):
            code = ids.main([*args, *extra, "--repo-path", str(self.repo)], root=self.root)
        return code, out.getvalue() + err.getvalue()

    def claim(self, title="Keep it", task="T-1", *more):
        return self.run_cli("claim", "--task", task, "--title", title, *more)

    def entry(self, number):
        return json.loads((self.root / PROJECT / "decision-ids" / f"D{number}.json").read_text())

    def test_the_next_id_is_above_every_branch_worktree_and_claim(self):
        self.assertIn("D6 ", self.claim()[1])
        self.branch("pushed")
        self.decide(9)
        git(self.repo, "push", "-q", "origin", "pushed")
        git(self.repo, "checkout", "-q", "main")
        git(self.repo, "branch", "-q", "-D", "pushed")
        self.assertIn("D10 ", self.claim()[1])
        self.branch("local-only")
        self.decide(14)
        git(self.repo, "checkout", "-q", "main")
        self.assertIn("D15 ", self.claim()[1])
        self.decide(20, commit=False)
        self.assertIn("D21 ", self.claim()[1])

    def test_one_claim_can_take_several_ids_and_records_who_holds_them(self):
        self.branch("feat/a")
        code, out = self.run_cli("claim", "--task", "T-7", "--title", "First", "--title", "Second  one", "--pr", "12")
        self.assertEqual(code, 0, out)
        self.assertEqual([self.entry(n)["title"] for n in (6, 7)], ["First", "Second one"])
        self.assertEqual((self.entry(7)["task"], self.entry(7)["branch"], self.entry(7)["pr"]), ("T-7", "feat/a", 12))

    def save_store_in_git(self):
        git(self.root, "init", "-q", "-b", "main")
        for key, value in (("user.name", "T"), ("user.email", "t@example.com"), ("core.hooksPath", "/dev/null")):
            git(self.root, "config", key, value)

    def test_claims_at_the_same_moment_never_share_a_number_and_all_are_pushed(self):
        self.save_store_in_git()
        remote = self.root.parent / "store.git"
        git(self.root.parent, "init", "-q", "--bare", "-b", "main", str(remote))
        git(self.root, "add", "config")
        git(self.root, "commit", "-q", "-m", "start")
        git(self.root, "remote", "add", "origin", str(remote))
        git(self.root, "push", "-q", "-u", "origin", "main")
        command = [sys.executable, "-c", (
            "import importlib.util, sys; from pathlib import Path\n"
            f"spec = importlib.util.spec_from_file_location('d', {str(ENGINE / 'decision-ids.py')!r})\n"
            "m = importlib.util.module_from_spec(spec); spec.loader.exec_module(m)\n"
            "m.fetch = lambda repo: None\n"
            f"sys.exit(m.main(['claim', '--task', sys.argv[1], '--title', 'x', '--title', 'y', '--repo-path', {str(self.repo)!r}], root=Path({str(self.root)!r})))")]
        with ThreadPoolExecutor(8) as pool:
            done = list(pool.map(lambda n: subprocess.run([*command, f"T-{n}"], capture_output=True, text=True), range(8)))
        self.assertEqual([d.returncode for d in done], [0] * 8, done[0].stderr)
        self.assertEqual([d.stderr for d in done], [""] * 8)
        self.assertEqual([d.stdout.splitlines()[-1] for d in done], ["pushed=yes"] * 8)
        self.assertEqual(len(git(remote, "ls-tree", "--name-only", "main", f"{PROJECT}/decision-ids/").splitlines()), 16)
        given = [line.split()[0] for d in done for line in d.stdout.splitlines() if line.startswith("D")]
        self.assertEqual(sorted(given, key=lambda x: int(x[1:])), [f"D{n}" for n in range(6, 22)])

    def test_a_similar_open_title_of_another_task_is_shown(self):
        self.claim("Every reconnect link names the business", "T-1")
        self.assertIn("similar: D6", self.claim("A reconnect link opens the right business", "T-2")[1])
        self.assertNotIn("similar", self.claim("Prices come from one file", "T-3")[1])
        self.assertNotIn("similar: D6", self.claim("Every reconnect link names the business", "T-1")[1])

    def test_a_named_id_is_refused_when_someone_holds_it(self):
        self.assertEqual(self.claim("Mine", "T-1", "--id", "D30")[0], 0)
        code, out = self.claim("Also mine", "T-2", "--id", "D30")
        self.assertEqual(code, 1)
        self.assertIn("D30 is taken: D30  T-1", out)
        self.assertIn("D31 ", self.claim()[1])

    def test_a_released_id_is_never_given_again(self):
        self.claim()
        self.run_cli("release", "--id", "D6", "--reason", "dropped")
        self.assertIn("D7 ", self.claim()[1])
        listed = self.run_cli("list")[1]
        self.assertNotIn("D6 ", listed)
        self.assertIn("released D6 ", self.run_cli("list", "--all")[1])

    def test_the_list_shows_open_ids_and_drops_the_merged(self):
        self.claim("On main", "T-1", "--id", "D5")
        self.claim("Still open", "T-2")
        self.run_cli("update", "--id", "D6", "--pr", "44", "--branch", "feat/b")
        listed = self.run_cli("list")[1]
        self.assertIn("open     D6  T-2  feat/b  PR 44  Still open", listed)
        self.assertNotIn("D5", listed)
        self.assertIn("merged   D5", self.run_cli("list", "--all")[1])

    def test_check_passes_for_reserved_ids_and_for_a_stacked_branch(self):
        self.branch("part-1")
        self.claim("One", "T-1")
        self.decide(6)
        self.assertEqual(self.run_cli("check")[0], 0)
        self.branch("part-2", "part-1")
        self.claim("Two", "T-2")
        self.decide(7, commit=False)
        code, out = self.run_cli("check")
        self.assertEqual(code, 0, out)

    def test_check_names_an_id_nobody_reserved(self):
        self.branch("feat/a")
        self.decide(6)
        code, out = self.run_cli("check")
        self.assertEqual(code, 1)
        self.assertIn("D6 is not reserved", out)

    def test_check_names_the_other_branch_and_the_holder(self):
        self.branch("first")
        self.claim("One", "T-1")
        self.decide(6, "one")
        self.branch("second", "main")
        self.decide(6, "two")
        code, out = self.run_cli("check")
        self.assertEqual(code, 1)
        self.assertIn("D6 is another decision on first", out)
        self.assertIn("D6 is held by D6  T-1  first", out)
        self.assertIn("update --id D6 --branch second", out)

    def test_check_sees_a_number_main_took_later(self):
        self.branch("feat/a")
        self.claim("Mine", "T-1")
        self.decide(6, "mine")
        git(self.repo, "checkout", "-q", "main")
        self.decide(6, "theirs")
        git(self.repo, "push", "-q", "origin", "main")
        git(self.repo, "checkout", "-q", "feat/a")
        code, out = self.run_cli("check")
        self.assertEqual(code, 1)
        self.assertIn("D6 is another decision on main", out)

    def test_check_still_sees_the_clash_after_main_is_merged_in(self):
        self.branch("feat/a")
        self.claim("Mine", "T-1")
        self.decide(6, "mine")
        git(self.repo, "checkout", "-q", "main")
        self.decide(6, "theirs")
        git(self.repo, "push", "-q", "origin", "main")
        git(self.repo, "checkout", "-q", "feat/a")
        git(self.repo, "merge", "-q", "-X", "ours", "main")
        self.assertIn("D6 is another decision on main", self.run_cli("check")[1])

    def test_check_works_from_a_folder_inside_the_repository(self):
        self.branch("feat/a")
        self.decide(6)
        (self.repo / "apps").mkdir()
        out = io.StringIO()
        with redirect_stdout(out):
            code = ids.main(["check", "--repo-path", str(self.repo / "apps")], root=self.root)
        self.assertEqual(code, 1)
        self.assertIn("D6 is not reserved", out.getvalue())

    def test_check_accepts_the_same_decision_after_a_squash_merge_or_a_reworded_parent(self):
        self.branch("part-1")
        self.claim("One", "T-1")
        self.decide(6, "**D6** (2026-12-29, T-1, part-1) First words.")
        self.branch("part-2", "part-1")
        self.claim("Two", "T-2")
        self.decide(7, "**D7** (2026-12-29, T-2, part-2) Two.")
        git(self.repo, "checkout", "-q", "part-1")
        (self.repo / "docs/decisions/D6.md").write_text("**D6** (2026-12-29, T-1, part-1) Better words.")
        git(self.repo, "commit", "-q", "--amend", "-a", "-m", "D6")
        git(self.repo, "checkout", "-q", "part-2")
        self.assertEqual(self.run_cli("check"), (0, "Every decision ID on this branch is reserved and used once.\n"))
        git(self.repo, "checkout", "-q", "main")
        git(self.repo, "merge", "-q", "--squash", "part-1")
        git(self.repo, "commit", "-q", "-m", "squashed")
        git(self.repo, "push", "-q", "origin", "main")
        git(self.repo, "checkout", "-q", "part-2")
        self.assertEqual(self.run_cli("check")[0], 0)

    def test_check_accepts_a_renamed_file_and_skips_a_branch_origin_deleted(self):
        self.branch("old-name")
        self.claim("One", "T-1")
        self.decide(6, "old words")
        git(self.repo, "push", "-q", "origin", "old-name")
        git(self.repo.parent / "remote/acme/shop.git", "branch", "-q", "-D", "old-name")
        git(self.repo, "config", "fetch.prune", "false")
        git(self.repo, "branch", "-q", "-m", "new-name")
        self.decide(6, "new words")
        git(self.repo, "mv", "docs/decisions/D5.md", "docs/decisions/D5-first.md")
        self.run_cli("update", "--id", "D6", "--branch", "new-name")
        code, out = self.run_cli("check")
        self.assertEqual(code, 0, out)
        self.assertIn("refs/remotes/origin/old-name", git(self.repo, "for-each-ref", "--format=%(refname)"))

    def test_an_unregistered_repository_is_refused(self):
        git(self.repo, "remote", "set-url", "origin", "git@github.com:other/thing.git")
        code, out = self.claim()
        self.assertEqual(code, 1)
        self.assertIn("github.com/other/thing is not registered", out)

    def test_every_remote_form_gives_one_key(self):
        for url in ("git@github.com:Acme/Shop.git", "https://github.com/acme/shop", "git@github-work:acme/shop.git", "ssh://git@github.com/acme/shop.git"):
            self.assertEqual(ids.repo_key(url), "github.com/acme/shop")

    def test_a_claim_commits_only_its_own_files(self):
        self.save_store_in_git()
        (self.root / "someone-elses.md").write_text("open work")
        self.claim("Left behind by a failed commit", "T-0")
        git(self.root, "add", "someone-elses.md")
        with redirect_stdout(io.StringIO()) as out:
            ids.main(["claim", "--task", "T-1", "--title", "a", "--title", "b", "--repo-path", str(self.repo)], root=self.root)
        self.assertIn("pushed=no", out.getvalue())
        files = git(self.root, "show", "--name-only", "--format=%s").splitlines()
        self.assertEqual([files[0], *files[2:]], ["Decision IDs: D7, D8 for T-1", *(f"{PROJECT}/decision-ids/D{n}.json" for n in (6, 7, 8))])


if __name__ == "__main__":
    unittest.main()
