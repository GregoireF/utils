# 0018. How the products of utils reach a repository

- Status: accepted
- Date: 2026-12-11
- Supersedes: the registry part of [ADR 0005](0005-npm-packages.md)

## Context

utils generates configurations for 15 tools, the community files, and the
norms as data. The tools differ in how they read a configuration. Biome,
tsconfig, and ship-it can extend a configuration published elsewhere; the
schemas of golangci-lint, cargo-deny, typos, hadolint, ryl, and lychee have
no such field, and markdownlint's `extends` takes a local path only (the
schemas in `schemas/`, read on 2026-12-11). iac's ADR 0006 makes
actionshelf the writer of a repository's files after day 0, and the
templates the writer of day-0 code and docs.

## Decision

- Each folder of `configs/` names its delivery in `norms/distribution.cue`,
  with the reason. `mise run gen` stops when a folder has none. The
  [distribution reference](../reference/distribution.md) lists them.
- A tool that extends a package gets a package. ship-it extends a file of a
  GitHub repository pinned to a full commit SHA, and Vale downloads a style
  from a URL: both take a file from a utils release, with no package.
- A tool that reads a local file only gets a copy written by actionshelf,
  which keeps it current. One writer per file after day 0: a template that
  also updated these files would compete with actionshelf.
- Registries: npm packages on GitHub Packages, scope `@gregoiref`; the Go
  module through the Go module proxy; Python packages on PyPI; crates on
  crates.io. The community files live in `GregoireF/.github`.
- Each package has its own SemVer version and its own tag. A Go module in a
  subfolder must carry that path in its tag, so the Go module's tags are
  `packages/go/v<version>`.

## Consequences

- Installing a package from GitHub Packages needs a token with
  `read:packages`, even for a public package. Every repository and every CI
  job that installs a preset sets one up. The maintainer chose this over
  the public npm registry on 2026-12-11.
- actionshelf does not write configuration files yet: until it does, the
  local-only configurations have no automatic delivery.
- A change to the Rust lints releases no npm package, and the reverse.
- A new folder in `configs/` needs a delivery before it can be generated.
