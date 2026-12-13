# 0011. The tools read the norms from utils, never a copy of their own

- Status: accepted
- Date: 2026-12-11

## Context

On 2026-12-10 the commit types existed three times, written by hand:
ship-it (`internal/core/convention/types.go`, 13 types), homebrew-tap
(`lib/tap/commit_lint.rb`, 13 types) and iac (a ruleset regex with 11).
The iac copy had drifted: no `security` or `wip`, no leading gitmoji, and an
end anchor that rejects any message with a body. Had the rule been switched
on, it would have refused every ship-it commit. ship-it also kept the label
taxonomy, its colors and the header limits in code.

## Decision

utils exports one contract, `#Norms` (`norms/contract.cue`):

- `packages/json/norms.json`, with `packages/json/norms.schema.json`, for any language;
- a Go package, `packages/go/norms` (generated types, embedded data, a
  loader and the compiled header pattern);
- `norms.Vendor(pkg, version)`, which writes that package into a program
  whose core may not import a third-party module. ship-it's ADR-0017
  forbids it, so ship-it's own generator (`tools/gen`) writes
  `internal/core/norms` from it, and its existing up-to-date test catches
  any drift.

Each tool reads the contract:

| Tool | Reads | Proof |
|---|---|---|
| ship-it | commit types, gitmoji, limits, labels, area color (vendored Go package) | full suite green, architecture test included |
| homebrew-tap | commit types and limits (`lib/tap/norms.json`) | 123 tests green; renaming a type in the copy makes them fail |
| iac | `commits.headerPattern` (`norms.json` in the repository module) | `tofu test` 20/20; the old pattern fails the new assertion |

## Consequences

- A norm changes in one place, `norms/`; the copies are generated, marked
  as such, and each consumer's tests fail if its copy is stale.
- `headerPattern` is RE2 and not anchored at the end: GitHub rulesets match
  the whole commit message.
- Until utils is released, consumers pin `v0.0.0` and point at the local
  checkout (`replace ../utils/packages/go`, or a copied `norms.json`); the
  release will replace that with a tagged version.
- `schemaVersion` changes only when a field is removed or changes meaning.
