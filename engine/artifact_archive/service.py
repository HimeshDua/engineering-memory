"""Archive operations. Callers hold the archive process lock."""
from __future__ import annotations

import json
import os
from pathlib import Path
import stat
import time
import uuid

from . import fs
from .fs import ArchiveError
from .metadata import EXPORT_OWNER, MARKER, completeness, fingerprint, index_bytes, public_entry
from .model import CATEGORIES, SENSITIVITIES, Catalog, Entry, canonical, identity, scope, stored_path, ticket_path, validate_catalog

EXTENSIONS = {".zip": "zip", ".html": "html", ".htm": "html", ".png": "png",
              ".jpg": "jpeg", ".jpeg": "jpeg", ".pdf": "pdf", ".svg": "svg"}
TRANSIENT_SUFFIXES = (".part", ".partial", ".crdownload", ".download", ".tmp", ".temp", ".swp", ".swo", ".lock")


def transient(name: str) -> bool:
    lowered = name.lower()
    return (lowered.startswith(("~$", ".~", ".#", ".archive-stage-")) or lowered.endswith(("~", *TRANSIENT_SUFFIXES))
            or any(suffix + "." in lowered for suffix in TRANSIENT_SUFFIXES))


class Archive:
    def __init__(self, root: Path, memory: Path):
        self.root = fs.absolute(root)
        self.memory = fs.absolute(memory)
        fs.assert_outside_git(self.root)
        if self.root == self.memory or self.root in self.memory.parents or self.memory in self.root.parents:
            raise ArchiveError("archive-memory-roots-overlap")
        # Validate memory ancestors even when the command will not read records.
        for ancestor in (self.memory, *self.memory.parents):
            try:
                with fs.directory(ancestor):
                    pass
                break
            except FileNotFoundError:
                continue

    def load(self) -> Catalog:
        try:
            data = fs.file_bytes(self.root / "catalog.json")
        except FileNotFoundError as error:
            raise ArchiveError("archive-not-initialized") from error
        try:
            return validate_catalog(json.loads(data))
        except (json.JSONDecodeError, UnicodeDecodeError) as error:
            raise ArchiveError("invalid-catalog") from error

    def _directories(self, root: Path) -> None:
        for category in ("", *CATEGORIES):
            if root == self.root:
                fs.assert_outside_git(root / category)
            with fs.directory(root / category, create=True):
                pass

    @staticmethod
    def _owned_index(path: Path) -> None:
        try:
            data = fs.file_bytes(path)
        except FileNotFoundError:
            return
        if not data.startswith(MARKER.encode()):
            raise ArchiveError("refuse-overwrite-unowned-index")

    def _private_view(self, entry: Entry) -> dict:
        try:
            public = public_entry(entry, self.memory)
        except ArchiveError as error:
            if str(error) not in {"ticket-not-found", "ambiguous-ticket-record"}:
                raise
            public = {"id": entry["id"], "scope": entry["scope"], "size": entry["size"],
                      "category": entry["category"], "title": entry["sources"][0]["name"], "tickets": [],
                      "sensitivity": entry["sensitivity"], "completeness": entry["completeness"],
                      "unavailableTickets": []}
            for ticket in entry["tickets"]:
                try:
                    path = ticket_path(self.memory, entry["scope"], ticket)
                    public["tickets"].append({"id": ticket, "path": path.relative_to(self.memory).as_posix()})
                except ArchiveError as ticket_error:
                    if str(ticket_error) not in {"ticket-not-found", "ambiguous-ticket-record"}:
                        raise
                    public["unavailableTickets"].append(ticket)
        return {**public, "storedPath": entry["storedPath"]}

    def _indexes(self, root: Path, entries: list[dict], *, private: bool) -> dict[Path, bytes]:
        outputs = {}
        for category in ("", *CATEGORIES):
            path = root / category / "INDEX.md"
            self._owned_index(path)
            selected = [entry for entry in entries if not category or entry["category"] == category]
            outputs[path] = index_bytes(selected, path, self.memory,
                                        archive_root=self.root if private else None, category=category)
        return outputs

    def save(self, catalog: Catalog) -> None:
        validate_catalog(catalog)
        catalog["entries"].sort(key=lambda item: (item["scope"], item["id"]))
        self._directories(self.root)
        outputs = self._indexes(self.root, [self._private_view(e) for e in catalog["entries"]], private=True)
        # Commit authoritative state before its rebuildable views.
        fs.atomic_write(self.root / "catalog.json", canonical(catalog))
        for path, data in outputs.items():
            fs.atomic_write(path, data)

    def init(self) -> dict:
        try:
            catalog = self.load()
        except ArchiveError as error:
            if str(error) != "archive-not-initialized":
                raise
            catalog = {"schemaVersion": 1, "entries": []}
        self.save(catalog)
        return {"root": str(self.root), "entries": len(catalog["entries"])}

    @staticmethod
    def select(catalog: Catalog, entry_id=None, scope_name=None, ticket=None) -> list[Entry]:
        if ticket is not None and scope_name is None:
            raise ArchiveError("ticket-filter-requires-scope")
        if scope_name:
            scope(scope_name)
        entries = [entry for entry in catalog["entries"]
                   if (entry_id is None or entry["id"] == entry_id)
                   and (scope_name is None or entry["scope"] == scope_name)
                   and (ticket is None or ticket in entry["tickets"])]
        if entry_id and not entries:
            raise ArchiveError("artifact-not-found")
        return entries

    def import_file(self, source: str, scope_name="general", category=None,
                    sensitivity=None, tickets=()) -> dict:
        catalog = self.load()
        scope(scope_name)
        if sensitivity not in (None, *SENSITIVITIES) or category not in (None, "plan", "rules"):
            raise ArchiveError("invalid-import-options")
        for ticket in tickets:
            ticket_path(self.memory, scope_name, ticket)
        path = fs.absolute(source)
        if self.root == path or self.root in path.parents:
            raise ArchiveError("source-is-archive-file")
        if transient(path.name):
            raise ArchiveError("transient-source")
        requested_category = category
        category = category or EXTENSIONS.get(path.suffix.lower(), "other")
        digest, info = fs.inspect_file(path)
        complete = completeness(path, category)
        source_record = {"path": str(path), "name": path.name}
        existing = next((e for e in catalog["entries"] if (e["scope"], e["sha256"]) == (scope_name, digest)), None)
        if existing:
            if sensitivity is not None and sensitivity != existing["sensitivity"]:
                raise ArchiveError("existing-artifact-sensitivity-conflict")
            if requested_category and requested_category != existing["category"]:
                raise ArchiveError("existing-artifact-category-conflict")
            stored_hash, stored_info = fs.inspect_file(self.root / existing["storedPath"])
            if stored_hash != digest or stored_info.st_size != info.st_size:
                raise ArchiveError("stored-file-corrupt")
            entry = existing
            if source_record not in entry["sources"]:
                entry["sources"].append(source_record)
            if complete != "complete":
                entry["completeness"] = complete
        else:
            entry_id = identity(scope_name, digest)
            if any(e["id"] == entry_id for e in catalog["entries"]):
                entry_id = identity(scope_name, digest + uuid.uuid4().hex)
            stored = stored_path(category, entry_id, path.name)
            fs.assert_outside_git(self.root / category)
            with fs.directory(self.root / category, create=True):
                pass
            target = self.root / stored
            try:
                archived_hash, archived_info = fs.inspect_file(target)
            except FileNotFoundError:
                archived_hash, archived_info = fs.copy_payload(path, target, expected=digest)
            if archived_hash != digest or archived_info.st_size != info.st_size:
                raise ArchiveError("stored-file-corrupt")
            entry = {"id": entry_id, "scope": scope_name, "sha256": digest, "storedPath": stored,
                     "size": info.st_size, "category": category, "sources": [source_record], "tickets": [],
                     "sensitivity": sensitivity or "unknown", "completeness": complete}
            catalog["entries"].append(entry)
        final_hash, final_info = fs.inspect_file(path)
        if final_hash != digest or fs.signature(info) != fs.signature(final_info):
            raise ArchiveError("source-changed")
        new_tickets = sorted(set(entry["tickets"]) | set(tickets))
        if new_tickets != entry["tickets"]:
            entry["tickets"] = new_tickets
            entry.pop("approvedMetadataHash", None)
        self._invalidate(entry)
        self.save(catalog)
        return {"entry": entry, "deduplicated": existing is not None}

    def _invalidate(self, entry: Entry) -> None:
        if "approvedMetadataHash" in entry:
            try:
                valid = fingerprint(public_entry(entry, self.memory)) == entry["approvedMetadataHash"]
            except ArchiveError:
                valid = False
            if not valid or entry["sensitivity"] != "safe":
                entry.pop("approvedMetadataHash", None)

    def link(self, entry_id: str, scope_name: str, tickets=()) -> dict:
        catalog = self.load()
        entry = self.select(catalog, entry_id)[0]
        scope(scope_name)
        if entry["scope"] not in {"general", scope_name}:
            raise ArchiveError("cannot-change-project-scope")
        if any(e is not entry and (e["scope"], e["sha256"]) == (scope_name, entry["sha256"]) for e in catalog["entries"]):
            raise ArchiveError("target-scope-content-conflict")
        for ticket in tickets:
            ticket_path(self.memory, scope_name, ticket)
        entry["scope"] = scope_name
        entry["tickets"] = sorted(set(entry["tickets"]) | set(tickets))
        self._invalidate(entry)
        self.save(catalog)
        return {"entry": entry}

    def classify(self, entry_id: str, sensitivity: str) -> dict:
        if sensitivity not in SENSITIVITIES:
            raise ArchiveError("invalid-sensitivity")
        catalog = self.load()
        entry = self.select(catalog, entry_id)[0]
        if entry["sensitivity"] != sensitivity:
            entry["sensitivity"] = sensitivity
            entry.pop("approvedMetadataHash", None)
        self.save(catalog)
        return {"entry": entry}

    def preview(self, entry_id: str) -> dict:
        entry = self.select(self.load(), entry_id)[0]
        public = public_entry(entry, self.memory)
        return {"entry": public, "approvalHash": fingerprint(public)}

    def approve(self, entry_id: str, approval_hash: str) -> dict:
        catalog = self.load()
        entry = self.select(catalog, entry_id)[0]
        if entry["sensitivity"] != "safe":
            raise ArchiveError("approval-requires-safe-classification")
        if fingerprint(public_entry(entry, self.memory)) != approval_hash:
            raise ArchiveError("approval-hash-mismatch")
        entry["approvedMetadataHash"] = approval_hash
        self.save(catalog)
        return {"entry": entry}

    def rebuild(self) -> dict:
        catalog = self.load()
        for entry in catalog["entries"]:
            self._invalidate(entry)
        self.save(catalog)
        return {"entries": len(catalog["entries"])}

    def export(self) -> dict:
        catalog = self.load()
        exported = []
        invalidated = []
        for entry in catalog["entries"]:
            was_approved = "approvedMetadataHash" in entry
            self._invalidate(entry)
            if was_approved and "approvedMetadataHash" not in entry:
                invalidated.append(entry["id"])
            if entry["sensitivity"] == "safe" and "approvedMetadataHash" in entry:
                exported.append(public_entry(entry, self.memory))
        self.save(catalog)
        root = self.memory / "artifacts"
        self._directories(root)
        catalog_path = root / "catalog.json"
        try:
            previous = json.loads(fs.file_bytes(catalog_path))
            if not isinstance(previous, dict) or previous.get("generatedBy") != EXPORT_OWNER:
                raise ArchiveError("refuse-overwrite-unowned-export")
        except FileNotFoundError:
            pass
        except (json.JSONDecodeError, UnicodeDecodeError) as error:
            raise ArchiveError("refuse-overwrite-unowned-export") from error
        outputs = self._indexes(root, exported, private=False)
        try:
            fs.atomic_write(catalog_path, canonical({"schemaVersion": 1, "generatedBy": EXPORT_OWNER, "entries": exported}))
            for path, data in outputs.items():
                fs.atomic_write(path, data)
        except OSError as error:
            raise ArchiveError("export-write-failed; rerun-export-to-repair-indexes") from error
        return {"exported": len(exported), "path": str(root), "invalidatedApprovalIds": invalidated}

    def verify(self, entry_id=None, scope_name=None) -> dict:
        entries = self.select(self.load(), entry_id, scope_name)
        results = []
        candidates = []
        seen_inodes = set()
        failed = False
        for entry in entries:
            stored = self.root / entry["storedPath"]
            result = {"id": entry["id"], "status": "verified", "sources": []}
            archived_info = None
            try:
                digest, archived_info = fs.inspect_file(stored)
                if digest != entry["sha256"] or archived_info.st_size != entry["size"]:
                    result["status"] = "corrupt"
            except FileNotFoundError:
                result["status"] = "missing"
            except (OSError, ArchiveError):
                result["status"] = "unsafe-or-unreadable"
            local_candidates = []
            for source in entry["sources"]:
                record = {"path": source["path"], "status": "verified", "cleanupEligible": False}
                try:
                    digest, info = fs.inspect_file(Path(source["path"]))
                    inode = (info.st_dev, info.st_ino)
                    if digest != entry["sha256"] or info.st_size != entry["size"]:
                        record["status"] = "changed"
                    elif archived_info and inode == (archived_info.st_dev, archived_info.st_ino):
                        record["status"] = "archive-alias"
                    elif info.st_nlink > 1 or inode in seen_inodes:
                        record["status"] = "hardlinked-alias"
                    elif entry["sensitivity"] == "safe" and entry["completeness"] == "complete" and result["status"] == "verified":
                        record["cleanupEligible"] = True
                        local_candidates.append({"id": entry["id"], "path": source["path"], "bytes": info.st_size})
                    seen_inodes.add(inode)
                except FileNotFoundError:
                    record["status"] = "missing"
                except (OSError, ArchiveError):
                    record["status"] = "unsafe-or-unreadable"
                result["sources"].append(record)
            if result["status"] == "verified":
                try:
                    digest, final_info = fs.inspect_file(stored)
                    if digest != entry["sha256"] or fs.signature(archived_info) != fs.signature(final_info):
                        result["status"] = "changed-during-verification"
                except (OSError, ArchiveError):
                    result["status"] = "changed-during-verification"
            if result["status"] != "verified":
                failed = True
                for record in result["sources"]:
                    record["cleanupEligible"] = False
            else:
                candidates.extend(local_candidates)
            results.append(result)
        return {"entries": results, "cleanupCandidates": candidates,
                "recoverableBytes": sum(c["bytes"] for c in candidates), "ok": not failed,
                "notice": "Suggestions only; originals were not removed. Local storage is not an off-device backup."}


