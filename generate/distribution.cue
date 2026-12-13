package generate

import (
	"list"
	"strings"

	"github.com/gregoiref/utils/norms"
)

// Every folder of configs/ must say how it reaches a repository
// (norms/distribution.cue, configDelivery): a folder without an entry stops the generation.
_configFolders: {
	for p, _ in files if strings.HasPrefix(p, "configs/") {
		(strings.Split(p, "/")[1]): true
	}
}
// A missing key of a pattern-constrained struct yields the pattern, not an
// error, so the check tests membership explicitly.
_deliveryKnown: [for k, _ in norms.configDelivery {k}]
for f, _ in _configFolders if !list.Contains(_deliveryKnown, f) {
	"_configs_\(f)_delivery": error("configs/\(f)/ has no entry in norms/distribution.cue (configDelivery)")
}
_distributionCovered: {
	for f, _ in _configFolders {
		(f): norms.configDelivery[f].delivery
	}
}

files: "docs/reference/distribution.md": contents: strings.Join([
	(_refHead & {
		title: "Distribution"
		intro: "How each product of utils reaches a repository ([ADR 0018](../adr/0018-distribution.md)). A tool that inherits a configuration from a package or a URL gets one; a tool that reads only a local file gets a copy, which actionshelf writes and keeps current."
	}).out,
	"## Deliveries",
	"",
	(_table & {
		head: ["Delivery", "How", "Update"]
		rows: [for c in list.SortStrings([for k, _ in norms.deliveries {k}]) {
			["`\(c)`", norms.deliveries[c].how, norms.deliveries[c].update]
		}]
	}).out,
	"",
	"## Configurations",
	"",
	(_table & {
		head: ["Folder", "Delivery", "Why"]
		rows: [for f in list.SortStrings([for k, _ in _distributionCovered {k}]) {
			["`configs/\(f)/`", "`\(norms.configDelivery[f].delivery)`", norms.configDelivery[f].why]
		}]
	}).out,
	"",
	"## Packages",
	"",
	"Each package has its own SemVer version and tag.",
	"",
	(_table & {
		head: ["Source", "Delivery", "Registry", "Tag"]
		rows: [for p in list.SortStrings([for k, _ in norms.publications {k}]) {
			["`\(norms.publications[p].path)/`", "`\(norms.publications[p].delivery)`", norms.publications[p].registry, "`\(norms.publications[p].tag)`"]
		}]
	}).out,
	"",
], "\n")
