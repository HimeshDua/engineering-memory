#!/usr/bin/env python3
"""Reserve decision IDs (D1434), so two conversations or two pull requests never use one number.

The list is one small file per ID in companies/<company>/projects/<project>/decision-ids/. A file says who holds the
ID and for what: the task, branch, pull request and a one-line title. The decision itself stays in the repository,
in docs/decisions/.

The next ID is one above the highest in: this list, every branch on origin (teammates who do not use this store),
every local branch, and every worktree's files, saved in git or not. A number is never given out twice, even when
its decision is dropped. Gaps are fine.

Usage:
    decision-ids.py claim --task THECMO-400 --title "one line" [--title "a second decision"] [--branch b] [--pr 12]
    decision-ids.py claim --task THECMO-400 --title "one line" --id D1434      an ID that is already in use here
    decision-ids.py list [--all] [--grep word]
    decision-ids.py update --id D1434 [--pr 12] [--branch b] [--title t] [--task t]
    decision-ids.py release --id D1434 --reason "one line"
    decision-ids.py check                                 the decision files this branch adds; exit 1 on a clash

Add --repo-path <folder> when the current folder is not the repository. `claim`, `update` and `release` commit and
push only this list, like the engineering-memory `commit` verb.
"""

from __future__ import annotations

import argparse
import fcntl
import json
import re
import subprocess
import sys
from contextlib import contextmanager
from datetime import datetime
from pathlib import Path
from typing import Iterator, Optional, Sequence

sys.path.insert(0, str(Path(__file__).resolve().parent))
from reviews import ReviewError, commit_and_push  # noqa: E402

STORE_ROOT = Path(__file__).resolve().parent.parent
DECISIONS = "docs/decisions"
ORIGIN = "refs/remotes/origin/"
FILE_NAME = re.compile(r"D(\d+)(?:-[\w-]+)?\.md")
COMMON_WORDS = {"with", "that", "this", "from", "when", "into", "only", "never", "every", "each", "have", "its", "one",
                "marzigo", "the", "and", "for", "are", "not", "can", "has", "own"}


class IdError(Exception):
    pass


def git(repo: Path, *args: str, stdin: Optional[str] = None, ok: Sequence[int] = (0,)) -> str:
    result = subprocess.run(["git", "-C", str(repo), *args], input=stdin, capture_output=True, text=True, timeout=60)
    if result.returncode not in ok:
        raise IdError(f"git {args[0]} failed: {result.stderr.strip()}")
    return result.stdout


# ---------- where the list lives ----------


def repo_key(url: str) -> str:
    """github.com/owner/name from any remote form, including an SSH host alias such as github-personal."""
    match = re.search(r"[:/]([\w.-]+)/([\w.-]+?)(?:\.git)?/?$", url.strip())
    if not match:
        raise IdError(f"Cannot read owner/name from the remote '{url.strip()}'.")
    return f"github.com/{match.group(1)}/{match.group(2)}".lower()


def list_dir(root: Path, repo: Path) -> Path:
    key = repo_key(git(repo, "remote", "get-url", "origin"))
    registry = json.loads((root / "config" / "registry.json").read_text(encoding="utf-8"))
    for project in registry.get("projects", []):
        if str(project.get("repositoryKey", "")).lower() == key and project.get("status") == "active":
            return root / project["vaultRelativePath"] / "decision-ids"
    raise IdError(f"{key} is not registered in engineering memory, so it has no shared list.")


def read_all(folder: Path) -> dict[int, dict]:
    entries = {}
    for path in folder.glob("D*.json"):
        try:
            entries[int(path.stem[1:])] = json.loads(path.read_text(encoding="utf-8"))
        except ValueError as error:
            raise IdError(f"{path} is broken: {error}. Fix it before you take an ID.") from error
    return entries


def write(folder: Path, number: int, entry: dict, new: bool = False) -> Path:
    folder.mkdir(parents=True, exist_ok=True)
    path = folder / f"D{number}.json"
    entry["updatedAt"] = datetime.now().astimezone().isoformat(timespec="seconds")
    with path.open("x" if new else "w", encoding="utf-8") as file:
        file.write(json.dumps(entry, indent=2, ensure_ascii=False) + "\n")
    return path


