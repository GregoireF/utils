package norms

// Go (ADR 0012): golangci-lint v2 with addlicense's configuration, the
// fleet's most complete Go practice (chosen on 2026-12-11). The standard
// linters plus the ones below; goimports formats.
golangci: {
	version: "2"
	run: timeout: "5m"
	linters: {
		default: "standard"
		enable: [
			"bodyclose", "exhaustive", "goconst", "gocritic", "gocyclo", "godot", "misspell",
			"nestif", "nilerr", "prealloc", "revive", "unconvert", "unparam",
		]
		settings: {
			gocyclo: "min-complexity": 15
			godot: scope:              "declarations"
			goconst: {"min-len": 3, "min-occurrences": 5}
			revive: rules: [
				{name: "exported", arguments: ["disableStutteringCheck"]},
				for r in ["var-naming", "receiver-naming", "error-return", "error-strings", "error-naming",
					"blank-imports", "context-as-argument", "context-keys-type", "redefines-builtin-id"] {
					{name: r}
				},
			]
		}
	}
	formatters: enable: ["goimports"]
}