def review_downloads(source: str, *, limit: int = 500, recent_seconds: int = 300) -> dict:
    path = fs.absolute(source)
    records = []
    truncated = False
    now = time.time()
    with fs.directory(path) as fd:
        with os.scandir(fd) as children:
            for position, child in enumerate(children):
                if position >= limit:
                    truncated = True
                    break
                name = child.name
                try:
                    info = child.stat(follow_symlinks=False)
                except OSError:
                    records.append({"name": name, "size": None, "candidate": False, "reason": "unreadable"})
                    continue
                reason = "candidate"
                if stat.S_ISLNK(info.st_mode):
                    reason = "symlink"
                elif not stat.S_ISREG(info.st_mode):
                    reason = "not-regular-file"
                elif transient(name) or name.startswith("."):
                    reason = "partial-or-transient"
                elif now - info.st_mtime < recent_seconds:
                    reason = "recently-modified"
                elif Path(name).suffix.lower() not in EXTENSIONS:
                    reason = "unknown-review-needed"
                records.append({"name": name, "size": info.st_size,
                                "candidate": reason == "candidate", "reason": reason})
    return {"source": str(path), "files": sorted(records, key=lambda r: r["name"]),
            "limit": limit, "truncated": truncated,
            "notice": "Names and file metadata only; sensitivity is unknown. Nothing was imported or removed."}
