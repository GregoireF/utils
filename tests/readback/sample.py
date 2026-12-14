"""A clean sample: every rule of the Python norm accepts it."""

from pathlib import Path


def first_line(path: Path) -> str:
    """Returns the first line of a text file."""
    with path.open(encoding="utf-8") as f:
        return f.readline().rstrip("\n")
