#!/usr/bin/env python3
"""Copy profile/agent-profile.md into every global agent instruction file.

Edit agent-profile.md, then run this script. It replaces only the block between the
agent-profile markers in each file (adding it at the top if missing), so other sections
such as the engineering-memory block stay untouched.

It refuses to overwrite a block someone edited by hand since the last sync, when that edit
would be lost, and lists the lines. Copy them into agent-profile.md, or pass --force.
"""
import argparse
import hashlib
import json
import os
from pathlib import Path

HERE = os.path.dirname(os.path.abspath(__file__))
SOURCE = os.path.join(HERE, 'agent-profile.md')
WSL_TARGETS = [
    '/home/hems/.claude/CLAUDE.md',               # Claude Code in WSL
    '/home/hems/.codex/AGENTS.md',                # Codex in WSL
]
WINDOWS_TARGETS = [
    '/mnt/c/Users/User/.claude/CLAUDE.md',
    '/mnt/c/Users/User/.codex/AGENTS.md',
]
START = '<!-- agent-profile:start -->'
END = '<!-- agent-profile:end -->'
NOTE = ('<!-- Generated from ~/.engineering-memory/profile/agent-profile.md. '
        'Edit that file and run profile/sync-agent-files.py; edits here are overwritten. -->')
STATE = os.path.join(HERE, '..', 'state', 'agent-profile-sync.json')  # git-ignored
OLD_BLOCKS = [('<!-- how-to-work-with-me:start -->', '<!-- how-to-work-with-me:end -->')]


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--include-windows', action='store_true',
                        help='Also update Windows instruction files. Requires explicit user authorization.')
    parser.add_argument('--force', action='store_true',
                        help='Overwrite blocks that were edited by hand since the last sync.')
    args = parser.parse_args(argv)
    try:
        state = json.loads(Path(STATE).read_text(encoding='utf-8'))
    except (OSError, ValueError):
        state = {}
    refused = []
    body = Path(SOURCE).read_text(encoding='utf-8').strip('\n')
    block = f'{START}\n{NOTE}\n\n{body}\n{END}'
    targets = WSL_TARGETS + (WINDOWS_TARGETS if args.include_windows else [])
    for path in targets:
        if not os.path.exists(path):
            print(f'skip (missing): {path}')
            continue
        raw = Path(path).read_bytes()
        crlf = b'\r\n' in raw
        text = raw.decode('utf-8-sig').replace('\r\n', '\n')
        for old_start, old_end in OLD_BLOCKS:
            if old_start in text:
                i, j = text.index(old_start), text.index(old_end) + len(old_end)
                text = (text[:i] + text[j:]).lstrip('\n')
        if START in text:
            i, j = text.index(START), text.index(END) + len(END)
            current = text[i:j]
            lost = [line for line in current.splitlines() if line.strip() and line not in block.splitlines()]
            edited = hashlib.sha256(current.encode('utf-8')).hexdigest() != state.get(path)
            if lost and edited:
                if path in state and not args.force:
                    refused.append(path)
                    print(f'refused: {path} was edited by hand since the last sync. These lines would be lost:')
                    for line in lost:
                        print(f'  {line}')
                    continue
                print(f'note: {path} loses {len(lost)} line(s) not in the profile:')
                for line in lost:
                    print(f'  {line}')
            text = text[:i] + block + text[j:]
        else:
            text = block + '\n\n' + text.lstrip('\n')
        if crlf:
            text = text.replace('\n', '\r\n')
        Path(path).write_bytes(text.encode('utf-8'))
        state[path] = hashlib.sha256(block.encode('utf-8')).hexdigest()
        print(f'synced: {path}')
    try:
        Path(STATE).parent.mkdir(parents=True, exist_ok=True)
        Path(STATE).write_text(json.dumps(state, indent=2) + '\n', encoding='utf-8')
    except OSError as error:
        print(f'warning: could not save sync state: {error}')
    # Report any path in the instruction files that points nowhere (check-links.py).
    import subprocess, sys
    sys.stdout.flush()
    subprocess.run([sys.executable, '-I', os.path.join(HERE, 'check-links.py')], check=False)
    if refused:
        sys.exit(1)


if __name__ == '__main__':
    main()
