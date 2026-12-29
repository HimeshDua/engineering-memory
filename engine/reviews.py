#!/usr/bin/env python3
"""Count the pull requests the owner reviewed, per author, for the daily summary.

Two sources, merged:
  1. The review log in the store. An agent runs `log` after every review it does for the owner, posted or not.
     Most reviews run in chat and never reach GitHub, so this is the main source.
  2. GitHub: reviews the owner posted on a PR (`gh search prs --reviewed-by=@me`).

One review is one PR on one day. Reviewing the same PR again that day adds a round to the same entry.
The owner's own PRs are not counted.

Usage:
    reviews.py log --pr 768 [--repo owner/name] [--verdict approve|changes|comment] [--findings 3] [--posted]
                   [--note "one line"] [--date 2026-12-17] [--no-commit]
    reviews.py summary [--since today|yesterday|7d|2026-12-01] [--until 2026-12-17] [--no-github] [--json]

With no --repo, `gh` reads the repository of the current folder. `log` commits and pushes only its own file,
like the engineering-memory `commit` verb. Log files live in companies/<company>/reviews/<YYYY-MM>/ when the
repository is registered, and in personal/reviews/<YYYY-MM>/ when it is not. The optional config/people.json
maps a GitHub login to the name the summary shows.
"""

from __future__ import annotations

import argparse
import json
import re
import subprocess
import sys
import time
from dataclasses import dataclass, field
from datetime import date, datetime, timedelta
from pathlib import Path
from typing import Callable, Optional, Sequence

STORE_ROOT = Path(__file__).resolve().parent.parent
VERDICTS = ("approve", "changes", "comment")
GITHUB_STATES = {"APPROVED": "approve", "CHANGES_REQUESTED": "changes", "COMMENTED": "comment"}

Runner = Callable[[Sequence[str]], str]


class ReviewError(Exception):
    pass


def run_gh(args: Sequence[str]) -> str:
    result = subprocess.run(["gh", *args], capture_output=True, text=True, timeout=60)
    if result.returncode != 0:
        raise ReviewError(f"gh {' '.join(args[:2])} failed: {result.stderr.strip()}")
    return result.stdout


def run_git(root: Path, args: Sequence[str]) -> subprocess.CompletedProcess:
    return subprocess.run(["git", "-C", str(root), *args], capture_output=True, text=True, timeout=120)


# ---------- dates ----------


def parse_day(value: str, today: date) -> date:
    text = value.strip().lower()
    if text == "today":
        return today
    if text == "yesterday":
        return today - timedelta(days=1)
    match = re.fullmatch(r"(\d+)d", text)
    if match:
        # "7d" means the last 7 days, today included.
        return today - timedelta(days=int(match.group(1)) - 1)
    try:
        return date.fromisoformat(text)
    except ValueError as error:
        raise ReviewError(f"Unknown date '{value}'. Use today, yesterday, 7d or YYYY-MM-DD.") from error


def local_day(timestamp: str) -> date:
    """GitHub gives UTC; the daily summary counts by the owner's local day."""
    return datetime.fromisoformat(timestamp.replace("Z", "+00:00")).astimezone().date()


# ---------- store layout ----------


def company_for_repo(root: Path, repo: str) -> Optional[str]:
    registry = json.loads((root / "config" / "registry.json").read_text(encoding="utf-8"))
    key = "github.com/" + repo.lower()
    for project in registry.get("projects", []):
        if str(project.get("repositoryKey", "")).lower() == key and project.get("status") == "active":
            return str(project["companyId"])
    return None


def review_dirs(root: Path) -> list[Path]:
    dirs = [root / "personal" / "reviews"]
    companies = root / "companies"
    if companies.is_dir():
        dirs += sorted(path / "reviews" for path in companies.iterdir() if path.is_dir())
    return [path for path in dirs if path.is_dir()]


def entry_path(root: Path, repo: str, number: int, day: date) -> Path:
    company = company_for_repo(root, repo)
    base = root / "companies" / company / "reviews" if company else root / "personal" / "reviews"
    slug = repo.replace("/", "-").lower()
    return base / day.strftime("%Y-%m") / f"{day.isoformat()}-{slug}-{number}.json"


# ---------- log ----------


def user_name(login: str, gh: Runner) -> str:
    """`gh pr view` leaves the author's name empty, so read it from the user's profile."""
    if not login:
        return ""
    try:
        return gh(["api", f"users/{login}", "--jq", ".name // empty"]).strip()
    except ReviewError:
        return ""


