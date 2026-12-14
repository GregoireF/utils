package mustfail

import (
	n "github.com/gregoiref/utils/norms"
	s "github.com/gregoiref/utils/schemas/openvex"
)

// The schema accepts an impact statement alone; the fleet asks for the
// machine-readable justification too.
p: s & n.#VexDocument & {
	"@context": "https://openvex.dev/ns/v0.2.0"
	"@id":      "https://example.org/vex/1"
	author:     "x"
	timestamp:  "2026-12-11T00:00:00Z"
	version:    1
	statements: [{vulnerability: name: "EXAMPLE-1", products: [{"@id": "pkg:generic/x@1"}], status: "not_affected", impact_statement: "never called"}]
}
