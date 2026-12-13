package generate

import (
	"encoding/yaml"
	"strings"

	"github.com/gregoiref/utils/norms"
	schemaIssueConfig "github.com/gregoiref/utils/schemas/issueconfig"
	schemaIssueForms "github.com/gregoiref/utils/schemas/issueforms"
)

// The community files of GregoireF/.github (ADR 0002), which GitHub uses
// for every repository that has none of its own. The wording follows
// ship-it's files; the numbers and names come from the norms.

_m: norms.maintainer
_s: norms.security
_c: norms.contract.commits

// Every label a form names must be in the taxonomy (norms/labels.cue).
_taxonomy:   or([for l in norms.labels {l.name}])
_formLabels: [for f in _forms for l in f.labels {l}] & [..._taxonomy]

_md: "<!-- \(_header) -->\n\n"

// The Contributor Covenant is a standard text, embedded as published: its long
// lines and double blank lines stay, so this file only is exempt from those
// two rules.
files: "community/CODE_OF_CONDUCT.md": contents: "<!-- markdownlint-disable MD012 MD013 -->\n" + norms.texts.codeOfConduct

files: "community/SECURITY.md": contents: _md + """
	# Security policy

	This policy covers every repository of \(_m.login) that has no SECURITY.md
	of its own.

	## Supported versions

	Security fixes go to the latest release only. An older release stops
	receiving fixes as soon as a newer one is out: upgrade to the latest before
	reporting, if you can.

	## Reporting a vulnerability

	Please do not open a public issue. Report it privately through GitHub's
	private vulnerability reporting: the repository's "Security" tab, then
	"Report a vulnerability".

	Include the version, your platform, the steps to reproduce and the impact you
	see.

	The repositories have a single maintainer, \(_m.name)
	([@\(_m.login)](https://github.com/\(_m.login))). You get a first answer within
	\(_s.firstAnswerDays) days, and a fix is aimed for within \(_s.fixDays) days, in line with coordinated
	disclosure: the advisory is published once the fix is released, or after
	\(_s.fixDays) days if we agree on it. You are credited in the release notes and in the
	advisory unless you ask otherwise.

	## Dependencies

	Each repository declares its dependencies in its package manager's manifest
	and lock file. Dependabot proposes updates every week, after a cooldown of
	\(norms.cooldownDays) days, so that a hijacked release is usually withdrawn before
	it reaches us; security updates skip the cooldown.

	Every pull request goes through dependency review:

	- it is blocked when it adds a dependency with a known vulnerability
	  \(_scaScope), unless a VEX statement in `\(norms.vex.dir)/` declares it
	  not exploitable;
	- it is blocked when it adds a dependency under a license outside this list,
	  unless the repository records an exception with its reason:
	\(_licenseList)
	- vulnerabilities already present are fixed within \(_sca.critical) days when
	  critical, \(_sca.high) days when high and \(_sca.medium) days when medium; low ones
	  are \(norms.sca.low);
	- no release ships with a \(strings.Join(norms.sca.releaseGate, " or ")) vulnerability open.

	Each release carries an SBOM of what it was built from.

	## Code scanning

	Static analysis (CodeQL, and govulncheck for Go) runs on every pull request.
	A pull request that adds a finding of \(norms.sast.blockFrom) severity or more is
	blocked, unless the finding is dismissed in the tool as a false positive,
	with a reason. Findings already present are fixed within \(_sast.high) days when
	critical or high and \(_sast.medium) days when medium; low ones are
	\(norms.sast.low).

	## Secrets

	\(norms.secrets.policy)

	"""

_sca:  norms.sca.remediationDays
_sast: norms.sast.remediationDays
_scaScope: [
	if norms.sca.blockFrom == "low" {"of any severity"},
	"of \(norms.sca.blockFrom) severity or more",
][0]
_licenseList: strings.Join([for l in norms.licenses.allowed {"  - `\(l)`"}], "\n")

files: "community/SUPPORT.md": contents: _md + """
	# Getting help

	The repositories have a single maintainer. There is no paid support and no
	guaranteed response time.

	| You have | Go to |
	|---|---|
	| A question, or an idea that is not a concrete request yet | the repository's Discussions when it has them, otherwise an issue |
	| A bug, a feature request, a documentation problem | an issue in the repository: the forms ask for what is needed |
	| A security vulnerability | never a public issue: see [SECURITY.md](SECURITY.md) |
	| A code of conduct concern | see [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md) |

	"""

_typesTable: strings.Join([
	"| Type | Gitmoji | Release |",
	"|---|---|---|",
	for t in _c.types {"| `\(t.name)` | \(t.gitmoji) | \(t.release) |"},
], "\n")