def resolve_repo(repo: Optional[str], gh: Runner) -> str:
    if repo:
        if not re.fullmatch(r"[\w.-]+/[\w.-]+", repo):
            raise ReviewError(f"--repo must look like owner/name, got '{repo}'.")
        return repo
    return gh(["repo", "view", "--json", "nameWithOwner", "--jq", ".nameWithOwner"]).strip()


def log_review(
    root: Path,
    repo: Optional[str],
    number: int,
    day: date,
    verdict: Optional[str],
    findings: Optional[int],
    posted: bool,
    note: Optional[str],
    gh: Runner = run_gh,
) -> tuple[Path, dict]:
    repo = resolve_repo(repo, gh)
    pr = json.loads(gh(["pr", "view", str(number), "--repo", repo, "--json", "title,url,author"]))
    path = entry_path(root, repo, number, day)
    if path.exists():
        entry = json.loads(path.read_text(encoding="utf-8"))
        entry["rounds"] = int(entry.get("rounds", 1)) + 1
    else:
        entry = {"schemaVersion": 1, "repo": repo, "number": number, "reviewedOn": day.isoformat(), "rounds": 1}
    entry["title"] = pr.get("title", "")
    entry["url"] = pr.get("url", "")
    author = pr.get("author") or {}
    login = author.get("login", "")
    entry["author"] = {"login": login, "name": author.get("name") or user_name(login, gh)}
    if verdict:
        entry["verdict"] = verdict
    if findings is not None:
        entry["findings"] = findings
    entry["posted"] = bool(posted or entry.get("posted", False))
    if note:
        entry["note"] = " ".join(note.split())
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(entry, indent=2) + "\n", encoding="utf-8")
    return path, entry


def commit_and_push(root: Path, path: Path | Sequence[Path], message: str) -> str:
    """Commit only this file (or these files), then push. Returns 'yes' or 'no' (no upstream). Mirrors the CLI commit verb."""
    paths = [path] if isinstance(path, Path) else path
    relative = [str(one.relative_to(root)) for one in paths]
    for args in (["add", "--", *relative], ["commit", "-q", "-m", message, "--", *relative]):
        result = run_git(root, args)
        for _ in range(10):
            # Another session is committing its own record. It is done in a moment.
            if result.returncode == 0 or "index.lock" not in result.stderr:
                break
            time.sleep(0.5)
            result = run_git(root, args)
        if result.returncode != 0:
            raise ReviewError(f"git {args[0]} failed: {(result.stderr + result.stdout).strip()}")
    if run_git(root, ["rev-parse", "--abbrev-ref", "--symbolic-full-name", "@{u}"]).returncode != 0:
        return "no"
    if run_git(root, ["push", "-q"]).returncode == 0:
        return "yes"
    pull = run_git(root, ["pull", "--rebase", "--autostash", "-q"])
    if pull.returncode != 0:
        raise ReviewError("store-push-failed: push was rejected and the rebase failed: " + pull.stderr.strip())
    unmerged = run_git(root, ["diff", "--name-only", "--diff-filter=U"]).stdout.strip()
    if unmerged or re.search(r"(?i)autostash.*conflict", pull.stderr + pull.stdout):
        raise ReviewError("store-autostash-conflict: other sessions' edits came back with conflicts; they are in git stash.")
    push = run_git(root, ["push", "-q"])
    if push.returncode != 0:
        raise ReviewError("store-push-failed: " + push.stderr.strip())
    return "yes"


# ---------- summary ----------


@dataclass
class Review:
    repo: str
    number: int
    day: date
    author_login: str
    author_name: str = ""
    title: str = ""
    url: str = ""
    verdict: str = ""
    findings: Optional[int] = None
    rounds: int = 1
    sources: set = field(default_factory=set)

    @property
    def key(self) -> tuple:
        return (self.repo.lower(), self.number, self.day)

    def ref(self) -> str:
        return f"{self.repo}#{self.number}"


