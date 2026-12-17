"""Tests for engine/reviews.py with a fake `gh` and a throwaway store. Run: python3 -m unittest engine/tests/test_reviews.py"""

import importlib.util
import io
import json
import subprocess
import sys
import tempfile
import unittest
from contextlib import redirect_stdout
from datetime import date
from pathlib import Path

SPEC = importlib.util.spec_from_file_location("reviews", Path(__file__).resolve().parent.parent / "reviews.py")
reviews = importlib.util.module_from_spec(SPEC)
sys.modules["reviews"] = reviews  # dataclasses look the module up by name
SPEC.loader.exec_module(reviews)

TODAY = date(2026, 12, 17)
ME = "Himeshz360"
PRS = {
    ("acme/shop", 768): {"title": "Add cart", "url": "https://gh/acme/shop/768", "author": {"login": "maryam", "name": "Maryam"}},
    ("acme/shop", 770): {"title": "Fix tax", "url": "https://gh/acme/shop/770", "author": {"login": "ali", "name": ""}},
    ("acme/shop", 771): {"title": "My own PR", "url": "https://gh/acme/shop/771", "author": {"login": ME, "name": "Himesh"}},
    ("other/tool", 5): {"title": "Docs", "url": "https://gh/other/tool/5", "author": {"login": "maryam", "name": "Maryam"}},
}


class FakeGh:
    def __init__(self, searched=None, github_reviews=None, fail_search=False):
        self.searched = searched or []
        self.github_reviews = github_reviews or {}
        self.fail_search = fail_search
        self.calls = []

    def __call__(self, args):
        self.calls.append(list(args))
        if args[:2] == ["api", "user"]:
            return ME + "\n"
        if args[:2] == ["repo", "view"]:
            return "acme/shop\n"
        if args[:2] == ["pr", "view"]:
            repo = args[args.index("--repo") + 1]
            return json.dumps(PRS[(repo, int(args[2]))])
        if args[:2] == ["search", "prs"]:
            if self.fail_search:
                raise reviews.ReviewError("gh search failed: rate limit")
            return json.dumps([
                {"repository": {"nameWithOwner": repo}, "number": number, **{k: PRS[(repo, number)][k] for k in ("title", "url", "author")}}
                for repo, number in self.searched
            ])
        if args[0] == "api" and args[1].startswith("users/"):
            return {"users/ali": "Ali Khan"}.get(args[1], "") + "\n"
        if args[0] == "api" and args[2].startswith("repos/"):
            _, owner, name, _, number, _ = args[2].split("/")
            items = self.github_reviews.get((f"{owner}/{name}", int(number)), [])
            return "\n".join(json.dumps(item) for item in items)
        raise AssertionError(f"unexpected gh call {args}")


def make_store(tmp: Path, with_remote: bool = False) -> Path:
    root = tmp / "store"
    (root / "config").mkdir(parents=True)
    (root / "config" / "registry.json").write_text(json.dumps({
        "projects": [{"companyId": "acmeco", "repositoryKey": "github.com/acme/shop", "status": "active"}],
    }))
    git = lambda *a, cwd=root: subprocess.run(["git", *a], cwd=cwd, check=True, capture_output=True)
    git("init", "-q", "-b", "main")
    git("config", "user.email", "test@example.com")
    git("config", "user.name", "Test")
    git("config", "core.hooksPath", "/dev/null")
    git("add", "-A")
    git("commit", "-q", "-m", "init")
    if with_remote:
        remote = tmp / "remote.git"
        subprocess.run(["git", "init", "-q", "--bare", str(remote)], check=True)
        git("remote", "add", "origin", str(remote))
        git("push", "-q", "-u", "origin", "main")
    return root


def run(argv, gh, root):
    out = io.StringIO()
    with redirect_stdout(out):
        code = reviews.main(argv, gh=gh, root=root, today=TODAY)
    return code, out.getvalue()