files: "community/CONTRIBUTING.md": contents: _md + """
	# Contributing

	This guide covers every repository of \(_m.login) that has no CONTRIBUTING.md
	of its own. Open an issue before a large change, so that we agree on the
	approach before you write the code.

	Everyone taking part follows the [code of conduct](CODE_OF_CONDUCT.md).
	Vulnerabilities never go in a public issue (see [SECURITY.md](SECURITY.md)).

	## Set up and check your change

	Each repository pins its tools with [mise](https://mise.jdx.dev): run
	`mise install` once, then the same tasks CI runs:

	```sh
	mise run test   # what a pull request must pass
	mise run lint
	mise run fmt
	```

	A green run on your machine means a green CI.

	## Tests

	New behavior comes with tests, and a fix with a test that reproduces the bug.
	 A change to how the software behaves updates the tests that describe it.

	## Commits

	1. Format `✨ feat(scope): subject`: a gitmoji, then a Conventional Commits
	   type, a subject of at most \(_c.subjectMaxLength) characters and a header of at most
	   \(_c.headerMaxLength). The types:

	\(_typesTable)

	2. Explain **why** in the commit body, wrapped at \(_c.bodyWidth) columns.
	3. **Sign off every commit** with `git commit -s`. The `Signed-off-by:` line
	   certifies the
	   [Developer Certificate of Origin 1.1](https://developercertificate.org/):
	   you wrote the change, or have the right to submit it under the repository's
	   license. Only a human can sign off; an AI agent never adds it for you.

	[ship-it](https://github.com/\(_m.login)/ship-it) writes commits, branches,
	and pull requests this way for you.

	## Pull requests

	- The pull request template asks how **you** tested the change: report what
	  you did and saw, not CI output.
	- A change users will see gets a changelog entry: a small file in
	  `changelog.d/`, never an edit of CHANGELOG.md.
	- AI assistance is welcome, but the person who opens a pull request is its
	  author: read and run the changes yourself, and answer the review in your
	  own words.
	- CI must be green. Every change to the default branch goes through a pull
	  request and is squash-merged.

	## License

	By contributing you agree that your contributions are licensed under the
	repository's license (its LICENSE file).

	"""

files: "community/GOVERNANCE.md": contents: _md + """
	# Governance

	## Members

	The repositories of \(_m.login) have one maintainer, \(_m.name)
	([@\(_m.login)](https://github.com/\(_m.login))), who owns them and is the only member
	with write or admin access.

	## Roles

	- **Maintainer**: reviews and merges pull requests, publishes releases,
	  handles security reports, and grants access.
	- **Contributors**: anyone who opens an issue or a pull request, following
	  [CONTRIBUTING.md](CONTRIBUTING.md).
	- **Bots**: Dependabot and GitHub Actions act with the permissions their
	  workflows declare, never more.

	## Access

	Before anyone gets write or admin access to a repository, the maintainer
	reviews their contributions and checks that their account uses two-factor
	authentication. Access is granted per repository, with the least permission
	the work needs.

	"""

// Issue forms and the template chooser, checked against their schemas.
_forms: {
	"1-bug-report.yml": {
		name:        "Bug report"
		description: "Something does not work as it should."
		labels:      ["kind/bug", "triage/needs-triage"]
		body: [
			{type: "markdown", attributes: value: "Thanks for taking the time to report a bug. **Security issue?** Do not open a public issue: follow SECURITY.md."},
			{type: "textarea", id: "what-happened", attributes: {label: "What happened?", description: "What you did and what you saw. Paste text rather than screenshots.", render: "text"}, validations: required: true},
			{type: "textarea", id: "expected", attributes: label: "What did you expect?", validations: required: true},
			{type: "textarea", id: "reproduce", attributes: {label: "How can we reproduce it?", description: "The smallest sequence of steps."}, validations: required: true},
			{type: "input", id: "version", attributes: {label: "Version", description: "The version you run."}, validations: required: true},
			{type: "dropdown", id: "os", attributes: {label: "Operating system", options: ["Windows", "Windows (WSL)", "macOS", "Linux", "Other (say which below)"]}, validations: required: true},
			{type: "textarea", id: "more", attributes: label: "Anything else?"},
		]
	}
	"2-feature-request.yml": {
		name:        "Feature request"
		description: "Something the project should do, or do differently."
		labels:      ["kind/feature", "triage/needs-triage"]
		body: [
			{type: "textarea", id: "problem", attributes: {label: "What problem do you have?", description: "What you were trying to do, and what got in the way."}, validations: required: true},
			{type: "textarea", id: "proposal", attributes: label: "What would you like the project to do?", validations: required: true},
			{type: "textarea", id: "alternatives", attributes: {label: "Alternatives you considered", description: "Workarounds you use today, other tools that do it."}},
		]
	}
	"3-documentation.yml": {
		name:        "Documentation"
		description: "Something in the documentation is wrong, missing or unclear."
		labels:      ["kind/docs", "triage/needs-triage"]
		body: [
			{type: "input", id: "where", attributes: {label: "Where?", description: "The page or file, with a link if you have one."}, validations: required: true},
			{type: "textarea", id: "problem", attributes: label: "What is wrong or missing?", validations: required: true},
		]
	}
}

for name, form in _forms {
	files: "community/.github/ISSUE_TEMPLATE/\(name)": contents: "# \(_header)\n" + yaml.Marshal(schemaIssueForms & form)
}

files: "community/.github/ISSUE_TEMPLATE/config.yml": contents: "# \(_header)\n" + yaml.Marshal(schemaIssueConfig & {
	blank_issues_enabled: false
	contact_links: [{
		name:  "Report a security vulnerability"
		url:   "https://github.com/\(_m.login)/.github/blob/main/SECURITY.md"
		about: "Privately, through GitHub's private vulnerability reporting. Never in a public issue."
	}]
})

// A pull request's title is typed apart, so the template starts at level 2.
files: "community/.github/pull_request_template.md": contents: _md + "<!-- markdownlint-disable MD041 -->\n\n" + """
	## Related issue

	<!-- `Closes #123`, or `Refs #123` when this pull request does not close it. -->

	## Summary

	<!-- What changes and why: the problem first, then why this approach. Mention the shortcomings you know of. -->

	## How did you test this change?

	<!-- Only what you actually did and saw, in the first person. Do not paste CI output. If you did not exercise the change yourself, write `Not tested manually` and say why. -->

	## Breaking changes

	<!-- Anything a user must do after upgrading. Leave empty if none. -->

	## AI usage

	<!-- Which AI tools were involved and for what. "None" is a fine answer. -->

	"""
