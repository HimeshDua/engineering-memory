import contextlib
import importlib.util
import io
from pathlib import Path
import tempfile
import unittest


SCRIPT = Path(__file__).with_name('sync-agent-files.py')


class ProfileSyncTests(unittest.TestCase):
    def test_default_preserves_windows_and_unrelated_sections_and_line_endings(self):
        spec = importlib.util.spec_from_file_location('profile_sync', SCRIPT)
        sync = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(sync)
        with tempfile.TemporaryDirectory(prefix='profile-sync-') as folder:
            root = Path(folder)
            source = root / 'profile.md'
            wsl = root / 'wsl.md'
            windows = root / 'windows.md'
            source.write_text('The new approved profile.\n')
            original = b'<!-- agent-profile:start -->\r\nold\r\n<!-- agent-profile:end -->\r\n\r\nUnrelated section.\r\n'
            wsl.write_bytes(original)
            windows.write_bytes(original)
            sync.SOURCE = str(source)
            sync.WSL_TARGETS = [str(wsl)]
            sync.WINDOWS_TARGETS = [str(windows)]
            sync.STATE = str(root / 'state.json')
            with contextlib.redirect_stdout(io.StringIO()):
                sync.main([])
            self.assertEqual(windows.read_bytes(), original)
            changed = wsl.read_bytes()
            self.assertIn(b'The new approved profile.', changed)
            self.assertTrue(changed.endswith(b'Unrelated section.\r\n'))
            self.assertNotIn(b'\n', changed.replace(b'\r\n', b''))
            with contextlib.redirect_stdout(io.StringIO()):
                sync.main([])
            self.assertEqual(wsl.read_bytes(), changed)
            with contextlib.redirect_stdout(io.StringIO()):
                sync.main(['--include-windows'])
            self.assertIn(b'The new approved profile.', windows.read_bytes())

    def test_refuses_to_drop_a_hand_edit_made_after_the_last_sync(self):
        spec = importlib.util.spec_from_file_location('profile_sync', SCRIPT)
        sync = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(sync)
        with tempfile.TemporaryDirectory(prefix='profile-sync-') as folder:
            root = Path(folder)
            source = root / 'profile.md'
            target = root / 'target.md'
            source.write_text('Rule one.\n')
            target.write_text('<!-- agent-profile:start -->\nold\n<!-- agent-profile:end -->\n')
            sync.SOURCE, sync.WSL_TARGETS, sync.WINDOWS_TARGETS = str(source), [str(target)], []
            sync.STATE = str(root / 'state.json')
            with contextlib.redirect_stdout(io.StringIO()):
                sync.main([])
            edited = target.read_text().replace('Rule one.', 'Rule one.\nHand-added rule.')
            target.write_text(edited)
            source.write_text('Rule one, reworded.\n')
            out = io.StringIO()
            with contextlib.redirect_stdout(out), self.assertRaises(SystemExit):
                sync.main([])
            self.assertEqual(target.read_text(), edited)
            self.assertIn('Hand-added rule.', out.getvalue())
            with contextlib.redirect_stdout(io.StringIO()):
                sync.main(['--force'])
            self.assertIn('Rule one, reworded.', target.read_text())
            self.assertNotIn('Hand-added rule.', target.read_text())


if __name__ == '__main__':
    unittest.main()
