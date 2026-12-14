# 0008. Biome lints and formats JavaScript and TypeScript

- Status: accepted
- Date: 2026-11-30

## Context

The norm is the best tool proven on the user's code. A bake-off on 2026-11-30
measured Biome 2.6.8, oxlint 1.94.0 with oxfmt 0.79.0, and ESLint 10.15.0
with typescript-eslint 8.73.0 and Prettier 3.10.1, on 24,614 lines of the
user's TypeScript and six known bugs.

## Decision

Biome, for lint and format, with:

- the recommended rules, plus `noFloatingPromises` and `noMisusedPromises`;
- the `react` and `next` domains in the projects that use them;
- the formatter at 2 spaces and 80 columns;
- the version pinned exactly, since the two type rules are in the nursery.

Shared as `@gregoiref/biome-config`, generated from the CUE norms (ADR 0005).
No ESLint or Prettier.

## Evidence

- Bugs caught: Biome 6/6 in 0.20 s; oxlint type-aware 5/6 in 0.38 s;
  ESLint type-checked 5/6 in 9.19 s.
- typescript-eslint 8.73.0 does not accept TypeScript 7 (`<6.1.0`).
- Format: Biome matches Prettier on 96 % of the files, at 10 times its speed.
- Next.js: Biome's `next` domain reports the `<img>` uses that the code
  silences for ESLint today.

## Consequences

- election2027 and habbonewgen/cms replace `eslint-config-next`; their 64
  `eslint-disable` comments become `biome-ignore` with a reason.
- A nursery rule that changes is caught by the pinned version and a reviewed
  bump.
- Reviewed again when oxfmt reaches 1.0 or Biome's type rules leave the
  nursery.
