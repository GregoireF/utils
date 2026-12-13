"""Proves that each language's real tools accept the configs utils generates.

For each language, a throwaway project is built in a temporary folder from
the generated files, and the real tool runs on it. Where a tool's schema
cannot catch a mistake (golangci's linter names, tsconfig's option names),
a broken variant must be refused by the tool itself.

Run through mise so the pinned tools are on PATH:
    mise run readback:lang
Needs the network once: Bun fetches TypeScript and Bun's types, cargo-deny
its advisory database.
"""

from __future__ import annotations

import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
CONFIGS = ROOT / "configs"
TYPESCRIPT = "7.0.2"
TYPES_BUN = "1.4.5"


def run(cmd: list[str], cwd: Path) -> tuple[int, str]:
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
    return p.returncode, (p.stdout + p.stderr).strip()


def go(tmp: Path) -> list[tuple[str, bool, str]]:
    good = tmp / "good.yml"
    shutil.copy(CONFIGS / "go" / ".golangci.yml", good)
    bad = tmp / "bad.yml"
    bad.write_text(
        good.read_text(encoding="utf-8").replace("gocritic", "gocritc"),
        encoding="utf-8",
    )
    # `config verify` checks the structure against the same permissive schema
    # utils imports; `linters` resolves every name, so it is the one that
    # refuses an unknown linter.
    c1, o1 = run(["golangci-lint", "config", "verify", "-c", str(good)], tmp)
    c2, o2 = run(["golangci-lint", "linters", "-c", str(good)], tmp)
    c3, o3 = run(["golangci-lint", "linters", "-c", str(bad)], tmp)
    return [
        ("golangci verifies the norm's structure", c1 == 0, o1),
        ("golangci knows every linter the norm enables", c2 == 0, o2),
        (
            "golangci refuses a misspelled linter",
            c3 != 0 and "unknown linters" in o3,
            o3,
        ),
    ]


def typescript(tmp: Path) -> list[tuple[str, bool, str]]:
    for name in ("tsconfig.base.json", "tsconfig.bun.json"):
        shutil.copy(CONFIGS / "typescript" / name, tmp / name)
    (tmp / "src").mkdir()
    (tmp / "package.json").write_text('{"private": true}\n', encoding="utf-8")
    c, o = run(
        ["bun", "add", "--dev", f"typescript@{TYPESCRIPT}", f"@types/bun@{TYPES_BUN}"],
        tmp,
    )
    if c:
        return [("bun installs typescript", False, o)]

    def tsc(project: str, source: str) -> tuple[int, str]:
        (tmp / "src" / "index.ts").write_text(source, encoding="utf-8")
        (tmp / "tsconfig.json").write_text(project, encoding="utf-8")
        return run(["bun", "x", "tsc", "-p", "tsconfig.json"], tmp)

    project = '{"extends": "./tsconfig.bun.json", "include": ["src"]}\n'
    clean = (
        "const items = [1, 2];\nconst first = items[0];\n"
        "export const answer: number = first ?? 0;\n"
    )
    unchecked = "const items = [1, 2];\nexport const answer: number = items[0];\n"
    misspelled = (
        '{"extends": "./tsconfig.bun.json", "include": ["src"],'
        ' "compilerOptions": {"noUncheckedIndexAccess": true}}\n'
    )
    c1, o1 = tsc(project, clean)
    c2, o2 = tsc(project, unchecked)
    c3, o3 = tsc(misspelled, clean)
    return [
        ("tsc accepts the norm on clean code", c1 == 0, o1),
        (
            "tsc refuses an unchecked index (noUncheckedIndexedAccess on)",
            c2 != 0 and "TS2322" in o2,
            o2,
        ),
        ("tsc refuses a misspelled option", c3 != 0, o3),
    ]


def rust(tmp: Path) -> list[tuple[str, bool, str]]:
    lints = (CONFIGS / "rust" / "workspace-lints.toml").read_text(encoding="utf-8")
    (tmp / "Cargo.toml").write_text(
        '[workspace]\nmembers = ["app"]\nresolver = "3"\n\n' + lints, encoding="utf-8"
    )
    app = tmp / "app"
    (app / "src").mkdir(parents=True)
    (app / "Cargo.toml").write_text(
        '[package]\nname = "app"\nversion = "0.1.0"\nedition = "2024"\n'
        'license = "MIT"\npublish = false\n\n[lints]\nworkspace = true\n',
        encoding="utf-8",
    )
    (app / "src" / "main.rs").write_text(
        'fn main() {\n    println!("ok");\n}\n', encoding="utf-8"
    )
    shutil.copy(CONFIGS / "rust" / "deny.toml", tmp / "deny.toml")
    c1, o1 = run(["cargo", "clippy", "--quiet", "--", "-D", "warnings"], tmp)
    (app / "src" / "main.rs").write_text(
        "fn main() {\n    let x = 1u8;\n    unsafe { let _ = x; }\n}\n",
        encoding="utf-8",
    )
    c2, o2 = run(["cargo", "clippy", "--quiet"], tmp)
    (app / "src" / "main.rs").write_text(
        'fn main() {\n    println!("ok");\n}\n', encoding="utf-8"
    )
    c3, o3 = run(["cargo-deny", "check", "licenses", "bans", "sources"], tmp)
    return [
        ("cargo reads the lints table", c1 == 0, o1),
        (
            "unsafe code is refused (unsafe_code = forbid)",
            c2 != 0 and "unsafe" in o2,
            o2,
        ),
        ("cargo-deny reads deny.toml", c3 == 0, o3),
    ]


def dotnet(tmp: Path) -> list[tuple[str, bool, str]]:
    shutil.copy(CONFIGS / "dotnet" / "global.json", tmp / "global.json")
    shutil.copy(
        CONFIGS / "dotnet" / "Directory.Build.props", tmp / "Directory.Build.props"
    )
    (tmp / "App.csproj").write_text(
        '<Project Sdk="Microsoft.NET.Sdk">\n  <PropertyGroup>\n'
        "    <OutputType>Exe</OutputType>\n"
        "    <TargetFramework>net10.0</TargetFramework>\n"
        "  </PropertyGroup>\n</Project>\n",
        encoding="utf-8",
    )
    (tmp / "Program.cs").write_text(
        'System.Console.WriteLine("ok");\n', encoding="utf-8"
    )
    c, o = run(["dotnet", "build", "--nologo", "-v", "quiet"], tmp)
    return [("dotnet builds with global.json and Directory.Build.props", c == 0, o)]


def main() -> int:
    sys.stdout.reconfigure(encoding="utf-8")
    failed = 0
    for name, check in (
        ("go", go),
        ("typescript", typescript),
        ("rust", rust),
        ("dotnet", dotnet),
    ):
        with tempfile.TemporaryDirectory(prefix=f"readback-{name}-") as tmp:
            for label, ok, out in check(Path(tmp)):
                failed += not ok
                print(
                    f"{'ok  ' if ok else 'FAIL'} {name:10} {label}"
                    + ("" if ok else f"\n{out[-900:]}")
                )
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
