package generate

import (
	"encoding/json"
	"encoding/yaml"
	"list"

	"github.com/gregoiref/utils/norms"
	schemaShip "github.com/gregoiref/utils/schemas/ship"
)

// utils' own GitHub files, all from this file and the norms. actionshelf
// owns the workflows and dependabot.yml: `actionshelf sync` writes them from
// the manifest, so utils writes the manifest only.

// utils' profile (ADR 0003). Another repository writes its overlay once and
// then edits it; utils generates its own, so the areas below have one source.
_self: norms.#Overlay & {
	repository: {
		name:         "utils"
		description:  "Fleet norms, shared configurations and libraries, generated from CUE."
		topics:       ["cue", "norms", "configuration"]
		visibility:   "public"
		stack:        "cue"
		otherStacks:  ["go", "typescript", "python", "rust"]
		kind:         "library"
		distribution: ["github-packages", "pypi", "crates-io"]
		license:      norms.licensing.code
		// One per top-level folder, so a commit scope names where it changes.
		areas: ["norms", "configs", "schemas", "packages", "tools", "community", "docs"]
	}
}

// JSON is CUE: tools/check_overlay.py vets this file as another
// repository's overlay would be.
files: ".github/utils.cue": contents: "// \(_header)\n" + json.Indent(json.Marshal(_self), "", "\t") + "\n"

// ship-it's settings: the area/ labels `ship sync` creates.
_ship: schemaShip & {
	"$schema": "https://raw.githubusercontent.com/GregoireF/ship-it/v0.1.2/schemas/ship.schema.json"
	github: labels: areas: _self.repository.areas
}

files: ".github/ship.json": contents: json.Indent(json.Marshal(_ship), "", "  ") + "\n"

files: ".github/CODEOWNERS": contents: "# \(_header)\n* @\(norms.maintainer.login)\n"

// dependency-review names the GitHub advisory levels; the norms use CVSS's.
_advisoryLevel: {critical: "critical", high: "high", medium: "moderate", low: "low"}

_actionshelf: {
	version:   1
	catalog:   "GregoireF/actionshelf-catalog@v0.1.0"
	_features: _self.repository.features
	workflows: list.Concat([
		["zizmor", "actions-lock", "secrets"],
		// Both need code scanning on (vars.CODE_SCANNING, set by iac).
		[if _features.codeScanning {
			{"dependency-review": {"fail-on-severity": _advisoryLevel[norms.sca.blockFrom]}}
		}],
		[if _features.codeScanning {"codeql"}],
		["pr-title", "branch-name", "dco", "changelog", "pr-labels", "labels"],
		[{links: {paths: _markdownPaths}}],
		[if _features.codeScanning && _features.scorecardPublish {"scorecard-publish"}],
		[if _features.codeScanning && !_features.scorecardPublish {"scorecard"}],
		["stale", "keepalive", "heal"],
	])
	dependabot: {
		profile: "solo-safe"
		// Explicit: `actionshelf detect` also finds configs/dotnet/global.json,
		// a generated template that Dependabot must not edit.
		ecosystems: ["docker", "gomod", "github-actions"]
		automerge:  ["patch", "minor"]
		timezone:   "Europe/Paris"
	}
}

files: ".github/actionshelf.yml": contents: "# yaml-language-server: $schema=https://raw.githubusercontent.com/GregoireF/actionshelf/main/schema/actionshelf.schema.json\n# \(_header)\n" + yaml.Marshal(_actionshelf)
