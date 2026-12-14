"""Proves that each real tool accepts the config utils generates for it.

Each tool runs with its generated config on tests/readback/, which is clean
under every rule: any exit code other than 0 means the tool rejected the
config or the norm and the sample disagree. The generated dependabot.yml is
also read by Ruby, which Dependabot runs on, and must give back exactly the
value the norm exports (emoji included).

Run through mise so the pinned tools are on PATH:
    mise run readback
"""

from __future__ import annotations

import json
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
S = "tests/readback"

CHECKS = [
    # From the sample folder: run from the root, Biome also finds the configs
    # elsewhere in the tree and refuses nested root configurations.
    (
        "biome",
        [
            "@" + S,
            "biome",
            "check",
            "--config-path=../../configs/biome/biome.json",
            "sample.ts",
        ],
    ),
    (
        "rumdl",
        ["rumdl", "check", "--config", "configs/markdownlint/.markdownlint.json", S],
    ),
    ("ryl", ["ryl", "check", "-c", "configs/ryl/.ryl.toml", f"{S}/sample.yml"]),
    # british.txt is the en-us probe below, wrong on purpose.
    (
        "typos",
        [
            "typos",
            "--config",
            "configs/typos/_typos.toml",
            "--exclude",
            "british.txt",
            S,
        ],
    ),
    (
        "hadolint",
        ["hadolint", "-c", "configs/hadolint/.hadolint.yaml", f"{S}/Dockerfile"],
    ),
    (
        "lychee",
        [
            "lychee",
            "--config",
            "configs/lychee/lychee.toml",
            "--no-progress",
            f"{S}/sample.md",
        ],
    ),
    ("vale sync", ["vale", "--config", "configs/vale/.vale.ini", "sync"]),
    ("vale", ["vale", "--config", "configs/vale/.vale.ini", f"{S}/sample.md"]),
    ("harper", ["harper-cli", "lint", f"{S}/sample.md"]),
    (
        "ruff",
        ["ruff", "check", "--config", "configs/python/ruff.toml", f"{S}/sample.py"],
    ),
    (
        "ruff fmt",
        [
            "ruff",
            "format",
            "--check",
            "--config",
            "configs/python/ruff.toml",
            f"{S}/sample.py",
        ],
    ),
    # Renovate's schema, pinned in schemas/renovate: CUE cannot import it.
    (
        "jsonschema",
        [
            "check-jsonschema",
            "--schemafile",
            "schemas/renovate/schema.json",
            "packages/renovate/default.json",
        ],
    ),
    # Renovate itself, reading the preset as a repository's config: --strict
    # also fails on a warning or a needed migration.
    (
        "renovate",
        [
            "renovate-config-validator",
            "--strict",
            "--no-global",
            "packages/renovate/default.json",
        ],
    ),
]


def run(cmd: list[str]) -> tuple[int, str]:
    """Runs cmd from the root, or from the folder named by a leading "@dir"."""
    cwd = ROOT
    if cmd[0].startswith("@"):
        cwd, cmd = ROOT / cmd[0][1:], cmd[1:]
    exe = shutil.which(cmd[0])
    if not exe:
        return 127, f"{cmd[0]} not on PATH: run through mise"
    p = subprocess.run(
        [exe, *cmd[1:]],
        cwd=cwd,
        capture_output=True,
        text=True,
        encoding="utf-8",
        errors="replace",
        check=False,
    )
    out = (p.stdout + p.stderr).strip()
    # A deprecation is a config the next major version will reject.
    if p.returncode == 0 and "DEPRECATED" in out:
        return 1, out
    return p.returncode, out


def dependabot_in_ruby() -> tuple[str, str]:
    """Parses the generated dependabot.yml with Ruby's YAML (Psych), in Docker.

    Returns ("ok" | "fail" | "skip", why). Without a running Docker daemon the
    check is skipped, and says so.
    """
    expected = json.loads(
        subprocess.run(
            [
                "cue",
                "export",
                "./generate",
                "-e",
                "_checked.dependabot",
                "--out",
                "json",
            ],
            cwd=ROOT,
            capture_output=True,
            text=True,
            encoding="utf-8",
            check=True,
        ).stdout
    )
    if (
        not shutil.which("docker")
        or subprocess.run(
            ["docker", "info"], capture_output=True, check=False
        ).returncode
    ):
        return "skip", "no running Docker daemon: Ruby read-back not done"
    script = (
        "require 'yaml'; require 'json'; puts JSON.generate(YAML.safe_load(STDIN.read))"
    )
    p = subprocess.run(
        ["docker", "run", "--rm", "-i", "ruby:3.4-slim", "ruby", "-e", script],
        input=(ROOT / "configs/dependabot/fleet.dependabot.yml").read_text(
            encoding="utf-8"
        ),
        capture_output=True,
        text=True,
        encoding="utf-8",
        check=False,
    )
    if p.returncode:
        return "fail", p.stderr.strip()[-300:]
    same = json.loads(p.stdout) == expected
    return (
        ("ok", "Ruby reads the same value")
        if same
        else ("fail", "Ruby reads a different value")
    )


