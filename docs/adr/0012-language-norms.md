# 0012. Per-language norms come from the fleet's own best practice

- Status: accepted
- Date: 2026-12-11

## Context

Each language had one repository whose configuration was the most complete:
addlicense for Go, kiwa for Rust, telly for .NET, GregoireF for TypeScript
with Bun. The norms take those configurations, setting by setting, rather
than inventing new ones. A setting that only made sense for one project
(telly's French culture, its WPF return types) stays in that project.

## Decision

| Language | Norm | From |
|---|---|---|
| Go | golangci-lint v2: the standard linters plus bodyclose, exhaustive, goconst, gocritic, gocyclo (15), godot, misspell, nestif, nilerr, prealloc, revive, unconvert, unparam; goimports | addlicense |
| Rust | edition 2024; `rust-toolchain.toml` at 1.100.1 with rustfmt and clippy; `[workspace.lints]`: unsafe code forbidden, every clippy lint a warning; `deny.toml` | kiwa |
| TypeScript | `tsconfig.base.json`: strict, `noUncheckedIndexedAccess`, unused code reported; `tsconfig.bun.json` for Bun | GregoireF, plus `noUncheckedIndexedAccess` (decided on 2026-12-11: 20 errors in 8 files on GregoireF) |
| JS/TS format | Biome at 80 columns (ADR 0008, confirmed on 2026-12-11 over GregoireF's 140) | |
| Python | ruff 0.17.6 at 88 columns, lint and format: pycodestyle, Pyflakes, import order, pyupgrade, bugbear, simplify, ruff, Pylint, naming, complexity (10), refurb, perflint, pathlib; the target version comes from `requires-python` (added on 2026-12-12) | utils' tools and Python package, the fleet's first Python |
| .NET | `global.json` 10.0.100, roll forward to the latest feature band; `Directory.Build.props`: latest C#, nullable, `latest-recommended` analyzers, style enforced in build, warnings as errors, deterministic, lock file; the generic C# style rules in `.editorconfig` | telly |

Pinned tools added: golangci-lint 2.15.0, cargo-deny 0.22.3, Bun 1.4.5, and
ruff 0.17.6 for Python.

## Evidence

- Schemas: golangci (at its v2.15.0 tag), rust-toolchain, Cargo (for the
  lints table), tsconfig and global.json are imported; a broken value is
  rejected for Cargo, rust-toolchain and global.json (tests/must-fail).
- golangci's and tsconfig's schemas accept unknown names, so the real tools
  prove those: `golangci-lint linters` refuses a misspelled linter, `tsc`
  refuses a misspelled option and, with the norm, an unchecked index
  (TS2322). Rust refuses `unsafe`; cargo-deny reads `deny.toml`; .NET builds
  with both files (`mise run readback:lang`).
- On addlicense, the Go norm reports 1 issue. On ship-it it reports 1,075:
  545 in tests and 530 in code, including 153 unchecked errors.

## Consequences

- A repository adopting a norm may start from a baseline (only new issues
  fail) and pay the old ones down; ship-it needs that for Go.
- Python's norm came with its first user, utils itself (2026-12-12). On its
  tools, the chosen families found 33 issues, all fixed: 14 `subprocess.run`
  calls with no explicit `check`, 13 long lines, a function of complexity
  13, an unused variable, a magic value, an exception name, a regex flag
  alias, and a list concatenation. The `S` family (bandit) was left
  out: 22 of its 24 findings were the tools' intended subprocess calls, and
  CodeQL covers SAST. `readback` proves ruff refuses `os.path`, which its
  defaults allow; a misspelled key fails the schema (tests/must-fail).
