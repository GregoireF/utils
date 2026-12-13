# 0014. Published text is American English

- Status: accepted
- Date: 2026-12-11

## Context

The fleet's Markdown mixed both spellings. Across 222 files, the prose
leaned British (the "-our" form of behavior 32 times against 15, the
"-isation" form of organization 81 times against 8), and utils' own
generated files mixed the two. Harper and Vale's Microsoft style default
to American English.

## Decision

Everything published (READMEs, docs, community files, generated text) is
written in American English. typos enforces it with `locale = "en-us"`,
which turns British spellings into errors; Harper keeps its default, US
dialect. The user chose it on 2026-12-11 over the British majority, for
consistency with the tools.

## Consequences

- `mise run readback` proves the rule on a British sample.
- Existing repositories get typos errors on their British spellings when
  they adopt the norms; `typos --write-changes` fixes most of them.
- Names of files and tools (LICENSE, addlicense) and code identifiers are
  not prose and do not change.
