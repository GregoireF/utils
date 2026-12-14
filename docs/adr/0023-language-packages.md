# 0023. The npm, Python and Rust packages, and the coverage norm

- Status: accepted
- Date: 2026-12-12

## Context

The layout ([ADR 0007](0007-repository-layout.md)) planned three packages
next to the Go module: npm presets and the norms' TypeScript types, a
Python package for actionshelf, and a Rust crate for kiwa. On 2026-12-12
the maintainer asked for all three, generated from the norms and checked
like the Go module, and for every package to cover at least 90% of its
statements.

Measured before deciding:

- `cue exp gengotypes` wrote `any` for `#Repository`, `#LicenseFiles` and
  `#VexStatement`: a struct whose fields depend on an `if` is incomplete
  for it. The Go module covered 25% and 41% of its statements.
- CUE writes no TypeScript, Python or Rust. quicktype 26.0.0 (Apache-2.0,
  published by GitHub Actions with an npm attestation) writes all three
  from a JSON Schema. On `norms.schema.json` as `cue def` exports it, it
  named types after their place (`TypeElement`, `NormsSchema`) and made
  every list and constant optional: `cue def` leaves out of `required` a
  field a value can satisfy by default.
- Biome 2.6.8 extends `@gregoiref/biome-config` through the package's "."
  export, and tsc 7.0.2 extends `@gregoiref/tsconfig/bun.json` through its
  exports. With the preset, Biome refuses tabs and tsc an unchecked index;
  without it, both accept them.
- The crates.io versions of serde and serde_json released in the 7 days
  before the lock were held back. serde_json 1.0.154, the last one older
  than the cooldown, has two advisories (RUSTSEC-2026-0649, 0650) that
  1.0.157 fixes; cargo-deny refuses it.

## Decision

- **Go.** The rules of `#Repository` live in a hidden `_rules` struct, so
  its fields stay plain data and the Go type is a struct. `runtime` is
  optional (absent means Bun) and refused outside TypeScript, with a
  must-fail case. `#LicenseFiles` and `#VexStatement` are internal and
  left out of the Go types.

- **Types.** `tools/gen_bindings.py` tightens `norms.schema.json` from
  `norms.json`, which is concrete: a property present in every instance is
  required, an integer constant is typed as an integer, and each
  definition is titled with its name. quicktype writes the TypeScript,
  Python and Rust types from that schema, and stops the generation if it
  has to leave a type open.

- **Packages.** Manifests, data, license files and READMEs come from
  `generate/packages.cue`; the loaders and their tests are written by
  hand, a few lines each. Each loader refuses a `norms.json` its types do
  not round-trip, as the Go module refuses an unknown field.

  | Package | Name | Content |
  |---|---|---|
  | npm | `@gregoiref/biome-config` | `biome.json`, MIT-0 |
  | npm | `@gregoiref/tsconfig` | `base.json`, `bun.json`, MIT-0 |
  | npm | `@gregoiref/norms` | `norms.json` and its types |
  | PyPI | `gregoiref-norms` | `gregoiref_norms.get()`, typed (`py.typed`) |
  | crates.io | `gregoiref-norms` | `gregoiref_norms::get()` |

- **Coverage.** `norms/quality.cue` holds the minimum, 90%, in the
  contract. `tools/coverage.py` runs each package's tests with its
  language's tool (`go test -cover`, `bun test --coverage`, coverage.py
  7.18.0, cargo-llvm-cov 0.9.3) and fails under it. For Rust, clippy with
  warnings as errors, rustfmt and cargo-deny run first.

- **Consumers.** `mise run readback:packages` packs each npm package and
  installs the tarballs in a throwaway project, where Biome and tsc extend
  the presets and tsc checks `norms.json` against the types; it builds
  the Python wheel and reads the norms from a fresh environment; it builds
  the crate from its packaged files only.

- **Cooldown.** A release that fixes a known vulnerability of a pinned or
  locked dependency skips the 7-day cooldown, as Dependabot's security
  updates already do. The Renovate preset says the same through
  `vulnerabilityAlerts` ([ADR 0022](0022-renovate-preset.md)).

## Consequences

- `repository.schema.json` changed: `runtime` is an optional property
  instead of a default. A request that sets it on a TypeScript repository
  stays valid; iac regenerates its form from the new schema.
- A change to the norms changes four packages at once; each keeps its own
  version and tag ([ADR 0018](0018-distribution.md)).
- The Python tests run under coverage.py's own interpreter, and the
  quicktype parser checks types with `assert`, so `python -O` would skip
  them; the round trip still refuses a field the types do not know.
- cargo-deny warns that the crate uses few of the licenses the fleet
  allows: the list is the fleet's, not the crate's.
