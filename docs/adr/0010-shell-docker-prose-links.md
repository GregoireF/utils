# 0010. Shell, Dockerfile, prose and link checks

- Status: accepted
- Date: 2026-11-30

## Context

A second bake-off round on 2026-11-30 measured each candidate on the
user's shell scripts, Dockerfiles and Markdown, and on known mistakes.

## Decision

| Area | Tools | Measured |
|---|---|---|
| Shell | ShellCheck, shfmt for format | ShellCheck 5/5 |
| Dockerfile | hadolint and `docker build --check` | 6/7 and 3/7; 7/7 together |
| Grammar | Harper | 4/5; Vale's built-in style 2/5 |
| Style | Vale: Microsoft style without `Vale.Spelling`, plus a house style | Microsoft 41.9 alerts per file, Google 53.9 |
| Links | lychee, offline in every run | 3/3 in 0.10 s |

The house style, `GregoireF`, encodes the user's writing rules for published
text: no em dash, no filler adjectives, no stock phrases. Its rules are
errors; Microsoft's start as warnings.

## Consequences

- `docker build --check` needs a Docker daemon; where there is none,
  hadolint still runs.
- Harper's dictionary is American; the norm says which English the
  repositories use.
- Spelling stays with typos (ADR 0009); Vale does not check it twice.
- lychee checks external links only in a scheduled run, since that needs the
  network; the 141 broken local links found in the corpus are fixed in
  their repositories.
