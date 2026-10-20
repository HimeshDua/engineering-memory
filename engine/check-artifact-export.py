#!/usr/bin/env python3
"""Reject payloads and incomplete generations in the staged artifact export."""
import json
from pathlib import Path
import subprocess
import sys

from artifact_archive.metadata import EXPORT_OWNER, index_bytes
from artifact_archive.model import CATEGORIES


def git(*args):
    return subprocess.run(['git', *args], check=True, capture_output=True).stdout


def check_export():
    allowed = {'artifacts/INDEX.md', 'artifacts/catalog.json'}
    allowed.update(f'artifacts/{kind}/INDEX.md' for kind in CATEGORIES)
    blobs = {}
    for record in git('ls-files', '--stage', '-z', '--', 'artifacts/').split(b'\0'):
        if not record:
            continue
        info, raw_name = record.split(b'\t', 1)
        mode, blob, stage = info.split(b' ')
        name = raw_name.decode('utf-8', errors='surrogateescape')
        if name not in allowed or mode != b'100644' or stage != b'0':
            raise ValueError('artifacts/ accepts only generated catalog.json and INDEX.md files.')
        blobs[name] = blob.decode('ascii')
    if not blobs:
        return
    if set(blobs) != allowed:
        raise ValueError('Incomplete artifact export. Run artifact-export and stage all generated metadata.')

    catalog = json.loads(git('cat-file', 'blob', blobs['artifacts/catalog.json']))
    if (not isinstance(catalog, dict) or set(catalog) != {'schemaVersion', 'generatedBy', 'entries'}
            or catalog['schemaVersion'] != 1 or catalog['generatedBy'] != EXPORT_OWNER
            or not isinstance(catalog['entries'], list)):
        raise ValueError('Invalid artifact export catalog.')
    fields = {'id', 'scope', 'sha256', 'size', 'category', 'storedPath', 'title',
              'tickets', 'completeness', 'sensitivity'}
    entries = catalog['entries']
    for entry in entries:
        if (not isinstance(entry, dict) or set(entry) != fields
                or entry['sensitivity'] != 'safe' or entry['category'] not in CATEGORIES
                or not isinstance(entry['tickets'], list)
                or any(not isinstance(ticket, dict) or set(ticket) != {'id', 'path'}
                       for ticket in entry['tickets'])):
            raise ValueError('Artifact export must contain only approved public fields.')
    for category in ('', *CATEGORIES):
        path = Path('artifacts') / category / 'INDEX.md'
        selected = [entry for entry in entries if not category or entry['category'] == category]
        expected = index_bytes(selected, path, Path('.'), category=category)
        if git('cat-file', 'blob', blobs[path.as_posix()]) != expected:
            raise ValueError('Artifact indexes do not match the staged catalog. Run artifact-export and stage its outputs.')


def main():
    try:
        check_export()
    except (ValueError, TypeError, KeyError, AttributeError, subprocess.CalledProcessError) as error:
        message = str(error) if type(error) is ValueError else 'Invalid or unreadable staged artifact export.'
        print('engineering-memory: ' + message, file=sys.stderr)
        return 1
    return 0


if __name__ == '__main__':
    sys.exit(main())
