"""Checks norms/osps.cue against the OSPS Baseline files and reports coverage.

Fails if the baseline has a requirement the mapping lacks, if the mapping
names one the baseline does not have, or if the levels disagree. Prints the
count per status for each maturity level.

Usage:
    python tools/osps_check.py [--cue CUE]
Needs PyYAML only through the baseline files, read here with a tiny parser:
the requirement ids and their applicability lines.
"""

from __future__ import annotations

import argparse
import collections
import json
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent


def baseline(version: str) -> dict[str, list[int]]:
    """Requirement id -> maturity levels, read from the baseline YAML files."""
    found: dict[str, list[int]] = {}
    for path in sorted(
        (ROOT / "third_party" / "osps-baseline" / version).glob("OSPS-*.yaml")
    ):
        current = None
        for line in path.read_text(encoding="utf-8").splitlines():
            if m := re.match(r"\s+- id: (OSPS-[A-Z]{2}-\d{2}\.\d{2})\s*$", line):
                current = m.group(1)
                found[current] = []
            elif current and (m := re.match(r"\s+- maturity-(\d)\s*$", line)):
                found[current].append(int(m.group(1)))
    return found


def main() -> int:
    sys.stdout.reconfigure(encoding="utf-8")
    parser = argparse.ArgumentParser()
    parser.add_argument("--cue", default="cue")
    args = parser.parse_args()
    osps = json.loads(
        subprocess.run(
            [args.cue, "export", "./norms", "-e", "osps", "--out", "json"],
            cwd=ROOT,
            capture_output=True,
            text=True,
            encoding="utf-8",
            check=True,
        ).stdout
    )
    mapped = osps["requirements"]
    expected = baseline(osps["version"])
    problems = []
    problems += [f"not mapped: {r}" for r in sorted(set(expected) - set(mapped))]
    problems += [
        f"not in the baseline: {r}" for r in sorted(set(mapped) - set(expected))
    ]
    problems += [
        f"levels differ for {r}: baseline {expected[r]}, mapping {mapped[r]['levels']}"
        for r in sorted(set(expected) & set(mapped))
        if sorted(expected[r]) != sorted(mapped[r]["levels"])
    ]
    for p in problems:
        print("FAIL", p)
    print(
        f"OSPS Baseline {osps['version']}: {len(expected)} requirements, "
        f"{len(mapped)} mapped"
    )
    for level in (1, 2, 3):
        counts = collections.Counter(
            r["status"] for r in mapped.values() if level in r["levels"]
        )
        print(
            f"  maturity {level}: "
            + ", ".join(
                f"{k} {counts[k]}"
                for k in ("met", "reported", "partial", "missing", "retired")
                if counts[k]
            )
        )
    owners = collections.Counter(
        r["owner"] for r in mapped.values() if r["status"] in ("missing", "partial")
    )
    print(
        "  open (partial or missing) by owner: "
        + ", ".join(f"{k} {v}" for k, v in owners.most_common())
    )
    return 1 if problems else 0


if __name__ == "__main__":
    sys.exit(main())
