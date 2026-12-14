package norms

// How utils itself is licensed (ADR 0017), declared file by file with the
// REUSE specification 3.3: generate/ writes REUSE.toml, LICENSES/ and the
// root license files from this, and `reuse lint` checks the result.
//
// Code, norms and packages: MIT OR Apache-2.0, as kiwa and homebrew-tap.
// What gets copied into other repositories (configs, community
// files): MIT-0, so a repository that receives them owes no notice.
// Upstream files keep their own license.

#Annotation: {
	path:      [...string] & [_, ...]
	license:   string & !=""
	copyright: string & !=""
	// closest: an SPDX header in the file wins; override: this entry wins.
	precedence: *"closest" | "override"
}

licensing: {
	year:      2026
	holder:    maintainer.name
	code:      "MIT OR Apache-2.0"
	generated: "MIT-0"
	// The license texts kept in norms/texts/licenses; LICENSES/ holds the same.
	texts: ["AGPL-3.0-only", "Apache-2.0", "CC-BY-SA-4.0", "CC0-1.0", "GPL-3.0-only", "MIT", "MIT-0"]

	_ours: "\(year) \(holder)"
	// The last matching entry wins (REUSE.toml), so the general rule comes
	// first and the exceptions after it.
	annotations: [...#Annotation] & [
		{path: ["**"], license: code, copyright: _ours},
		// The npm presets are generated configurations too (ADR 0023).
		{path: ["configs/**", "community/**", "packages/npm/biome-config/**", "packages/npm/tsconfig/**"], license: generated, copyright: _ours, precedence: "override"},
		{path: ["community/CODE_OF_CONDUCT.md", "norms/texts/CODE_OF_CONDUCT.md"], license: "CC-BY-SA-4.0", copyright: "Organization for Ethical Source", precedence: "override"},
		// The license texts, as SPDX publishes them, each under its own terms.
		for id in texts {
			{path: ["norms/texts/licenses/\(id).txt"], license: id, copyright: "the license's steward", precedence: "override"}
		},
		{path: ["schemas/biome/**"], license: "MIT OR Apache-2.0", copyright: "Biome Developers and Contributors", precedence: "override"},
		{path: ["schemas/golangci/**"], license: "GPL-3.0-only", copyright: "golangci-lint authors", precedence: "override"},
		{path: ["schemas/hadolint/**"], license: "GPL-3.0-only", copyright: "hadolint authors", precedence: "override"},
		{path: ["schemas/markdownlint/**"], license: "MIT", copyright: "David Anson", precedence: "override"},
		{path: ["schemas/moonproject/**", "schemas/moonworkspace/**"], license: "MIT", copyright: "2021 moonrepo, Inc.", precedence: "override"},
		{path: ["schemas/openvex/**"], license: "CC0-1.0", copyright: "The OpenVEX Authors", precedence: "override"},
		{path: ["schemas/renovate/**"], license: "AGPL-3.0-only", copyright: "Rhys Arkins and Renovate contributors", precedence: "override"},
		{path: ["schemas/ship/**"], license: "Apache-2.0", copyright: _ours, precedence: "override"},
		{path: ["schemas/typos/**"], license: "MIT OR Apache-2.0", copyright: "typos authors", precedence: "override"},
		{path: ["schemas/ruff/**"], license: "MIT", copyright: "2022 Charles Marsh", precedence: "override"},
		{path: [for s in _schemaStore {"schemas/\(s)/**"}], license: "Apache-2.0", copyright: "SchemaStore contributors", precedence: "override"},
		{path: ["third_party/osps-baseline/v*/**"], license: "Apache-2.0", copyright: "OpenSSF Security Baseline authors", precedence: "override"},
		// Downloaded by `vale sync` (ignored by git), declared for local runs.
		{path: ["configs/vale/styles/Microsoft/**"], license: "MIT", copyright: "errata-ai", precedence: "override"},
	]
}

// The schemas utils takes from SchemaStore (schemas/sources.json).
_schemaStore: ["cargo", "dependabot", "globaljson", "issueconfig", "issueforms", "rusttoolchain", "tsconfig"]
