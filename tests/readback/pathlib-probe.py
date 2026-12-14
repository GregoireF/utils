"""Wrong on purpose: the norm asks for pathlib (PTH), ruff's defaults do not."""

import os


def config(home: str) -> str:
    return os.path.join(home, ".config")