@contextmanager
def locked(root: Path) -> Iterator[None]:
    """One conversation at a time picks a number. The lock goes away with the process."""
    (root / "state").mkdir(exist_ok=True)
    with (root / "state" / "decision-ids.lock").open("w") as handle:
        fcntl.flock(handle, fcntl.LOCK_EX)
        yield


# ---------- what the repository already uses ----------


def numbers(names: Sequence[str]) -> set[int]:
    return {int(m.group(1)) for name in names if (m := FILE_NAME.fullmatch(name.rsplit("/", 1)[-1]))}


def fetch(repo: Path) -> None:
    try:
        git(repo, "fetch", "origin", "--quiet")
    except (IdError, subprocess.TimeoutExpired):
        print("warning: could not fetch origin, so a branch pushed just now may be missing.", file=sys.stderr)


def ids_by_ref(repo: Path) -> dict[str, set[int]]:
    """The decision IDs on each local branch and each branch on origin. Branches that share a folder are read once."""
    refs = [r for r in git(repo, "for-each-ref", "--format=%(refname)", "refs/heads", "refs/remotes/origin").split()
            if not r.endswith("/HEAD")]
    found = git(repo, "cat-file", "--batch-check=%(objectname) %(objecttype)", stdin="".join(f"{r}:{DECISIONS}\n" for r in refs))
    trees: dict[str, set[int]] = {}
    result = {}
    for ref, line in zip(refs, found.splitlines()):
        if not line.endswith(" tree"):
            continue
        oid = line.split()[0]
        if oid not in trees:
            trees[oid] = numbers(git(repo, "ls-tree", "--name-only", oid).splitlines())
        result[ref] = trees[oid]
    return result


def ids_in_worktrees(repo: Path) -> set[int]:
    found: set[int] = set()
    for line in git(repo, "worktree", "list", "--porcelain").splitlines():
        folder = Path(line[len("worktree "):]) / DECISIONS
        if line.startswith("worktree ") and folder.is_dir():
            found |= numbers([path.name for path in folder.iterdir()])
    return found


def main_ref(repo: Path) -> str:
    head = git(repo, "symbolic-ref", "-q", "refs/remotes/origin/HEAD", ok=(0, 1)).strip()
    return head or "refs/remotes/origin/main"


def current_branch(repo: Path) -> str:
    return git(repo, "branch", "--show-current").strip()


# ---------- commands ----------


def words(title: str) -> set[str]:
    return {w for w in re.findall(r"[a-z0-9]{3,}", title.lower()) if w not in COMMON_WORDS}


def similar(title: str, entries: dict[int, dict], task: str, merged: set[int]) -> list[int]:
    """Open decisions of other tasks that share at least half of the shorter title's words, and at least two."""
    mine = words(title)
    close = []
    for number, entry in sorted(entries.items()):
        theirs = words(entry["title"])
        shared = len(mine & theirs)
        if entry["status"] == "reserved" and entry["task"] != task and number not in merged:
            if shared >= 2 and shared * 2 >= min(len(mine), len(theirs)):
                close.append(number)
    return close


def one_line(text: str, name: str) -> str:
    line = " ".join(text.split())
    if not line:
        raise IdError(f"{name} is empty.")
    return line


def parse_id(text: str) -> int:
    match = re.fullmatch(r"[dD]?(\d+)", text.strip())
    if not match:
        raise IdError(f"'{text}' is not a decision ID such as D1434.")
    return int(match.group(1))


def describe(number: int, entry: dict) -> str:
    pr = f"PR {entry['pr']}" if entry.get("pr") else "no PR yet"
    return f"D{number}  {entry['task']}  {entry.get('branch') or 'no branch yet'}  {pr}  {entry['title']}"


