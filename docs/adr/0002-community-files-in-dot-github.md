# 0002. Community files live in GregoireF/.github

- Status: accepted
- Date: 2026-11-29

## Context

GitHub uses the file of the public `.github` repository when a repository
has none of its own, for CODE_OF_CONDUCT, CONTRIBUTING, FUNDING, GOVERNANCE,
SECURITY, SUPPORT, and issue and pull request templates, on personal accounts
too. LICENSE is excluded.

The inventory of the fleet on 2026-11-29 counted 30 copies of these
files in the flagship repositories, one version per repository.

## Decision

utils generates the community files of `GregoireF/.github`. The copies in the
other repositories are removed. A repository keeps its own file only when
its content must differ, and says why in the file.

## Consequences

- One change reaches every repository at once.
- LICENSE stays a managed copy in each repository.
- The removals are pull requests in each repository, made once utils is
  published.
