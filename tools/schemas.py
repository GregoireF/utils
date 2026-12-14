"""Imports the tools' official JSON Schemas into CUE packages under schemas/.

schemas/sources.json lists each schema by package name and URL. For each:
download it, inline its remote $refs, rewrite the \\uXXXX escapes RE2 does
not know, store it as schemas/<name>/schema.json, import it with
`cue import jsonschema:` as package <name>, and record its SHA-256 and the
date in schemas/sources.lock.json, so that a schema change is a reviewed diff.

A schema in JSON_ONLY is stored and locked as downloaded, with no CUE
package: CUE cannot import it, and readback checks files against it with
check-jsonschema instead.

Usage:
    python tools/schemas.py [--cue CUE] [--check] [NAME...]

--check downloads nothing: it fails when a stored schema no longer matches
the lock, or has no license annotation of its own in REUSE.toml.
"""

from __future__ import annotations

import argparse
import datetime
import hashlib
import json
import re
import subprocess
import sys
import tomllib
import urllib.error
import urllib.parse
import urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SCHEMAS = ROOT / "schemas"
# Renovate's manager settings refer back to the whole config: CUE reports a
# structural cycle on every manager (measured with cue v0.18.0).
JSON_ONLY = {"renovate"}


def get(url: str) -> bytes:
    """Downloads url; falls back to curl, which uses the system's certificates."""
    try:
        req = urllib.request.Request(url, headers={"User-Agent": "utils-schemas"})
        with urllib.request.urlopen(req, timeout=60) as r:
            return r.read()
    except urllib.error.URLError:
        return subprocess.run(
            ["curl", "-fsSL", "--max-time", "60", url], capture_output=True, check=True
        ).stdout


def get_json(url: str) -> dict:
    return json.loads(get(url).decode("utf-8-sig"))


def bundle(schema: dict, base_url: str) -> dict:
    """Inlines every remote $ref into $defs/ext<n>, rewriting refs to match."""
    defs: dict[str, dict] = {}
    slots: dict[str, str] = {}

    def slot(url: str) -> str:
        if url not in slots:
            slots[url] = f"ext{len(slots)}"
            doc = get_json(url)
            doc.pop("$id", None)
            doc.pop("$schema", None)
            defs[slots[url]] = rewrite(doc, url, f"#/$defs/{slots[url]}")
        return slots[url]

    def rewrite(node, doc_url: str, root: str):
        if isinstance(node, dict):
            out = {}
            for k, v in node.items():
                if k == "$ref" and isinstance(v, str):
                    target, _, frag = v.partition("#")
                    if target:
                        full = urllib.parse.urljoin(doc_url, target)
                        out[k] = (
                            f"#{frag}"
                            if full == base_url
                            else f"#/$defs/{slot(full)}{frag}"
                        )
                    else:
                        out[k] = v if root == "#" else root + frag
                else:
                    out[k] = rewrite(v, doc_url, root)
            return out
        if isinstance(node, list):
            return [rewrite(x, doc_url, root) for x in node]
        return node

    result = rewrite(schema, base_url, "#")
    if defs:
        result.setdefault("$defs", {}).update(defs)
    return result


def re2(node):
    """Rewrites \\uXXXX in patterns as \\x{XXXX}, the form RE2 accepts."""

    def fix(s: str) -> str:
        return re.sub(r"\\u([0-9a-fA-F]{4})", r"\\x{\1}", s)

    if isinstance(node, dict):
        out = {}
        for k, v in node.items():
            if k == "pattern" and isinstance(v, str):
                out[k] = fix(v)
            elif k == "patternProperties" and isinstance(v, dict):
                out[k] = {fix(pk): re2(pv) for pk, pv in v.items()}
            else:
                out[k] = re2(v)
        return out
    if isinstance(node, list):
        return [re2(x) for x in node]
    return node


def sha(path: Path) -> str:
    """SHA-256 of the file as git stores it: a Windows checkout may hold CRLF."""
    return hashlib.sha256(path.read_bytes().replace(b"\r\n", b"\n")).hexdigest()


def main() -> int:
    sys.stdout.reconfigure(encoding="utf-8", newline="\n")
    parser = argparse.ArgumentParser()
    parser.add_argument("--cue", default="cue")
    parser.add_argument("--check", action="store_true")
    parser.add_argument("names", nargs="*")
    args = parser.parse_args()

    sources = json.loads((SCHEMAS / "sources.json").read_text(encoding="utf-8"))
    lock_path = SCHEMAS / "sources.lock.json"
    lock = (
        json.loads(lock_path.read_text(encoding="utf-8")) if lock_path.exists() else {}
    )
    names = args.names or sorted(sources)
    reuse = tomllib.loads((ROOT / "REUSE.toml").read_text(encoding="utf-8"))
    annotated = {p for a in reuse.get("annotations", []) for p in a["path"]}
    failed = False
    for name in names:
        folder = SCHEMAS / name
        stored = folder / "schema.json"
        if args.check:
            ok = stored.exists() and lock.get(name, {}).get("sha256") == sha(stored)
            # A schema keeps its upstream license: without its own REUSE
            # annotation it would silently take utils' license.
            licensed = f"schemas/{name}/**" in annotated
            print(
                f"{name:12} {'ok' if ok else 'CHANGED OR MISSING'}"
                + ("" if licensed else ", NO LICENSE ANNOTATION")
            )
            failed |= not (ok and licensed)
            continue
        url = sources[name]
        folder.mkdir(parents=True, exist_ok=True)
        schema = bundle(get_json(url), url)
        if name in JSON_ONLY:
            stored.write_text(
                json.dumps(schema, indent=1, ensure_ascii=False) + "\n",
                encoding="utf-8",
                newline="\n",
            )
            (folder / "schema.cue").unlink(missing_ok=True)
            lock[name] = {
                "url": url,
                "sha256": sha(stored),
                "date": datetime.date.today().isoformat(),
            }
            print(f"{name:12} stored, JSON only ({lock[name]['sha256'][:12]})")
            continue
        schema = re2(schema)
        stored.write_text(
            json.dumps(schema, indent=1, ensure_ascii=False) + "\n",
            encoding="utf-8",
            newline="\n",
        )
        proc = subprocess.run(
            [
                args.cue,
                "import",
                "-f",
                "-p",
                name,
                "-o",
                str(folder / "schema.cue"),
                "jsonschema:",
                str(stored),
            ],
            capture_output=True,
            text=True,
            encoding="utf-8",
            errors="replace",
            cwd=ROOT,
            check=False,
        )
        if proc.returncode:
            print(f"{name:12} import failed: {proc.stderr.strip()[:200]}")
            failed = True
            continue
        lock[name] = {
            "url": url,
            "sha256": sha(stored),
            "date": datetime.date.today().isoformat(),
        }
        print(f"{name:12} imported ({lock[name]['sha256'][:12]})")
    if not args.check:
        lock_path.write_text(
            json.dumps(dict(sorted(lock.items())), indent=2) + "\n",
            encoding="utf-8",
            newline="\n",
        )
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
