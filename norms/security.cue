package norms

// Security policies (ADR 0015): what the fleet's SECURITY.md states and what
// the checks enforce. One source: actionshelf's dependency review and CodeQL
// entries, cargo-deny and the documents all read these values.

#Severity: "critical" | "high" | "medium" | "low"

// SCA (OSPS VM-05), decided on 2026-12-11: block every new known
// vulnerability, fix the existing ones within these days, and never release
// with a critical or high one open. A vulnerability declared not exploitable
// in a VEX document is exempt (OSPS VM-04.02).
sca: {
	blockFrom:       #Severity & "low"
	remediationDays: {critical: 7, high: 30, medium: 90}
	low:             "fixed by the next release"
	releaseGate:     [...#Severity] & ["critical", "high"]
}

// SAST (OSPS VM-06), decided on 2026-12-11: a pull request that adds a
// security finding of medium severity or more is blocked, unless the finding
// is dismissed in the tool as a false positive with a reason.
sast: {
	blockFrom:       #Severity & "medium"
	remediationDays: {critical: 30, high: 30, medium: 90}
	low:             "triaged at each release"
}

// Dependency licenses (OSPS VM-05.01): the OSI-approved permissive licenses
// found in the fleet's dependencies on 2026-12-11 (from GitHub's SBOMs),
// plus MPL-2.0, already allowed by kiwa. Anything else is a
// repository exception with a reason (#LicenseException), never a widening of
// this list.
licenses: allowed: [
	"MIT", "Apache-2.0", "Apache-2.0 WITH LLVM-exception", "BSD-3-Clause", "ISC", "Zlib",
	"BSL-1.0", "Unlicense", "Unicode-3.0", "Unicode-DFS-2016", "MPL-2.0", "OFL-1.1",
]

// For use where a local field named licenses hides the one above (deny.toml).
_allowedLicenses: licenses.allowed

#LicenseException: {
	license: string & !=""
	// The dependencies it covers, by package name.
	packages: [...string] & [_, ...]
	reason:   string & !=""
}

// The exceptions measured on 2026-12-11, by repository: each goes into that
// repository's overlay.
licenseExceptions: [string]: [...#LicenseException]
licenseExceptions: {
	telly:     [{license: "LGPL-2.1-or-later", packages: ["LibVLCSharp.WPF", "VideoLAN.LibVLC.Windows"], reason: "LibVLC plays the streams; it is linked dynamically, as the LGPL allows."}]
	kiwa:      [{license: "WTFPL", packages: ["terminfo"], reason: "Reads terminal capabilities; WTFPL is free (FSF) but not OSI-approved."}]
	GregoireF: [{license: "CC0-1.0", packages: ["simple-icons"], reason: "Brand icons in the public domain; CC0 is free (FSF) but not OSI-approved."}]
	"ship-it": [{license: "LicenseRef-scancode-google-patent-license-golang", packages: ["golang.org/x/sys", "golang.org/x/tools"], reason: "The Go project's patent grant, attached to its BSD-3-Clause license."}]
}

// Secrets (OSPS BR-07.02): iac owns them (its ADR 0004, accepted on
// 2026-12-10); this is how the fleet's documents state that policy. It is
// prose, read by people, so it is kept as written, wrapped at 80 columns.
secrets: policy: """
	No secret is ever written in a repository, and the history is scanned for
	them. Every secret is a value in a SOPS file, encrypted with age to two
	recipients: the owner key (on the workstation, backed up offline) and the
	CI key. iac decrypts them and writes them as GitHub Actions and environment
	secrets; nothing else writes secrets. iac's inventory lists each
	credential's owner, scope, expiration date, and rotation command, and an
	issue opens 30 days before it expires. A secret changes through a reviewed
	pull request that shows which key changed, never its value.
	"""
