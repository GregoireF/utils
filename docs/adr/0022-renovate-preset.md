# 0022. One Renovate preset for the fleet

- Status: accepted
- Date: 2026-12-12

## Context

iac asked on 2026-12-12 for Renovate on every repository, from one shared
preset that utils publishes. Dependabot's version updates cover each
ecosystem on its own: they do not read `mise.toml`, and a repository cannot
inherit their settings. Dependabot keeps the security alerts.

Three measurements shaped the decision:

- Renovate's JSON Schema (45.15.3) refers back to the whole config from
  each manager's settings. `cue import` accepts it, but `cue vet` reports a
  structural cycle on every manager (cue v0.18.0).
- `mise lock npm:renovate` stops on mise's `no-downgrade` trust policy:
  `@yarnpkg/libzip@3.2.2` was published by hand with no attestation, while
  3.2.0 and 3.2.1 were published by CI with one. The whole release of
  2025-09-18 (libzip 3.2.2, fslib 3.1.3, core 4.4.4) was published the same
  way by arcanis, a listed maintainer, from the release commit `2eb98307` of
  `yarnpkg/berry`.
- mise's default `minimum_release_age` is 24 hours, shorter than the
  fleet's 7-day cooldown: the uv lock of a Python tool took an `idna`
  released two days earlier.

## Decision

- `norms/renovate.cue` holds the preset; `generate/renovate.cue` writes it
  to `packages/renovate/default.json`. It takes the cooldown
  (`minimumReleaseAge`) and the commit types from the norms. Patch, minor,
  pin and digest updates merge once CI is green; a major update waits for
  the owner on the dependency dashboard. GitHub Actions are pinned to a full
  commit SHA.
- A repository extends it at a utils tag:
  `github>GregoireF/utils//packages/renovate/default#packages/renovate/v<version>`.
  This is the form Renovate documents for a file in a folder, with no
  `.json`.
- Renovate's schema is stored and locked as downloaded, with no CUE
  package (`JSON_ONLY` in `tools/schemas.py`). Readback checks the preset
  against it with check-jsonschema 0.40.0, then with Renovate's own
  `renovate-config-validator --strict --no-global`, which reads it as a
  repository's config. Both are pinned in mise, and both fail on a preset
  with a wrong value (measured).
- The owner accepted the one version mise refused:
  `trust_policy_excludes = ["@yarnpkg/libzip@3.2.2"]` on `npm:renovate`
  only, written from `norms/tools.cue` with the review above. The policy
  stays on for every other package. The 613 packages of the lock were all
  published before the 7-day cutoff (checked against the npm registry).
- A fix for a known vulnerability skips the cooldown: `vulnerabilityAlerts`
  sets no `minimumReleaseAge`, with the `kind/security` label and the
  `security` commit type ([ADR 0023](0023-language-packages.md)).
- `minimum_release_age` in the generated `mise.toml` comes from
  `cooldownDays`, so the dependencies a tool resolves wait 7 days too.
- Renovate's schema is AGPL-3.0-only. utils stores it as data, with its own
  REUSE annotation, as it does for the GPL schemas.

## Consequences

- On each Renovate update, the exclusion is removed first: if `mise lock`
  passes without it, it stays out.
- Renovate's optional native `re2` module is not built: its install script,
  which downloads a binary, does not run under the npm resolver of mise.
  Renovate falls back to JavaScript regular expressions, which is enough
  to validate a config.
- Renovate's documentation shows tags such as `1.2.3` after `#`; it does
  not say a tag containing `/` works. The sandbox measures it before a
  repository extends the preset.
- Renovate does not move the tag in `extends`: moving it is a reviewed
  change.
- `configs/dependabot` stays while actionshelf writes version updates.
  Once Renovate runs, the fleet's `dependabot.yml` shrinks to what security
  updates need.
