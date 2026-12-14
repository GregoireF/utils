"""Proves that check_artifacts.py refuses binaries and keeps data files."""

from __future__ import annotations

import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

SCRIPT = Path(__file__).resolve().parent / "check_artifacts.py"


def run(root: Path) -> subprocess.CompletedProcess[str]:
    return subprocess.run(
        [sys.executable, "-I", str(SCRIPT), str(root)],
        capture_output=True,
        text=True,
        check=False,
    )


class CheckArtifacts(unittest.TestCase):
    def test_refuses_by_extension_and_by_magic(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            (root / "tool.exe").write_text("not even a binary")
            # An ELF executable renamed to look like an image.
            (root / "logo.png").write_bytes(b"\x7fELF\x02\x01\x01" + b"\0" * 9)
            (root / "lib.bin").write_bytes(b"\xcf\xfa\xed\xfe" + b"\0" * 12)
            result = run(root)
        self.assertEqual(result.returncode, 1, result.stdout)
        self.assertIn("tool.exe: extension .exe", result.stdout)
        self.assertIn("logo.png: ELF executable", result.stdout)
        self.assertIn("lib.bin: Mach-O executable", result.stdout)

    def test_keeps_data_and_ignored_files(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            (root / "logo.png").write_bytes(b"\x89PNG\r\n\x1a\n" + b"\0" * 8)
            (root / "README.md").write_text("# readme\n")
            (root / ".gitignore").write_text("build/\n")
            (root / "build").mkdir()
            (root / "build" / "app.exe").write_bytes(b"MZ" + b"\0" * 14)
            result = run(root)
        self.assertEqual(result.returncode, 0, result.stdout)
        self.assertIn("0 compiled artifacts", result.stdout)


if __name__ == "__main__":
    unittest.main()
