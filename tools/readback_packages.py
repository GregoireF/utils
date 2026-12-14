"""Proves each package works from the consumer's side, as published.

- npm: `npm pack` holds the files each package.json lists; a throwaway
  project installs the packed tarballs, Biome extends @gregoiref/biome-config
  (and refuses tabs, which only the preset forbids), tsc extends
  @gregoiref/tsconfig (and refuses an unchecked index), and tsc checks
  norms.json against the generated types and a typed import of
  @gregoiref/norms;
- Python: `uv build` makes the wheel, a fresh virtual environment installs
  it, and its Python reads the norms;
- Rust: `cargo package` builds the crate from its packaged files only.

Needs the network: Bun fetches TypeScript, uv fetches uv_build, cargo reads
the crates.io index. Run through mise so the pinned tools are on PATH:
    mise run readback:packages
"""

from __future__ import annotations

import json
import os
import shutil
import subprocess
import sys
import tarfile
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
NPM = ROOT / "packages" / "npm"
TYPESCRIPT = "7.0.2"
TYPES_BUN = "1.4.5"


def run(
    cmd: list[str], cwd: Path, env: dict[str, str] | None = None
) -> tuple[int, str]:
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
        env={**os.environ, **(env or {})},
        check=False,
    )
    return p.returncode, (p.stdout + p.stderr).strip()


def npm_checks(tmp: Path) -> list[tuple[str, bool, str]]:
    results = []
    packs = tmp / "packs"
    packs.mkdir()
    tarballs = {}
    for pkg in sorted(p for p in NPM.iterdir() if (p / "package.json").exists()):
        manifest = json.loads(
            (pkg / "package.json").read_text(encoding="utf-8", newline="\n")
        )
        code, out = run(
            ["npm", "pack", "--json", "--pack-destination", str(packs)], pkg
        )
        if code:
            results.append((f"npm pack {pkg.name}", False, out[-400:]))
            continue
        info = json.loads(out[out.index("[") :])[0]
        packed = {f["path"] for f in info["files"]}
        missing = sorted(set(manifest["files"]) - packed)
        results.append(
            (
                f"npm pack {pkg.name}",
                not missing,
                f"{len(packed)} files"
                if not missing
                else f"missing: {', '.join(missing)}",
            )
        )
        tarballs[manifest["name"]] = packs / info["filename"]

    project = tmp / "consumer"
    (project / "src").mkdir(parents=True)
    deps = {name: f"file:{path.as_posix()}" for name, path in tarballs.items()}
    deps.update({"typescript": TYPESCRIPT, "@types/bun": TYPES_BUN})
    (project / "package.json").write_text(
        json.dumps(
            {
                "name": "consumer",
                "private": True,
                "type": "module",
                "devDependencies": deps,
            }
        ),
        encoding="utf-8",
        newline="\n",
    )
    code, out = run(["bun", "install"], project)
    if code:
        return [*results, ("bun installs the packs", False, out[-400:])]

    # Biome: the preset applies only through the package.
    (project / "biome.json").write_text(
        '{"root": true, "extends": ["@gregoiref/biome-config"]}\n',
        encoding="utf-8",
        newline="\n",
    )
    (project / "src" / "clean.ts").write_text(
        "export const answer: number = 42;\n", encoding="utf-8", newline="\n"
    )
    code, out = run(["biome", "check", "src"], project)
    results.append(("biome extends the package", code == 0, out[-300:]))
    (project / "src" / "tabs.ts").write_text(
        "export function f(): number {\n\treturn 1;\n}\n",
        encoding="utf-8",
        newline="\n",
    )
    code, _ = run(["biome", "check", "src"], project)
    results.append(
        (
            "biome applies the preset (tabs refused)",
            code != 0,
            "tabs accepted" if code == 0 else "",
        )
    )
    (project / "src" / "tabs.ts").unlink()

    # tsc: the preset, the types against the data, and a typed import.
    data = (NPM / "norms" / "norms.json").read_text(encoding="utf-8", newline="\n")
    (project / "src" / "data.ts").write_text(
        'import type { Norms } from "@gregoiref/norms";\n\n'
        f"export const data: Norms = {data};\n",
        encoding="utf-8",
        newline="\n",
    )
    (project / "src" / "use.ts").write_text(
        'import norms from "@gregoiref/norms";\n\n'
        "export const names: string[] = norms.commits.types.map((t) => t.name);\n"
        "export const header: boolean = "
        'new RegExp(norms.commits.headerPattern, "u").test("✨ feat: x");\n',
        encoding="utf-8",
        newline="\n",
    )
    (project / "tsconfig.json").write_text(
        '{"extends": "@gregoiref/tsconfig/bun.json",'
        ' "compilerOptions": {"resolveJsonModule": true},'
        ' "include": ["src"]}\n',
        encoding="utf-8",
        newline="\n",
    )
    code, out = run(["bun", "x", "tsc", "-p", "tsconfig.json"], project)
    results.append(
        ("tsc: preset, types match norms.json, typed import", code == 0, out[-400:])
    )
    (project / "src" / "index.ts").write_text(
        "const xs: number[] = [];\nexport const first: number = xs[0];\n",
        encoding="utf-8",
        newline="\n",
    )
    code, _ = run(["bun", "x", "tsc", "-p", "tsconfig.json"], project)
    results.append(
        (
            "tsc applies the preset (unchecked index refused)",
            code != 0,
            "accepted" if code == 0 else "",
        )
    )
    (project / "src" / "index.ts").unlink()
    # The types bite: a value outside an enum is refused.
    wrong = data.replace('"minor"', '"tiny"', 1)
    (project / "src" / "data.ts").write_text(
        'import type { Norms } from "@gregoiref/norms";\n\n'
        f"export const data: Norms = {wrong};\n",
        encoding="utf-8",
        newline="\n",
    )
    code, _ = run(["bun", "x", "tsc", "-p", "tsconfig.json"], project)
    results.append(
        (
            "the types refuse a release that does not exist",
            code != 0,
            "accepted" if code == 0 else "",
        )
    )
    return results


