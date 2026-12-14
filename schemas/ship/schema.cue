// .github/ship.json
//
// Settings of ship-it for this repository. Every key is optional: a missing key
// keeps its default. Comments and trailing commas are allowed (JSONC).
package ship

import (
	"list"
	"strings"
	"struct"
)

@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
@jsonschema(id="https://raw.githubusercontent.com/GregoireF/ship-it/main/schemas/ship.schema.json")
close({
	// JSON Schema of this file, for editor completion.
	$schema?: string

	// Presets applied before this file, in order: built-in (ship-it:recommended), a
	// .json file relative to this file's root, or a file of a GitHub repository
	// pinned to a full commit SHA.
	extends?: list.UniqueItems() & [
		...matchN(>=1, [
			=~"^ship-it:[a-z][a-z0-9-]*$",
			=~"^github:[A-Za-z0-9-]+/[A-Za-z0-9._-]+/.+\\.jsonc?@[0-9a-f]{40}$",
			=~"^(\\./)?[^/\\\\:][^\\\\:]*\\.jsonc?$",
		])
	]
	github?: close({
		labels?: close({
			// Names of area/ labels, usually the commit scopes.
			areas?: list.UniqueItems() & [...string]

			// Label set to maintain.
			taxonomy?: "ship-it" | "none"
		})

		// Tool already managing this repository (opentofu, terraform…): ship sync then
		// only reports differences.
		managedBy?: string
		project?: close({
			// Date field that receives the milestone's due date, such as "Target date" (for
			// the Roadmap view). Empty: off.
			dateField?: string

			// Status of a closed roadmap issue.
			done?: string

			// Status ship publish sets when it opens a pull request that closes an issue of the project.
			inProgress?: string

			// Single-select field that receives the milestone's title, such as "Phase"; its
			// options must exist (the REST API cannot add them). Empty: off.
			phaseField?: string

			// Single-select field holding the status. Empty: the status is left alone.
			statusField?: string

			// Status of an open roadmap issue that has none yet (a status set by hand is kept).
			todo?: string

			// GitHub Project (v2) to keep up to date: its URL
			// (https://github.com/orgs/acme/projects/7,
			// https://github.com/users/ada/projects/3) or owner/number (acme/7). Empty: no
			// project. The token needs the project scope (gh auth refresh -s project).
			url?:
				=~"^(https://[A-Za-z0-9.-]+/(orgs|users)/[A-Za-z0-9-]+/projects/[1-9][0-9]*(/views/[0-9]+)?/?|[A-Za-z0-9-]+/[1-9][0-9]*)?$"
		})
	})

	// Settings for a part of the repository, in order (a later match wins). An
	// override applies to a delivery when every one of its files matches one of
	// the patterns.
	overrides?: [...close({
		// Glob patterns relative to the repository root: "docs/**", "*.md" (a name
		// matches at any depth), "apps/*/src/**".
		paths!: list.MinItems(1) & [...strings.MinRunes(1)]
		ship?: close({
			branches?: close({
				// "first" starts the branch description with the issue number or tracker ticket
				// (feat/42-add-login), "none" leaves it out.
				issue?: "first" | "none"

				// Longest description part of a branch name, after the prefix and the issue number.
				maxLength?: int & >=8

				// Words kept from the subject in a branch name (stop words such as "the" are dropped first).
				maxWords?: int & >=1
			})
			commits?: close({
				// Column at which commit bodies (the why) are wrapped.
				bodyWidth?: int & >=40

				// Where the gitmoji goes: "auto" follows the repository's last 50 commits
				// (ship-it's "first" when fewer than 5 are conventional), "first" (✨ feat: x),
				// "after-type" (feat: ✨ x) or "none" (feat: x).
				gitmoji?: "auto" | "first" | "after-type" | "none"

				// Longest title, gitmoji included (✨ feat(scope): subject). The planner drops
				// the scope of a longer one.
				headerMaxLength?: int & >=30

				// Where the planner takes the scope from: "folders", the deepest folder the
				// changed files share, or "none" (you write it).
				scopeFrom?: "folders" | "none"

				// Refuse a title without a scope.
				scopeRequired?: bool

				// Scopes a title may use; empty: any scope. The planner drops a scope that is not listed.
				scopes?: list.UniqueItems() & [...=~"^[a-z0-9][a-z0-9._/-]*$"]

				// Sign commits: "auto" follows git's commit.gpgSign, "always" signs (git commit
				// -S) and refuses to commit without a signing key (user.signingKey), "never"
				// does not sign (--no-gpg-sign). Rebases and merges made before a publication
				// follow it too.
				sign?: "auto" | "always" | "never"

				// Add a Signed-off-by trailer (DCO) with the committer's identity, as git
				// commit -s does. "auto": when the repository asks for it, that is when most
				// of its last 50 commits carry one, its CONTRIBUTING file mentions the DCO or
				// Signed-off-by, or it configures the DCO app (.github/dco.yml).
				signoff?: "auto" | "always" | "never"

				// Longest subject, in characters (after "type(scope): "; a tracker ticket at
				// the end does not count).
				subjectMaxLength?: int & >=20

				// Changes to the built-in commit types, by type: {"emoji", "branchPrefix",
				// "label", "release"} changes a type or adds one (a new type needs an emoji
				// and a branch prefix), false removes a built-in type. label is the kind/
				// label of its pull requests ("": none); release its version increment (major,
				// minor, patch or none; a breaking change is always major). ship types lists
				// the result.
				types?: {[=~"^[a-z]+$"]: _} & {
					[string]: matchN(1, [
						false,
						close({
							// Conventional Branch prefix of its branches, such as feat or chore.
							branchPrefix?: =~"^[a-z0-9]+(?:[.-][a-z0-9]+)*$"

							// Gitmoji of the type, written in titles.
							emoji?: strings.MinRunes(1) & =~"^\\S+$"

							// Kind of its pull requests, after "kind/"; "" for none.
							label?: =~"^([a-z0-9]+(?:[.-][a-z0-9]+)*)?$"

							// Version increment of its commits: major, minor, patch or none (built-in: feat
							// minor; fix, perf, security and revert patch; the others none). A breaking
							// change is always major.
							release?: "none" | "patch" | "minor" | "major"
						})
					])
				}
			})
			gates?: close({
				// Accept --skip-gates (troubleshooting). false: the checks always run before a push.
				allowSkip?: bool

				// Also run the checks before the commit of ship and ship_deliver: a red check
				// refuses the commit. Off by default, so that a commit stays instant and the
				// checks run once, before the push.
				beforeCommit?: bool

				// Run the project's own checks for each ecosystem it uses (the package.json
				// scripts lint, typecheck and test; gofmt, go vet and go test; cargo fmt,
				// clippy and test; and so on for Python, PHP, Ruby, JVM and .NET) before every
				// push. ship check gates runs them on demand, and beforeCommit before the
				// commit too. false: no check runs.
				enabled?: bool
			})
			git?: close({
				// Remote ship fetches from and pushes to, and whose GitHub repository it works
				// with. In a fork, pull requests still open on the parent repository.
				remote?: =~"^[A-Za-z0-9_][A-Za-z0-9._-]*$"
			})
			issues?: close({
				// Keyword linking the issue in the pull request body.
				keyword?: "Closes" | "Fixes" | "Resolves" | "Refs"

				// Project keys of an external tracker (Jira, Linear), such as ACME: a ticket
				// ACME-123 in the branch name ends the commit and pull request titles,
				// "(ACME-123)", and the branch keeps it in upper case.
				trackerKeys?: list.UniqueItems() & [...=~"^[A-Z][A-Z0-9_]+$"]
			})
			logs?: close({
				// Size in bytes of the in-memory black box (DEBUG records of the run), written
				// to disk only when a run fails. At least 64 KiB.
				blackBoxBytes?: int & >=65536

				// Number of past runs whose journal is kept in each log directory
				// (.git/ship/logs, or the user log directory).
				keepRuns?: int & >=1

				// Total size in bytes kept in each log directory; the oldest runs go first. At least 1 MiB.
				maxBytes?: int & >=1048576
			})
			publish?: close({
				// Whether ship pushes and opens the pull request after committing: "auto", or
				// "never" (as --local; ship publish publishes later).
				mode?: "auto" | "never"

				// How a branch behind its base is brought up to date before publishing:
				// "rebase" replays it on the base (the push then uses a lease), "merge" merges
				// the base into it (no rewrite, a normal push), "none" publishes it as it is.
				// A checkpoint comes first; on a conflict ship cancels and publishes as it is.
				update?: "rebase" | "merge" | "none"
			})
			pullRequest?: close({
				// Assign a new pull request to its author.
				assignSelf?: bool

				// Base branch of new pull requests, and the branch ship brings a branch up to
				// date with; empty: the default branch of the repository on GitHub (of the
				// parent repository, in a fork). Closing keywords only work on the default
				// branch: on another base, the issue is linked with Refs.
				base?: =~"^([A-Za-z0-9_][A-Za-z0-9._/-]*)?$"

				// When a new pull request is a draft: "unattended" when nobody reviewed the
				// plan in a terminal (--yes), "always", or "never". Work in progress commits,
				// ship publish --draft and AI agents always open a draft.
				draft?: "unattended" | "always" | "never"
				labelPrefixes?: close({
					// Prefix of the kind labels: kind/feature, kind/bug… The commit types name the
					// kinds (ship.commits.types.<type>.label).
					kind?: string

					// Prefix of the size labels: size/XS… (ship.pullRequest.sizes).
					size?: string
				})

				// Add the kind and size labels the repository already has.
				labels?: bool

				// Changed lines (generated files excluded) above which the plan warns and
				// suggests a split. Reviews lose effectiveness beyond about 400.
				maxLines?: int & >=1

				// "issue" puts a new pull request in the milestone of the issue it closes,
				// "none" leaves milestones alone.
				milestone?: "issue" | "none"

				// Logins whose review is requested on a new pull request (never its author). A
				// request GitHub refuses is a warning.
				reviewers?: list.UniqueItems() & [...=~"^[A-Za-z0-9](-?[A-Za-z0-9])*$"]
				sections?: close({
					// Link the issue (Closes #12) in ship's own pull request body.
					issue?: bool

					// Write the Testing section (the checks that passed locally, the Tested: notes)
					// in ship's own pull request body.
					testing?: bool

					// Write the why of the commits (their bodies) in ship's own pull request body.
					why?: bool
				})

				// Size labels, by name (after the size prefix), and the number of changed
				// lines, generated files excluded, under which each applies; 0 marks the size
				// of everything larger. The default is Kubernetes' scale.
				sizes?: struct.MinFields(1) & {[=~"^[A-Za-z0-9][A-Za-z0-9._-]*$"]: _} & {[string]: int & >=0}

				// Teams of the repository's organisation, by slug, whose review is requested on
				// a new pull request. A request GitHub refuses is a warning.
				teamReviewers?: list.UniqueItems() & [...=~"^[A-Za-z0-9][A-Za-z0-9._-]*$"]

				// Pull request body: "auto" fills the repository's pull request template when
				// it has one (as GitHub finds it on the default branch), "ship" always uses
				// ship-it's format, or the path of a template in the repository (for a
				// .github/PULL_REQUEST_TEMPLATE/ directory).
				template?: string
			})
			secrets?: close({
				// Findings accepted, by the fingerprint ship prints with each one
				// (PBKDF2-HMAC-SHA256 of the value, salted with the rule id), never by value:
				// a value in a file would leak it.
				allow?: list.UniqueItems() & [...=~"^[0-9a-f]{64}$"]

				// Built-in rules turned off, by id.
				disabledRules?: list.UniqueItems() & [
					..."private_key" |
						"github_token" |
						"aws_key" |
						"anthropic_key" |
						"openai_key" |
						"groq_key" |
						"google_key" |
						"stripe_key" |
						"slack_token" |
						"npm_token" |
						"url_with_password" |
						"secret_assignment" |
						"sensitive_file"
				]

				// Glob patterns of files never scanned for secrets (false positives); dir/** for a whole directory.
				ignorePaths?: list.UniqueItems() & [...string]

				// Extra rules: an id, a Go regular expression (RE2) and the literal keywords a
				// line must contain for the pattern to run (compared without case when the
				// pattern has (?i)). The value reported is the first capture group, else the
				// whole match.
				rules?: list.UniqueItems() & [...close({
					// Name shown with each finding; not the id of a built-in rule.
					id!: =~"^[a-z][a-z0-9_]*$"

					// Literals a line must contain, one at least, for the pattern to run: they keep the scan fast.
					keywords!: list.UniqueItems() & [...string]

					// Go regular expression (RE2) matched against each added line; (?i) ignores
					// case. It must not match an empty text.
					pattern!: string
				})]
			})
			stack?: close({
				// Most layers ship stack splits the work into; the smaller areas are grouped in
				// the top layer beyond it.
				maxLayers?: int & >=2

				// Who rebases the layers above a merged one: "github" (GitHub's own rebase,
				// which creates signed replacement commits; ship stack sync only follows it)
				// or "local" (ship stack sync rebases on this machine with your signing key,
				// then pushes with a lease). A classic chain of pull requests is always
				// rebased locally.
				rebase?: "local" | "github"
			})
			tidy?: close({
				// Run ship tidy at the start of ship: leave a branch whose pull request was
				// merged for the updated base, with the work in progress. ship tidy itself
				// always runs.
				auto?: bool

				// Delete the local branches whose pull request was merged and that hold nothing
				// more (ship undo recreates them).
				deleteMerged?: bool
			})
		})
	})]
	ship?: close({
		branches?: close({
			// "first" starts the branch description with the issue number or tracker ticket
			// (feat/42-add-login), "none" leaves it out.
			issue?: "first" | "none"

			// Longest description part of a branch name, after the prefix and the issue number.
			maxLength?: int & >=8

			// Words kept from the subject in a branch name (stop words such as "the" are dropped first).
			maxWords?: int & >=1
		})
		commits?: close({
			// Column at which commit bodies (the why) are wrapped.
			bodyWidth?: int & >=40

			// Where the gitmoji goes: "auto" follows the repository's last 50 commits
			// (ship-it's "first" when fewer than 5 are conventional), "first" (✨ feat: x),
			// "after-type" (feat: ✨ x) or "none" (feat: x).
			gitmoji?: "auto" | "first" | "after-type" | "none"

			// Longest title, gitmoji included (✨ feat(scope): subject). The planner drops
			// the scope of a longer one.
			headerMaxLength?: int & >=30

			// Where the planner takes the scope from: "folders", the deepest folder the
			// changed files share, or "none" (you write it).
			scopeFrom?: "folders" | "none"

			// Refuse a title without a scope.
			scopeRequired?: bool

			// Scopes a title may use; empty: any scope. The planner drops a scope that is not listed.
			scopes?: list.UniqueItems() & [...=~"^[a-z0-9][a-z0-9._/-]*$"]

			// Sign commits: "auto" follows git's commit.gpgSign, "always" signs (git commit
			// -S) and refuses to commit without a signing key (user.signingKey), "never"
			// does not sign (--no-gpg-sign). Rebases and merges made before a publication
			// follow it too.
			sign?: "auto" | "always" | "never"

			// Add a Signed-off-by trailer (DCO) with the committer's identity, as git
			// commit -s does. "auto": when the repository asks for it, that is when most
			// of its last 50 commits carry one, its CONTRIBUTING file mentions the DCO or
			// Signed-off-by, or it configures the DCO app (.github/dco.yml).
			signoff?: "auto" | "always" | "never"

			// Longest subject, in characters (after "type(scope): "; a tracker ticket at
			// the end does not count).
			subjectMaxLength?: int & >=20

			// Changes to the built-in commit types, by type: {"emoji", "branchPrefix",
			// "label", "release"} changes a type or adds one (a new type needs an emoji
			// and a branch prefix), false removes a built-in type. label is the kind/
			// label of its pull requests ("": none); release its version increment (major,
			// minor, patch or none; a breaking change is always major). ship types lists
			// the result.
			types?: {[=~"^[a-z]+$"]: _} & {
				[string]: matchN(1, [
					false,
					close({
						// Conventional Branch prefix of its branches, such as feat or chore.
						branchPrefix?: =~"^[a-z0-9]+(?:[.-][a-z0-9]+)*$"

						// Gitmoji of the type, written in titles.
						emoji?: strings.MinRunes(1) & =~"^\\S+$"

						// Kind of its pull requests, after "kind/"; "" for none.
						label?: =~"^([a-z0-9]+(?:[.-][a-z0-9]+)*)?$"

						// Version increment of its commits: major, minor, patch or none (built-in: feat
						// minor; fix, perf, security and revert patch; the others none). A breaking
						// change is always major.
						release?: "none" | "patch" | "minor" | "major"
					})
				])
			}
		})
		gates?: close({
			// Accept --skip-gates (troubleshooting). false: the checks always run before a push.
			allowSkip?: bool

			// Also run the checks before the commit of ship and ship_deliver: a red check
			// refuses the commit. Off by default, so that a commit stays instant and the
			// checks run once, before the push.
			beforeCommit?: bool

			// Run the project's own checks for each ecosystem it uses (the package.json
			// scripts lint, typecheck and test; gofmt, go vet and go test; cargo fmt,
			// clippy and test; and so on for Python, PHP, Ruby, JVM and .NET) before every
			// push. ship check gates runs them on demand, and beforeCommit before the
			// commit too. false: no check runs.
			enabled?: bool
		})
		git?: close({
			// Remote ship fetches from and pushes to, and whose GitHub repository it works
			// with. In a fork, pull requests still open on the parent repository.
			remote?: =~"^[A-Za-z0-9_][A-Za-z0-9._-]*$"
		})
		issues?: close({
			// Keyword linking the issue in the pull request body.
			keyword?: "Closes" | "Fixes" | "Resolves" | "Refs"

			// Project keys of an external tracker (Jira, Linear), such as ACME: a ticket
			// ACME-123 in the branch name ends the commit and pull request titles,
			// "(ACME-123)", and the branch keeps it in upper case.
			trackerKeys?: list.UniqueItems() & [...=~"^[A-Z][A-Z0-9_]+$"]
		})
		logs?: close({
			// Size in bytes of the in-memory black box (DEBUG records of the run), written
			// to disk only when a run fails. At least 64 KiB.
			blackBoxBytes?: int & >=65536

			// Number of past runs whose journal is kept in each log directory
			// (.git/ship/logs, or the user log directory).
			keepRuns?: int & >=1

			// Total size in bytes kept in each log directory; the oldest runs go first. At least 1 MiB.
			maxBytes?: int & >=1048576
		})
		publish?: close({
			// Whether ship pushes and opens the pull request after committing: "auto", or
			// "never" (as --local; ship publish publishes later).
			mode?: "auto" | "never"

			// How a branch behind its base is brought up to date before publishing:
			// "rebase" replays it on the base (the push then uses a lease), "merge" merges
			// the base into it (no rewrite, a normal push), "none" publishes it as it is.
			// A checkpoint comes first; on a conflict ship cancels and publishes as it is.
			update?: "rebase" | "merge" | "none"
		})
		pullRequest?: close({
			// Assign a new pull request to its author.
			assignSelf?: bool

			// Base branch of new pull requests, and the branch ship brings a branch up to
			// date with; empty: the default branch of the repository on GitHub (of the
			// parent repository, in a fork). Closing keywords only work on the default
			// branch: on another base, the issue is linked with Refs.
			base?: =~"^([A-Za-z0-9_][A-Za-z0-9._/-]*)?$"

			// When a new pull request is a draft: "unattended" when nobody reviewed the
			// plan in a terminal (--yes), "always", or "never". Work in progress commits,
			// ship publish --draft and AI agents always open a draft.
			draft?: "unattended" | "always" | "never"
			labelPrefixes?: close({
				// Prefix of the kind labels: kind/feature, kind/bug… The commit types name the
				// kinds (ship.commits.types.<type>.label).
				kind?: string

				// Prefix of the size labels: size/XS… (ship.pullRequest.sizes).
				size?: string
			})

			// Add the kind and size labels the repository already has.
			labels?: bool

			// Changed lines (generated files excluded) above which the plan warns and
			// suggests a split. Reviews lose effectiveness beyond about 400.
			maxLines?: int & >=1

			// "issue" puts a new pull request in the milestone of the issue it closes,
			// "none" leaves milestones alone.
			milestone?: "issue" | "none"

			// Logins whose review is requested on a new pull request (never its author). A
			// request GitHub refuses is a warning.
			reviewers?: list.UniqueItems() & [...=~"^[A-Za-z0-9](-?[A-Za-z0-9])*$"]
			sections?: close({
				// Link the issue (Closes #12) in ship's own pull request body.
				issue?: bool

				// Write the Testing section (the checks that passed locally, the Tested: notes)
				// in ship's own pull request body.
				testing?: bool

				// Write the why of the commits (their bodies) in ship's own pull request body.
				why?: bool
			})

			// Size labels, by name (after the size prefix), and the number of changed
			// lines, generated files excluded, under which each applies; 0 marks the size
			// of everything larger. The default is Kubernetes' scale.
			sizes?: struct.MinFields(1) & {[=~"^[A-Za-z0-9][A-Za-z0-9._-]*$"]: _} & {[string]: int & >=0}

			// Teams of the repository's organisation, by slug, whose review is requested on
			// a new pull request. A request GitHub refuses is a warning.
			teamReviewers?: list.UniqueItems() & [...=~"^[A-Za-z0-9][A-Za-z0-9._-]*$"]

			// Pull request body: "auto" fills the repository's pull request template when
			// it has one (as GitHub finds it on the default branch), "ship" always uses
			// ship-it's format, or the path of a template in the repository (for a
			// .github/PULL_REQUEST_TEMPLATE/ directory).
			template?: string
		})
		secrets?: close({
			// Findings accepted, by the fingerprint ship prints with each one
			// (PBKDF2-HMAC-SHA256 of the value, salted with the rule id), never by value:
			// a value in a file would leak it.
			allow?: list.UniqueItems() & [...=~"^[0-9a-f]{64}$"]

			// Built-in rules turned off, by id.
			disabledRules?: list.UniqueItems() & [
				..."private_key" |
					"github_token" |
					"aws_key" |
					"anthropic_key" |
					"openai_key" |
					"groq_key" |
					"google_key" |
					"stripe_key" |
					"slack_token" |
					"npm_token" |
					"url_with_password" |
					"secret_assignment" |
					"sensitive_file"
			]

			// Glob patterns of files never scanned for secrets (false positives); dir/** for a whole directory.
			ignorePaths?: list.UniqueItems() & [...string]

			// Extra rules: an id, a Go regular expression (RE2) and the literal keywords a
			// line must contain for the pattern to run (compared without case when the
			// pattern has (?i)). The value reported is the first capture group, else the
			// whole match.
			rules?: list.UniqueItems() & [...close({
				// Name shown with each finding; not the id of a built-in rule.
				id!: =~"^[a-z][a-z0-9_]*$"

				// Literals a line must contain, one at least, for the pattern to run: they keep the scan fast.
				keywords!: list.UniqueItems() & [...string]

				// Go regular expression (RE2) matched against each added line; (?i) ignores
				// case. It must not match an empty text.
				pattern!: string
			})]
		})
		stack?: close({
			// Most layers ship stack splits the work into; the smaller areas are grouped in
			// the top layer beyond it.
			maxLayers?: int & >=2

			// Who rebases the layers above a merged one: "github" (GitHub's own rebase,
			// which creates signed replacement commits; ship stack sync only follows it)
			// or "local" (ship stack sync rebases on this machine with your signing key,
			// then pushes with a lease). A classic chain of pull requests is always
			// rebased locally.
			rebase?: "local" | "github"
		})
		tidy?: close({
			// Run ship tidy at the start of ship: leave a branch whose pull request was
			// merged for the updated base, with the work in progress. ship tidy itself
			// always runs.
			auto?: bool

			// Delete the local branches whose pull request was merged and that hold nothing
			// more (ship undo recreates them).
			deleteMerged?: bool
		})
	})

	// Version of the file format.
	version?: ==1 & int
})
