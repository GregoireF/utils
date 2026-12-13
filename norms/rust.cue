package norms

// Rust (ADR 0012): kiwa's practice, the fleet's reference Rust workspace.

rustEdition: "2024"

// The toolchain every Rust repository builds with: the latest stable at
// least cooldownDays old (1.100.1, 2026-11-27), with the two tools the
// norms run.
rustToolchain: toolchain: {
	channel:    "1.100.1"
	components: ["rustfmt", "clippy"]
	profile:    "minimal"
}

// The [workspace.lints] table of Cargo.toml: no unsafe code, every clippy
// lint as a warning (the CI turns warnings into errors).
rustLints: {
	rust: unsafe_code: "forbid"
	clippy: all:       {level: "warn", priority: -1}
}

// deny.toml (cargo-deny): advisories, licenses, duplicates, sources.
cargoDeny: {
	graph: {
		targets: [
			"aarch64-apple-darwin", "x86_64-apple-darwin",
			"aarch64-unknown-linux-gnu", "x86_64-unknown-linux-gnu", "x86_64-unknown-linux-musl",
			"aarch64-pc-windows-msvc", "x86_64-pc-windows-msvc",
		]
		"all-features": true
	}
	advisories: {
		unmaintained: "all"
		yanked:       "deny"
		ignore:       []
	}
	licenses: {
		// The fleet's list (norms/security.cue), not a copy of kiwa's.
		allow:                  _allowedLicenses
		"confidence-threshold": 0.9
		private: ignore: true
	}
	bans: {
		"multiple-versions":    "warn"
		wildcards:              "deny"
		"allow-wildcard-paths": true
	}
	sources: {
		"unknown-registry": "deny"
		"unknown-git":      "deny"
		"allow-registry":   ["https://github.com/rust-lang/crates.io-index"]
	}
}
