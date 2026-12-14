package norms

import "list"

// The kinds of project the fleet builds (ADR 0021): for each, the stacks it
// takes, the fleet's repositories that are examples of it, what its tests
// must prove, and the decisions still open. A framework or a tool is named
// only once a bake-off has chosen it; until then it is listed under open.
// The templates and #Repository read this catalog.

stackNames: ["go", "rust", "typescript", "dotnet", "python", "cue", "docs", "powershell", "hcl", "github-actions", "kubernetes"]
kindNames:  ["cli", "library", "application", "site", "web-app", "api", "action", "workflow", "mcp-server", "agent-skill", "vscode-extension", "script", "opentofu-module", "k8s-app", "infra"]

#Stack: or(stackNames)
#Kind:  or(kindNames)

// What a test suite can prove. Every kind also gets the static checks of
// its stack (linters, type checks, SAST), which are not listed.
proofs: {
	unit:          "each unit behaves as specified, in isolation"
	property:      "invariants hold for generated inputs"
	fuzz:          "untrusted input never crashes or hangs the program"
	mutation:      "the tests fail when the code is changed (mutation score on core code)"
	contract:      "the public interface matches its declaration (API schema, exported symbols, SemVer)"
	e2e:           "the product works end to end, as its user runs it"
	visual:        "rendered screens match their approved snapshots"
	a11y:          "WCAG 2.2 AAA and RGAA 4.1.2, checked by tools and by a review"
	"perf-budget": "measured performance stays within the project's budget"
	benchmark:     "hot paths do not regress past a threshold"
	smoke:         "the built artifact installs and starts on every supported platform"
	migration:     "database migrations apply, roll back, and apply again on a real PostgreSQL"
	plan:          "an infrastructure plan is computed and reviewed before any apply"
	policy:        "resources meet the security policy before they are created"
}

#Proof: or([for k, _ in proofs {k}])

kinds: [#Kind]: close({
	summary:  string & !=""
	stacks:   [...#Stack] & list.MinItems(1)
	examples: [...string]
	proofs:   [...#Proof] & list.MinItems(1)
	open:     [...string]
})

// Every kind has an entry: a field left abstract fails `cue vet -c`.
for k in kindNames {
	kinds: (k): summary: string
}

_hosting:   "hosting: set aside on 2026-12-11"
_framework: "framework: chosen by a bake-off, per kind"

kinds: {
	cli: {
		summary:  "A command-line program, installed through the tap's channels."
		stacks:   ["go", "rust", "python", "typescript", "dotnet"]
		examples: ["ship-it", "addlicense", "kiwa", "actionshelf"]
		proofs:   ["unit", "property", "fuzz", "mutation", "smoke", "benchmark"]
		open:     ["budgets: startup time and binary size, per project"]
	}
	library: {
		summary:  "Code other projects import."
		stacks:   ["go", "rust", "typescript", "python", "dotnet", "cue"]
		examples: ["utils"]
		proofs:   ["unit", "property", "mutation", "contract", "benchmark"]
		open:     ["contract check per stack: a tool that compares exported symbols across versions"]
	}
	application: {
		summary:  "A desktop application with an installer and updates."
		stacks:   ["dotnet", "rust", "typescript"]
		examples: ["telly"]
		proofs:   ["unit", "e2e", "a11y", "smoke", "visual"]
		open:     ["UI automation tool per stack"]
	}
	site: {
		summary:  "A static website: content, no server code of its own."
		stacks:   ["typescript", "docs"]
		examples: ["portfolio"]
		proofs:   ["e2e", "visual", "a11y", "perf-budget"]
		open:     [_framework, "budgets: Core Web Vitals and page weight, per project"]
	}
	"web-app": {
		summary:  "A web application with server code: sessions, data, or calls to other services."
		stacks:   ["typescript", "go", "rust"]
		examples: ["wrapped-github"]
		proofs:   ["unit", "e2e", "visual", "a11y", "perf-budget", "contract"]
		open:     [_framework, _hosting]
	}
	api: {
		summary:  "An HTTP service with a declared contract, usually backed by PostgreSQL."
		stacks:   ["go", "rust", "typescript", "python"]
		examples: []
		proofs:   ["unit", "property", "fuzz", "contract", "migration", "e2e", "perf-budget"]
		open:     [_framework, _hosting, "database hosting", "contract format"]
	}
	action: {
		summary:  "A GitHub Action other repositories call as a step."
		stacks:   ["typescript", "go", "python", "docs"]
		examples: ["addlicense-action", "actionshelf-action"]
		proofs:   ["unit", "e2e", "smoke"]
		open:     []
	}
	workflow: {
		summary:  "Reusable GitHub workflows other repositories call as jobs."
		stacks:   ["github-actions"]
		examples: ["actionshelf-catalog"]
		proofs:   ["e2e", "policy"]
		open:     []
	}
	"mcp-server": {
		summary:  "A Model Context Protocol server: tools and resources for clients."
		stacks:   ["typescript", "python", "go", "rust"]
		examples: []
		proofs:   ["unit", "contract", "e2e", "fuzz"]
		open:     ["transport per server: local process or HTTP"]
	}
	"agent-skill": {
		summary:  "Instructions and scripts an agent loads to do one kind of task."
		stacks:   ["docs", "python", "typescript"]
		examples: []
		proofs:   ["e2e"]
		open:     ["evaluation method"]
	}
	"vscode-extension": {
		summary:  "An extension for Visual Studio Code."
		stacks:   ["typescript"]
		examples: []
		proofs:   ["unit", "e2e", "a11y"]
		open:     []
	}
	script: {
		summary:  "A single script run as is, with no build or install."
		stacks:   ["powershell", "python"]
		examples: ["n1kit"]
		proofs:   ["unit", "smoke"]
		open:     ["supported shell versions, per project", "script signing"]
	}
	"opentofu-module": {
		summary:  "A reusable OpenTofu module."
		stacks:   ["hcl"]
		examples: []
		proofs:   ["unit", "plan", "policy"]
		open:     ["policy engine"]
	}
	"k8s-app": {
		summary:  "An application deployed on Kubernetes through Flux."
		stacks:   ["kubernetes"]
		examples: []
		proofs:   ["policy", "e2e", "smoke"]
		open:     ["manifest format: plain, Kustomize, or Helm"]
	}
	infra: {
		summary:  "A platform repository: the settings and clusters other projects run on."
		stacks:   ["hcl", "kubernetes"]
		examples: ["iac"]
		proofs:   ["plan", "policy", "e2e"]
		open:     []
	}
}
