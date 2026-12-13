# 0005. The npm packages are replaced by a family generated from CUE

- Status: accepted; registries superseded by [ADR 0018](0018-distribution.md)
- Date: 2026-11-29

## Context

The old utils published 14 packages under `@gregoiref/*`. addlicense-action
and addlicense-npm still use `@gregoiref/commitlint-config`. Of the tools
utils covers, Biome inherits a config from an npm package; others such as
TypeScript and commitlint do too.

## Decision

- The 14 old packages are deprecated, then removed where npm allows it,
  once no repository depends on them.
- utils publishes a new family, generated from the CUE base, for every tool
  that inherits a config from an npm package. Each package is checked by its
  tool's schema like any other generated config.

## Consequences

- addlicense-action and addlicense-npm migrate first.
- After 72 hours, npm lets an owner unpublish a package only if no other
  public package depends on it, it had fewer than 300 downloads in the last
  week, and it has a single owner (npm unpublish policy, to check again on
  the day). Deprecation covers the rest.
- Which packages make up the new family is decided package by package, each
  with a measured reason to exist.