def claim(root: Path, repo: Path, task: str, titles: Sequence[str], branch: Optional[str], pr: Optional[int],
          wanted: Optional[str]) -> list[int]:
    titles = [one_line(t, "--title") for t in titles]
    task = one_line(task, "--task")
    if wanted and len(titles) != 1:
        raise IdError("--id takes one --title.")
    folder = list_dir(root, repo)
    main = main_ref(repo)
    if branch is None and current_branch(repo) != main.rsplit("/", 1)[-1]:
        branch = current_branch(repo)
    entries = read_all(folder)
    by_ref = ids_by_ref(repo)
    merged = by_ref.get(main, set())
    if wanted:
        first = parse_id(wanted)
        if first in entries:
            raise IdError(f"D{first} is taken: {describe(first, entries[first])}")
    else:
        first = max({0, *entries, *ids_in_worktrees(repo), *(n for ids in by_ref.values() for n in ids)}) + 1
    given = []
    for number, title in enumerate(titles, first):
        for other in similar(title, entries, task, merged):
            print(f"similar: {describe(other, entries[other])}")
        entry = {"schemaVersion": 1, "id": f"D{number}", "title": title, "task": task, "branch": branch or None,
                 "pr": pr, "status": "reserved", "claimedAt": datetime.now().astimezone().isoformat(timespec="seconds")}
        write(folder, number, entry, new=True)
        given.append(number)
        print(describe(number, entry))
    return given


def change(root: Path, repo: Path, text: str, **fields: object) -> int:
    number = parse_id(text)
    folder = list_dir(root, repo)
    entries = read_all(folder)
    if number not in entries:
        raise IdError(f"D{number} is not in the list. Reserve it with: claim --id D{number} --task ... --title ...")
    entry = entries[number]
    entry.update({key: value for key, value in fields.items() if value is not None})
    write(folder, number, entry)
    print(describe(number, entry) + ("  released" if entry["status"] == "released" else ""))
    return number


def show(root: Path, repo: Path, everything: bool, grep: Optional[str]) -> None:
    entries = read_all(list_dir(root, repo))
    merged = ids_by_ref(repo).get(main_ref(repo), set())
    count = 0
    for number, entry in sorted(entries.items()):
        state = "released" if entry["status"] == "released" else "merged" if number in merged else "open"
        line = f"{state:9}{describe(number, entry)}"
        if (everything or state == "open") and (not grep or grep.lower() in line.lower()):
            print(line)
            count += 1
    print(f"{count} shown.")


def identity(text: str) -> str:
    """What makes two files the same decision: the date, task and branch after the ID, or else the whole first line.
    The text after it may differ, as on a branch stacked on an older copy."""
    first = next((line.strip() for line in text.splitlines() if line.strip()), "")
    head = re.match(r"\*\*D\d+\*\*\s*\(([^)]*)\)", first)
    return head.group(1) if head else first


def identity_on(repo: Path, ref: str, number: int) -> Optional[str]:
    for path in git(repo, "ls-tree", "--name-only", "--full-tree", ref, f"{DECISIONS}/").splitlines():
        if numbers([path]) == {number}:
            return identity(git(repo, "show", f"{ref}:{path}"))
    return None


def deleted_on_origin(repo: Path, refs: Sequence[str]) -> set[str]:
    """Copies of branches that origin no longer has. They are skipped here, never deleted."""
    try:
        live = {line.split("refs/heads/", 1)[1] for line in git(repo, "ls-remote", "--heads", "origin").splitlines()}
    except (IdError, subprocess.TimeoutExpired):
        return set()
    return {ref for ref in refs if ref.startswith(ORIGIN) and ref[len(ORIGIN):] not in live}


def decisions_here(repo: Path, main: str) -> dict[int, str]:
    """The decision files in this worktree that main does not have in the same words, saved in git or not."""
    top = Path(git(repo, "rev-parse", "--show-toplevel").strip())
    names = git(repo, "diff", "--name-only", "--no-renames", main, "--", f":/{DECISIONS}").splitlines()
    names += git(repo, "ls-files", "--others", "--exclude-standard", "--full-name", "--", f":/{DECISIONS}").splitlines()
    return {number: identity((top / name).read_text(encoding="utf-8"))
            for name in names if (top / name).is_file() for number in numbers([name])}


