# 0004. Tasks and tool versions are declared in mise.toml

- Status: accepted
- Date: 2026-11-29

## Context

Every repository builds, tests, lints, formats and documents itself, each
with its own commands. kiwa runs the tasks of any repository and reads
justfile, Taskfile, mise and Make (`kiwa/crates/kiwa-core/src/detect.rs`).
Tool versions (cue, ship, addlicense, Go, Rust, Python) are pinned nowhere
in common.

## Decision

utils defines a task vocabulary, `build`, `test`, `lint`, `fmt`, `docs`, and
each repository declares those tasks and its pinned tools in `mise.toml`,
generated from the utils base and the repository's overlay.

## Consequences

- One file per repository for tasks and tool versions; kiwa lists the same
  task names everywhere.
- mise is installed through homebrew-tap, Scoop or WinGet.
- iac's justfile moves to mise tasks when iac adopts utils.
