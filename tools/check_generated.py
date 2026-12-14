"""Fails when a generated file differs from what the norms produce now.

Exports generate's `files` with cue and compares each with the file on disk,
byte for byte. A difference means someone edited a generated file, or
changed a norm without running `mise run gen`.

Usage:
    python tools/check_generated.py [--cue CUE]
"""

from __future__ import annotations

import argparse
import json
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent


def main() -> int:
    sys.stdout.reconfigure(encoding="utf-8")
    parser = argparse.ArgumentParser()
    parser.add_argument("--cue", default="cue")
    args = parser.parse_args()
    proc = subprocess.run(
        [args.cue, "export", "./generate", "-e", "files", "--out", "json"],
        cwd=ROOT,
        capture_output=True,
        text=True,
        encoding="utf-8",
        check=False,
    )
    if proc.returncode:
        print(proc.stderr)
        return 1
    stale = []
    files = json.loads(proc.stdout)
    for path, f in sorted(files.items()):
        disk = ROOT / path
        # A Windows checkout may hold CRLF (core.autocrlf); git stores LF.
        if not disk.exists() or disk.read_bytes().replace(b"\r\n", b"\n") != f[
            "contents"
        ].encode("utf-8"):
            stale.append(path)
    for path in stale:
        print(f"stale: {path}")
    print(f"{len(files) - len(stale)}/{len(files)} generated files up to date")
    return 1 if stale else 0


if __name__ == "__main__":
    sys.exit(main())
