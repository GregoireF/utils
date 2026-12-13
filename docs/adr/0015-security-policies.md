# 0015. SCA, SAST, license and secrets policies

- Status: accepted
- Date: 2026-12-11

## Context

OSPS Baseline (ADR 0013) asks for written thresholds for software
composition analysis (VM-05) and static analysis (VM-06), a policy for
secrets (BR-07.02), and a description of how dependencies are chosen and
tracked (DO-06.01). The checks that enforce them live in actionshelf
(dependency review, CodeQL) and iac (rulesets, SOPS); the values must not
be written twice.

## Decision

The values live in `norms/security.cue`, are exported in the contract
(`norms.json` > `security`) for the checks, and are written into the fleet's
SECURITY.md by `generate/`.

| Policy | Value | Decided |
|---|---|---|
| SCA, pull requests | blocked on any new known vulnerability, unless a VEX statement declares it not exploitable | 2026-12-11 |
| SCA, existing | critical 7 days, high 30, medium 90, low by the next release | 2026-12-11 |
| SCA, releases | none with a critical or high vulnerability open | 2026-12-11 |
| SAST, pull requests | blocked from medium severity, unless dismissed as a false positive with a reason | 2026-12-11 |
| SAST, existing | critical and high 30 days, medium 90, low triaged at each release | 2026-12-11 |
| Licenses | the OSI-approved permissive licenses found in the fleet's dependencies, plus MPL-2.0 | measured 2026-12-11 |
| Secrets | iac's ADR 0004: SOPS with age, iac distributes, inventory with expiry | 2026-12-10, by iac |

The license list was measured from GitHub's SBOMs of ten repositories on
2026-12-11: 493 dependency uses. Four licenses outside it are recorded as
exceptions of the repositories that need them, each with its reason:
LGPL-2.1-or-later (telly, LibVLC), WTFPL (kiwa, terminfo), CC0-1.0
(GregoireF, simple-icons), and the Go project's patent grant (ship-it).

## Consequences

- cargo-deny's `deny.toml` reads the same list; actionshelf's dependency
  review reads `security.licensesAllowed` and `security.sca.blockFrom`.
- A new license is added to a repository's exceptions first; it joins the
  fleet's list only when several repositories need it.
- The 144 dependency uses without a declared license are mostly GitHub
  Actions (133), which are not shipped; the 11 others need a look when
  dependency review starts blocking.
