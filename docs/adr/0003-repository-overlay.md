# 0003. A repository's adjustments live in the repository

- Status: accepted
- Date: 2026-11-29

## Context

A repository sometimes needs to differ from the norm: one more ruff rule, a
label it does not use, another Dependabot schedule. ADR 0001 makes the base's
defaults open and its plain values locked.

## Decision

Each repository holds its adjustments in `.github/utils.cue`. actionshelf
reads it with the utils base to produce the repository's files.

## Consequences

- An exception is reviewed in the repository it changes, with that
  repository's history.
- utils cannot list every exception by itself; actionshelf's fleet report
  does.
- A value the base locks cannot be changed by an overlay: CUE rejects it.