def python_checks(tmp: Path) -> list[tuple[str, bool, str]]:
    dist = tmp / "dist"
    code, out = run(
        ["uv", "build", "--wheel", "--out-dir", str(dist)], ROOT / "packages" / "python"
    )
    if code:
        return [("uv builds the wheel", False, out[-400:])]
    wheel = next(dist.glob("*.whl"))
    venv = tmp / "venv"
    code, out = run(["uv", "venv", "--python", sys.executable, str(venv)], tmp)
    if code:
        return [("uv makes a virtual environment", False, out[-400:])]
    py = (
        venv
        / ("Scripts" if os.name == "nt" else "bin")
        / ("python.exe" if os.name == "nt" else "python")
    )
    code, out = run(["uv", "pip", "install", "--python", str(py), str(wheel)], tmp)
    if code:
        return [("the wheel installs", False, out[-400:])]
    script = (
        "import gregoiref_norms as g, importlib.resources as r; "
        "assert g.commit_type('feat').release.value == 'minor'; "
        "assert r.files('gregoiref_norms').joinpath('py.typed').is_file(); "
        "print(len(g.get().labels))"
    )
    code, out = run([str(py), "-I", "-c", script], tmp)
    return [
        (
            "the installed wheel reads the norms (typed)",
            code == 0,
            f"{out} labels" if code == 0 else out[-400:],
        )
    ]


def rust_checks(tmp: Path) -> list[tuple[str, bool, str]]:
    crate = ROOT / "packages" / "rust"
    target = tmp / "target"
    code, out = run(
        ["cargo", "package", "--locked", "--allow-dirty", "--target-dir", str(target)],
        crate,
        {"CARGO_TARGET_DIR": str(target)},
    )
    if code:
        return [("cargo builds the packaged crate", False, out[-400:])]
    packed = next((target / "package").glob("gregoiref-norms-*.crate"))
    with tarfile.open(packed) as t:
        names = {n.split("/", 1)[1] for n in t.getnames() if "/" in n}
    want = {
        "Cargo.toml",
        "Cargo.lock",
        "norms.json",
        "README.md",
        "LICENSE-MIT",
        "LICENSE-APACHE",
        "src/lib.rs",
        "src/types.rs",
    }
    missing = sorted(want - names)
    return [
        (
            "cargo builds the packaged crate",
            not missing,
            f"{len(names)} files" if not missing else f"missing: {', '.join(missing)}",
        )
    ]


def main() -> int:
    sys.stdout.reconfigure(encoding="utf-8", newline="\n")
    failed = 0
    for name, check in (
        ("npm", npm_checks),
        ("python", python_checks),
        ("rust", rust_checks),
    ):
        with tempfile.TemporaryDirectory() as tmp:
            for label, ok, detail in check(Path(tmp)):
                failed += not ok
                print(
                    f"{'ok  ' if ok else 'FAIL'} {name:6} {label}"
                    + (f": {detail}" if detail and not ok else "")
                )
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
