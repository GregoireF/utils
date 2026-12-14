package norms

// The tools of the norms, pinned. Each was released at least 7 days before it
// was chosen; the ADR in parentheses says why it is here. `backend` is the
// mise backend that installs it (registry name, or github: for the tools the
// registry lacks).

#Tool: {
	@go(-)
	backend: string & !=""
	version: =~"^\\d+\\.\\d+\\.\\d+$"
	adr:     =~"^\\d{4}$"
	// Backend options mise passes on, such as a Python package's extras.
	options?: [string]: string | [...string]
}

tools: [string]: #Tool
tools: {
	cue: {backend: "aqua:cue-lang/cue", version: "0.18.0", adr: "0001"}
	// tools/*.py run on it, not on whatever Python the machine has.
	python: {backend: "core:python", version: "3.13.14", adr: "0004"}
	// The Go package of the norms (packages/go); the toolchain ship-it pins.
	go: {backend: "core:go", version: "1.27.4", adr: "0007"}
	// The default TypeScript runtime (#Repository.runtime) and how utils runs tsc.
	bun:             {backend: "core:bun", version: "1.4.5", adr: "0012"}
	"golangci-lint": {backend: "aqua:golangci/golangci-lint", version: "2.15.0", adr: "0012"}
	"cargo-deny":    {backend: "aqua:EmbarkStudios/cargo-deny", version: "0.22.3", adr: "0012"}
	moon:            {backend: "github:moonrepo/moon", version: "2.6.5", adr: "0006"}
	biome:           {backend: "aqua:biomejs/biome", version: "2.6.8", adr: "0008"}
	rumdl:           {backend: "aqua:rvben/rumdl", version: "0.3.5", adr: "0009"}
	ryl:             {backend: "github:owenlamont/ryl", version: "0.30.0", adr: "0009"}
	tombi:           {backend: "aqua:tombi-toml/tombi", version: "1.11.3", adr: "0009"}
	typos:           {backend: "aqua:crate-ci/typos", version: "1.52.2", adr: "0009"}
	shellcheck:      {backend: "aqua:koalaman/shellcheck", version: "0.11.0", adr: "0010"}
	shfmt:           {backend: "aqua:mvdan/sh", version: "3.14.1", adr: "0010"}
	hadolint:        {backend: "aqua:hadolint/hadolint", version: "2.15.1", adr: "0010"}
	vale:            {backend: "aqua:vale-cli/vale", version: "3.28.1", adr: "0010"}
	"harper-cli":    {backend: "aqua:Automattic/harper/harper-cli", version: "3.3.0", adr: "0010"}
	lychee:          {backend: "aqua:lycheeverse/lychee", version: "0.24.2", adr: "0010"}
	// Reads and checks the fleet's VEX documents (norms/supplychain.cue).
	vexctl: {backend: "aqua:openvex/vexctl", version: "0.4.4", adr: "0016"}
	// Our own: SPDX headers on every hand-written source (REUSE mode).
	addlicense: {backend: "github:GregoireF/addlicense", version: "1.0.1", adr: "0017"}
	// Runs reuse, the FSFE's REUSE linter, which is a Python package.
	uv:    {backend: "aqua:astral-sh/uv", version: "0.13.12", adr: "0017"}
	reuse: {backend: "pipx:reuse", version: "6.3.0", adr: "0017", options: extras: "charset-normalizer"}
	// Checks a file against a JSON Schema that CUE cannot import, such as
	// Renovate's, whose manager settings refer back to the whole config.
	"check-jsonschema": {backend: "pipx:check-jsonschema", version: "0.40.0", adr: "0022"}
	// Lints and formats Python: utils' tools and its Python package.
	ruff: {backend: "aqua:astral-sh/ruff", version: "0.17.6", adr: "0012"}
	// Writes the TypeScript, Python and Rust types of the norms from their
	// JSON Schema (packages/npm, packages/python, packages/rust).
	quicktype: {backend: "npm:quicktype", version: "26.0.0", adr: "0023"}
	// Measure the coverage of the Python and Rust packages (norms/quality.cue).
	coverage:         {backend: "pipx:coverage", version: "7.18.0", adr: "0023"}
	"cargo-llvm-cov": {backend: "aqua:taiki-e/cargo-llvm-cov", version: "0.9.3", adr: "0023"}
	// Renovate's own validator reads the preset as Renovate will.
	node: {backend: "core:node", version: "24.23.0", adr: "0022"}
	// mise refuses @yarnpkg/libzip@3.2.2 under its no-downgrade trust policy:
	// 3.2.0 and 3.2.1 carry an attestation, 3.2.2 none. Reviewed on 2026-12-12:
	// the whole release of 2025-09-18 (libzip 3.2.2, fslib 3.1.3, core 4.4.4)
	// was published by hand by arcanis, a listed maintainer, from the release
	// commit 2eb98307 of yarnpkg/berry. The owner accepted this one version.
	renovate: {backend: "npm:renovate", version: "45.15.3", adr: "0022", options: trust_policy_excludes: ["@yarnpkg/libzip@3.2.2"]}
}

// mise installs the tools above; it is installed on its own (ADR 0004).
miseVersion: "2026.11.12"

// Dependabot's cooldown, and the minimum age of any pinned version. A
// release that fixes a known vulnerability of a pinned or locked dependency
// skips it, as Dependabot's security updates do: serde_json 1.0.157 fixed
// RUSTSEC-2026-0649 and 0650 one day before the Rust package locked it.
cooldownDays: 7
