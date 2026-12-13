@extern(embed)

package norms

import "strings"

// Community files (ADR 0002): generated for GregoireF/.github, which GitHub
// uses for every repository that has none of its own. The facts below were
// checked on 2026-12-11: GregoireF is the only collaborator (admin) of
// ship-it, kiwa, iac and homebrew-tap; the security commitments are the
// ones ship-it's SECURITY.md already makes.

maintainer: {
	name:  "Grégoire Favreau"
	login: "GregoireF"
}

security: {
	// First answer to a private report, and the target for a fix, as in
	// ship-it's SECURITY.md; the advisory is published once the fix ships.
	firstAnswerDays: 7
	fixDays:         90
}

// Standard texts, embedded as published (texts/README.md says where from).
texts: {
	codeOfConduct: _ @embed(file="texts/CODE_OF_CONDUCT.md", type=text)
	licenses: {
		MIT:             _ @embed(file="texts/licenses/MIT.txt", type=text)
		"Apache-2.0":    _ @embed(file="texts/licenses/Apache-2.0.txt", type=text)
		"MIT-0":         _ @embed(file="texts/licenses/MIT-0.txt", type=text)
		"CC-BY-SA-4.0":  _ @embed(file="texts/licenses/CC-BY-SA-4.0.txt", type=text)
		"CC0-1.0":       _ @embed(file="texts/licenses/CC0-1.0.txt", type=text)
		"GPL-3.0-only":  _ @embed(file="texts/licenses/GPL-3.0-only.txt", type=text)
		"AGPL-3.0-only": _ @embed(file="texts/licenses/AGPL-3.0-only.txt", type=text)
	}
}

// #LicenseFiles gives a repository's license files from its #Repository
// license. One license: LICENSE. Two (MIT OR Apache-2.0): LICENSE-MIT and
// LICENSE-APACHE, as kiwa and homebrew-tap have them. The holder is the
// repository's choice (ship-it writes the maintainer, kiwa "kiwa
// contributors").
#LicenseFiles: {
	@go(-)
	license: #Repository.license
	year:    int & >=2020
	holder:  string & !=""
	_mit:    strings.Replace(texts.licenses.MIT, "<year> <copyright holders>", "\(year) \(holder)", 1)
	files: {
		if license == "MIT" {LICENSE: _mit}
		if license == "Apache-2.0" {LICENSE: texts.licenses."Apache-2.0"}
		if license == "MIT OR Apache-2.0" {
			"LICENSE-MIT":    _mit
			"LICENSE-APACHE": texts.licenses."Apache-2.0"
		}
	}
}
