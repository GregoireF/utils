# 0016. Lock files, compiled artifacts and VEX documents

- Status: accepted
- Date: 2026-12-11

## Context

Three OSPS Baseline requirements were open after ADR 0015:

- BR-05.01 and QA-02.01 want dependencies resolved the same way on every
  machine. The fleet audit of 2026-11-29 found manifests in every stack,
  but no norm required the lock file next to them.
- QA-05.01 and QA-05.02 forbid generated executables and unreviewable
  binaries in version control. The same audit found 1,438 binary assets in
  one repository; `.gitattributes` marks binaries but refuses none.
- VM-04.02 wants a machine-readable statement when a reported
  vulnerability does not affect a project. ADR 0015 exempts such a
  vulnerability from the SCA policy, but no format was chosen.

## Decision

`norms/supplychain.cue`, exported in `packages/json/norms.json` under `security`:

- **Lock files.** Each stack commits its lock file: `go.sum`, `Cargo.lock`
  (libraries too, as Cargo has advised since August 2023), `bun.lock` or,
  on Node, `package-lock.json` or `pnpm-lock.yaml`, `packages.lock.json`
  (already turned on by `RestorePackagesWithLockFile`) and `uv.lock`.
- **Compiled artifacts.** A list of extensions (`.exe`, `.dll`, `.so`,
  `.jar`, `.pyc`...) and of executable signatures (PE, ELF, Mach-O), so a
  renamed binary is refused too. `tools/check_artifacts.py` applies it to
  any repository: the tracked files in a git work tree, every file not
  ignored elsewhere. Images and fonts are data and stay allowed.
- **VEX.** [OpenVEX](https://github.com/openvex/spec) 0.2.0, one document
  per vulnerability in `.vex/<id>.openvex.json`. OpenVEX was chosen over
  CycloneDX VEX and CSAF because it is a standalone, minimal JSON format
  with an official JSON Schema and a CLI, vexctl, and because scanners
  such as Trivy and Grype read it. The schema is imported pinned to its
  last commit (`schemas/openvex`); `#VexDocument` adds two fleet rules:
  a `not_affected` statement carries the machine-readable `justification`
  (the schema accepts a free-text impact statement alone), and every
  statement names its products.

## Consequences

- `mise run test` proves each rule bites: two VEX must-fail cases (one
  refused by the schema, one only by the fleet rule), a valid must-pass
  document, and unit tests where `check_artifacts.py` must refuse an
  `.exe`, an ELF renamed `logo.png` and a Mach-O file.
- `mise run readback` has vexctl read the must-pass document.
- Enforcing the lock files and the artifact check in each repository's CI
  is actionshelf's; this ADR only states the rule and ships the check.