def read_logged(root: Path, since: date, until: date) -> list[Review]:
    reviews = []
    for base in review_dirs(root):
        for path in sorted(base.glob("*/*.json")):
            try:
                entry = json.loads(path.read_text(encoding="utf-8"))
                day = date.fromisoformat(entry["reviewedOn"])
                int(entry["number"]), entry["repo"]
            except (ValueError, KeyError, TypeError) as error:
                raise ReviewError(f"Review log {path.relative_to(root)} is broken: {error}. Fix or remove it.") from error
            if not since <= day <= until:
                continue
            author = entry.get("author") or {}
            reviews.append(
                Review(
                    repo=entry["repo"],
                    number=int(entry["number"]),
                    day=day,
                    author_login=author.get("login", ""),
                    author_name=author.get("name", ""),
                    title=entry.get("title", ""),
                    url=entry.get("url", ""),
                    verdict=entry.get("verdict", ""),
                    findings=entry.get("findings"),
                    rounds=int(entry.get("rounds", 1)),
                    sources={"github", "log"} if entry.get("posted") else {"log"},
                )
            )
    return reviews


def read_github(me: str, since: date, until: date, gh: Runner = run_gh) -> list[Review]:
    # A PR reviewed on a day was last updated on or after that day. GitHub compares UTC dates, and a local
    # morning east of UTC is still the day before in UTC, so search one day earlier; the day filter below trims it.
    found = json.loads(
        gh([
            "search", "prs", "--reviewed-by=@me", f"--updated=>={(since - timedelta(days=1)).isoformat()}", "--limit", "200",
            "--json", "repository,number,title,url,author",
        ])
    )
    reviews = []
    names: dict[str, str] = {}
    for pr in found:
        repo = pr["repository"]["nameWithOwner"]
        login = (pr.get("author") or {}).get("login", "")
        if login not in names:
            names[login] = user_name(login, gh)
        # One JSON object per line, so paginated pages join cleanly.
        output = gh(["api", "--paginate", f"repos/{repo}/pulls/{pr['number']}/reviews",
                     "--jq", f'.[] | select(.user.login == "{me}") | {{state, submitted_at}}'])
        submitted = [json.loads(line) for line in output.splitlines() if line.strip()]
        by_day: dict[date, list[str]] = {}
        for item in submitted:
            if not item.get("submitted_at"):
                continue
            day = local_day(item["submitted_at"])
            if since <= day <= until:
                by_day.setdefault(day, []).append(item.get("state", ""))
        for day, states in by_day.items():
            verdict = next((GITHUB_STATES[s] for s in ("CHANGES_REQUESTED", "APPROVED") if s in states), "comment")
            reviews.append(
                Review(
                    repo=repo,
                    number=int(pr["number"]),
                    day=day,
                    author_login=login,
                    author_name=names.get(login, ""),
                    title=pr.get("title", ""),
                    url=pr.get("url", ""),
                    verdict=verdict,
                    rounds=len(states),
                    sources={"github"},
                )
            )
    return reviews


def load_people(root: Path) -> dict[str, str]:
    """Optional config/people.json maps a GitHub login to the name the summary shows: {"Maryam14-git": "Maryam"}."""
    path = root / "config" / "people.json"
    if not path.is_file():
        return {}
    return {str(k).lower(): str(v) for k, v in json.loads(path.read_text(encoding="utf-8")).items()}


def merge(logged: list[Review], github: list[Review], me: str) -> list[Review]:
    merged: dict[tuple, Review] = {}
    for review in logged + github:
        if me and review.author_login.lower() == me.lower():
            continue
        existing = merged.get(review.key)
        if existing is None:
            merged[review.key] = review
            continue
        existing.sources |= review.sources
        existing.author_name = existing.author_name or review.author_name
        existing.verdict = existing.verdict or review.verdict
        existing.rounds = max(existing.rounds, review.rounds)
    return sorted(merged.values(), key=lambda r: (r.day, r.repo, r.number))


def person_label(review: Review) -> str:
    if review.author_name and review.author_name != review.author_login:
        return f"{review.author_name} ({review.author_login})"
    return review.author_login or "unknown"


def build_summary(reviews: list[Review], since: date, until: date) -> dict:
    people: dict[str, dict] = {}
    for review in reviews:
        person = people.setdefault(review.author_login.lower(), {"person": person_label(review), "reviews": []})
        person["reviews"].append(
            {
                "pr": review.ref(),
                "title": review.title,
                "url": review.url,
                "day": review.day.isoformat(),
                "verdict": review.verdict,
                "findings": review.findings,
                "rounds": review.rounds,
                "posted": "github" in review.sources,
            }
        )
    ordered = sorted(people.values(), key=lambda p: (-len(p["reviews"]), p["person"].lower()))
    for person in ordered:
        person["count"] = len(person["reviews"])
    return {
        "since": since.isoformat(),
        "until": until.isoformat(),
        "reviews": len(reviews),
        "pullRequests": len({(r.repo.lower(), r.number) for r in reviews}),
        "people": ordered,
    }


