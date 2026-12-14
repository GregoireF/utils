package norms

import "list"

// The label taxonomy (ship-it's internal/core/settings/labels.go). Colors
// carry meaning as in kubernetes/kubernetes: red blocks or breaks, orange to
// yellow is urgency, a green-to-red ramp is size, neutral blue is kinds of work.

#Label: close({
	name:        =~"^[a-z]+/[A-Za-z0-9.-]+$"
	color:       =~"^[0-9a-f]{6}$"
	description: string & !=""
	// GitHub default labels renamed into this one, so labeled issues keep it.
	replaces?: [...string]
})

_color: {
	alarm:     "e11d21"
	work:      "c7def8"
	discuss:   "d455d0"
	soon:      "eb6420"
	backlog:   "fbca04"
	untriaged: "ededed"
	go:        "8fc951"
	stale:     "795548"
	frozen:    "d3e2f0"
}

labels: [...#Label] & [
	{name: "kind/bug", color: _color.alarm, description: "Something does not work as intended", replaces: ["bug"]},
	{name: "kind/feature", color: _color.work, description: "New feature or request", replaces: ["enhancement"]},
	{name: "kind/docs", color: _color.work, description: "Documentation only", replaces: ["documentation"]},
	{name: "kind/refactor", color: _color.work, description: "Code change that neither fixes a bug nor adds a feature"},
	{name: "kind/perf", color: _color.work, description: "Performance improvement"},
	{name: "kind/security", color: _color.alarm, description: "Security fix or hardening"},
	{name: "kind/test", color: _color.work, description: "Tests only"},
	{name: "kind/ci", color: _color.work, description: "Continuous integration"},
	{name: "kind/build", color: _color.work, description: "Build system or dependencies"},
	{name: "kind/chore", color: _color.work, description: "Maintenance"},
	{name: "kind/regression", color: _color.alarm, description: "Something that used to work is broken"},
	{name: "kind/breaking", color: _color.alarm, description: "Breaking change for users"},
	{name: "kind/support", color: _color.discuss, description: "Question or support request", replaces: ["question"]},
	{name: "kind/accessibility", color: _color.work, description: "Accessibility", replaces: ["accessibility"]},
	{name: "priority/p0", color: _color.alarm, description: "Must be worked on now; needs an assignee"},
	{name: "priority/p1", color: _color.soon, description: "Next release"},
	{name: "priority/p2", color: _color.soon, description: "Long term"},
	{name: "priority/p3", color: _color.backlog, description: "Backlog"},
	{name: "triage/needs-triage", color: _color.untriaged, description: "Not reviewed by a maintainer yet"},
	{name: "triage/accepted", color: _color.go, description: "Reviewed and accepted"},
	{name: "triage/needs-info", color: _color.discuss, description: "Waiting for more information"},
	{name: "triage/duplicate", color: _color.discuss, description: "Already reported elsewhere", replaces: ["duplicate"]},
	{name: "triage/not-reproducible", color: _color.discuss, description: "Could not be reproduced"},
	{name: "triage/invalid", color: _color.discuss, description: "Not a valid report", replaces: ["invalid"]},
	{name: "triage/wontfix", color: _color.discuss, description: "Will not be worked on", replaces: ["wontfix"]},
	{name: "lifecycle/active", color: _color.go, description: "Being worked on"},
	{name: "lifecycle/stale", color: _color.stale, description: "No activity for a long time"},
	{name: "lifecycle/frozen", color: _color.frozen, description: "Kept open on purpose despite inactivity"},
	{name: "size/XS", color: "009900", description: "0-9 changed lines, generated files excluded"},
	{name: "size/S", color: "77bb00", description: "10-29 changed lines, generated files excluded"},
	{name: "size/M", color: "eebb00", description: "30-99 changed lines, generated files excluded"},
	{name: "size/L", color: "ee9900", description: "100-499 changed lines, generated files excluded"},
	{name: "size/XL", color: "ee5500", description: "500-999 changed lines, generated files excluded"},
	{name: "size/XXL", color: "ee0000", description: "1000 or more changed lines, generated files excluded"},
]

_labelNames:   [for l in labels {l.name}]
_labelsUnique: _labelNames & list.UniqueItems()
