package generate

import (
	"list"
	"strings"

	"github.com/gregoiref/utils/norms"
)

// The reference part of the docs (Diátaxis): each page is written from the
// norms, so it cannot disagree with them. The other parts are written by
// hand and listed in _prosePages, which `mise run docs` checks with Harper.

_prosePages: [
	"README.md",
	"CHANGELOG.md",
	"changelog.d/README.md",
	"docs/index.md",
	"docs/tutorials/first-norm-change.md",
	"docs/how-to/change-a-norm.md",
	"docs/how-to/add-a-tool-schema.md",
	"docs/how-to/read-the-norms.md",
	"docs/how-to/update-a-pinned-tool.md",
	"docs/explanation/architecture.md",
	"docs/explanation/ownership.md",
	"docs/explanation/security-assessment.md",
	"docs/how-to/write-a-security-assessment.md",
	"community/SECURITY.md",
	"community/CONTRIBUTING.md",
	"community/SUPPORT.md",
	"community/GOVERNANCE.md",
]

// Every reference page starts the same way. Tables keep one row per entry,
// so MD013 (line length) is off in them.
_refHead: {
	title: string
	intro: string
	out: strings.Join([
		"# \(title)",
		"",
		"<!-- \(_header) -->",
		"<!-- markdownlint-disable MD013 -->",
		"",
		intro,
		"",
	], "\n")
}

// A table cell: no pipe or line break may end the row early.
_cell: {
	in:  string
	out: strings.Replace(strings.Replace(in, "|", "\\|", -1), "\n", " ", -1)
}

_row: {
	in:  [...string]
	out: "| " + strings.Join([for c in in {(_cell & {"in": c}).out}], " | ") + " |"
}

_table: {
	head: [...string]
	rows: [...[...string]]
	out: strings.Join(list.Concat([
		[(_row & {in: head}).out, "|" + strings.Join([for _ in head {"---"}], "|") + "|"],
		[for r in rows {(_row & {in: r}).out}],
	]), "\n")
}

_commits:  norms.contract.commits
_branches: norms.contract.branches

files: "docs/reference/commit-types.md": contents: strings.Join([
	(_refHead & {
		title: "Commit types"
		intro: """
			A commit header is `[gitmoji ]type[(scope)][!]: subject`. The type
			sets the branch prefix, the release a merge triggers, and the `kind/`
			label of the pull request. Source: `norms/commits.cue`.
			"""
	}).out,
	(_table & {
		head: ["Type", "Gitmoji", "Branch prefix", "Release", "May break", "Label"]
		rows: [for t in norms.commitTypes {[
			"`\(t.name)`", t.gitmoji, "`\(t.branchPrefix)/`", t.release,
			[if t.breaking {"yes"}, "no"][0],
			[if t.label != _|_ {"`kind/\(t.label)`"}, ""][0],
		]}]
	}).out,
	"",
	"A breaking change is marked `\(_commits.gitmoji.breaking)`, a release commit `\(_commits.gitmoji.release)`.",
	"",
	"## Limits",
	"",
	(_table & {
		head: ["What", "Limit"]
		rows: [
			["Subject", "\(_commits.subjectMaxLength) characters"],
			["Header", "\(_commits.headerMaxLength) characters"],
			["Body lines", "\(_commits.bodyWidth) characters"],
			["Branch name", "\(_branches.maxWords) words, \(_branches.maxLength) characters"],
		]
	}).out,
	"",
	"## Header pattern",
	"",
	"The RE2 pattern that GitHub rulesets and the tools match on the whole",
	"message. It is not anchored at the end, so a body is allowed.",
	"",
	"```text",
	_commits.headerPattern,
	"```",
	"",
], "\n")

files: "docs/reference/labels.md": contents: strings.Join([
	(_refHead & {
		title: "Labels"
		intro: """
			The label set of every repository. A color carries a meaning: red
			blocks or breaks, orange to yellow is urgency, green to red is size,
			and neutral blue is a kind of work. "Replaces" lists the GitHub default
			labels renamed into it. Source: `norms/labels.cue`.
			"""
	}).out,
	(_table & {
		head: ["Label", "Color", "Description", "Replaces"]
		rows: [for l in norms.labels {[
			"`\(l.name)`", "`#\(l.color)`", l.description,
			[if l.replaces != _|_ {strings.Join([for r in l.replaces {"`\(r)`"}], ", ")}, ""][0],
		]}]
	}).out,
	"",
], "\n")

_toolNames: list.SortStrings([for name, _ in norms.tools {name}])

files: "docs/reference/tools.md": contents: strings.Join([
	(_refHead & {
		title: "Pinned tools"
		intro: """
			The tools utils installs with mise \(norms.miseVersion). A version
			is chosen at least \(norms.cooldownDays) days after its release, and
			its download is checked by digest. Source: `norms/tools.cue`.
			"""
	}).out,
	(_table & {
		head: ["Tool", "Version", "mise backend", "Why"]
		rows: [for name in _toolNames {[
			"`\(name)`", norms.tools[name].version, "`\(norms.tools[name].backend)`",
			"ADR \(norms.tools[name].adr)",
		]}]
	}).out,
	"",
	"The ADRs are in [docs/adr](../adr/).",
	"",
], "\n")

_taskNames: list.SortStrings([for name, _ in _tasks {name}])

