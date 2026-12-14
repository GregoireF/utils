package norms

import (
	"list"
	"strings"
)

// Dependabot, as ship-it and kiwa run it today: weekly, a cooldown so that a
// hijacked release is usually yanked before it reaches us (zizmor:
// dependabot-cooldown), minor and patch bumps grouped per ecosystem, a major
// bump alone, and commit messages that follow the commit types above.

_ecosystems: ["bundler", "cargo", "devcontainers", "docker", "docker-compose", "github-actions",
	"gomod", "npm", "nuget", "pip", "terraform", "uv"]
#Ecosystem: or(_ecosystems)

// The commit type each ecosystem's updates use.
_ecosystemType: [#Ecosystem]: string
_ecosystemType: {
	"github-actions": "ci"
	devcontainers:    "chore"
	bundler:          "build"
	cargo:            "build"
	docker:           "build"
	"docker-compose": "build"
	gomod:            "build"
	npm:              "build"
	nuget:            "build"
	pip:              "build"
	terraform:        "build"
	uv:               "build"
}

_typeByName: {for t in commitTypes {(t.name): t}}

// #Dependabot turns a repository's ecosystems into its dependabot.yml.
#Dependabot: {
	@go(-)

	// Ecosystem -> directories (default: the repository root).
	ecosystems: [string]: [...string] | *["/"]

	config: {
		version: 2
		updates: [for e, dirs in ecosystems {
			// A pattern constraint lets unknown keys in: reject them by name.
			"package-ecosystem": [
				if list.Contains(_ecosystems, e) {e},
				error("unknown Dependabot ecosystem \(e); known: \(strings.Join(_ecosystems, ", "))"),
			][0]
			if len(dirs) == 1 {directory: dirs[0]}
			if len(dirs) > 1 {directories: dirs}
			schedule: interval:       "weekly"
			cooldown: "default-days": cooldownDays
			groups: (e): "update-types": ["minor", "patch"]
			"commit-message": {
				prefix:  "\(_typeByName[_ecosystemType[e]].gitmoji) \(_ecosystemType[e])"
				include: "scope"
			}
		}]
	}
}