class ReviewsTests(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        self.addCleanup(self.tmp.cleanup)
        self.tmpdir = Path(self.tmp.name)

    def test_log_writes_under_the_registered_company_and_pushes(self):
        root = make_store(self.tmpdir, with_remote=True)
        code, out = run(["log", "--pr", "768", "--verdict", "changes", "--findings", "2", "--note", "two  P1s"], FakeGh(), root)
        self.assertEqual(code, 0, out)
        path = root / "companies/acmeco/reviews/2026-12/2026-12-17-acme-shop-768.json"
        entry = json.loads(path.read_text())
        self.assertEqual(entry["author"], {"login": "maryam", "name": "Maryam"})
        self.assertEqual((entry["verdict"], entry["findings"], entry["note"], entry["posted"]), ("changes", 2, "two P1s", False))
        self.assertIn('"pushed": "yes"', out)
        status = subprocess.run(["git", "status", "--porcelain"], cwd=root, capture_output=True, text=True).stdout
        self.assertEqual(status, "")

    def test_second_log_the_same_day_adds_a_round(self):
        root = make_store(self.tmpdir)
        run(["log", "--pr", "768", "--repo", "acme/shop"], FakeGh(), root)
        code, out = run(["log", "--pr", "768", "--repo", "acme/shop", "--verdict", "approve"], FakeGh(), root)
        self.assertEqual(code, 0, out)
        self.assertIn("round 2", out)
        self.assertIn('"pushed": "no"', out)  # no upstream: the commit stays local
        entry = json.loads((root / "companies/acmeco/reviews/2026-12/2026-12-17-acme-shop-768.json").read_text())
        self.assertEqual((entry["rounds"], entry["verdict"]), (2, "approve"))

    def test_unregistered_repo_goes_to_personal(self):
        root = make_store(self.tmpdir)
        run(["log", "--pr", "5", "--repo", "other/tool", "--no-commit"], FakeGh(), root)
        self.assertTrue((root / "personal/reviews/2026-12/2026-12-17-other-tool-5.json").exists())

    def test_summary_merges_log_and_github_per_person_and_skips_own_prs(self):
        root = make_store(self.tmpdir)
        for argv in (["--pr", "768"], ["--pr", "771"], ["--pr", "5", "--repo", "other/tool"]):
            run(["log", *argv, "--no-commit"], FakeGh(), root)
        gh = FakeGh(
            searched=[("acme/shop", 768), ("acme/shop", 770), ("acme/shop", 771)],
            github_reviews={
                ("acme/shop", 768): [{"state": "APPROVED", "submitted_at": "2026-12-17T06:00:00Z"}],
                ("acme/shop", 770): [
                    {"state": "COMMENTED", "submitted_at": "2026-12-17T07:00:00Z"},
                    {"state": "CHANGES_REQUESTED", "submitted_at": "2026-12-17T08:00:00Z"},
                    {"state": "APPROVED", "submitted_at": "2026-11-30T08:00:00Z"},  # outside the range
                ],
                ("acme/shop", 771): [{"state": "COMMENTED", "submitted_at": "2026-12-17T07:00:00Z"}],
            },
        )
        code, out = run(["summary", "--json"], gh, root)
        self.assertEqual(code, 0, out)
        result = json.loads(out)
        self.assertEqual((result["pullRequests"], result["reviews"]), (3, 3))
        self.assertEqual([p["person"] for p in result["people"]], ["Maryam (maryam)", "Ali Khan (ali)"])
        maryam = {item["pr"]: item for item in result["people"][0]["reviews"]}
        self.assertTrue(maryam["acme/shop#768"]["posted"])  # in the log and on GitHub: counted once
        self.assertFalse(maryam["other/tool#5"]["posted"])
        ali = result["people"][1]["reviews"][0]
        self.assertEqual((ali["verdict"], ali["rounds"]), ("changes", 2))

    def test_summary_text_and_date_range(self):
        root = make_store(self.tmpdir)
        run(["log", "--pr", "768", "--date", "2026-12-15", "--verdict", "approve", "--no-commit"], FakeGh(), root)
        run(["log", "--pr", "770", "--date", "yesterday", "--findings", "1", "--no-commit"], FakeGh(), root)
        code, out = run(["summary", "--since", "7d", "--no-github"], FakeGh(), root)
        self.assertEqual(code, 0, out)
        self.assertIn("2026-12-11 to 2026-12-17: 2 PRs for 2 people.", out)
        self.assertIn("2026-12-16 acme/shop#770 Fix tax (1 finding, not posted)", out)
        _, today = run(["summary", "--no-github"], FakeGh(), root)
        self.assertIn("PR reviews, 2026-12-17: none.", today)

    def test_github_failure_still_reports_the_log(self):
        root = make_store(self.tmpdir)
        run(["log", "--pr", "768", "--no-commit"], FakeGh(), root)
        code, out = run(["summary"], FakeGh(fail_search=True), root)
        self.assertEqual(code, 0, out)
        self.assertIn("1 PR for 1 person.", out)
        self.assertIn("GitHub reviews skipped", out)

    def test_people_map_names_a_login(self):
        root = make_store(self.tmpdir)
        (root / "config" / "people.json").write_text(json.dumps({"Ali": "Ali from QA"}))
        run(["log", "--pr", "770", "--no-commit"], FakeGh(), root)
        _, out = run(["summary", "--no-github"], FakeGh(), root)
        self.assertIn("- Ali from QA (ali): 1", out)

    def test_logged_name_comes_from_the_profile(self):
        root = make_store(self.tmpdir)
        run(["log", "--pr", "770", "--no-commit"], FakeGh(), root)
        entry = json.loads((root / "companies/acmeco/reviews/2026-12/2026-12-17-acme-shop-770.json").read_text())
        self.assertEqual(entry["author"]["name"], "Ali Khan")

    def test_search_starts_a_day_early_for_utc(self):
        root = make_store(self.tmpdir)
        gh = FakeGh(searched=[("acme/shop", 770)], github_reviews={
            ("acme/shop", 770): [{"state": "APPROVED", "submitted_at": "2026-12-16T21:30:00Z"}],
        })
        run(["summary", "--no-github"], gh, root)
        run(["summary"], gh, root)
        search = next(call for call in gh.calls if call[:2] == ["search", "prs"])
        self.assertIn("--updated=>=2026-12-16", search)

    def test_broken_log_file_is_blocked_not_a_crash(self):
        root = make_store(self.tmpdir)
        broken = root / "personal/reviews/2026-12/2026-12-17-x-1.json"
        broken.parent.mkdir(parents=True)
        broken.write_text("{not json")
        code, out = run(["summary", "--no-github"], FakeGh(), root)
        self.assertEqual(code, 4)
        self.assertIn("is broken", out)

    def test_bad_input_is_blocked(self):
        root = make_store(self.tmpdir)
        code, out = run(["summary", "--since", "last week"], FakeGh(), root)
        self.assertEqual(code, 4)
        self.assertIn('"status": "blocked"', out)
        code, out = run(["log", "--pr", "1", "--repo", "not a repo"], FakeGh(), root)
        self.assertEqual(code, 4)


if __name__ == "__main__":
    unittest.main()
