# Security assessment and threat model

This page answers OSPS SA-03.01 and SA-03.02 for utils: what an attacker
could gain from it, how, and what stops them. Reviewed on 2026-12-11; it
is reviewed again with each change to what utils ships or to who reads it.

## What utils is worth to an attacker

utils runs no service and holds no secret. What it has is trust: every
repository of the fleet takes its rules from it. A change to a norm
reaches, through the files that carry it:

- iac's rulesets, which accept or refuse commits on GitHub;
- ship-it, whose core embeds a vendored copy of the Go package of the
  norms, Go code included;
- each repository's Dependabot, linter, and compiler settings;
- the security policy every repository shows (`SECURITY.md`): the SCA
  and SAST thresholds and the allowed licenses.

The asset to protect is therefore the **integrity of the norms**. Their
confidentiality does not matter: they are meant to be public.

## Attack surface

<!-- markdownlint-disable MD013 -->
| Entry point | Who controls it | What it can change |
|---|---|---|
| A commit to `norms/` or `generate/` | the maintainer, through a reviewed pull request | every generated file |
| A JSON Schema in `schemas/` | its upstream (SchemaStore, the tool's repository) | what the checks accept |
| A pinned tool (`norms/tools.cue`) | its upstream release | what runs on the maintainer's machine and in CI |
| `mise.toml` tasks | whoever edits `generate/files.cue` | the commands a contributor runs |
| The vendored Go package | utils, through `norms.Vendor` | code compiled into ship-it |

<!-- markdownlint-enable MD013 -->

## Threats and mitigations

<!-- markdownlint-disable MD013 -->
| Threat (STRIDE) | Example | Mitigation | Left |
|---|---|---|---|
| Tampering: a weakened norm | SCA blocking only critical, a widened license list, a header pattern that accepts anything | the change shows in the diff of every generated file; must-fail cases fail when a rule disappears; iac requires a reviewed pull request and no admin bypass | one maintainer reviews their own change (OSPS QA-07.01) |
| Tampering: a changed upstream schema | SchemaStore loosens or breaks `dependabot-2.0.json` | the SHA-256 of each schema is stored in `schemas/sources.lock.json`; `tools/schemas.py --check` fails on any difference | none while the lock holds |
| Tampering: a malicious tool release | a hijacked linter release | versions pinned, chosen at least 7 days after release; mise's aqua backend checks published checksums | a release that stays malicious longer than the cooldown |
| Elevation: code into ship-it | Go code added to the vendored package | `Vendor` writes only the package's own files, marked generated; ship-it reviews the diff and its up-to-date test fails on drift | depends on ship-it's review |
| Elevation: commands on a contributor's machine | a task in `mise.toml` that runs a script | mise runs a `mise.toml` only after the user trusts it; tasks are generated from a reviewed source | a contributor who trusts without reading |
| Spoofing: a fake norms package | a module path close to `github.com/GregoireF/utils` | consumers pin the exact module path and version | none known |
| Denial of service: a norm that breaks the fleet | a configuration every repository's CI rejects | read-back runs each real tool on each generated file; must-pass cases; consumers pin a version and update on purpose | a tool behavior that read-back does not cover |
| Information disclosure | a secret committed by mistake | no secret is needed by utils; the fleet's secret policy (SOPS, push protection by iac) | none |
| Tampering: a compiled binary hidden in the repository | an executable renamed as data | `tools/check_artifacts.py` in `mise run test` | none for compiled executables |
<!-- markdownlint-enable MD013 -->

## Residual risks, accepted

- **One maintainer.** No second person reviews a change (OSPS QA-07.01).
  The generated diffs and the tests make a change visible; they do not
  replace a second reader.
- **No release yet.** Consumers point at a local checkout until utils
  is released. Releases will be signed with build provenance, through
  actionshelf's release workflow.
- **Partial read-back.** The Ruby read-back of `dependabot.yml` needs
  Docker and is skipped without it; the run says so.

## How to keep this current

Review this page when utils ships a new kind of file, gains a consumer,
or adds an entry point to the table above. The other repositories follow
the same structure: see
[Write a security assessment](../how-to/write-a-security-assessment.md).
