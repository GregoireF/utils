package mustfail

import s "github.com/gregoiref/utils/schemas/openvex"

// The schema itself: not_affected needs a justification or an impact statement.
p: s & {
	"@context": "https://openvex.dev/ns/v0.2.0"
	"@id":      "https://example.org/vex/1"
	author:     "x"
	timestamp:  "2026-12-11T00:00:00Z"
	version:    1
	statements: [{vulnerability: name: "EXAMPLE-1", products: [{"@id": "pkg:generic/x@1"}], status: "not_affected"}]
}