def check(root: Path, repo: Path) -> list[str]:
    """Problems with the decision IDs this branch adds. A branch stacked on another one shares its decisions."""
    entries = read_all(list_dir(root, repo))
    fetch(repo)
    main, branch = main_ref(repo), current_branch(repo)
    base = main.rsplit("/", 1)[-1]
    by_ref = ids_by_ref(repo)
    for ref in deleted_on_origin(repo, list(by_ref)):
        del by_ref[ref]
    problems = []
    for number, mine in sorted(decisions_here(repo, main).items()):
        if number in by_ref.get(main, set()):
            if identity_on(repo, main, number) != mine:
                problems.append(f"D{number} is another decision on {base}, and {base} keeps it. Claim a new ID and rename yours.")
            continue
        others = [ref for ref, ids in by_ref.items() if number in ids and ref not in (f"refs/heads/{branch}", ORIGIN + branch)]
        same = {ref: identity_on(repo, ref, number) == mine for ref in others}
        clashes = sorted({ref.removeprefix(ORIGIN).removeprefix("refs/heads/") for ref in others if not same[ref]})
        if clashes:
            problems.append(f"D{number} is another decision on {', '.join(clashes[:3])}. The one that holds it in the list keeps it.")
        entry = entries.get(number)
        if entry is None:
            problems.append(f"D{number} is not reserved. If it is yours: claim --id D{number} --task ... --title ...")
        elif entry["status"] == "released":
            problems.append(f"D{number} was released. Claim a new ID.")
        elif (holder := entry.get("branch")) and holder != branch:
            if not any(same.get(ref) for ref in (f"refs/heads/{holder}", ORIGIN + holder)):
                problems.append(f"D{number} is held by {describe(number, entry)}. If that is this work: update --id D{number} --branch {branch or '...'}")
    return problems


def main(argv: Optional[Sequence[str]] = None, root: Path = STORE_ROOT) -> int:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    common = argparse.ArgumentParser(add_help=False)
    common.add_argument("--repo-path", type=Path, default=Path.cwd())
    saves = argparse.ArgumentParser(add_help=False)
    saves.add_argument("--no-commit", action="store_true")
    commands = parser.add_subparsers(dest="command", required=True)
    one = commands.add_parser("claim", parents=[common, saves])
    one.add_argument("--task", required=True)
    one.add_argument("--title", required=True, action="append")
    one.add_argument("--branch")
    one.add_argument("--pr", type=int)
    one.add_argument("--id")
    one = commands.add_parser("list", parents=[common])
    one.add_argument("--all", action="store_true")
    one.add_argument("--grep")
    one = commands.add_parser("update", parents=[common, saves])
    one.add_argument("--id", required=True)
    one.add_argument("--task")
    one.add_argument("--title")
    one.add_argument("--branch")
    one.add_argument("--pr", type=int)
    one = commands.add_parser("release", parents=[common, saves])
    one.add_argument("--id", required=True)
    one.add_argument("--reason", required=True)
    commands.add_parser("check", parents=[common])
    args = parser.parse_args(argv)
    try:
        if args.command == "list":
            show(root, args.repo_path, args.all, args.grep)
            return 0
        if args.command == "check":
            problems = check(root, args.repo_path)
            print("\n".join(problems) if problems else "Every decision ID on this branch is reserved and used once.")
            return 1 if problems else 0
        if args.command == "claim":
            fetch(args.repo_path)
        # The lock covers the push too: two pushes at one moment would refuse each other.
        with locked(root):
            if args.command == "claim":
                given = claim(root, args.repo_path, args.task, args.title, args.branch, args.pr, args.id)
                message = f"Decision IDs: {', '.join(f'D{n}' for n in given)} for {one_line(args.task, '--task')}"
            elif args.command == "update":
                title = one_line(args.title, "--title") if args.title is not None else None
                number = change(root, args.repo_path, args.id, task=args.task, title=title, branch=args.branch, pr=args.pr)
                message = f"Decision IDs: update D{number}"
            else:
                number = change(root, args.repo_path, args.id, status="released", reason=one_line(args.reason, "--reason"))
                message = f"Decision IDs: release D{number}"
            if not args.no_commit:
                try:
                    # The whole folder, so a file that an earlier failed commit left behind is saved too.
                    print(f"pushed={commit_and_push(root, list_dir(root, args.repo_path), message)}")
                except ReviewError as error:
                    # The file is written, so every conversation on this computer sees the ID.
                    print(f"warning: saved on this computer, not pushed: {error}", file=sys.stderr)
    except IdError as error:
        print(f"error: {error}", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
