import json
import os
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest


STORE = Path(__file__).resolve().parents[2]
CLI = STORE / 'engine' / 'engineering-memory.ps1'


@unittest.skipUnless(shutil.which('pwsh'), 'PowerShell 7 is required')
class ArtifactCliTests(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory(prefix='archive-cli-')
        self.addCleanup(self.temp.cleanup)
        self.work = Path(self.temp.name)
        self.memory = self.work / 'memory'
        self.archive = self.work / 'archive with spaces'
        self.memory.mkdir()

    def cli(self, command, *args, success=True, cwd=None):
        result = subprocess.run(
            ['pwsh', '-NoProfile', '-File', str(CLI), '-Command', command,
             '-MemoryRoot', str(self.memory), '-ArchiveRoot', str(self.archive), *map(str, args)],
            cwd=cwd or self.work, capture_output=True, text=True,
            env={**os.environ, 'ENGINEERING_MEMORY_DEBUG': '1', 'PYTHONDONTWRITEBYTECODE': '1'},
            timeout=45,
        )
        if success:
            self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
            self.assertIn('status=ok', result.stdout)
        else:
            self.assertNotEqual(result.returncode, 0, result.stdout + result.stderr)
            self.assertIn('status=blocked', result.stdout)
        return result

    def entries(self):
        return json.loads((self.archive / 'catalog.json').read_text())['entries']

    def test_default_import_handles_literal_filenames_without_project_resolution(self):
        self.cli('artifact-init')
        source = self.work / 'report "quoted" $HOME [final].md'
        source.write_text('A synthetic final plan.\n')
        self.cli('artifact-import', '-SourcePath', source, '-ArtifactCategory', 'plan', '-Sensitivity', 'safe')
        entries = self.entries()
        self.assertEqual(len(entries), 1)
        entry = next(iter(entries.values())) if isinstance(entries, dict) else entries[0]
        self.assertEqual(entry['category'], 'plan')
        self.assertEqual(entry['scope'], 'general')
        self.assertEqual(source.read_text(), 'A synthetic final plan.\n')
        self.cli('artifact-import', '-SourcePath', source)
        self.assertEqual(self.entries()[0]['sensitivity'], 'safe')
        self.cli('artifact-list')
        self.cli('artifact-verify', '-ArtifactId', entry['id'])
        self.cli('artifact-export')
        exported = (self.memory / 'artifacts' / 'catalog.json').read_text()
        self.assertNotIn(source.name, exported)
        self.assertTrue((self.archive / 'plan' / 'INDEX.md').exists())

    def test_rejects_unsupported_options_and_archive_inside_git(self):
        self.cli('artifact-init', '-TaskId', 'EX-1', success=False)
        subprocess.run(['git', 'init', '-q', str(self.archive)], check=True)
        self.cli('artifact-init', success=False)

    def test_ticket_links_use_existing_project_resolution(self):
        self.cli('init')
        repo = self.work / 'product'
        subprocess.run(['git', 'init', '-q', '-b', 'main', str(repo)], check=True)
        subprocess.run(['git', '-C', str(repo), 'remote', 'add', 'origin',
                        'https://github.com/example/archive-fixture.git'], check=True)
        self.cli('register-company', '-CompanyId', 'example', '-DisplayName', 'Example')
        self.cli('register-project', '-CompanyId', 'example', '-ProjectId', 'sample',
                 '-DisplayName', 'Sample', '-Provider', 'local', '-RepositoryPath', repo)
        self.cli('resolve-project', '-RepositoryPath', repo)
        record = self.memory / 'companies/example/projects/sample/active/EX-1.md'
        record.parent.mkdir(parents=True, exist_ok=True)
        record.write_text('# Synthetic ticket fixture\n')
        source = self.work / 'notes.txt'
        source.write_text('Synthetic notes\n')
        self.cli('artifact-init')
        self.cli('artifact-import', '-SourcePath', source, '-RepositoryPath', repo, '-TaskId', 'EX-1')
        entries = self.entries()
        entry = next(iter(entries.values())) if isinstance(entries, dict) else entries[0]
        self.assertEqual(entry['scope'], 'example/sample')
        self.assertIn('EX-1', json.dumps(entry['tickets']))
        self.cli('artifact-link', '-ArtifactId', entry['id'], cwd=repo)
        self.cli('artifact-import', '-SourcePath', source, '-RepositoryPath', repo,
                 '-TaskId', 'EX-404', success=False)


class ExportFenceTests(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory(prefix='archive-guard-')
        self.addCleanup(self.temp.cleanup)
        root = Path(self.temp.name)
        self.repo = root / 'memory'
        subprocess.run(['git', 'init', '-q', str(self.repo)], check=True)
        self.command = ['python3', str(STORE / 'engine/artifact-archive.py'),
                        '--root', str(root / 'archive'), '--memory-root', str(self.repo)]
        self.archive_cli('init')
        source = root / 'sample.txt'
        source.write_text('Synthetic content.\n')
        entry = self.archive_cli('import', '--source', str(source), '--sensitivity', 'safe')['entry']
        preview = self.archive_cli('preview', '--id', entry['id'])
        self.archive_cli('approve', '--id', entry['id'], '--approval-hash', preview['approvalHash'])
        self.archive_cli('export')
        self.exports = self.repo / 'artifacts'
        self.git('add', 'artifacts')

    def archive_cli(self, *args):
        return json.loads(subprocess.run(self.command + list(args), check=True,
                                         capture_output=True, text=True).stdout)

    def git(self, *args):
        subprocess.run(['git', '-C', str(self.repo), *args], check=True, capture_output=True)

    def run_guard(self):
        return subprocess.run(['python3', str(STORE / 'engine/check-artifact-export.py')],
                              cwd=self.repo, capture_output=True, text=True)

    def test_git_guard_rejects_payloads_and_symlinks_but_accepts_indexes(self):
        result = self.run_guard()
        self.assertEqual(result.returncode, 0, result.stderr)
        (self.exports / 'image.png').write_bytes(b'synthetic payload')
        self.git('add', 'artifacts')
        self.assertNotEqual(self.run_guard().returncode, 0)
        self.git('rm', '--cached', '-q', 'artifacts/image.png')
        (self.exports / 'catalog.json').unlink()
        (self.exports / 'catalog.json').symlink_to(self.repo / 'private.json')
        self.git('add', 'artifacts/catalog.json')
        self.assertNotEqual(self.run_guard().returncode, 0)

    def test_git_guard_checks_staged_generation_even_when_worktree_is_repaired(self):
        catalog = self.exports / 'catalog.json'
        data = json.loads(catalog.read_text())
        data['entries'] = []
        catalog.write_text(json.dumps(data))
        self.git('add', 'artifacts/catalog.json')
        self.archive_cli('export')
        result = self.run_guard()
        self.assertNotEqual(result.returncode, 0)
        self.assertIn('do not match the staged catalog', result.stderr)
        self.git('add', 'artifacts/catalog.json')
        self.assertEqual(self.run_guard().returncode, 0)
        self.git('rm', '--cached', '-q', 'artifacts/png/INDEX.md')
        self.assertIn('Incomplete artifact export', self.run_guard().stderr)


if __name__ == '__main__':
    unittest.main()
