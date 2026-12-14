# 0017. Licensing of utils, declared with REUSE

- Status: accepted
- Date: 2026-12-11

## Context

utils holds three kinds of files with different readers: its own code and
norms, the files other repositories copy (configs, templates, community
files), and upstream files it keeps as they are (the tools' JSON Schemas,
the OSPS Baseline, license texts). A single LICENSE file at the root cannot
say which applies where. Two of the upstream schemas, golangci-lint's and
hadolint's, are GPL-3.0; the others are MIT, Apache-2.0 or CC0-1.0.

## Decision

- Code, norms and packages: `MIT OR Apache-2.0`, as kiwa and homebrew-tap.
- Configs, templates and community files: `MIT-0`. A repository that copies
  them owes no notice, so a generated file never carries utils' license
  into it.
- Upstream files keep their license and copyright: the Contributor
  Covenant (CC-BY-SA-4.0), each schema by its project, the OSPS Baseline
  (Apache-2.0).
- Everything is declared with the REUSE specification 3.3, in a
  `REUSE.toml` generated from `norms/licensing.cue`; `LICENSES/` holds every
  license text used; `LICENSE-MIT` and `LICENSE-APACHE` sit at the root and
  at the root of the Go module, where pkg.go.dev looks for them.
- `reuse lint` (the FSFE's tool, 6.3.0) runs in `mise run test`.

addlicense 1.0.1 was measured for inline SPDX headers. It does not handle
`.cue` files, and it writes the expression as `MIT OR APACHE-2.0`, whereas
the canonical SPDX identifier is `Apache-2.0`. Until both are fixed in
addlicense, `REUSE.toml` declares every file, and no file carries a header.

## Consequences

- `reuse lint` reports 366 of 366 files with copyright and license
  information on 2026-12-11.
- The GPL-3.0 schemas are data files kept next to the code, an aggregate;
  they are not linked into any program, and the CUE generated from them is
  declared under the same license.
- A new upstream file needs an entry in `norms/licensing.cue`, or
  `reuse lint` fails.
