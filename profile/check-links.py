#!/usr/bin/env python3
"""Report paths in agent instruction files and skills that point nowhere. Exit 1 if any.

    python3 -I ~/.engineering-memory/profile/check-links.py [PATH ...]

With no PATH it checks the files you own: the global instruction files, the engineering-memory
profile and engine docs, and the user agents. Pass a skills folder to check skills too; third-party
skills often point at docs from their own repos, so expect noise there. Read-only, standard library only.

It checks, outside fenced code blocks:
  - markdown links [text](target) relative to the file (web links and #anchors are skipped);
  - @imports, such as the @/path line in CLAUDE.md;
  - backticked paths that start with ~/, /home/ or /mnt/c/.
Paths with placeholders (<id>, {name}, *, ...) are skipped. Idea from the ICM links.py
(RinDig/icm-architect, MIT), extended to home and absolute paths.
"""
import os
import re
import sys
import urllib.parse
from pathlib import Path

HOME = Path.home()
DEFAULT = [
    HOME / ".claude/CLAUDE.md", HOME / ".codex/AGENTS.md",
    HOME / ".engineering-memory/profile", HOME / ".engineering-memory/engine",
    HOME / ".claude/agents",
]
SKIP_DIRS = {"node_modules", "tests", "__pycache__", "synced", "worktrees"}
LINK = re.compile(r"\[[^\]]*\]\((<[^>]+>|[^)\s]+)\)")
TICK = re.compile(r"`((?:~/|/home/|/mnt/c/)[^`\s]+)`")
IMPORT = re.compile(r"^@(\S+)\s*$")
PLACEHOLDER = re.compile(r"[<>{}*?|$]|\.\.\.")


def md_files(paths):
    seen = set()
    for p in paths:
        p = Path(p).expanduser()
        if p.is_file() and p.suffix == ".md":
            cands = [p]
        elif p.is_dir():
            cands = (f for f in p.rglob("*.md") if not any(d in SKIP_DIRS or d.startswith(".") for d in f.relative_to(p).parts[:-1]))
        else:
            continue
        for f in cands:
            key = f.resolve()
            if key not in seen:
                seen.add(key)
                yield f


def lines_outside_fences(text):
    fence = None
    for n, line in enumerate(text.splitlines(), 1):
        s = line.lstrip()
        if s.startswith("```") or s.startswith("~~~"):
            fence = None if fence == s[:3] else (fence or s[:3])
            continue
        if fence is None:
            yield n, line


def resolve(base, target):
    target = urllib.parse.unquote(target.split("#")[0]).rstrip(".,;:")
    if target.startswith("~/"):
        return HOME / target[2:]
    if target.startswith("/"):
        return Path(target)
    return base / target


def main():
    broken, checked = [], 0
    for f in md_files(sys.argv[1:] or DEFAULT):
        text = f.read_text(encoding="utf-8-sig", errors="replace")
        for n, line in lines_outside_fences(text):
            targets = [m.group(1).strip("<>") for m in LINK.finditer(line)]
            targets += [m.group(1) for m in TICK.finditer(line)]
            imp = IMPORT.match(line.strip())
            if imp:
                targets.append(imp.group(1))
            for t in targets:
                if re.match(r"^[a-z][a-z0-9+.-]*:", t) or t.startswith("#") or not t or PLACEHOLDER.search(t):
                    continue
                if "/" not in t and not re.search(r"\.\w{1,5}$", t):  # a word such as URL, not a path
                    continue
                checked += 1
                if not os.path.exists(resolve(f.parent, t)):
                    broken.append(f"{f}:{n}: {t}")
    for b in broken:
        print(b)
    print(f"{checked} paths checked, {len(broken)} broken")
    sys.exit(1 if broken else 0)


if __name__ == "__main__":
    main()
