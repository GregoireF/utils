package norms

import "list"

// Commit types: Conventional Commits with a gitmoji, a Conventional Branch
// prefix, a release impact and the kind/ label of their pull requests.
// The table is ship-it's built-in one (internal/core/convention/types.go).

#Release: "major" | "minor" | "patch" | "none"

// Conventional Branch 1.1.0 knows five purpose prefixes.
#BranchPrefix: "feat" | "fix" | "hotfix" | "release" | "chore"

#Slug: =~"^[a-z0-9]+(?:[.-][a-z0-9]+)*$"

#CommitType: close({
	name:         =~"^[a-z]+$"
	gitmoji:      =~"^\\S+$"
	branchPrefix: #BranchPrefix
	release:      #Release
	// The types that may carry "!" or a BREAKING CHANGE footer.
	breaking: *false | bool
	label?:   #Slug
})

commitTypes: [...#CommitType] & [
	{name: "feat", gitmoji: "✨", branchPrefix: "feat", release: "minor", breaking: true, label: "feature"},
	{name: "fix", gitmoji: "🐛", branchPrefix: "fix", release: "patch", breaking: true, label: "bug"},
	{name: "docs", gitmoji: "📝", branchPrefix: "chore", release: "none", label: "docs"},
	{name: "style", gitmoji: "💄", branchPrefix: "chore", release: "none", label: "chore"},
	{name: "refactor", gitmoji: "♻️", branchPrefix: "chore", release: "none", breaking: true, label: "refactor"},
	{name: "perf", gitmoji: "⚡️", branchPrefix: "chore", release: "patch", label: "perf"},
	{name: "test", gitmoji: "✅", branchPrefix: "chore", release: "none", label: "test"},
	{name: "build", gitmoji: "📦️", branchPrefix: "chore", release: "none", label: "build"},
	{name: "ci", gitmoji: "👷", branchPrefix: "chore", release: "none", label: "ci"},
	{name: "chore", gitmoji: "🔧", branchPrefix: "chore", release: "none", label: "chore"},
	// A security fix is a bug fix from a branching point of view.
	{name: "security", gitmoji: "🔒️", branchPrefix: "fix", release: "patch", label: "security"},
	{name: "revert", gitmoji: "⏪️", branchPrefix: "chore", release: "patch"},
	{name: "wip", gitmoji: "🚧", branchPrefix: "chore", release: "none"},
]

_typeNames: [for t in commitTypes {t.name}] & list.UniqueItems()

// The label of a commit type is a kind/ label of the taxonomy.
_typeLabelsExist: {
	for t in commitTypes if t.label != _|_ if !list.Contains(_labelNames, "kind/\(t.label)") {
		"\(t.name)": error("commit type \(t.name): label kind/\(t.label) is not in labels")
	}
}
