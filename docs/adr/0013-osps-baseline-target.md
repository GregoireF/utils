# 0013. OSPS Baseline: maturity 2, and level 3 where one maintainer can

- Status: accepted
- Date: 2026-12-11

## Context

"Best practice" needs a yardstick outside our own opinion. The OpenSSF Open
Source Project Security Baseline (OSPS Baseline, release v2026.08.28) lists
65 assessment requirements in 8 families, each tagged with the maturity
levels (1 to 3) it applies to. It is published as data
(`third_party/osps-baseline/v2026.08.28/`).

`norms/osps.cue` maps every requirement to its owner (utils, iac,
actionshelf, ship-it, the day-0 templates, the account, or the repository)
and its status today. `tools/osps_check.py`, run by `mise run test`, fails if
the baseline has a requirement the mapping lacks.

On 2026-12-11, maturity 1 had 5 requirements met, 3 reported by another
session, 12 partial and 4 missing; the 4 missing ones are all utils' own:
the community files of ADR 0002 and LICENSE.

## Decision

Every repository meets maturity 2 in full, and every maturity-3 requirement
a single maintainer can meet: SBOM, SCA and SAST policies, VEX, threat
model, support and end-of-support statements.

The one exception is OSPS-QA-07.01 (a non-author human approves each change
to the primary branch): with one maintainer there is no second human. It
stays in the mapping as missing, owned by the account, and is revisited
when a second maintainer joins.

## Consequences

- A requirement moves to "met" only with a check behind it; "reported"
  means another session says so and utils has not verified it.
- A new baseline release is downloaded next to the old one and the mapping
  updated; the check fails until it is.
