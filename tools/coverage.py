"""Runs the tests of a package of utils and fails under the coverage norm.

The minimum comes from norms/quality.cue (coverage.minimumPercent). Each
language measures with its own tool: `go test -cover`, `bun test
--coverage`, coverage.py, and cargo-llvm-cov. For npm, Biome runs first
with the fleet's preset; for Rust, clippy (warnings are errors), rustfmt
and cargo-deny, as the Rust norm asks.

Run through mise so the pinned tools are on PATH:
    mise exec -- python -I tools/coverage.py go|npm|python|rust
"""

from __future__ import annotations

import json
import os
import re
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
PACKAGES = ROOT / "packages"


class CheckError(Exception):
    pass


def run(
    cmd: list[str],
    cwd: Path,
    env: dict[str, str] | None = None,
    show: bool = True,
    stdout_only: bool = False,
) -> str:
    """Runs cmd and returns its output (stdout and stderr, unless stdout_only)."""
    exe = shutil.which(cmd[0])
    if not exe:
        raise CheckError(f"{cmd[0]} not on PATH: run through mise")
    p = subprocess.run(
        [exe, *cmd[1:]],
        cwd=cwd,
        capture_output=True,
        text=True,
        encoding="utf-8",
        errors="replace",
        env={**os.environ, **(env or {})},
        check=False,
    )
    out = p.stdout + p.stderr
    if show:
        print(out, end="" if out.endswith("\n") else "\n")
    if p.returncode:
        if not show:
            print(out)
        raise CheckError(f"{' '.join(cmd)} exited {p.returncode}")
    return p.stdout if stdout_only else out


def minimum() -> float:
    out = run(
        ["cue", "export", "./norms", "-e", "coverage", "--out", "json"],
        ROOT,
        show=False,
        stdout_only=True,
    )
    return float(json.loads(out)["minimumPercent"])


def go() -> dict[str, float]:
    """One "coverage: N% of statements" per package."""
    out = run(["go", "test", "-count=1", "-cover", "./..."], PACKAGES / "go")
    return {
        pkg: float(pct)
        for pkg, pct in re.findall(
            r"^ok\s+(\S+)\s.*coverage: ([\d.]+)% of statements", out, re.MULTILINE
        )
    }


def npm() -> dict[str, float]:
    """Biome with the fleet's preset, then Bun's "All files" row, lines column."""
    run(
        [
            "biome",
            "check",
            "--config-path=../../../configs/biome/biome.json",
            "index.js",
            "index.d.ts",
            "test",
        ],
        PACKAGES / "npm" / "norms",
    )
    out = run(["bun", "test", "--coverage"], PACKAGES / "npm" / "norms")
    m = re.search(r"All files\s*\|\s*[\d.]+\s*\|\s*([\d.]+)", out)
    return {"@gregoiref/norms": float(m.group(1))} if m else {}


def python() -> dict[str, float]:
    """coverage.py, statements and branches, over the whole package."""
    pkg = PACKAGES / "python"
    with tempfile.TemporaryDirectory() as tmp:
        env = {
            "PYTHONPATH": str(pkg / "src"),
            "COVERAGE_FILE": str(Path(tmp) / ".coverage"),
        }
        run(
            [
                "coverage",
                "run",
                "--branch",
                "--source=gregoiref_norms",
                "-m",
                "unittest",
                "discover",
                "-s",
                "tests",
            ],
            pkg,
            env,
        )
        total = run(
            ["coverage", "report", "--format=total", "--precision=1"],
            pkg,
            env,
            show=False,
            stdout_only=True,
        )
    return {"gregoiref-norms": float(total.strip())}


def rust() -> dict[str, float]:
    """clippy, rustfmt and cargo-deny, then cargo-llvm-cov's line coverage."""
    crate = PACKAGES / "rust"
    run(["cargo", "clippy", "--all-targets", "--locked", "--", "-D", "warnings"], crate)
    run(["cargo", "fmt", "--check"], crate)
    run(["cargo-deny", "check"], crate)
    out = run(
        ["cargo", "llvm-cov", "--locked", "--json", "--summary-only"],
        crate,
        show=False,
        stdout_only=True,
    )
    return {
        "gregoiref-norms": float(
            json.loads(out)["data"][0]["totals"]["lines"]["percent"]
        )
    }


LANGUAGES = {"go": go, "npm": npm, "python": python, "rust": rust}


def main() -> int:
    sys.stdout.reconfigure(encoding="utf-8")
    args = sys.argv[1:]
    if len(args) != 1 or args[0] not in LANGUAGES:
        print(f"usage: coverage.py {{{'|'.join(LANGUAGES)}}}")
        return 2
    try:
        floor = minimum()
        shares = LANGUAGES[args[0]]()
    except CheckError as e:
        print(f"FAIL {e}")
        return 1
    if not shares:
        print("FAIL no coverage figure found")
        return 1
    for pkg, pct in shares.items():
        print(f"{'ok  ' if pct >= floor else 'LOW '} {pct:5.1f}%  {pkg}")
    print(f"minimum {floor:.0f}% (norms/quality.cue)")
    return 0 if all(pct >= floor for pct in shares.values()) else 1


if __name__ == "__main__":
    sys.exit(main())
