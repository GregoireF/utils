# 0001. Norms and shared configs are written in CUE

- Status: accepted
- Date: 2026-11-29

## Context

utils is the single source of the norms (commit types, labels, changelog,
Dependabot policy, required files) and of the configs shared by the
repositories (Dependabot, golangci-lint, ruff, rustfmt, Biome, EditorConfig
and more). The other repositories apply them; utils itself uses them too.

The format must:

1. catch mistakes inside a norm, including rules across fields;
2. check every generated config against the schema of the tool that reads it;
3. let a repository adjust what the base leaves open, and nothing else;
4. write files that every consumer's parser reads the same way;
5. be usable from the tools that apply the norms (ship-it in Go, actionshelf
   in Python, kiwa in Rust) and comfortable in VS Code.

## Decision

CUE, pinned to the v0.18 LTS line.

## Evidence

Measured in a bake-off on 2026-11-29 against CUE 0.18.0, Pkl 0.33.0,
Nickel 1.18.0, KCL 0.13.3 and YAML with JSON Schema 2020-12, on ship-it's
real norm and on configs from ship-it, kiwa and addlicense:

- All four languages catch the 7 injected mistakes; JSON Schema misses the
  two cross-field ones.
- Tool schemas: CUE imports and uses 5 of 5 (Dependabot, golangci-lint,
  ruff, rustfmt, Biome), KCL 2, Pkl 1; Nickel's converter has no release.
- YAML: `04:00` and `on` stay strings for every parser only with CUE and
  KCL. Ruby, which Dependabot runs on, reads Pkl's and Nickel's output as
  numbers and booleans.
- VS Code: only CUE has a maintained extension on the Marketplace in 2026.
- The CUE engine is a Go library: ship-it can evaluate norms without a
  binary.

## Consequences

- Two layers: the utils base and the repository. A value the base writes as
  a default (`*v | _`) is open; a plain value is locked. A third layer, such
  as ship-it's user file, is merged by the tool that owns it.
- Cross-field rules carry an explicit `error()` message.
- Tool schemas are imported with `cue import jsonschema:`, stored with their
  source URL and download date, and updated by a reviewed change.
- Generated YAML is read back in CI by the consumer's parser.
- Consumers read the files utils exports; only utils' CI needs `cue`.
- Contributors install `cue` (winget `CueLang.Cue`) and the
  `cuelangorg.vscode-cue` extension.

## Alternatives

- Pkl: best error messages and layering on any number of layers, but its
  schema converter fails on 4 of 5 tool schemas with Pkl 0.33, and its YAML
  is misread by Ruby.
- Nickel: Rust engine and priority-based layering, but no released schema
  converter and the same YAML issue.
- KCL: safe YAML and Go/Python bindings, but 3 of 5 imported schemas do not
  compile, and its VS Code extension has not changed since 2024.
- YAML with JSON Schema: simplest, but cannot hold rules across fields.

## Revisited on 2026-12-11

The architecture review asked again whether CUE is the best choice, against
the norms written in TypeScript (Zod for the norms, Ajv for the tools'
schemas used as published). Round 5 of the bake-off measured
a tie on the checks (7/7 mistakes, 14/15 broken tool values for both) and
kept CUE for what it costs utils: one binary instead of 25 npm packages,
YAML safe by default, and Go types for ship-it. TypeScript repositories get
the norms' types from the npm packages, generated from `packages/json/*.schema.json`.
