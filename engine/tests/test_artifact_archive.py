"""Targeted archive tests using only disposable fixtures."""
from __future__ import annotations

import fcntl
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest
from unittest import mock

ENGINE = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ENGINE))
from artifact_archive import fs
from artifact_archive.fs import ArchiveError
from artifact_archive.model import CATEGORIES, validate_catalog
from artifact_archive.service import Archive, review_downloads


class ArchiveTests(unittest.TestCase):
    def setUp(self):
        self.temporary = tempfile.TemporaryDirectory()
        self.addCleanup(self.temporary.cleanup)
        self.base = Path(self.temporary.name)
        self.root = self.base / "archive"
        self.memory = self.base / "memory"
        self.memory.mkdir()
        self.archive = Archive(self.root, self.memory)
        self.archive.init()

    def source(self, name="report.pdf", data=b"final report"):
        path = self.base / name
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_bytes(data)
        return path

    def import_file(self, path=None, **kwargs):
        return self.archive.import_file(str(path or self.source()), **kwargs)["entry"]

    def ticket(self, name="SUM-123", scope="zikra/summit", state="active"):
        company, project = scope.split("/")
        path = self.memory / "companies" / company / "projects" / project / state / (name + ".md")
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text("Private task content must never be read.")
        return path

    def command(self, *args):
        return [sys.executable, str(ENGINE / "artifact-archive.py"), "--root", str(self.root),
                "--memory-root", str(self.memory), *args]

    def test_init_has_no_payloads_and_is_idempotent(self):
        before = (self.root / "catalog.json").read_bytes()
        self.archive.init()
        self.assertEqual(before, (self.root / "catalog.json").read_bytes())
        self.assertEqual(self.archive.load()["entries"], [])
        for category in CATEGORIES:
            self.assertEqual([p.name for p in (self.root / category).iterdir()], ["INDEX.md"])

    def test_duplicates_aliases_versions_and_scopes(self):
        first = self.import_file(self.source("a/report.pdf", b"same"))
        second = self.import_file(self.source("b/renamed.pdf", b"same"))
        changed = self.import_file(self.source("c/report.pdf", b"different"))
        scoped = self.import_file(self.source("d/report.pdf", b"same"), scope_name="zikra/summit")
        self.assertEqual(first["id"], second["id"])
        self.assertEqual(len(second["sources"]), 2)
        self.assertNotEqual(first["id"], changed["id"])
        self.assertNotEqual(first["id"], scoped["id"])
        self.assertEqual(len(self.archive.load()["entries"]), 3)
        self.assertTrue(first["storedPath"].endswith("--report.pdf"))

    def test_explicit_purpose_supports_rules_dotfiles_and_rejects_conflicting_override(self):
        entry = self.import_file(self.source(".cursorrules", b"project rules"), category="rules")
        self.assertEqual(entry["category"], "rules")
        self.assertTrue(entry["storedPath"].endswith("--cursorrules"))
        with self.assertRaisesRegex(ArchiveError, "category-conflict"):
            self.import_file(self.source("rules-copy.txt", b"project rules"), category="plan")

    def test_reimport_preserves_classification_and_approval_until_explicit_classify(self):
        source = self.source()
        entry = self.import_file(source, sensitivity="safe")
        approval = self.archive.preview(entry["id"])["approvalHash"]
        self.archive.approve(entry["id"], approval)
        result = subprocess.run(self.command("import", "--source", str(source)), capture_output=True, text=True)
        self.assertEqual(result.returncode, 0, result.stderr)
        duplicate = json.loads(result.stdout)["entry"]
        self.assertEqual(duplicate["sensitivity"], "safe")
        self.assertEqual(duplicate["approvedMetadataHash"], approval)
        alias = self.import_file(self.source("alias.pdf"))
        self.assertEqual(alias["approvedMetadataHash"], approval)
        for sensitivity in ("unknown", "sensitive"):
            with self.subTest(sensitivity=sensitivity):
                with self.assertRaisesRegex(ArchiveError, "existing-artifact-sensitivity-conflict"):
                    self.import_file(source, sensitivity=sensitivity)
        self.assertEqual(self.archive.load()["entries"][0]["approvedMetadataHash"], approval)
        self.archive.classify(entry["id"], "sensitive")
        with self.assertRaisesRegex(ArchiveError, "existing-artifact-sensitivity-conflict"):
            self.import_file(source, sensitivity="safe")
        self.assertEqual(self.import_file(source)["sensitivity"], "sensitive")
        self.assertNotIn("approvedMetadataHash", self.archive.load()["entries"][0])

    def test_source_changes_corruption_and_missing_are_distinct(self):
        source = self.source()
        entry = self.import_file(source, sensitivity="safe")
        result = self.archive.verify()
        self.assertEqual(result["recoverableBytes"], source.stat().st_size)
        source.write_bytes(b"changed original")
        self.assertEqual(self.archive.verify()["entries"][0]["sources"][0]["status"], "changed")
        self.assertEqual(self.archive.verify()["cleanupCandidates"], [])
        stored = self.root / entry["storedPath"]
        stored.write_bytes(b"broken archive")
        self.assertEqual(self.archive.verify()["entries"][0]["status"], "corrupt")
        stored.unlink()
        self.assertEqual(self.archive.verify()["entries"][0]["status"], "missing")
        self.assertFalse(self.archive.verify()["ok"])

    def test_unknown_sensitive_and_incomplete_never_cleanup(self):
        self.import_file(self.source("unknown.pdf", b"unknown"))
        self.import_file(self.source("sensitive.pdf", b"sensitive"), sensitivity="sensitive")
        self.import_file(self.source("dependent.html", b'<img src="photo.png">'), sensitivity="safe")
        self.assertEqual(self.archive.verify()["cleanupCandidates"], [])

    def test_hardlinks_are_not_counted_as_savings(self):
        source = self.source()
        entry = self.import_file(source, sensitivity="safe")
        alias = self.base / "alias.pdf"
        os.link(source, alias)
        self.import_file(alias, sensitivity="safe")
        self.assertEqual(self.archive.verify()["recoverableBytes"], 0)
        source.unlink()
        os.link(self.root / entry["storedPath"], source)
        result = self.archive.verify()
        self.assertEqual(result["entries"][0]["sources"][0]["status"], "archive-alias")
        self.assertEqual(result["recoverableBytes"], alias.stat().st_size)

    def test_copy_failure_has_no_catalog_entry(self):
        source = self.source()
        original = fs.os.read
        calls = 0
        def failing_read(fd, size):
            nonlocal calls
            calls += 1
            if calls == 3:
                raise OSError("injected copy failure")
            return original(fd, size)
        with mock.patch.object(fs.os, "read", side_effect=failing_read):
            with self.assertRaises(OSError):
                self.import_file(source)
        self.assertEqual(self.archive.load()["entries"], [])
        self.assertEqual(list((self.root / "pdf").glob(".archive-stage-*")), [])

    def test_catalog_failure_leaves_no_authorized_cleanup_and_retry_recovers(self):
        original = fs.atomic_write
        def fail_catalog(path, data, **kwargs):
            if path.name == "catalog.json":
                raise OSError("injected catalog failure")
            return original(path, data, **kwargs)
        source = self.source()
        previous_indexes = {path: path.read_bytes() for path in self.root.rglob("INDEX.md")}
        with mock.patch.object(fs, "atomic_write", side_effect=fail_catalog):
            with self.assertRaises(OSError):
                self.import_file(source, sensitivity="safe")
        self.assertEqual(self.archive.load()["entries"], [])
        self.assertEqual(self.archive.verify()["cleanupCandidates"], [])
        self.assertEqual({path: path.read_bytes() for path in self.root.rglob("INDEX.md")}, previous_indexes)
        self.import_file(source, sensitivity="safe")
        self.assertEqual(len(self.archive.verify()["cleanupCandidates"]), 1)

    def test_failed_index_write_leaves_committed_catalog_repairable(self):
        source = self.source()
        original = fs.atomic_write
        before = (self.root / "INDEX.md").read_bytes()
        def fail_index(path, data, **kwargs):
            if path == self.root / "INDEX.md":
                raise OSError("injected index failure")
            return original(path, data, **kwargs)
        with mock.patch.object(fs, "atomic_write", side_effect=fail_index):
            with self.assertRaises(OSError):
                self.import_file(source, sensitivity="safe")
        catalog = self.archive.load()
        self.assertEqual(len(catalog["entries"]), 1)
        self.assertTrue((self.root / catalog["entries"][0]["storedPath"]).is_file())
        self.assertEqual((self.root / "INDEX.md").read_bytes(), before)
        self.archive.rebuild()
        self.assertIn("report", (self.root / "INDEX.md").read_text())
        self.assertEqual(len(self.archive.verify()["cleanupCandidates"]), 1)

    def test_mutation_during_copy_is_rejected(self):
        source = self.source(data=b"a" * 100)
        original = fs.hash_fd
        calls = 0
        def mutate(fd):
            nonlocal calls
            calls += 1
            if calls == 2:
                source.write_bytes(b"b" * 100)
            return original(fd)
        with mock.patch.object(fs, "hash_fd", side_effect=mutate):
            with self.assertRaisesRegex(ArchiveError, "source-changed"):
                self.import_file(source)
        self.assertEqual(self.archive.load()["entries"], [])

    def test_locked_partial_and_nonregular_sources_rejected(self):
        source = self.source()
        with source.open("rb") as handle:
            fcntl.flock(handle, fcntl.LOCK_EX | fcntl.LOCK_NB)
            with self.assertRaisesRegex(ArchiveError, "source-locked"):
                self.import_file(source)
        with self.assertRaisesRegex(ArchiveError, "transient-source"):
            self.import_file(self.source("x.pdf.crdownload"))
        fifo = self.base / "file.pdf"
        os.mkfifo(fifo)
        with self.assertRaisesRegex(ArchiveError, "nonregular-file"):
            self.import_file(fifo)

    def test_symlink_sources_parents_root_and_payload_rejected(self):
        real = self.source()
        link = self.base / "symlink.pdf"
        link.symlink_to(real)
        with self.assertRaises(OSError):
            self.import_file(link)
        parent = self.base / "linked-directory"
        parent.symlink_to(self.base, target_is_directory=True)
        with self.assertRaises(OSError):
            self.import_file(parent / real.name)
        root_link = self.base / "root-link"
        root_link.symlink_to(self.root, target_is_directory=True)
        with self.assertRaises(OSError):
            Archive(root_link, self.memory)
        entry = self.import_file(real)
        stored = self.root / entry["storedPath"]
        stored.unlink()
        stored.symlink_to(real)
        self.assertEqual(self.archive.verify()["entries"][0]["status"], "unsafe-or-unreadable")

    def test_symlink_category_catalog_export_and_traversal_rejected(self):
        pdf = self.root / "pdf"
        (pdf / "INDEX.md").unlink()
        pdf.rmdir()
        pdf.symlink_to(self.base, target_is_directory=True)
        with self.assertRaises(OSError):
            self.import_file()
        with self.assertRaisesRegex(ArchiveError, "path-traversal"):
            self.import_file(self.base / "a" / ".." / "report.pdf")
        (self.root / "catalog.json").unlink()
        (self.root / "catalog.json").symlink_to(self.source("not-catalog", b"{}"))
        with self.assertRaises(OSError):
            self.archive.load()

    def test_git_roots_and_memory_overlap_rejected(self):
        repo = self.base / "repo"
        repo.mkdir()
        (repo / ".git").write_text("gitdir: elsewhere")
        with self.assertRaisesRegex(ArchiveError, "archive-root-inside-git"):
            Archive(repo / "nested" / "archive", self.memory)
        with self.assertRaisesRegex(ArchiveError, "roots-overlap"):
            Archive(self.base, self.memory)

    def test_ticket_scoping_lookup_and_move(self):
        record = self.ticket()
        entry = self.import_file(scope_name="zikra/summit", tickets=["SUM-123"], sensitivity="safe")
        preview = self.archive.preview(entry["id"])
        self.assertIn("/active/SUM-123.md", preview["entry"]["tickets"][0]["path"])
        self.archive.approve(entry["id"], preview["approvalHash"])
        moved = record.parent.parent / "completed" / "2026" / record.name
        moved.parent.mkdir(parents=True)
        record.rename(moved)
        self.archive.rebuild()
        self.assertNotIn("approvedMetadataHash", self.archive.load()["entries"][0])
        self.assertIn("completed/2026/SUM", (self.root / "INDEX.md").read_text())
        with self.assertRaisesRegex(ArchiveError, "ticket-not-found"):
            self.import_file(scope_name="other/project", tickets=["SUM-123"])
        with self.assertRaises(ArchiveError):
            self.import_file(scope_name="../summit", tickets=["SUM-123"])
        with self.assertRaises(ArchiveError):
            self.import_file(scope_name="zikra/summit", tickets=["../SUM-123"])
        with self.assertRaises(ArchiveError):
            self.import_file(tickets=["SUM-123"])

    def test_ticket_records_are_never_read_and_symlinks_rejected(self):
        record = self.ticket()
        original = fs.file_bytes
        def reject_record(path):
            self.assertNotEqual(path, record)
            return original(path)
        with mock.patch.object(fs, "file_bytes", side_effect=reject_record):
            self.import_file(scope_name="zikra/summit", tickets=["SUM-123"])
        record.unlink()
        record.symlink_to(self.source("secret.txt"))
        with self.assertRaisesRegex(ArchiveError, "unsafe-ticket-record"):
            self.import_file(scope_name="zikra/summit", tickets=["SUM-123"])

    def test_link_general_keeps_id_rejects_cross_project_and_collision(self):
        self.ticket()
        entry = self.import_file()
        linked = self.archive.link(entry["id"], "zikra/summit", ["SUM-123"])["entry"]
        self.assertEqual(linked["id"], entry["id"])
        with self.assertRaisesRegex(ArchiveError, "cannot-change-project-scope"):
            self.archive.link(entry["id"], "other/project")
        general = self.import_file()
        self.assertNotEqual(general["id"], entry["id"])
        with self.assertRaisesRegex(ArchiveError, "target-scope-content-conflict"):
            self.archive.link(general["id"], "zikra/summit")

    def test_export_requires_safe_classification_and_exact_approval(self):
        entry = self.import_file()
        preview = self.archive.preview(entry["id"])
        with self.assertRaisesRegex(ArchiveError, "safe-classification"):
            self.archive.approve(entry["id"], preview["approvalHash"])
        self.archive.classify(entry["id"], "safe")
        with self.assertRaisesRegex(ArchiveError, "hash-mismatch"):
            self.archive.approve(entry["id"], preview["approvalHash"])
        preview = self.archive.preview(entry["id"])
        self.assertNotIn("sources", preview["entry"])
        self.assertEqual(preview["entry"]["storedPath"], entry["storedPath"])
        self.archive.approve(entry["id"], preview["approvalHash"])
        self.import_file(self.source("unapproved.pdf", b"no publication"), sensitivity="safe")
        self.import_file(self.source("sensitive.pdf", b"secret"), sensitivity="sensitive")
        self.import_file(self.source("unknown.pdf", b"unknown"))
        self.assertEqual(self.archive.export()["exported"], 1)
        public = json.loads((self.memory / "artifacts/catalog.json").read_text())
        self.assertEqual(public["entries"], [preview["entry"]])
        text = (self.memory / "artifacts/catalog.json").read_text()
        self.assertNotIn(str(self.base), text)
        self.assertNotIn("unapproved", text)
        for category in CATEGORIES:
            self.assertTrue((self.memory / "artifacts" / category / "INDEX.md").is_file())
        self.archive.classify(entry["id"], "sensitive")
        self.assertEqual(self.archive.export()["exported"], 0)
        self.assertNotIn("report", (self.memory / "artifacts/INDEX.md").read_text())

    def test_export_reports_invalidated_approvals_and_persists_them_before_public_write(self):
        record = self.ticket()
        entry = self.import_file(scope_name="zikra/summit", tickets=["SUM-123"], sensitivity="safe")
        self.archive.approve(entry["id"], self.archive.preview(entry["id"])["approvalHash"])
        self.archive.export()
        previous_indexes = {path: path.read_bytes() for path in (self.memory / "artifacts").rglob("INDEX.md")}
        moved = record.parent.parent / "completed/2026" / record.name
        moved.parent.mkdir(parents=True)
        record.rename(moved)
        original = fs.atomic_write
        def fail_public_catalog(path, data, **kwargs):
            if path == self.memory / "artifacts/catalog.json":
                raise OSError("injected public catalog failure")
            return original(path, data, **kwargs)
        with mock.patch.object(fs, "atomic_write", side_effect=fail_public_catalog):
            with self.assertRaisesRegex(ArchiveError, "export-write-failed"):
                self.archive.export()
        self.assertNotIn("approvedMetadataHash", self.archive.load()["entries"][0])
        self.assertEqual({path: path.read_bytes() for path in (self.memory / "artifacts").rglob("INDEX.md")}, previous_indexes)
        self.assertEqual(self.archive.export()["exported"], 0)
        self.archive.approve(entry["id"], self.archive.preview(entry["id"])["approvalHash"])
        moved.rename(record)
        result = self.archive.export()
        self.assertEqual(result["invalidatedApprovalIds"], [entry["id"]])
        self.assertEqual(result["exported"], 0)

    def test_export_index_failure_leaves_public_catalog_for_retry(self):
        self.archive.export()
        entry = self.import_file(sensitivity="safe")
        preview = self.archive.preview(entry["id"])
        self.archive.approve(entry["id"], preview["approvalHash"])
        original = fs.atomic_write
        root_index = self.memory / "artifacts/INDEX.md"
        previous_index = root_index.read_bytes()
        def fail_public_index(path, data, **kwargs):
            if path == root_index:
                raise OSError("injected public index failure")
            return original(path, data, **kwargs)
        with mock.patch.object(fs, "atomic_write", side_effect=fail_public_index):
            with self.assertRaisesRegex(ArchiveError, "export-write-failed"):
                self.archive.export()
        public = json.loads((self.memory / "artifacts/catalog.json").read_text())
        self.assertEqual(public["entries"], [preview["entry"]])
        self.assertEqual(root_index.read_bytes(), previous_index)
        self.assertEqual(self.archive.export()["exported"], 1)
        self.assertIn("report", root_index.read_text())

    def test_ticket_filter_requires_explicit_scope_in_cli(self):
        self.ticket()
        entry = self.import_file(scope_name="zikra/summit", tickets=["SUM-123"])
        unscoped = subprocess.run(self.command("list", "--ticket", "SUM-123"), capture_output=True, text=True)
        self.assertEqual(unscoped.returncode, 1)
        self.assertEqual(json.loads(unscoped.stderr)["error"], "ticket-filter-requires-scope")
        scoped = subprocess.run(self.command("list", "--ticket", "SUM-123", "--scope", "zikra/summit"),
                                capture_output=True, text=True)
        self.assertEqual(scoped.returncode, 0, scoped.stderr)
        self.assertEqual([e["id"] for e in json.loads(scoped.stdout)["entries"]], [entry["id"]])

    def test_catalog_validation_normalizes_nested_domain_errors(self):
        entry = self.import_file()
        invalid_scope = json.loads(json.dumps(entry))
        invalid_scope["scope"] = "../project"
        invalid_path = json.loads(json.dumps(entry))
        invalid_path["sources"][0]["path"] = str(self.base / "other/../report.pdf")
        for malformed in (invalid_scope, invalid_path):
            with self.subTest(entry=malformed):
                with self.assertRaisesRegex(ArchiveError, "^invalid-catalog-entry$"):
                    validate_catalog({"schemaVersion": 1, "entries": [malformed]})

    def test_public_metadata_changes_invalidate_approval(self):
        entry = self.import_file(sensitivity="safe")
        preview = self.archive.preview(entry["id"])
        self.archive.approve(entry["id"], preview["approvalHash"])
        self.archive.link(entry["id"], "zikra/summit")
        self.assertNotIn("approvedMetadataHash", self.archive.load()["entries"][0])
        self.assertEqual(self.archive.export()["exported"], 0)

    def test_html_dependencies_and_self_contained_documents(self):
        documents = [(b'<h1>Final report</h1><img src="data:image/png;base64,AA==">', "complete"),
                     (b'<link rel="stylesheet" href="styles.css">', "needs-review"),
                     (b'<img src="https://example.test/a.png">', "needs-review"),
                     (b'<script>fetch("a")</script>', "needs-review"),
                     (b'<style>body { background: url(photo.png); }</style>', "needs-review"),
                     (b'<img srcset="a.png 1x, b.png 2x">', "needs-review"),
                     (b'<meta http-equiv="refresh" content="0;url=other.html">', "needs-review"),
                     (b'<style>body { background: image-set("photo.png" 1x); }</style>', "needs-review")]
        for position, (data, expected) in enumerate(documents):
            entry = self.import_file(self.source(f"{position}.html", data), sensitivity="safe")
            self.assertEqual(entry["completeness"], expected)
        self.assertEqual(len(self.archive.verify()["cleanupCandidates"]), 1)

    def test_malicious_filenames_are_escaped_and_no_unowned_outputs_replaced(self):
        name = 'x](javascript:alert(1))<img>\n#.pdf'
        entry = self.import_file(self.source(name), sensitivity="safe")
        index = (self.root / "INDEX.md").read_text()
        self.assertNotIn("<img>", index)
        self.assertNotIn("](javascript:", index)
        self.assertIn("&lt;img&gt;", index)
        export = self.memory / "artifacts"
        export.mkdir()
        (export / "INDEX.md").write_text("Human notes")
        with self.assertRaisesRegex(ArchiveError, "unowned-index"):
            self.archive.export()
        self.assertEqual((export / "INDEX.md").read_text(), "Human notes")

    def test_indexes_include_navigation_classification_and_local_paths(self):
        entry = self.import_file()
        root_index = (self.root / "INDEX.md").read_text()
        self.assertIn("[pdf](pdf/INDEX.md)", root_index)
        self.assertIn("general · pdf · unknown · complete", root_index)
        self.assertIn("Tickets: unassigned", root_index)
        self.assertIn("# PDF artifacts", (self.root / "pdf/INDEX.md").read_text())
        self.archive.classify(entry["id"], "safe")
        preview = self.archive.preview(entry["id"])
        self.archive.approve(entry["id"], preview["approvalHash"])
        self.archive.export()
        self.assertIn("Local archive path:", (self.memory / "artifacts/INDEX.md").read_text())
        self.assertIn("Tickets: unassigned", (self.memory / "artifacts/INDEX.md").read_text())

    def test_missing_ticket_records_are_unavailable_without_hiding_other_links(self):
        missing = self.ticket("SUM-123")
        self.ticket("SUM-124")
        self.import_file(scope_name="zikra/summit", tickets=["SUM-123", "SUM-124"])
        missing.unlink()
        self.archive.rebuild()
        index = (self.root / "INDEX.md").read_text()
        self.assertIn("Ticket records unavailable: SUM\\-123", index)
        self.assertIn("SUM-124.md", index)
        self.assertNotIn("Tickets: unassigned", index)

    def test_atomic_catalog_publish_failure_retains_previous_catalog(self):
        original = fs.os.replace
        previous = (self.root / "catalog.json").read_bytes()
        def fail_catalog(source, destination, **kwargs):
            if destination == "catalog.json":
                raise OSError("injected atomic publish failure")
            return original(source, destination, **kwargs)
        with mock.patch.object(fs.os, "replace", side_effect=fail_catalog):
            with self.assertRaises(OSError):
                self.import_file()
        self.assertEqual((self.root / "catalog.json").read_bytes(), previous)
        self.assertFalse(list(self.root.glob(".archive-stage-*")))
        self.assertEqual(self.archive.verify()["cleanupCandidates"], [])

    def test_git_repository_inside_category_is_rejected(self):
        (self.root / "pdf/.git").mkdir()
        with self.assertRaisesRegex(ArchiveError, "archive-root-inside-git"):
            self.import_file()
        self.assertEqual(self.archive.load()["entries"], [])

    def test_export_rejects_symlink_directory_and_unowned_catalog(self):
        (self.memory / "artifacts").symlink_to(self.base, target_is_directory=True)
        with self.assertRaises(OSError):
            self.archive.export()
        (self.memory / "artifacts").unlink()
        (self.memory / "artifacts").mkdir()
        path = self.memory / "artifacts/catalog.json"
        path.write_text('{"human": "notes"}')
        with self.assertRaisesRegex(ArchiveError, "unowned-export"):
            self.archive.export()
        self.assertEqual(path.read_text(), '{"human": "notes"}')

    def test_downloads_shallow_bounded_and_no_content_reads(self):
        downloads = self.base / "Downloads"
        downloads.mkdir()
        candidate = self.source("Downloads/final.pdf")
        os.utime(candidate, (0, 0))
        partial = self.source("Downloads/file.pdf.crdownload")
        os.utime(partial, (0, 0))
        self.source("Downloads/recent.png")
        unknown = self.source("Downloads/readme.txt")
        os.utime(unknown, (0, 0))
        (downloads / "subfolder").mkdir()
        (downloads / "link.pdf").symlink_to(candidate)
        with mock.patch.object(fs, "file_bytes", side_effect=AssertionError("no content reads")):
            result = review_downloads(str(downloads))
        reasons = {record["name"]: record["reason"] for record in result["files"]}
        self.assertEqual(reasons["final.pdf"], "candidate")
        self.assertEqual(reasons["file.pdf.crdownload"], "partial-or-transient")
        self.assertEqual(reasons["recent.png"], "recently-modified")
        self.assertEqual(reasons["link.pdf"], "symlink")
        self.assertEqual(reasons["readme.txt"], "unknown-review-needed")
        self.assertTrue(review_downloads(str(downloads), limit=2)["truncated"])
        self.assertEqual(self.archive.load()["entries"], [])

    def test_real_concurrent_import_processes_do_not_lose_entries(self):
        paths = [self.source(f"worker-{n}.pdf", f"worker {n}".encode()) for n in range(6)]
        processes = [subprocess.Popen(self.command("import", "--source", str(path)), stdout=subprocess.PIPE,
                                      stderr=subprocess.PIPE, text=True) for path in paths]
        for process in processes:
            stdout, stderr = process.communicate(timeout=20)
            self.assertEqual(process.returncode, 0, stderr)
            self.assertIn("entry", json.loads(stdout))
        self.assertEqual(len(self.archive.load()["entries"]), 6)
        self.assertEqual(len(list((self.root / "pdf").iterdir())), 7)

    def test_real_cli_reports_json_errors_and_failed_verify(self):
        bad = subprocess.run(self.command("import"), capture_output=True, text=True)
        self.assertNotEqual(bad.returncode, 0)
        self.assertIn("error", json.loads(bad.stderr))
        entry = self.import_file()
        (self.root / entry["storedPath"]).write_bytes(b"corrupt")
        result = subprocess.run(self.command("verify"), capture_output=True, text=True)
        self.assertEqual(result.returncode, 1)
        self.assertEqual(json.loads(result.stdout)["entries"][0]["status"], "corrupt")

    def test_lock_timeout_and_crash_release(self):
        with fs.archive_lock(self.root):
            with self.assertRaisesRegex(ArchiveError, "lock-timeout"):
                with fs.archive_lock(self.root, timeout=0.05):
                    pass
        script = ('import fcntl,sys,time; f=open(sys.argv[1], "r+"); '
                  'fcntl.flock(f,fcntl.LOCK_EX); print("locked",flush=True); time.sleep(30)')
        process = subprocess.Popen([sys.executable, "-c", script, str(self.root / ".archive.lock")],
                                   stdout=subprocess.PIPE, text=True)
        try:
            self.assertEqual(process.stdout.readline().strip(), "locked")
        finally:
            process.kill()
            process.wait(timeout=5)
            process.stdout.close()
        with fs.archive_lock(self.root, timeout=0.2):
            pass


if __name__ == "__main__":
    unittest.main()
