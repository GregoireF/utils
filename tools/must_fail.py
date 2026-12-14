"""Runs tests/must-fail and tests/must-pass.

Each case is a CUE package. A must-fail case proves that a norm or an
imported schema rejects a known mistake: if it validates, the check it
stands for has gone. A must-pass case proves that a real, valid value is
accepted: if it fails, a norm has become too strict.

Usage:
    python tools/must_fail.py [--cue CUE]
"""

from __future__ import annotations

import argparse
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent


def run(cue: str, folder: str, want_reject: bool) -> tuple[int, int]:
    cases = sorted(p for p in (ROOT / "tests" / folder).iterdir() if p.is_dir())
    good = 0
    for case in cases:
        proc = subprocess.run(
            [cue, "vet", "-c", "./" + case.relative_to(ROOT).as_posix()],
            cwd=ROOT,
            capture_output=True,
            text=True,
            encoding="utf-8",
            errors="replace",
            check=False,
        )
        rejected = proc.returncode != 0
        first = (proc.stderr.strip().splitlines() or [""])[0][:90]
        ok = rejected == want_reject
        if want_reject:
            note = first if ok else "validated, the check is gone"
        else:
            note = "accepted" if ok else f"rejected: {first}"
        print(f"{'ok  ' if ok else 'FAIL'} {folder}/{case.name:36} {note}")
        good += ok
    return good, len(cases)


def main() -> int:
    sys.stdout.reconfigure(encoding="utf-8")
    parser = argparse.ArgumentParser()
    parser.add_argument("--cue", default="cue")
    args = parser.parse_args()
    fail_ok, fail_n = run(args.cue, "must-fail", True)
    pass_ok, pass_n = run(args.cue, "must-pass", False)
    print(f"{fail_ok}/{fail_n} cases rejected, {pass_ok}/{pass_n} accepted")
    return 0 if (fail_ok, pass_ok) == (fail_n, pass_n) else 1


if __name__ == "__main__":
    sys.exit(main())
