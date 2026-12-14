# 0019. Templates: utils keeps none, and Copier was measured

- Status: accepted
- Date: 2026-12-11

## Context

iac's ADR 0009 (2026-12-10) puts the fleet's templates in
`GregoireF/templates`, built with Copier, for day-0 code and docs only:
workflows, configurations, `mise.toml`, Dependabot, community files, and
labels stay with utils, actionshelf, and ship-it. utils' first layout had a
`templates/` folder, and the engine had not been measured.

Copier 9.19.1 and cruft 2.16.0 ran the same five cases on 2026-12-11, under
Linux (WSL Debian), because Git for Windows' `sh` could not fork on the
maintainer's machine:

| Case | Copier | cruft |
|---|---|---|
| Create from answers, run a hook | yes | yes |
| Update: keep a local edit, add a file, default a new question | yes | yes |
| Conflict on the same lines | exit 0, `UU` and markers | exit 0, `UU` and markers |
| Run a command in the project during an update | yes, `_migrations` | no |

Copier runs its `_tasks` in a temporary render during an update; its
migrations run in the project itself, once per template version crossed.

## Decision

- utils keeps no templates. The templates live in `GregoireF/templates`, as
  iac's ADR 0009 decides; their questions come from `#Repository`, and a new
  project's overlay is vetted against `#Overlay`.
- Copier is confirmed by the measurement. A conflict exits 0, so the update
  job looks for `UU` in `git status` and fails on it. A template change that
  needs more than new file contents ships a migration.
- Each template is also published as a public repository named
  `template-<type>`, marked as a template on GitHub, from the single source
  in `GregoireF/templates`; iac creates these repositories and sets the flag.
- Whether a template writes an `AGENTS.md` is decided per template. utils
  has none.

## Consequences

- The measurement on Windows itself waits for Git for Windows to fork
  again, after a restart.
- `sandbox` creates a project from each template and updates it, in CI: the
  end-to-end test of utils, the templates, actionshelf, and ship-it.
