#!/usr/bin/env python3
"""Wait for one required CI job on a pull request and report how it ended.

Agents use this instead of hand-written polling loops. It follows the PR's current head commit, so a new push
re-pins the watch. It reads the job's check runs from the GitHub API and falls back to `gh pr checks` when the
API call fails. A cancelled run waits a short grace period for its rerun. Repeated `gh` errors back off before
the watcher gives up.

Usage:
    watch-ci.py --pr 641 [--repo owner/name] [--job "Typecheck, lint, test and build"]

With no --repo, `gh` reads the repository of the current folder. With no --job, the job comes from
config/ci-watch.json for that repository. The last line printed is one JSON object with the verdict.

Exit codes:
    0 pass        the job succeeded on the PR's head commit
    1 fail        the job failed, timed out or needs action
    2 cancelled   the job was cancelled and no rerun started within the grace period
    3 timeout     the job was still running when --timeout ran out
    4 error       `gh` kept failing (auth, network, rate limit)
    5 closed      the PR was merged or closed while waiting
    6 missing     the job never appeared on the head commit, or it was skipped
"""

from __future__ import annotations

import argparse
import json
import subprocess
import sys
import time
from dataclasses import asdict, dataclass
from datetime import datetime
from enum import Enum
from pathlib import Path
from typing import Callable, Optional, Sequence

CONFIG_PATH = Path(__file__).resolve().parent.parent / "config" / "ci-watch.json"


class Verdict(Enum):
    PASS = 0
    FAIL = 1
    CANCELLED = 2
    TIMEOUT = 3
    ERROR = 4
    CLOSED = 5
    MISSING = 6


@dataclass(frozen=True)
class CheckRun:
    """One run of the watched job on one commit."""

    id: str
    status: str  # queued, in_progress or completed
    conclusion: Optional[str]  # success, failure, cancelled, skipped, timed_out, ... once completed
    started_at: str
    url: str


@dataclass(frozen=True)
class PullRequest:
    state: str  # OPEN, MERGED or CLOSED
    head_sha: str


# Completed conclusions and the verdict each one ends the watch with. `cancelled` is handled on its own, because
# a newer push or a rerun often cancels a run and starts another.
FINAL_CONCLUSIONS = {
    "success": Verdict.PASS,
    "failure": Verdict.FAIL,
    "timed_out": Verdict.FAIL,
    "action_required": Verdict.FAIL,
    "startup_failure": Verdict.FAIL,
    "stale": Verdict.FAIL,
    "neutral": Verdict.MISSING,
    "skipped": Verdict.MISSING,
}

# `gh pr checks` buckets, mapped to the API's status and conclusion, for the fallback source.
BUCKETS = {
    "pass": ("completed", "success"),
    "fail": ("completed", "failure"),
    "cancel": ("completed", "cancelled"),
    "skipping": ("completed", "skipped"),
    "pending": ("in_progress", None),
}


class GhError(RuntimeError):
    """A `gh` call failed or returned something this script cannot read."""


def run_gh(args: Sequence[str]) -> str:
    result = subprocess.run(["gh", *args], capture_output=True, text=True, timeout=60)
    if result.returncode != 0:
        raise GhError(result.stderr.strip() or f"gh exited with {result.returncode}")
    return result.stdout


def latest(runs: Sequence[CheckRun]) -> Optional[CheckRun]:
    """The newest run by start time, then id, so a rerun wins over the run it replaced."""
    return max(runs, key=lambda run: (run.started_at, run.id), default=None)


class GitHub:
    """The few reads the watcher needs, each with one place that parses `gh` output."""

    def __init__(self, repo: str, gh: Callable[[Sequence[str]], str] = run_gh):
        self.repo = repo
        self.gh = gh

    def pull_request(self, pr: int) -> PullRequest:
        data = json.loads(self.gh(["pr", "view", str(pr), "--repo", self.repo, "--json", "state,headRefOid"]))
        return PullRequest(state=data["state"], head_sha=data["headRefOid"])

    def runs_from_api(self, sha: str, job: str) -> list[CheckRun]:
        path = f"repos/{self.repo}/commits/{sha}/check-runs"
        data = json.loads(self.gh(["api", "-X", "GET", path, "-f", f"check_name={job}", "-f", "filter=all"]))
        return [
            CheckRun(
                id=str(run["id"]),
                status=run["status"],
                conclusion=run.get("conclusion"),
                started_at=run.get("started_at") or "",
                url=run.get("html_url") or "",
            )
            for run in data.get("check_runs", [])
            if run.get("name") == job and run.get("head_sha", sha) == sha
        ]

    def runs_from_pr_checks(self, pr: int, job: str) -> list[CheckRun]:
        """Fallback: the PR's checks page. It shows the latest run per job on the head commit only."""
        fields = "name,bucket,startedAt,link"
        data = json.loads(self.gh(["pr", "checks", str(pr), "--repo", self.repo, "--json", fields]))
        runs = []
        for check in data:
            if check.get("name") != job or check.get("bucket") not in BUCKETS:
                continue
            status, conclusion = BUCKETS[check["bucket"]]
            link = check.get("link") or ""
            runs.append(CheckRun(link, status, conclusion, check.get("startedAt") or "", link))
        return runs

    def runs(self, pr: int, sha: str, job: str) -> tuple[list[CheckRun], str]:
        try:
            return self.runs_from_api(sha, job), "api"
        except (GhError, KeyError, ValueError):
            return self.runs_from_pr_checks(pr, job), "pr checks"


