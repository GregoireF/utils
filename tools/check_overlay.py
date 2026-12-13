"""Vets utils' own profile, .github/utils.cue, against the norms' #Overlay.

The CUE definition is used, not packages/json/overlay.schema.json, so the
rules the JSON Schema export loses (a distribution channel needs one of the
repository's stacks, an action is not written in Rust) are checked too.

Usage:
    python tools/check_overlay.py [--cue PATH]
"""

from __future__ import annotations

import argparse
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
OVERLAY = ".github/utils.cue"


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--cue", default="cue")
    args = parser.parse_args()
    data = subprocess.run(
        [args.cue, "export", OVERLAY, "--out", "json"],
        cwd=ROOT,
        capture_output=True,
        text=True,
        encoding="utf-8",
        check=False,
    )
    if data.returncode != 0:
        sys.stderr.write(data.stderr)
        return 1
    vet = subprocess.run(
        [args.cue, "vet", "-c", "-d", "#Overlay", "./norms", "json:", "-"],
        cwd=ROOT,
        input=data.stdout,
        capture_output=True,
        text=True,
        encoding="utf-8",
        check=False,
    )
    if vet.returncode != 0:
        sys.stderr.write(f"{OVERLAY} does not meet #Overlay:\n{vet.stderr}")
        return 1
    print(f"ok   {OVERLAY} meets #Overlay")
    return 0


if __name__ == "__main__":
    sys.exit(main())
