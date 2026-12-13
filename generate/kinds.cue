package generate

import (
	"list"
	"strings"

	"github.com/gregoiref/utils/norms"
)

_kindRows: [for k in norms.kindNames {
	let e = norms.kinds[k]
	[
		"`\(k)`",
		e.summary,
		strings.Join([for s in e.stacks {"`\(s)`"}], ", "),
		[if len(e.examples) == 0 {"none yet"}, strings.Join(e.examples, ", ")][0],
		strings.Join(e.proofs, ", "),
		[if len(e.open) == 0 {"none"}, strings.Join(e.open, "; ")][0],
	]
}]

files: "docs/reference/project-kinds.md": contents: strings.Join([
	(_refHead & {
		title: "Project kinds"
		intro: "The kinds of project the fleet builds ([ADR 0021](../adr/0021-project-kinds.md)). A repository's main stack must be one its kind takes; `#Repository` refuses the others. A framework or a tool appears only once a bake-off has chosen it: until then it is an open decision."
	}).out,
	"## Kinds",
	"",
	(_table & {
		head: ["Kind", "What it is", "Stacks", "Examples in the fleet", "Tests must prove", "Open"]
		rows: _kindRows
	}).out,
	"",
	"## What a test can prove",
	"",
	"Every kind also runs the static checks of its stack: linters, type checks, and SAST.",
	"",
	(_table & {
		head: ["Proof", "Meaning"]
		rows: [for p in list.SortStrings([for k, _ in norms.proofs {k}]) {["`\(p)`", norms.proofs[p]]}]
	}).out,
	"",
], "\n")
