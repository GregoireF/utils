package norms

// Supply chain norms (ADR 0016): what a repository commits, and how it
// states that a known vulnerability does not affect it.

// Lock files (OSPS BR-05.01, QA-02.01): every stack that resolves
// dependencies commits its lock file, so a build resolves the same versions
// on every machine and Dependabot sees what is really used. A repository
// commits at least one of the files listed for its stack; a TypeScript
// repository is keyed by its runtime too (typescript:bun, typescript:node).
// Cargo has advised committing Cargo.lock for libraries too since 2023.
lockFiles: [=~"^(go|rust|typescript:(bun|node)|dotnet|python|docs)$"]: [...=~"^[A-Za-z0-9._-]+$"]
lockFiles: {
	go:                ["go.sum"]
	rust:              ["Cargo.lock"]
	"typescript:bun":  ["bun.lock"]
	"typescript:node": ["package-lock.json", "pnpm-lock.yaml"]
	// Written by RestorePackagesWithLockFile (directoryBuildProps).
	dotnet: ["packages.lock.json"]
	python: ["uv.lock"]
	docs:   []
}

// Pinned tools (ADR 0020): mise.lock records each tool's download URL and
// SHA-256 for every platform below, and the provenance the upstream
// publishes (GitHub attestations, cosign, SLSA), which mise verifies by
// default. These mise settings make the lock binding: measured on
// 2026-12-11 with mise 2026.11.12, a changed checksum stops the install.
// Descriptions are mise's own (`mise settings ls --all --json-extended`).
toolLock: {
	file: "mise.lock"
	settings: {
		// "Require tool versions and download URLs to come from the lockfile."
		locked: true
		// "Re-verify provenance at install time even when the lockfile
		// already records it."
		locked_verify_provenance: true
		// CI runs on Linux, the maintainer on Windows, contributors on macOS.
		lockfile_platforms: ["linux-x64", "macos-arm64", "windows-x64"]
		// "Skip versions published more recently than this duration or
		// date." The default is 24h; the fleet's cooldown also holds back
		// the Python and npm dependencies a tool resolves.
		minimum_release_age: "\(cooldownDays)d"
	}
}

// Artifacts a repository never commits (OSPS QA-05.01, QA-05.02): compiled
// executables and libraries, found by extension and by their first bytes,
// so a renamed binary is caught too. A media file (image, font) is data and
// stays allowed; tools/check_artifacts.py applies this list.
forbiddenArtifacts: {
	extensions: [
		".exe", ".dll", ".so", ".dylib", ".a", ".lib", ".o", ".obj", ".pdb",
		".class", ".jar", ".war", ".pyc", ".pyo", ".msi", ".appimage", ".deb", ".rpm",
	]
	// Hexadecimal prefixes: PE (MZ), ELF, Mach-O 32 and 64 bits, both byte
	// orders, and Mach-O universal (which Java class files share).
	magic: [
		{name: "PE", hex: "4d5a"},
		{name: "ELF", hex: "7f454c46"},
		{name: "Mach-O", hex: "feedface"},
		{name: "Mach-O", hex: "feedfacf"},
		{name: "Mach-O", hex: "cefaedfe"},
		{name: "Mach-O", hex: "cffaedfe"},
		{name: "Mach-O universal or Java class", hex: "cafebabe"},
	]
}

// VEX (OSPS VM-04.02): a repository that is not affected by a vulnerability
// reported in one of its dependencies says so in an OpenVEX document, which
// scanners read to drop the finding. One document per vulnerability, in
// vex.dir, named <vulnerability id>.openvex.json.
vex: {
	format:      "OpenVEX"
	specVersion: "0.2.0"
	context:     "https://openvex.dev/ns/v\(specVersion)"
	dir:         ".vex"
	suffix:      ".openvex.json"
}

// The fleet's rules on top of the OpenVEX schema (schemas/openvex): the
// schema accepts not_affected with a free-text impact statement only; the
// fleet also asks for the machine-readable justification, which scanners
// can filter on, and names the products a statement covers.
#VexStatement: {
	@go(-)
	status:   "not_affected" | "affected" | "fixed" | "under_investigation"
	products: [_, ...]
	if status == "not_affected" {
		justification!: string
	}
	...
}

#VexDocument: {
	"@context": vex.context
	author:     string & !=""
	statements: [...#VexStatement]
	...
}