files: "docs/reference/tasks.md": contents: strings.Join([
	(_refHead & {
		title: "Tasks"
		intro: """
			Run each one with `mise run <task>` from the root of the repository.
			Source: `generate/files.cue`, which writes `mise.toml`.
			"""
	}).out,
	(_table & {
		head: ["Task", "What it does", "Runs first"]
		rows: [for name in _taskNames {[
			"`\(name)`", _tasks[name].description,
			[if _tasks[name].depends != _|_ {strings.Join([for d in _tasks[name].depends {"`\(d)`"}], ", ")}, ""][0],
		]}]
	}).out,
	"",
], "\n")

_ospsIds:      list.SortStrings([for id, _ in norms.osps.requirements {id}])
_ospsStatuses: ["met", "reported", "partial", "missing"]

_ospsCount: {
	for lvl in [1, 2, 3] {
		"\(lvl)": {
			for s in _ospsStatuses {
				(s): len([for id, r in norms.osps.requirements if r.status == s if list.Contains(r.levels, lvl) {id}])
			}
		}
	}
}

files: "docs/reference/osps.md": contents: strings.Join([
	(_refHead & {
		title: "OSPS Baseline coverage"
		intro: """
			How the fleet meets the OpenSSF OSPS Baseline \(norms.osps.version),
			requirement by requirement. The target is maturity level 2, plus
			the level 3 requirements one maintainer can meet
			([ADR 0013](../adr/0013-osps-baseline-target.md)). Source:
			`norms/osps.cue`; `mise run test` fails if the baseline has a
			requirement this table does not map.
			"""
	}).out,
	"## Summary",
	"",
	(_table & {
		head: ["Level", "Met", "Reported", "Partial", "Missing"]
		rows: [for lvl in ["1", "2", "3"] {[
			lvl,
			for s in _ospsStatuses {"\(_ospsCount[lvl][s])"},
		]}]
	}).out,
	"",
	"Met: a mechanism exists and was checked. Reported: another project says",
	"it is met, not checked from utils. Partial: part of it, or not on by",
	"default. Owner: who must make it true.",
	"",
	"## Requirements",
	"",
	(_table & {
		head: ["Requirement", "Levels", "Owner", "Status", "How"]
		rows: [for id in _ospsIds
		let r = norms.osps.requirements[id]
		if r.status != "retired" {[
			id, strings.Join([for l in r.levels {"\(l)"}], ", "), r.owner, r.status, r.note,
		]}]
	}).out,
	"",
], "\n")

_lockStacks: list.SortStrings([for s, _ in norms.lockFiles {s}])

_repoNames: list.SortStrings([for name, _ in norms.licenseExceptions {name}])

files: "docs/reference/security.md": contents: strings.Join([
	(_refHead & {
		title: "Security policies"
		intro: """
			What every repository's security policy states and what its checks
			enforce ([ADR 0015](../adr/0015-security-policies.md)). Source:
			`norms/security.cue`.
			"""
	}).out,
	"## Vulnerabilities",
	"",
	(_table & {
		head: ["Check", "Blocks a pull request from", "Critical", "High", "Medium", "Low"]
		rows: [
			["Dependencies (SCA)", norms.sca.blockFrom,
				"\(norms.sca.remediationDays.critical) days", "\(norms.sca.remediationDays.high) days",
				"\(norms.sca.remediationDays.medium) days", norms.sca.low],
			["Code scanning (SAST)", norms.sast.blockFrom,
				"\(norms.sast.remediationDays.critical) days", "\(norms.sast.remediationDays.high) days",
				"\(norms.sast.remediationDays.medium) days", norms.sast.low],
		]
	}).out,
	"",
	"The days are the time to fix a vulnerability already present. No release",
	"ships with an open \(strings.Join(norms.sca.releaseGate, " or ")) dependency",
	"vulnerability. A vulnerability that a VEX document declares not",
	"exploitable is exempt.",
	"",
	"## Dependency licenses",
	"",
	"Allowed, as SPDX expressions:",
	"",
	strings.Join([for l in norms.licenses.allowed {"- `\(l)`"}], "\n"),
	"",
	"Any other license is an exception of one repository, with a reason, in",
	"its overlay:",
	"",
	(_table & {
		head: ["Repository", "License", "Packages", "Reason"]
		rows: [for name in _repoNames for e in norms.licenseExceptions[name] {[
			name, "`\(e.license)`", strings.Join([for p in e.packages {"`\(p)`"}], ", "), e.reason,
		]}]
	}).out,
	"",
	"## Lock files",
	"",
	"Each repository commits the lock file of its stack",
	"([ADR 0016](../adr/0016-supply-chain.md)):",
	"",
	(_table & {
		head: ["Stack", "Lock file"]
		rows: [for s in _lockStacks {[
			"`\(s)`",
			[if len(norms.lockFiles[s]) > 0 {strings.Join([for f in norms.lockFiles[s] {"`\(f)`"}], " or ")}, "none"][0],
		]}]
	}).out,
	"",
	"## Compiled artifacts",
	"",
	"No repository commits a compiled executable or library.",
	"`tools/check_artifacts.py` refuses these extensions:",
	"\(strings.Join([for e in norms.forbiddenArtifacts.extensions {"`\(e)`"}], ", ")),",
	"and any file that starts like an executable:",
	"\(strings.Join(list.SortStrings([for n, _ in {for m in norms.forbiddenArtifacts.magic {(m.name): _}} {n}]), ", ")).",
	"",
	"## VEX",
	"",
	"When a reported vulnerability does not affect a repository, it says so",
	"in an \(norms.vex.format) \(norms.vex.specVersion) document,",
	"`\(norms.vex.dir)/<vulnerability id>\(norms.vex.suffix)`. A `not_affected`",
	"statement gives a `justification` from the OpenVEX list, and every",
	"statement names its products.",
	"",
	"## Secrets",
	"",
	norms.secrets.policy,
	"",
], "\n")
