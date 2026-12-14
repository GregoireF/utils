package norms

import "strings"

// The contract: what the tools read from utils instead of keeping their own
// copy. It is exported as norms.json (schema: norms.schema.json) and as
// language packages generated from it.
//
// Values come from ship-it's built-in conventions
// (internal/core/convention/rules.go and types.go), which the fleet's
// history follows.

#Norms: {
	// Bumped when a field is removed or changes meaning.
	schemaVersion: 1
	commits: {
		types: [...#CommitType]
		gitmoji: {
			breaking: string
			release:  string
		}
		subjectMaxLength: int & >0
		headerMaxLength:  int & >0
		bodyWidth:        int & >0
		// RE2 pattern a commit message matches: its first line starts with
		// an optional gitmoji, a type, an optional scope, an optional "!",
		// then ": " and a subject. It is not anchored at the end: GitHub
		// rulesets match the whole message, and in RE2 "$" is the end of the
		// text, so ".*$" would reject every message with a body or a
		// Signed-off-by trailer. The header's length is ship-it's to check.
		headerPattern: string
	}
	branches: {
		prefixes:  [...#BranchPrefix]
		maxWords:  int & >0
		maxLength: int & >0
	}
	labels: [...#Label]
	// A repository adds one area/<name> label per part of its product; they
	// share this color (kubernetes' area/* blue).
	areaLabelColor: =~"^[0-9a-f]{6}$"
	// SCA, SAST and license policies (norms/security.cue), for the checks
	// that enforce them: actionshelf's dependency review and CodeQL entries.
	security: {
		sca: {
			blockFrom: #Severity
			remediationDays: [string]: int
			releaseGate: [...#Severity]
		}
		sast: {
			blockFrom: #Severity
			remediationDays: [string]: int
		}
		licensesAllowed: [...string]
		// Lock files by stack (norms/supplychain.cue); typescript:<runtime>.
		lockFiles: [string]: [...string]
		// mise.lock and the mise settings that make it binding.
		toolLock: {
			file: string
			// mise settings: booleans, durations, and lists of platforms.
			settings: [string]: bool | string | [...string]
		}
		forbiddenArtifacts: {
			extensions: [...string]
			magic:      [...{name: string, hex: =~"^[0-9a-f]+$"}]
		}
		vex: {
			format:      string
			specVersion: string
			context:     string
			dir:         string
			suffix:      string
		}
	}
	dependabot: {
		cooldownDays: int & >0
		ecosystems:   [...#Ecosystem]
		// The commit type each ecosystem's updates use, by ecosystem. The
		// keys are #Ecosystem values; a [string] pattern keeps it a map in
		// the generated Go.
		commitType: [string]: string
	}
	// The share of statements each package's tests must cover
	// (norms/quality.cue).
	coverage: minimumPercent: int & >=0 & <=100
}

contract: #Norms & {
	commits: {
		types:            commitTypes
		gitmoji:          {breaking: "💥", release: "🔖"}
		subjectMaxLength: 50
		headerMaxLength:  72
		bodyWidth:        72
		headerPattern:    "^(?:\\S+ )?(?:\(strings.Join([for t in commitTypes {t.name}], "|")))(?:\\([^()]+\\))?!?: \\S"
	}
	branches: {
		prefixes:  ["feat", "fix", "hotfix", "release", "chore"]
		maxWords:  4
		maxLength: 32
	}
	"labels":       labels
	areaLabelColor: "0052cc"
	security: {
		"sca":                {blockFrom: sca.blockFrom, remediationDays: sca.remediationDays, releaseGate: sca.releaseGate}
		"sast":               {blockFrom: sast.blockFrom, remediationDays: sast.remediationDays}
		licensesAllowed:      licenses.allowed
		"lockFiles":          lockFiles
		"toolLock":           toolLock
		"forbiddenArtifacts": forbiddenArtifacts
		"vex":                vex
	}
	dependabot: {
		"cooldownDays": cooldownDays
		ecosystems:     _ecosystems
		commitType:     _ecosystemType
	}
	"coverage": coverage
}
