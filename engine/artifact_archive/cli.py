"""JSON command boundary for the local archive."""
from __future__ import annotations

import argparse
import json
from pathlib import Path
import sys

from .fs import ArchiveError, archive_lock
from .model import SENSITIVITIES
from .service import Archive, review_downloads


class Parser(argparse.ArgumentParser):
    def error(self, message):
        raise ArchiveError("invalid-arguments: " + message)


def parser() -> Parser:
    result = Parser(description="Local artifact archive. Never removes original files.")
    result.add_argument("--root", default=str(Path.home() / "work-artifacts"))
    result.add_argument("--memory-root", default=str(Path.home() / ".engineering-memory"))
    commands = result.add_subparsers(dest="command", required=True, parser_class=Parser)
    for name in ("init", "rebuild", "export"):
        commands.add_parser(name)
    importing = commands.add_parser("import")
    importing.add_argument("--source", required=True)
    importing.add_argument("--scope", default="general")
    importing.add_argument("--category", choices=("plan", "rules"))
    importing.add_argument("--sensitivity", choices=SENSITIVITIES)
    importing.add_argument("--ticket", action="append", default=[])
    listing = commands.add_parser("list")
    listing.add_argument("--id")
    listing.add_argument("--scope")
    listing.add_argument("--ticket")
    linking = commands.add_parser("link")
    linking.add_argument("--id", required=True)
    linking.add_argument("--scope", required=True)
    linking.add_argument("--ticket", action="append", default=[])
    verifying = commands.add_parser("verify")
    verifying.add_argument("--id")
    verifying.add_argument("--scope")
    review = commands.add_parser("review-downloads")
    review.add_argument("--source", required=True)
    previewing = commands.add_parser("preview")
    previewing.add_argument("--id", required=True)
    approving = commands.add_parser("approve")
    approving.add_argument("--id", required=True)
    approving.add_argument("--approval-hash", required=True)
    classify = commands.add_parser("classify")
    classify.add_argument("--id", required=True)
    classify.add_argument("--sensitivity", required=True, choices=SENSITIVITIES)
    return result


def dispatch(args) -> dict:
    if args.command == "review-downloads":
        return review_downloads(args.source)
    archive = Archive(Path(args.root), Path(args.memory_root))
    with archive_lock(archive.root):
        if args.command == "import":
            return archive.import_file(args.source, args.scope, args.category, args.sensitivity, args.ticket)
        if args.command == "list":
            return {"entries": archive.select(archive.load(), args.id, args.scope, args.ticket)}
        if args.command == "link":
            return archive.link(args.id, args.scope, args.ticket)
        if args.command == "verify":
            return archive.verify(args.id, args.scope)
        if args.command == "preview":
            return archive.preview(args.id)
        if args.command == "approve":
            return archive.approve(args.id, args.approval_hash)
        if args.command == "classify":
            return archive.classify(args.id, args.sensitivity)
        return getattr(archive, args.command)()


def main(argv=None) -> int:
    try:
        args = parser().parse_args(argv)
        result = dispatch(args)
        print(json.dumps(result, ensure_ascii=True, sort_keys=True))
        return 0 if result.get("ok", True) else 1
    except ArchiveError as error:
        print(json.dumps({"error": str(error)}, ensure_ascii=True), file=sys.stderr)
        return 1
    except OSError as error:
        # Do not echo sensitive source paths or raw file contents in failures.
        print(json.dumps({"error": "filesystem-error", "errno": error.errno}), file=sys.stderr)
        return 1
