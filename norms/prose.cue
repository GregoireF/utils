package norms

import (
	"list"
	"strings"
)

// Prose checks (ADR 0010, 0014). Harper checks grammar in American English;
// it does not know names, so the dictionary lists the maintainer's names,
// every pinned tool and the terms the docs use. Two rules are off:
// UseTitleCase, since the fleet writes headings in sentence case, as ship-it
// does; SentenceCapitalization, since the fleet's projects and tools have
// lowercase names (utils, iac, mise) that may start a sentence. The other
// rules stay on, the Oxford comma included, which Microsoft's style guide
// (applied by Vale, ADR 0010) also requires.
harper: {
	// ADR 0014; harper-cli's default, stated so it cannot drift.
	dialect:    "us"
	ignore:     ["UseTitleCase", "SentenceCapitalization"]
	dictionary: list.Sort(list.Concat([_names, [for n in _names {"\(n)'s"}]]), list.Ascending)
	// Names and terms; each also gets its possessive (mise's, ship-it's).
	_names: list.Concat([
		strings.Split(maintainer.name, " "),
		[maintainer.login],
		[for name, _ in tools {name}],
		[for name, _ in tools for part in strings.Split(name, "-") {part}],
		[
			"ADR", "ADRs", "CodeQL", "Dependabot", "SBOM", "SBOMs", "SOPS", "VEX", "OSPS", "OpenSSF",
			"SPDX", "RE2", "gitmoji", "govulncheck", "addlicense", "actionshelf", "iac", "kiwa", "ship-it",
			"homebrew-tap", "telly", "Diátaxis", "monorepo", "cargo-deny", "OpenTofu", "SchemaStore",
			"mise", "SCA", "SAST", "tsconfig", "rulesets", "JSON", "YAML", "TOML", "README", "CI", "PR", "PRs", "md", "repo", "repos",
		],
	])
}
