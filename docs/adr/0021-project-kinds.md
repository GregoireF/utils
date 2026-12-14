# 0021. A catalog of project kinds, and when utils splits

- Status: accepted
- Date: 2026-12-12

## Context

`#Repository` knew eight kinds and seven stacks. The fleet already holds a
static site (portfolio, Astro), a web application (wrapped-github), a
desktop application (telly, .NET), a PowerShell script (n1kit), reusable
workflows (actionshelf-catalog), and a platform repository with OpenTofu
and Kubernetes (iac). The maintainer asked on 2026-12-11 for web sites and
applications, APIs with a database, workflows, infrastructure, and scripts
to be designed too. A Discord bot was left out with hosting, which is set
aside: anything running all day needs a host the zero budget does not
cover yet (iac's ADR 0012).

The only rule tying a kind to a stack was "an action is not written in
Rust".

## Decision

- `norms/kinds.cue` lists 15 kinds and 11 stacks. Each kind states the
  stacks it takes, the fleet's repositories that are examples of it, what
  its tests must prove, and its open decisions. The
  [project kinds reference](../reference/project-kinds.md) is generated
  from it.
- A repository's main stack must be one its kind takes; this replaces the
  rule on actions. A must-fail case (a site in Go) and a must-pass case (an
  API in Go with OpenTofu next to it) hold it.
- A framework or a tool is named only once a bake-off per kind has chosen
  it. Until then, it is listed as open. The proofs are categories (unit,
  fuzz, contract, migration, a11y, perf budget…), so the catalog decides
  what a test suite proves, not which tool proves it.
- utils stays one repository. It splits a part out when a measurement asks
  for it: that part releases on a cycle the rest does not follow, its CI
  time outgrows the rest, or another owner takes it over. The templates
  and the community files already left on these grounds.

## Consequences

- New values in `#Stack` and `#Kind` are additive: `schemaVersion` stays 1,
  and iac's requests keep validating.
- The templates read the catalog for their questions: a stack the kind does
  not take is never offered.
- Each open decision becomes a bake-off and an ADR before a template uses
  it.
