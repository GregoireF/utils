# utils

The norms of the GregoireF repositories, written once in CUE, turned into
the files each tool reads, and checked by those tools before anything
leaves this repository.

## Why it exists

Every repository needs the same decisions: the commit format, the labels,
the lint rules of each language, the tool versions, the security policy,
the license, the community files. Copied from one repository to the next,
they drift. utils holds each decision once, as data, and derives every file
from it, so a decision and the files that carry it cannot disagree.

## What it produces

<!-- markdownlint-disable MD013 -->
| Product | Where | Read by |
|---|---|---|
| Configurations for each tool (Biome, tsconfig, golangci-lint, ruff, cargo-deny, typos, Vale…) | [`configs/`](configs/) | each repository, through the delivery of its tool |
| The norms as data, with JSON Schemas | [`packages/json/`](packages/json/) | iac, actionshelf, any language |
| The norms as typed packages: Go, npm, Python, Rust | [`packages/`](packages/) | ship-it, actionshelf, kiwa, any tool |
| Biome and TypeScript presets as npm packages | [`packages/npm/`](packages/npm/) | each TypeScript repository |
| The fleet's Renovate preset | [`packages/renovate/`](packages/renovate/) | Renovate, in every repository |
| Community files: SECURITY, CONTRIBUTING, issue forms | [`community/`](community/) | `GregoireF/.github`, for every repository |
| Reference pages | [`docs/reference/`](docs/reference/) | people |
<!-- markdownlint-enable MD013 -->

The [distribution reference](docs/reference/distribution.md) says how each
of them reaches a repository: a package where the tool can extend one, a
file written by actionshelf where it cannot.

## How a file is proven

1. **Schema.** Each generated value is unified with its tool's official
   JSON Schema, pinned by SHA-256. A value the schema rejects stops the
   generation. The schema of Renovate, which CUE cannot import, is
   checked by check-jsonschema instead.
2. **Must-fail cases.** Each known mistake in `tests/must-fail/` must be
   rejected; if one is accepted, the check it stands for is gone.
3. **Up to date.** A generated file that differs from what the norms
   produce fails the tests, and each package covers at least 90% of its
   statements.
4. **Read-back.** Each real tool reads the file generated for it, and a
   throwaway project per language compiles with the configurations. Some
   schemas accept unknown keys; the tools do not.

The tools themselves are pinned in `mise.lock`, with the SHA-256 of each
platform's download and the publisher's provenance where one exists
([ADR 0020](docs/adr/0020-integrity-and-provenance.md)).

## Where it sits in the fleet

utils says what the norms are. iac applies the GitHub settings, actionshelf
writes the workflows and the files that follow the norms, ship-it handles
commits, labels, and releases, Renovate keeps dependencies current from
the preset utils publishes, and the templates start new repositories.
[Who owns what](docs/explanation/ownership.md) lists every concern and its
owner.

## Work on it

[mise](https://mise.jdx.dev) installs the pinned tools and runs the tasks:

```sh
mise install
mise run gen            # write the generated files from the norms
mise run test           # norms, schemas, cases, generated files, packages, licenses
mise run readback       # each real tool reads its generated configuration
mise run readback:lang  # a throwaway project per language
mise run readback:packages  # each package packed, installed, and used
mise run lint           # Markdown, spelling, links
mise run docs           # house style and grammar of the prose
```

To change a norm, start with the tutorial,
[your first norm change](docs/tutorials/first-norm-change.md). The
[documentation](docs/index.md) has how-to guides, the reference, and the
decisions with the measurements behind them.

## Status

Nothing is published yet. The Go, npm, Python, and Rust packages are built,
tested, and installed from their packed form by `mise run readback:packages`
([ADR 0023](docs/adr/0023-language-packages.md)); publishing them follows
[ADR 0018](docs/adr/0018-distribution.md). The configurations that no tool
can extend wait for actionshelf to write them. The
[changelog](CHANGELOG.md) lists what each release changes.

## License

Code, norms, and packages: `MIT OR Apache-2.0`. Generated configurations
and community files: `MIT-0`, so a repository that copies one owes no
notice. Upstream files keep their own license. `REUSE.toml` declares every
file ([ADR 0017](docs/adr/0017-licensing-with-reuse.md)).
