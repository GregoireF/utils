# 0009. rumdl, ryl, tombi and typos lint Markdown, YAML, TOML and spelling

- Status: accepted
- Date: 2026-11-30

## Context

A bake-off on 2026-11-30 ran the established tool and the newest serious
one for each format on 1,330 of the user's tracked files and on known
mistakes, each tool released at least 7 days before.

## Decision

| Format | Tool | Measured |
|---|---|---|
| Markdown | rumdl | 5/6 mistakes in 0.26 s; markdownlint-cli2 6/6 in 2.18 s |
| YAML | ryl, with yamllint's default rules | the same findings as yamllint, 0.39 s against 1.56 s |
| TOML | tombi | 4/4, including Cargo.toml against its schema, in 0.07 s |
| Spelling | typos | 6/6 in 0.11 s, the least noise; cspell 5/6 in 8 s |

All four are single binaries, pinned through mise (ADR 0004), configured
from the CUE norms.

## Consequences

- rumdl treats a heading repeated at another level (`# A`, `## A`) as a
  different heading; markdownlint's MD024 does not. Accepted.
- ryl starts from yamllint's default rules (`ryl --migrate-configs`), since
  it enables none without a config; it targets YAML 1.2, so the norm keeps
  `truthy` on for files read by YAML 1.1 parsers (Dependabot, Ruby).
- taplo is not used: its last release is from February 2024, it cannot read
  today's SchemaStore catalog, and on Windows it finds no file argument.
- GitHub Actions linting stays with actionshelf.
