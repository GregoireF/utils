# 0020. Integrity by SHA-256, authenticity by provenance

- Status: accepted
- Date: 2026-12-11

## Context

utils pins its schemas and tools by SHA-256. A digest proves that the bytes
are the ones first seen; it says nothing about who produced them. No
practical collision of SHA-256 is known, so a longer digest would not close
that gap. A signature or a build attestation from the publisher does.

`mise lock` (mise 2026.11.12) was run on 2026-12-11 for Linux, macOS, and
Windows. It records a URL and a SHA-256 for each of the 22 tools on each
platform, and the provenance the publisher offers: GitHub attestations for
8 tools (uv, Biome, golangci-lint, hadolint, rumdl, tombi, ryl, Python),
cosign for vexctl, nothing for the 13 others, addlicense among them. For
`reuse`, installed with pipx, mise writes a `uv.lock` with 310 SHA-256
hashes under `.mise/locks/`.

## Decision

- SHA-256 stays the digest for integrity: schemas in
  `schemas/sources.lock.json`, tools in `mise.lock`.
- Where a publisher signs or attests a release, it is verified. mise does
  it for the tools by default; `norms/supplychain.cue` (`toolLock`) adds
  `locked` and `locked_verify_provenance`, so a tool installs only from the
  lock and its provenance is checked again on each install.
- `mise.lock` and `.mise/locks/` are committed.
- The fleet's own tools publish attestations. addlicense does not yet.

## Consequences

- With an altered checksum in `mise.lock`, `mise install` fails and names
  the expected and actual digests (measured on 2026-12-11).
- Changing a tool's version means running `mise lock` and reviewing the
  diff.
- The schemas have no publisher signature to check: their digest and a
  pin to a tag or a commit are all that exist upstream.
