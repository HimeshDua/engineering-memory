"""Catalog schema, scope boundaries, and exact ticket lookup."""
from __future__ import annotations

import hashlib
import json
from pathlib import Path
import re
import stat
from typing import TypedDict

from .fs import ArchiveError, absolute, directory
import os

CATEGORIES = ("zip", "html", "png", "jpeg", "pdf", "svg", "plan", "rules", "other")
SENSITIVITIES = ("unknown", "safe", "sensitive")
SLUG = re.compile(r"[a-z0-9][a-z0-9_-]{0,63}\Z")
TICKET = re.compile(r"[A-Za-z0-9][A-Za-z0-9_-]{0,127}\Z")
HASH = re.compile(r"[0-9a-f]{64}\Z")


class Source(TypedDict):
    path: str
    name: str


class Approval(TypedDict, total=False):
    approvedMetadataHash: str


class Entry(Approval):
    id: str
    scope: str
    sha256: str
    storedPath: str
    size: int
    category: str
    sources: list[Source]
    tickets: list[str]
    sensitivity: str
    completeness: str


class Catalog(TypedDict):
    schemaVersion: int
    entries: list[Entry]


def scope(value: str) -> str:
    if value == "general":
        return value
    parts = value.split("/")
    if len(parts) != 2 or not all(SLUG.fullmatch(part) for part in parts):
        raise ArchiveError("invalid-scope")
    return value


def identity(scope_name: str, digest: str) -> str:
    return hashlib.sha256((scope_name + "\0" + digest).encode()).hexdigest()


def stored_path(category: str, entry_id: str, original_name: str) -> str:
    # Preserve readable names and extensions without platform-reserved punctuation.
    name = re.sub(r"[^A-Za-z0-9._-]+", "-", original_name).strip(".-") or "artifact"
    suffix = Path(name).suffix[:16]
    stem = name[:-len(suffix)] if suffix else name
    name = (stem[:100 - len(suffix)].rstrip(".-") or "artifact") + suffix
    return category + "/" + entry_id + "--" + name


def canonical(value: object) -> bytes:
    return (json.dumps(value, ensure_ascii=True, sort_keys=True, indent=2) + "\n").encode()


def validate_catalog(value: object) -> Catalog:
    if not isinstance(value, dict) or value.get("schemaVersion") != 1 or not isinstance(value.get("entries"), list):
        raise ArchiveError("invalid-catalog")
    ids, keys = set(), set()
    for entry in value["entries"]:
        if not isinstance(entry, dict):
            raise ArchiveError("invalid-catalog-entry")
        try:
            if not all(isinstance(entry[k], str) for k in ("id", "scope", "sha256", "storedPath", "category", "sensitivity", "completeness")):
                raise ValueError
            scope(entry["scope"])
            if not HASH.fullmatch(entry["id"]) or not HASH.fullmatch(entry["sha256"]):
                raise ValueError
            if entry["category"] not in CATEGORIES or entry["sensitivity"] not in SENSITIVITIES:
                raise ValueError
            if entry["completeness"] not in ("complete", "needs-review"):
                raise ValueError
            if type(entry["size"]) is not int or entry["size"] < 0:
                raise ValueError
            parts = entry["storedPath"].split("/")
            if (len(parts) != 2 or parts[0] != entry["category"]
                    or not parts[1].startswith(entry["id"] + "--")
                    or not 67 <= len(parts[1]) <= 166
                    or not re.fullmatch(r"[A-Za-z0-9._-]+", parts[1])
                    or parts[1].endswith((".", "-"))):
                raise ValueError
            if not isinstance(entry["sources"], list) or not entry["sources"]:
                raise ValueError
            for source in entry["sources"]:
                if (not isinstance(source, dict) or not isinstance(source.get("path"), str)
                        or not isinstance(source.get("name"), str)
                        or not Path(source["path"]).is_absolute()
                        or str(absolute(source["path"])) != source["path"]):
                    raise ValueError
            if not isinstance(entry["tickets"], list) or any(not isinstance(t, str) or not TICKET.fullmatch(t) for t in entry["tickets"]):
                raise ValueError
            if entry["scope"] == "general" and entry["tickets"]:
                raise ValueError
            approval = entry.get("approvedMetadataHash")
            if approval is not None and (not isinstance(approval, str) or not HASH.fullmatch(approval)):
                raise ValueError
            key = (entry["scope"], entry["sha256"])
            if entry["id"] in ids or key in keys:
                raise ValueError
            ids.add(entry["id"])
            keys.add(key)
        except (KeyError, TypeError, ValueError, ArchiveError) as error:
            raise ArchiveError("invalid-catalog-entry") from error
    return value


def ticket_path(memory: Path, scope_name: str, ticket: str) -> Path:
    scope(scope_name)
    if scope_name == "general" or not TICKET.fullmatch(ticket):
        raise ArchiveError("invalid-ticket-scope")
    company, project = scope_name.split("/")
    project_root = memory / "companies" / company / "projects" / project
    candidates = [project_root / "active" / (ticket + ".md")]
    for state in ("completed", "closed"):
        parent = project_root / state
        try:
            with directory(parent) as fd:
                years = os.listdir(fd)
        except FileNotFoundError:
            continue
        for year in sorted(years):
            if re.fullmatch(r"[0-9]{4}", year):
                candidates.append(parent / year / (ticket + ".md"))
    found = []
    for candidate in candidates:
        try:
            with directory(candidate.parent) as fd:
                info = os.stat(candidate.name, dir_fd=fd, follow_symlinks=False)
            if not stat.S_ISREG(info.st_mode):
                raise ArchiveError("unsafe-ticket-record")
            found.append(candidate)
        except FileNotFoundError:
            pass
    if len(found) != 1:
        raise ArchiveError("ticket-not-found" if not found else "ambiguous-ticket-record")
    return found[0]
