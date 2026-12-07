"""Tests for engine/watch-ci.py with a fake `gh` and a fake clock. Run: python3 -m unittest engine/tests/test_watch_ci.py"""

import importlib.util
import json
import sys
import tempfile
import unittest
from pathlib import Path

SPEC = importlib.util.spec_from_file_location("watch_ci", Path(__file__).resolve().parent.parent / "watch-ci.py")
watch_ci = importlib.util.module_from_spec(SPEC)
sys.modules["watch_ci"] = watch_ci  # dataclasses look the module up by name
SPEC.loader.exec_module(watch_ci)

JOB = "Typecheck, lint, test and build"


def run(run_id, status, conclusion=None, started="2026-12-07T17:00:00Z", sha="aaa"):
    return {
        "id": run_id,
        "name": JOB,
        "status": status,
        "conclusion": conclusion,
        "started_at": started,
        "html_url": f"https://ci/{run_id}",
        "head_sha": sha,
    }


class FakeGh:
    """Answers `gh` calls from a script of poll steps. Each step: (pr state, head sha, check runs or an error)."""

    def __init__(self, steps, checks_fallback=None):
        self.steps = list(steps)
        self.step = None
        self.checks_fallback = checks_fallback or []
        self.calls = []

    def __call__(self, args):
        self.calls.append(args[0:2])
        if args[:2] == ["pr", "view"]:
            self.step = self.steps.pop(0) if len(self.steps) > 1 else self.steps[0]
            state, sha, _ = self.step
            if isinstance(state, Exception):
                raise state
            return json.dumps({"state": state, "headRefOid": sha})
        if args[0] == "api":
            runs = self.step[2]
            if isinstance(runs, Exception):
                raise runs
            return json.dumps({"check_runs": runs})
        if args[:2] == ["pr", "checks"]:
            return json.dumps(self.checks_fallback)
        raise AssertionError(f"unexpected gh call {args}")


class FakeTime:
    def __init__(self):
        self.now = 0.0

    def clock(self):
        return self.now

    def sleep(self, seconds):
        self.now += seconds


def watch(steps, checks_fallback=None, **settings):
    gh = FakeGh(steps, checks_fallback)
    fake = FakeTime()
    lines = []
    verdict, result = watch_ci.watch(
        watch_ci.GitHub("marzigo/marzigo", gh),
        641,
        JOB,
        watch_ci.Settings(interval=30, **settings),
        clock=fake.clock,
        sleep=fake.sleep,
        log=lines.append,
    )
    return verdict, result, lines, gh


class WatchTests(unittest.TestCase):
    def test_passes_when_the_job_succeeds(self):
        verdict, result, lines, _ = watch(
            [("OPEN", "aaa", [run(1, "in_progress")]), ("OPEN", "aaa", [run(1, "completed", "success")])]
        )
        self.assertEqual(verdict, watch_ci.Verdict.PASS)
        self.assertEqual(result.run_url, "https://ci/1")
        self.assertEqual(len(lines), 1)

    def test_fails_when_the_job_fails(self):
        verdict, _, _, _ = watch([("OPEN", "aaa", [run(1, "completed", "failure")])])
        self.assertEqual(verdict, watch_ci.Verdict.FAIL)

    def test_a_rerun_after_a_cancel_is_followed_to_its_end(self):
        cancelled = run(1, "completed", "cancelled", started="2026-12-07T17:00:00Z")
        rerun = run(2, "in_progress", started="2026-12-07T17:05:00Z")
        verdict, result, _, _ = watch(
            [
                ("OPEN", "aaa", [cancelled]),
                ("OPEN", "aaa", [cancelled, rerun]),
                ("OPEN", "aaa", [cancelled, run(2, "completed", "success", started="2026-12-07T17:05:00Z")]),
            ]
        )
        self.assertEqual(verdict, watch_ci.Verdict.PASS)
        self.assertEqual(result.run_url, "https://ci/2")

    def test_a_cancel_with_no_rerun_ends_after_the_grace_period(self):
        verdict, _, _, _ = watch([("OPEN", "aaa", [run(1, "completed", "cancelled")])], cancel_grace=90)
        self.assertEqual(verdict, watch_ci.Verdict.CANCELLED)

    def test_a_new_push_re_pins_the_watch_to_the_new_head(self):
        verdict, result, lines, _ = watch(
            [
                ("OPEN", "aaa", [run(1, "in_progress", sha="aaa")]),
                ("OPEN", "bbb", [run(2, "completed", "success", sha="bbb")]),
            ]
        )
        self.assertEqual(verdict, watch_ci.Verdict.PASS)
        self.assertEqual(result.sha, "bbb")
        self.assertTrue(any("new head bbb" in line for line in lines))

    def test_ignores_runs_for_another_commit(self):
        verdict, _, _, _ = watch([("OPEN", "aaa", [run(1, "completed", "success", sha="old")])], appear_timeout=60)
        self.assertEqual(verdict, watch_ci.Verdict.MISSING)

    def test_a_skipped_job_counts_as_missing(self):
        verdict, _, _, _ = watch([("OPEN", "aaa", [run(1, "completed", "skipped")])])
        self.assertEqual(verdict, watch_ci.Verdict.MISSING)

    def test_stops_when_the_pr_is_merged(self):
        verdict, result, _, _ = watch([("MERGED", "aaa", [])])
        self.assertEqual(verdict, watch_ci.Verdict.CLOSED)
        self.assertEqual(result.detail, "PR is merged")

    def test_times_out_on_a_job_that_never_ends(self):
        verdict, _, _, _ = watch([("OPEN", "aaa", [run(1, "in_progress")])], timeout=600)
        self.assertEqual(verdict, watch_ci.Verdict.TIMEOUT)

    def test_falls_back_to_pr_checks_when_the_api_fails(self):
        fallback = [{"name": JOB, "bucket": "pass", "startedAt": "2026-12-07T17:00:00Z", "link": "https://ci/9"}]
        verdict, result, _, gh = watch([("OPEN", "aaa", watch_ci.GhError("HTTP 502"))], checks_fallback=fallback)
        self.assertEqual(verdict, watch_ci.Verdict.PASS)
        self.assertEqual(result.run_url, "https://ci/9")
        self.assertIn(["pr", "checks"], gh.calls)

    def test_recovers_from_a_gh_error_and_gives_up_after_too_many(self):
        down = watch_ci.GhError("could not resolve host")
        verdict, _, _, _ = watch(
            [(down, "aaa", []), ("OPEN", "aaa", [run(1, "completed", "success")])], max_errors=3
        )
        self.assertEqual(verdict, watch_ci.Verdict.PASS)
        verdict, result, _, _ = watch([(down, "aaa", [])], max_errors=3)
        self.assertEqual(verdict, watch_ci.Verdict.ERROR)
        self.assertIn("3 times", result.detail)


class ConfigTests(unittest.TestCase):
    def test_reads_the_default_job_by_lowercase_repository(self):
        with tempfile.TemporaryDirectory() as folder:
            path = Path(folder) / "ci-watch.json"
            path.write_text(json.dumps({"repos": {"marzigo/marzigo": {"job": JOB}}}))
            self.assertEqual(watch_ci.default_job("Marzigo/Marzigo", path), JOB)
            self.assertIsNone(watch_ci.default_job("other/repo", path))
            self.assertIsNone(watch_ci.default_job("marzigo/marzigo", Path(folder) / "missing.json"))

    def test_the_shipped_config_names_the_marzigo_check_job(self):
        self.assertEqual(watch_ci.default_job("marzigo/marzigo"), JOB)


if __name__ == "__main__":
    unittest.main()
