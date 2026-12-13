package norms

// How the fleet meets the OpenSSF OSPS Baseline (ADR 0013), requirement by
// requirement. Each entry says who owns it and how far it is met today.
// tools/osps_check.py fails if the baseline has a requirement this table
// does not map, so a new baseline version cannot be skipped silently.
//
// status:  met (a mechanism exists and was checked), partial (part of it, or
//          not on by default), missing, reported (another session says it is
//          met; not checked from utils), retired (withdrawn by OpenSSF).
// owner:   who must make it true: utils (norms and generated files), iac
//          (GitHub settings), actionshelf (workflows), ship-it (commits,
//          changelog), templates (day-0 docs, ADR 0019), account (the GitHub
//          account),
//          repository (each project's own docs and design).

#OspsOwner:  "utils" | "iac" | "actionshelf" | "ship-it" | "templates" | "account" | "repository"
#OspsStatus: "met" | "partial" | "missing" | "reported" | "retired"

#OspsRequirement: {
	levels: [...(1 | 2 | 3)]
	owner:  #OspsOwner
	status: #OspsStatus
	// How it is met, or what is missing.
	note: string & !=""
}

osps: {
	version: "v2026.08.28"
	requirements: [=~"^OSPS-[A-Z]{2}-\\d{2}\\.\\d{2}$"]: #OspsRequirement
	requirements: {
		"OSPS-AC-01.01": {levels: [1, 2, 3], owner: "account", status: "partial", note: "MFA on the GitHub account; not something a repository can enforce or utils can check."}
		"OSPS-AC-02.01": {levels: [1, 2, 3], owner: "iac", status: "partial", note: "Personal repositories: GitHub adds collaborators only by invitation; iac does not manage collaborators yet."}
		"OSPS-AC-03.01": {levels: [1, 2, 3], owner: "iac", status: "reported", note: "iac session, 2026-12-11, rebuild branch: require_pr_reviews = true and admin_bypass = false by default (tofu test 23/23); admin_bypass = true only to recover from a lock-out."}
		"OSPS-AC-03.02": {levels: [1, 2, 3], owner: "iac", status: "met", note: "iac's default-branch ruleset sets deletion = true (modules/github/repository/main.tf)."}
		"OSPS-AC-04.01": {levels: [2, 3], owner: "actionshelf", status: "reported", note: "actionshelf's zizmor entry flags workflows without explicit permissions; the repository default token setting is iac's."}
		"OSPS-AC-04.02": {levels: [3], owner: "actionshelf", status: "reported", note: "actionshelf's catalog entries declare per-job permissions (inputs with grants)."}
		"OSPS-BR-01.01": {levels: [1, 2, 3], owner: "actionshelf", status: "reported", note: "zizmor (template injection) in actionshelf's catalog."}
		"OSPS-BR-01.02": {levels: [1, 2, 3], owner: "actionshelf", status: "retired", note: "Retired in ossf/security-baseline#443."}
		"OSPS-BR-01.03": {levels: [1, 2, 3], owner: "actionshelf", status: "reported", note: "zizmor (dangerous triggers); actionshelf moves pull_request_target workflows away."}
		"OSPS-BR-01.04": {levels: [3], owner: "actionshelf", status: "reported", note: "zizmor covers collaborator input in expressions."}
		"OSPS-BR-02.01": {levels: [2, 3], owner: "ship-it", status: "met", note: "Releases are semver tags computed from the commit types (norms/commits.cue release impact); iac ADR 0016 (reported 2026-12-11) forbids updating or deleting a tag."}
		"OSPS-BR-02.02": {levels: [3], owner: "actionshelf", status: "reported", note: "release-provenance attests each asset against the release."}
		"OSPS-BR-03.01": {levels: [1, 2, 3], owner: "utils", status: "partial", note: "#Repository.homepage must be https; other listed channels are not checked yet."}
		"OSPS-BR-03.02": {levels: [1, 2, 3], owner: "repository", status: "partial", note: "homebrew-tap checks checksums and provenance; other channels per repository."}
		"OSPS-BR-04.01": {levels: [2, 3], owner: "ship-it", status: "met", note: "ship-it changelog fragments become each release's notes."}
		"OSPS-BR-05.01": {levels: [2, 3], owner: "utils", status: "partial", note: "Dependabot norm per ecosystem (norms/dependabot.cue) and the lock file of each stack required (norms/supplychain.cue, ADR 0016); checking each repository is actionshelf's."}
		"OSPS-BR-06.01": {levels: [2, 3], owner: "actionshelf", status: "reported", note: "release-provenance brick (actions/attest) in actionshelf's catalog."}
		"OSPS-BR-07.01": {levels: [1], owner: "iac", status: "reported", note: "iac session, 2026-12-11, rebuild branch: secret scanning and push protection on for public, active repositories; gitleaks (secrets entry) in actionshelf's catalog."}
		"OSPS-BR-07.02": {levels: [3], owner: "iac", status: "partial", note: "Policy written from iac's ADR 0004 (SOPS and age, inventory with expiry) in community/SECURITY.md; iac applies it on its rebuild branch."}
		"OSPS-DO-01.01": {levels: [1, 2, 3], owner: "templates", status: "partial", note: "Each repository's README and docs; the templates own their skeleton."}
		"OSPS-DO-02.01": {levels: [1, 2, 3], owner: "utils", status: "partial", note: "Bug report form and SUPPORT.md generated in community/ (checked by rumdl and Vale), live once GregoireF/.github is published."}
		"OSPS-DO-03.01": {levels: [3], owner: "repository", status: "partial", note: "homebrew-tap documents gh attestation verify; not every repository does."}
		"OSPS-DO-03.02": {levels: [3], owner: "repository", status: "partial", note: "Same as DO-03.01: the signer identity is documented by the tap only."}
		"OSPS-DO-04.01": {levels: [3], owner: "utils", status: "partial", note: "SECURITY.md: security fixes go to the latest release only; generated in community/ (checked by rumdl and Vale), live once GregoireF/.github is published."}
		"OSPS-DO-05.01": {levels: [3], owner: "utils", status: "partial", note: "SECURITY.md: an older release stops receiving fixes once a newer one is out; generated in community/ (checked by rumdl and Vale), live once GregoireF/.github is published."}
		"OSPS-DO-06.01": {levels: [2, 3], owner: "utils", status: "partial", note: "How dependencies are declared, updated (Dependabot, cooldown) and reviewed, generated in community/SECURITY.md from norms/security.cue, live once GregoireF/.github is published."}
		"OSPS-DO-07.01": {levels: [2, 3], owner: "templates", status: "partial", note: "mise.toml tasks (ADR 0004) give `mise run build`; the template's README must say so."}
		"OSPS-GV-01.01": {levels: [2, 3], owner: "utils", status: "partial", note: "GOVERNANCE.md lists the one member with access (checked on 2026-12-11); generated in community/ (checked by rumdl and Vale), live once GregoireF/.github is published."}
		"OSPS-GV-01.02": {levels: [2, 3], owner: "utils", status: "partial", note: "GOVERNANCE.md describes maintainer, contributor and bot roles; generated in community/ (checked by rumdl and Vale), live once GregoireF/.github is published."}
		"OSPS-GV-02.01": {levels: [1, 2, 3], owner: "iac", status: "partial", note: "Issues are on; discussions are a #Repository feature, off by default."}
		"OSPS-GV-03.01": {levels: [1, 2, 3], owner: "utils", status: "partial", note: "CONTRIBUTING.md explains the contribution process; generated in community/ (checked by rumdl and Vale), live once GregoireF/.github is published."}
		"OSPS-GV-03.02": {levels: [2, 3], owner: "utils", status: "partial", note: "CONTRIBUTING.md states the requirements (tests, commits from the norms, sign-off, green CI); generated in community/ (checked by rumdl and Vale), live once GregoireF/.github is published."}
		"OSPS-GV-04.01": {levels: [3], owner: "utils", status: "partial", note: "GOVERNANCE.md: contributions and two-factor authentication reviewed before access; generated in community/ (checked by rumdl and Vale), live once GregoireF/.github is published."}
		"OSPS-LE-01.01": {levels: [2, 3], owner: "actionshelf", status: "reported", note: "dco entry checks Signed-off-by; ship-it signs off its commits."}
		"OSPS-LE-02.01": {levels: [1, 2, 3], owner: "utils", status: "met", note: "#Repository.license allows only MIT, Apache-2.0 and MIT OR Apache-2.0, all OSI-approved."}
		"OSPS-LE-02.02": {levels: [1, 2, 3], owner: "utils", status: "met", note: "Released assets carry the repository license (same #Repository.license)."}
		"OSPS-LE-03.01": {levels: [1, 2, 3], owner: "utils", status: "partial", note: "#LicenseFiles builds LICENSE (or LICENSE-MIT and LICENSE-APACHE) from the SPDX texts; applying it per repository is actionshelf's."}
		"OSPS-LE-03.02": {levels: [1, 2, 3], owner: "actionshelf", status: "partial", note: "Release archives include LICENSE where GoReleaser or dist is set up; not checked fleet-wide."}
		"OSPS-QA-01.01": {levels: [1, 2, 3], owner: "iac", status: "met", note: "#Repository.visibility public; iac creates the repositories."}
		"OSPS-QA-01.02": {levels: [1, 2, 3], owner: "iac", status: "met", note: "Git history on GitHub; force-pushes to the default branch are blocked. iac ADR 0016 (reported 2026-12-11) adds signed commits, linear history and web sign-off."}
		"OSPS-QA-02.01": {levels: [1, 2, 3], owner: "utils", status: "partial", note: "Every stack has a manifest, and norms/supplychain.cue names the lock file each must commit (ADR 0016); checking each repository is actionshelf's."}
		"OSPS-QA-02.02": {levels: [3], owner: "actionshelf", status: "reported", note: "An SBOM step (anchore/sbom-action) is pinned in actionshelf's catalog."}
		"OSPS-QA-03.01": {levels: [2, 3], owner: "iac", status: "reported", note: "iac session, 2026-12-11, rebuild branch: required checks in the ruleset, and admins no longer bypass them by default (admin_bypass = false)."}
		"OSPS-QA-04.01": {levels: [1, 2, 3], owner: "utils", status: "partial", note: "The fleet is listed in iac's locals.tf; no public list yet."}
		"OSPS-QA-04.02": {levels: [3], owner: "utils", status: "partial", note: "The same norms apply to every repository; enforcement comes with actionshelf."}
		"OSPS-QA-05.01": {levels: [1, 2, 3], owner: "utils", status: "partial", note: "tools/check_artifacts.py refuses compiled executables by extension and signature (norms/supplychain.cue, ADR 0016), proven by unit tests and run on utils by mise run test; running it in each repository's CI is actionshelf's."}
		"OSPS-QA-05.02": {levels: [1, 2, 3], owner: "utils", status: "partial", note: "Same check as QA-05.01 for compiled binaries; media assets (1,438 in habbonewgen, fleet audit of 2026-11-29) stay allowed as data and need a per-repository review."}
		"OSPS-QA-06.01": {levels: [2, 3], owner: "actionshelf", status: "reported", note: "Each repository's ci workflow runs its tests; required by iac's ruleset where listed."}
		"OSPS-QA-06.02": {levels: [3], owner: "templates", status: "partial", note: "`mise run test` (ADR 0004) is the documented entry point; CONTRIBUTING must say when CI runs it."}
		"OSPS-QA-06.03": {levels: [3], owner: "utils", status: "partial", note: "CONTRIBUTING.md: new behavior and bug fixes come with tests; generated in community/ (checked by rumdl and Vale), live once GregoireF/.github is published."}
		"OSPS-QA-07.01": {levels: [3], owner: "account", status: "missing", note: "Needs a second human: a solo maintainer cannot meet it."}
		"OSPS-SA-01.01": {levels: [2, 3], owner: "repository", status: "partial", note: "ship-it has ARCHITECTURE.md; most repositories have none."}
		"OSPS-SA-02.01": {levels: [2, 3], owner: "repository", status: "partial", note: "CLI and settings references exist for ship-it (docs/reference); not fleet-wide."}
		"OSPS-SA-03.01": {levels: [2, 3], owner: "repository", status: "partial", note: "utils has its own (docs/explanation/security-assessment.md) and the how-to other repositories follow; the other repositories have none yet."}
		"OSPS-SA-03.02": {levels: [3], owner: "repository", status: "partial", note: "utils has its threat model and attack surface (docs/explanation/security-assessment.md); the other repositories have none yet."}
		"OSPS-VM-01.01": {levels: [2, 3], owner: "utils", status: "partial", note: "SECURITY.md: coordinated disclosure, first answer in 7 days, fix aimed within 90; generated in community/ (checked by rumdl and Vale), live once GregoireF/.github is published."}
		"OSPS-VM-02.01": {levels: [1], owner: "utils", status: "partial", note: "SECURITY.md names the maintainer and the private reporting channel; generated in community/ (checked by rumdl and Vale), live once GregoireF/.github is published."}
		"OSPS-VM-03.01": {levels: [2, 3], owner: "iac", status: "missing", note: "GitHub private vulnerability reporting: the GitHub provider 6.13 has no resource for it; iac plans to manage the REST endpoint declaratively in its phase 3."}
		"OSPS-VM-04.01": {levels: [2, 3], owner: "repository", status: "partial", note: "GitHub security advisories per repository when a vulnerability is found; no process written."}
		"OSPS-VM-04.02": {levels: [3], owner: "repository", status: "partial", note: "OpenVEX 0.2.0 in .vex/ (norms/supplychain.cue, ADR 0016): schema plus fleet rules, must-fail cases, read back by vexctl; no repository has needed a VEX document yet."}
		"OSPS-VM-05.01": {levels: [3], owner: "utils", status: "partial", note: "SCA thresholds (critical 7 days, high 30, medium 90) and the license list, generated in community/SECURITY.md from norms/security.cue, live once GregoireF/.github is published."}
		"OSPS-VM-05.02": {levels: [3], owner: "utils", status: "partial", note: "No release with a critical or high vulnerability open; generated in community/SECURITY.md from norms/security.cue, live once GregoireF/.github is published. The release check itself is actionshelf's."}
		"OSPS-VM-05.03": {levels: [3], owner: "actionshelf", status: "reported", note: "dependency-review entry blocks pull requests on known vulnerabilities and licenses."}
		"OSPS-VM-06.01": {levels: [3], owner: "utils", status: "partial", note: "SAST threshold (block from medium; fix critical and high in 30 days, medium in 90), generated in community/SECURITY.md from norms/security.cue, live once GregoireF/.github is published."}
		"OSPS-VM-06.02": {levels: [3], owner: "actionshelf", status: "reported", note: "codeql entry; blocking depends on the ruleset's required checks."}
	}
}