def house_style() -> tuple[bool, str]:
    """Each rule of the GregoireF Vale style must fire on house-style.md."""
    rules = {p.stem for p in (ROOT / "configs/vale/styles/GregoireF").glob("*.yml")}
    _, out = run(
        [
            "vale",
            "--config",
            "configs/vale/.vale.ini",
            "--output=line",
            f"{S}/house-style.md",
        ]
    )
    fired = {r for r in rules if f"GregoireF.{r}" in out}
    missing = sorted(rules - fired)
    return not missing, f"{len(fired)}/{len(rules)} rules fire" + (
        f"; silent: {', '.join(missing)}" if missing else ""
    )


def vex() -> tuple[bool, str]:
    """vexctl reads the must-pass VEX document and keeps its statement.

    vexctl does not validate a document (it accepts any status): the schema
    and #VexDocument do, in tests/must-pass. This proves the format the norm
    asks for is the one the tool reads, with nothing lost.
    """
    path = "tests/must-pass/vex-not-affected/example.openvex.json"
    code, out = run(["vexctl", "merge", path])
    if code:
        return False, out[-400:]
    want = json.loads((ROOT / path).read_text(encoding="utf-8"))["statements"][0]
    got = json.loads(out)["statements"][0]
    keys = ("vulnerability", "products", "status", "justification", "impact_statement")
    lost = [k for k in keys if got.get(k) != want.get(k)]
    return (
        not lost,
        "vexctl keeps the statement"
        if not lost
        else f"vexctl changed: {', '.join(lost)}",
    )


def actionshelf_manifest() -> tuple[str, str]:
    """Vets the generated .github/actionshelf.yml against actionshelf's schema.

    The schema comes from the installed tool (`actionshelf schema`), so it is
    the one `actionshelf sync` applies. actionshelf is not pinned in mise yet
    (it is not published): without it on PATH the check is skipped, and says so.
    """
    if not shutil.which("actionshelf"):
        return "skip", "actionshelf not on PATH: manifest read-back not done"
    code, schema = run(["actionshelf", "schema"])
    if code:
        return "fail", schema[-300:]
    with tempfile.TemporaryDirectory() as tmp:
        (Path(tmp) / "schema.json").write_text(schema, encoding="utf-8")
        # cue refuses paths of another drive than its working folder: copy
        # the manifest next to the schema and run from there.
        shutil.copy(ROOT / ".github/actionshelf.yml", tmp)
        code, out = run(
            [
                "@" + tmp,
                "cue",
                "import",
                "-l",
                "#Manifest:",
                "jsonschema:",
                "schema.json",
            ]
        )
        if not code:
            code, out = run(
                [
                    "@" + tmp,
                    "cue",
                    "vet",
                    "-c",
                    "-d",
                    "#Manifest",
                    "schema.cue",
                    "actionshelf.yml",
                ]
            )
    return (
        ("ok", "the manifest meets actionshelf's schema")
        if not code
        else ("fail", out[-400:])
    )


def main() -> int:
    sys.stdout.reconfigure(encoding="utf-8")
    failed = 0
    for name, cmd in CHECKS:
        code, out = run(cmd)
        ok = code == 0
        failed += not ok
        print(
            f"{'ok  ' if ok else 'FAIL'} {name:10} exit={code}"
            + ("" if ok else f"\n{out[-800:]}")
        )
    ok, why = house_style()
    failed += not ok
    print(f"{'ok  ' if ok else 'FAIL'} {'house style':10} {why}")
    # Published text is American English (ADR 0014): British spellings fail.
    code, out = run(
        ["typos", "--config", "configs/typos/_typos.toml", f"{S}/british.txt"]
    )
    ok = code != 0 and "behavior" in out and "organization" in out
    failed += not ok
    print(
        f"{'ok  ' if ok else 'FAIL'} {'en-us':10} typos refuses British spellings"
        + ("" if ok else f"\n{out[-400:]}")
    )
    # The Python norm goes beyond ruff's defaults: pathlib (PTH) is one of them.
    probe = f"{S}/pathlib-probe.py"
    code, out = run(["ruff", "check", "--config", "configs/python/ruff.toml", probe])
    default_code, _ = run(["ruff", "check", "--isolated", probe])
    ok = code != 0 and "PTH118" in out and default_code == 0
    failed += not ok
    print(
        f"{'ok  ' if ok else 'FAIL'} {'pathlib':10} "
        "ruff refuses os.path, which its defaults allow"
        + ("" if ok else f"\n{out[-400:]}")
    )
    ok, why = vex()
    failed += not ok
    print(f"{'ok  ' if ok else 'FAIL'} {'vex':10} {why}")
    status, why = actionshelf_manifest()
    failed += status == "fail"
    print(f"{status.upper() if status != 'ok' else 'ok':4} {'actionshelf':10} {why}")
    status, why = dependabot_in_ruby()
    failed += status == "fail"
    print(f"{status.upper() if status != 'ok' else 'ok':4} {'dependabot':10} {why}")
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
