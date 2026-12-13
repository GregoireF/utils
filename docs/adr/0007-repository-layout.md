# 0007. Layout of the utils repository

- Status: accepted
- Date: 2026-11-29, revised 2026-12-11 twice

## Context

The first layout (2026-11-29) mixed hand-written sources, generated files
and research at the root. The architecture review of 2026-12-11 asked for a
layout where a reader tells the source from the product at a glance, and
where every product sits where its consumer expects it. The same day, the
templates moved to their own repository
([ADR 0019](0019-templates-and-copier.md)).

## Decision

```text
utils/
  .github/      utils' profile, actionshelf manifest, ship-it settings,
                CODEOWNERS (all generated)
  .mise/locks/  the lock of each Python or npm tool's dependencies
  norms/        the norms, in CUE: the only hand-written source of a norm
  schemas/      the tools' JSON Schemas, imported in CUE, pinned by SHA-256
  generate/     the CUE generators: norms in, every product out
  packages/     what consumers install, one folder per ecosystem
    go/         Go module of the norms (read by ship-it)
    json/       norms.json and the JSON Schemas, for any language
    npm/        @gregoiref/* presets and the norms' TypeScript types
    python/     Python package of the norms (read by actionshelf)
    rust/       Rust crate of the norms (read by kiwa)
    renovate/   the fleet's Renovate preset
  configs/      raw configuration files, one folder per tool
  community/    the default community files of GregoireF/.github
  changelog.d/  changelog fragments, folded into CHANGELOG.md at release
  tools/        utils' own tooling
  tests/        must-fail and must-pass cases, read-back fixtures
  third_party/  upstream data read by the checks (OSPS Baseline)
  docs/         Diátaxis pages and ADRs
  mise.toml     tools, tasks, and lock settings (generated)
  mise.lock     each tool's URL, SHA-256, and provenance, per platform
```

The studies behind the ADRs are kept by the maintainer outside the
repository; each ADR states the figures it relies on.

## Consequences

- `norms/`, `schemas/`, `generate/`, `tools/`, `tests/` and `docs/` (except
  `docs/reference/`) are written by hand. Everything under `packages/`,
  `configs/`, `community/`, `.github/` and `docs/reference/` is generated,
  marked as such, and checked up to date by `mise run test`, except the
  loader and the tests of each package
  ([ADR 0023](0023-language-packages.md)).
- Each package has its own version and tag, such as
  `packages/npm/biome-config/v1.2.0` or `packages/go/v1.2.0`; Go requires
  the subfolder in the tag ([ADR 0018](0018-distribution.md)).
- A consumer that cannot use a package reads `packages/json/norms.json`.
