package generate

import (
	"encoding/json"

	"github.com/gregoiref/utils/norms"
)

// The fleet's Renovate preset (norms/renovate.cue, ADR 0022). Repositories
// extend it at a utils tag. Renovate's schema refers back to itself, which
// CUE cannot import, so readback checks the file with check-jsonschema.
files: "packages/renovate/default.json": contents: json.Indent(json.Marshal(norms.renovatePreset), "", "  ") + "\n"
