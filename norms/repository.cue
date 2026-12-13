package norms

import (
	"list"
	"strings"
)

// A repository's profile: what iac's request (repositories/<name>.yaml)
// and the day-0 template's answers say about it. The overlay
// (.github/utils.cue, ADR 0003) carries it; iac validates requests against
// packages/json/repository.schema.json, the template runs `cue vet` against #Overlay.
// Fields agreed with the iac session on 2026-12-10.

// #Stack and #Kind come from the catalog of kinds (norms/kinds.cue).
#Channel: "homebrew" | "scoop" | "winget" | "nix" | "aqua" | "npm" | "crates-io" | "pypi" | "nuget" | "github-packages" |
	"ghcr" | "github-release" | "velopack" | "vscode-marketplace"

// What each channel requires of the repository; a channel not listed here
// takes any stack and kind.
_channelRequires: {
	npm: stacks: ["typescript"]
	// npm packages on GitHub Packages (ADR 0018).
	"github-packages": stacks: ["typescript"]
	"crates-io": stacks:       ["rust"]
	pypi: stacks:              ["python"]
	nuget: stacks:             ["dotnet"]
	velopack: {stacks: ["dotnet"], kinds: ["application"]}
	"vscode-marketplace": stacks: ["typescript"]
	// The tap's channels install programs, not libraries.
	for c in ["homebrew", "scoop", "winget", "nix", "aqua"] {
		(c): kinds: ["cli", "application", "mcp-server"]
	}
}

#Repository: {
	// Bumped when a field is removed or changes meaning; separate from the
	// norms' own schemaVersion.
	schemaVersion: 1
	name:          =~"^[A-Za-z0-9._-]{1,100}$"
	description:   string & !="" & =~"^.{1,350}$"
	topics:        [...=~"^[a-z0-9][a-z0-9-]{0,49}$"] & list.MaxItems(20)
	homepage?:     =~"^https://"
	visibility:    "public" | "private"
	// No "deleted": deleting a repository is a human act, outside the schema.
	lifecycle: *"active" | "archived"
	stack:     #Stack
	// The other stacks of a monorepo (utils: Go, TypeScript, Python, Rust
	// packages next to its CUE). Added on 2026-12-11; additive, so
	// schemaVersion stays 1.
	otherStacks?: [...#Stack] & list.UniqueItems()
	_stacks:      list.Concat([[stack], [if otherStacks != _|_ for s in otherStacks {s}]])
	// The runtime of a typescript repository; absent means Bun.
	runtime?:     "bun" | "node"
	kind:         #Kind
	distribution: [...#Channel] & list.UniqueItems()
	license:      "MIT" | "Apache-2.0" | "MIT OR Apache-2.0"
	features: {
		pages:            *false | bool
		devcontainer:     *false | bool
		discussions:      *false | bool
		wiki:             *false | bool
		codeScanning:     *(visibility == "public") | bool
		scorecardPublish: *(visibility == "public") | bool
	}
	// The area/* labels ship sync creates.
	areas: [...=~"^[a-z0-9-]+$"] & list.UniqueItems()

	// The rules across fields live in a hidden struct, so the fields above
	// stay plain data: the generated Go type is then a struct, not `any`.
	_rules: {
		if runtime != _|_ {
			if stack != "typescript" {
				_runtime: error("runtime is for a typescript repository, not \(stack)")
			}
		}

		// The main stack must be one the kind takes (norms/kinds.cue): a
		// GitHub Action in Rust has no runner to run it on, a site has no Go.
		if !list.Contains(kinds[kind].stacks, stack) {
			_kindStack: error("kind \(kind) does not take stack \(stack); it takes \(strings.Join(kinds[kind].stacks, ", "))")
		}

		// Nested ifs: CUE's && does not short-circuit, so a missing list
		// would be read anyway.
		for c in distribution if _channelRequires[c] != _|_ {
			if _channelRequires[c].stacks != _|_ {
				let shared = [for s in _channelRequires[c].stacks if list.Contains(_stacks, s) {s}]
				if len(shared) == 0 {
					"_channel_\(c)_stack": error("distribution \(c) needs stack \(_channelRequires[c].stacks[0]), not \(strings.Join(_stacks, ", "))")
				}
			}
			if _channelRequires[c].kinds != _|_ {
				if !list.Contains(_channelRequires[c].kinds, kind) {
					"_channel_\(c)_kind": error("distribution \(c) needs kind one of \(_channelRequires[c].kinds), not \(kind)")
				}
			}
		}
	}
}

// .github/utils.cue: a repository's profile, written once by the day-0
// template, then owned by the repository (ADR 0003). Exceptions to the
// norms will be added here as fields, one at a time.
#Overlay: {
	repository: #Repository
	// Dependency licenses outside the fleet's list, each with its reason
	// (norms/security.cue).
	licenseExceptions?: [...#LicenseException]
}