@dataclass
class Settings:
    interval: float = 30
    timeout: float = 90 * 60
    appear_timeout: float = 10 * 60
    cancel_grace: float = 90
    max_errors: int = 5


@dataclass
class Result:
    verdict: str
    pr: int
    repo: str
    job: str
    sha: str
    run_url: str
    detail: str


def watch(
    github: GitHub,
    pr: int,
    job: str,
    settings: Settings,
    clock: Callable[[], float] = time.monotonic,
    sleep: Callable[[float], None] = time.sleep,
    log: Callable[[str], None] = print,
) -> tuple[Verdict, Result]:
    started = clock()
    sha = ""
    run_url = ""
    errors = 0
    last_line = ""
    head_seen_at = started
    cancelled_at: Optional[float] = None

    def finish(verdict: Verdict, detail: str) -> tuple[Verdict, Result]:
        return verdict, Result(verdict.name.lower(), pr, github.repo, job, sha, run_url, detail)

    def note(line: str) -> None:
        nonlocal last_line
        if line != last_line:
            log(f"[{datetime.now():%H:%M:%S}] {line}")
            last_line = line

    while True:
        now = clock()
        if now - started > settings.timeout:
            return finish(Verdict.TIMEOUT, f"still not finished after {settings.timeout / 60:.0f} min")
        try:
            pull = github.pull_request(pr)
            if pull.state != "OPEN":
                return finish(Verdict.CLOSED, f"PR is {pull.state.lower()}")
            if pull.head_sha != sha:
                if sha:
                    note(f"new head {pull.head_sha[:9]}, watching its run")
                sha, head_seen_at, cancelled_at = pull.head_sha, now, None
            runs, source = github.runs(pr, sha, job)
            errors = 0
        except (GhError, KeyError, ValueError, subprocess.TimeoutExpired) as error:
            errors += 1
            if errors >= settings.max_errors:
                return finish(Verdict.ERROR, f"gh failed {errors} times in a row: {error}")
            backoff = min(settings.interval * 2**errors, 300)
            note(f"gh error ({errors}/{settings.max_errors}), retrying in {backoff:.0f} s: {error}")
            sleep(backoff)
            continue

        run = latest(runs)
        if run is None:
            if now - head_seen_at > settings.appear_timeout:
                return finish(Verdict.MISSING, f"no '{job}' run on {sha[:9]}")
            note(f"waiting for '{job}' to start on {sha[:9]}")
        else:
            run_url = run.url
            if run.status != "completed":
                cancelled_at = None
                note(f"{run.status} on {sha[:9]} (via {source}) {run.url}")
            elif run.conclusion == "cancelled":
                cancelled_at = cancelled_at if cancelled_at is not None else now
                if now - cancelled_at > settings.cancel_grace:
                    return finish(Verdict.CANCELLED, "cancelled and no rerun started")
                note(f"cancelled on {sha[:9]}, waiting {settings.cancel_grace:.0f} s for a rerun")
            else:
                verdict = FINAL_CONCLUSIONS.get(run.conclusion or "", Verdict.FAIL)
                return finish(verdict, f"conclusion {run.conclusion}")
        sleep(settings.interval)


def default_job(repo: str, config_path: Path = CONFIG_PATH) -> Optional[str]:
    try:
        config = json.loads(config_path.read_text())
    except (OSError, ValueError):
        return None
    entry = config.get("repos", {}).get(repo.lower())
    return entry.get("job") if isinstance(entry, dict) else None


def main(argv: Optional[Sequence[str]] = None) -> int:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--pr", type=int, required=True, help="pull request number")
    parser.add_argument("--repo", help="owner/name; default: the repository of the current folder")
    parser.add_argument("--job", help="check run name; default: config/ci-watch.json for the repository")
    parser.add_argument("--interval", type=float, default=30, help="seconds between polls (default 30)")
    parser.add_argument("--timeout", type=float, default=90, help="minutes before giving up (default 90)")
    parser.add_argument("--appear-timeout", type=float, default=10, help="minutes to wait for the job to start")
    args = parser.parse_args(argv)

    try:
        repo = args.repo or json.loads(run_gh(["repo", "view", "--json", "nameWithOwner"]))["nameWithOwner"]
    except (GhError, KeyError, ValueError) as error:
        print(f"Could not tell the repository. Pass --repo owner/name. ({error})", file=sys.stderr)
        return Verdict.ERROR.value
    job = args.job or default_job(repo)
    if not job:
        print(f"No job for {repo}. Pass --job, or add it to {CONFIG_PATH}.", file=sys.stderr)
        return Verdict.ERROR.value

    settings = Settings(interval=args.interval, timeout=args.timeout * 60, appear_timeout=args.appear_timeout * 60)
    print(f"Watching '{job}' on {repo}#{args.pr}", flush=True)
    verdict, result = watch(GitHub(repo), args.pr, job, settings, log=lambda line: print(line, flush=True))
    print(json.dumps(asdict(result)), flush=True)
    return verdict.value


if __name__ == "__main__":
    sys.exit(main())
