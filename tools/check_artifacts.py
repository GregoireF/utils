"""Refuses compiled artifacts in a repository (OSPS QA-05.01, QA-05.02).

The list comes from the norms (packages/json/norms.json, security.forbiddenArtifacts):
a file is refused when its extension is listed or when its first bytes are
an executable's (PE, ELF, Mach-O), so a renamed binary is caught too.

In a git work tree the files checked are the tracked ones (git ls-files).
Elsewhere every file is checked, except .git and the paths the root
.gitignore lists, matched as simple glob patterns.

Usage:
    python tools/check_artifacts.py [--norms PATH] [ROOT]
"""

from __future__ import annotations

import argparse
import fnmatch
import json
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent


def tracked(root: Path) -> list[Path] | None:
    try:
        out = subprocess.run(
            ["git", "-C", str(root), "ls-files", "-z"],
            capture_output=True,
            check=True,
        ).stdout
    except (OSError, subprocess.CalledProcessError):
        return None
    return [root / p for p in out.decode("utf-8").split("\0") if p]


def ignored_patterns(root: Path) -> list[str]:
    gitignore = root / ".gitignore"
    if not gitignore.is_file():
        return []
    lines = gitignore.read_text(encoding="utf-8").splitlines()
    return [
        ln.strip().rstrip("/") for ln in lines if ln.strip() and not ln.startswith("#")
    ]


def walk(root: Path) -> list[Path]:
    patterns = ignored_patterns(root)
    files = []
    for path in root.rglob("*"):
        rel = path.relative_to(root).as_posix()
        parts = rel.split("/")
        if ".git" in parts:
            continue
        if any(
            fnmatch.fnmatch(rel, p)
            or fnmatch.fnmatch(rel, p + "/*")
            or any(fnmatch.fnmatch(part, p) for part in parts)
            for p in patterns
        ):
            continue
        if path.is_file():
            files.append(path)
    return files


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--norms", default=str(ROOT / "packages" / "json" / "norms.json")
    )
    parser.add_argument("root", nargs="?", default=str(ROOT))
    args = parser.parse_args()

    policy = json.loads(Path(args.norms).read_text(encoding="utf-8"))["security"][
        "forbiddenArtifacts"
    ]
    extensions = {e.lower() for e in policy["extensions"]}
    magic = [(m["name"], bytes.fromhex(m["hex"])) for m in policy["magic"]]
    longest = max(len(b) for _, b in magic)

    root = Path(args.root).resolve()
    files = tracked(root)
    if files is None:
        files = walk(root)

    refused = []
    for path in files:
        rel = path.relative_to(root).as_posix()
        if path.suffix.lower() in extensions:
            refused.append(f"{rel}: extension {path.suffix}")
            continue
        try:
            with path.open("rb") as f:
                head = f.read(longest)
        except OSError:
            continue
        for name, prefix in magic:
            if head.startswith(prefix):
                refused.append(f"{rel}: {name} executable")
                break

    for line in refused:
        print(f"refused  {line}")
    print(f"{len(files)} files checked, {len(refused)} compiled artifacts")
    return 1 if refused else 0


if __name__ == "__main__":
    sys.exit(main())