def format_summary(summary: dict) -> str:
    period = summary["since"] if summary["since"] == summary["until"] else f"{summary['since']} to {summary['until']}"
    count, people = summary["pullRequests"], len(summary["people"])
    if count == 0:
        return f"PR reviews, {period}: none."
    lines = [f"PR reviews, {period}: {count} PR{'s' if count != 1 else ''} for {people} {'people' if people != 1 else 'person'}."]
    for person in summary["people"]:
        lines.append(f"- {person['person']}: {person['count']}")
        for item in person["reviews"]:
            details = [item["verdict"]] if item["verdict"] else []
            if item["findings"] is not None:
                details.append(f"{item['findings']} finding{'s' if item['findings'] != 1 else ''}")
            if item["rounds"] > 1:
                details.append(f"{item['rounds']} rounds")
            details.append("posted" if item["posted"] else "not posted")
            day = "" if summary["since"] == summary["until"] else f"{item['day']} "
            lines.append(f"  - {day}{item['pr']} {item['title']} ({', '.join(details)})")
    return "\n".join(lines)


# ---------- CLI ----------


def main(argv: Optional[Sequence[str]] = None, gh: Runner = run_gh, root: Path = STORE_ROOT, today: Optional[date] = None) -> int:
    parser = argparse.ArgumentParser(description="Count the PRs the owner reviewed, per author.")
    sub = parser.add_subparsers(dest="command", required=True)
    log = sub.add_parser("log", help="Record one review of a PR")
    log.add_argument("--pr", type=int, required=True)
    log.add_argument("--repo")
    log.add_argument("--verdict", choices=VERDICTS)
    log.add_argument("--findings", type=int)
    log.add_argument("--posted", action="store_true", help="The review was also posted on GitHub")
    log.add_argument("--note")
    log.add_argument("--date", default="today")
    log.add_argument("--no-commit", action="store_true")
    summary = sub.add_parser("summary", help="Count reviews per author")
    summary.add_argument("--since", default="today")
    summary.add_argument("--until", default="today")
    summary.add_argument("--no-github", action="store_true")
    summary.add_argument("--json", action="store_true")
    args = parser.parse_args(argv)
    today = today or date.today()

    try:
        if args.command == "log":
            day = parse_day(args.date, today)
            path, entry = log_review(root, args.repo, args.pr, day, args.verdict, args.findings, args.posted, args.note, gh)
            ref = f"{entry['repo']}#{entry['number']}"
            print(f"Logged review of {ref} by {entry['author']['login']} on {entry['reviewedOn']} (round {entry['rounds']}).")
            pushed = "skipped" if args.no_commit else commit_and_push(root, path, f"REVIEW: {ref} by {entry['author']['login']}")
            print(json.dumps({"command": "log", "status": "ok", "pr": ref, "pushed": pushed}))
            return 0

        since, until = parse_day(args.since, today), parse_day(args.until, today)
        if since > until:
            raise ReviewError("--since is after --until.")
        github: list[Review] = []
        warning = None
        me = ""
        try:
            me = gh(["api", "user", "--jq", ".login"]).strip()
            if not args.no_github:
                github = read_github(me, since, until, gh)
        except ReviewError as error:
            warning = f"GitHub reviews skipped: {error}"
            if not me:
                warning += " Your own PRs are not excluded, because your GitHub login is unknown."
        merged = merge(read_logged(root, since, until), github, me)
        people = load_people(root)
        for review in merged:
            review.author_name = people.get(review.author_login.lower(), review.author_name)
        result = build_summary(merged, since, until)
        if warning:
            result["warning"] = warning
        print(json.dumps(result, indent=2) if args.json else format_summary(result) + (f"\n{warning}" if warning else ""))
        return 0
    except ReviewError as error:
        print(json.dumps({"command": args.command, "status": "blocked", "reason": str(error)}))
        return 4
    except (OSError, ValueError, KeyError, TypeError) as error:
        # A hand-edited log or config file, or unexpected gh output.
        reason = f"{type(error).__name__}: {error}"
        print(json.dumps({"command": args.command, "status": "blocked", "reason": reason}))
        return 4


if __name__ == "__main__":
    sys.exit(main())
