package generate

import (
	"encoding/toml"

	"github.com/gregoiref/utils/norms"
)

// utils' own licensing (norms/licensing.cue, ADR 0017): REUSE.toml, the
// license texts REUSE expects in LICENSES/, and the license files a reader
// and pkg.go.dev look for at the root of the repository and of the Go module.

_ownLicense: (norms.#LicenseFiles & {
	license: norms.licensing.code
	year:    norms.licensing.year
	holder:  norms.licensing.holder
}).files

files: "REUSE.toml": contents: "# \(_header)\n" + toml.Marshal({
	version: 1
	annotations: [for a in norms.licensing.annotations {
		path:                      a.path
		precedence:                a.precedence
		"SPDX-FileCopyrightText":  a.copyright
		"SPDX-License-Identifier": a.license
	}]
})

files: {
	for id in norms.licensing.texts {
		"LICENSES/\(id).txt": contents: norms.texts.licenses[id]
	}
	for name, text in _ownLicense {
		(name): contents:                text
		"packages/go/\(name)": contents: text
	}
}
