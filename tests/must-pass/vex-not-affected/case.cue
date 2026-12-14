@extern(embed)

package mustpass

import (
	n "github.com/gregoiref/utils/norms"
	s "github.com/gregoiref/utils/schemas/openvex"
)

// A valid OpenVEX document that also meets the fleet's rules; readback runs
// vexctl on the same file.
doc: _ @embed(file=example.openvex.json)
p: s & n.#VexDocument & doc
