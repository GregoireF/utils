package norms

// Python (ADR 0012): ruff lints and formats. Measured on 2026-12-12 on
// utils' tools and Python package, the first Python of the fleet: the
// families below found real defects (subprocess calls without an explicit
// check, a magic value, an unused variable). Left out: S, whose findings
// were the intended subprocess calls, while CodeQL covers SAST
// (norms/security.cue); D and ANN, docstrings and annotations. The target
// version comes from each project's requires-python.
ruff: {
	// ruff's default, Black's width.
	"line-length": 88
	lint: select: [
		"E", "W", "F", // pycodestyle, Pyflakes
		"I",    // import order
		"UP",   // syntax of the target version
		"B",    // likely bugs
		"SIM",  // simpler forms
		"RUF",  // ruff's own
		"PL",   // Pylint
		"N",    // naming
		"C90",  // complexity
		"FURB", // modern idioms
		"PERF", // performance
		"PTH",  // pathlib
	]
}
