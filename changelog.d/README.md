# Changelog fragments

A pull request that changes what users of utils see adds one file here
instead of editing [CHANGELOG.md](../CHANGELOG.md), so pull requests never
conflict on it. Name it after the branch, for example
`changelog.d/feat-python-norms.md`:

```markdown
### Added

- Python norms: ruff and pyright configurations, read back by both tools.
```

- Sections are those of Keep a Changelog: Added, Changed, Deprecated,
  Removed, Fixed, Security.
- One line per change, written for the people who use the norms, the
  configurations, or the packages, ending with the issue or pull request
  number.
- At release, ship-it's `releasenotes` moves the entries into
  CHANGELOG.md and removes the fragments.

Changes nobody using utils sees (tests, CI, refactoring) need no fragment.
The `changelog` check asks for one when the pull request title is `feat`,
`fix`, `perf`, or `security`; a maintainer adds the `changelog/skip` label
when such a change is still invisible.
