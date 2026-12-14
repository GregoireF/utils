package norms

// How each product of utils reaches a repository (ADR 0018), decided tool
// by tool: a tool that inherits a configuration from a package or a URL gets
// one; a tool that only reads a local file gets a copy, which actionshelf
// writes and keeps current, as the only writer of a repository's files after
// day 0 (iac ADR 0006). The templates write day-0 files only (ADR 0019).
// generate/distribution.cue fails when a folder of configs/ has no entry.

#Delivery: "github-npm" | "go-proxy" | "pypi" | "crates" | "copier" | "actionshelf" | "github-extends" | "vale-package" | "org-defaults"

deliveries: [#Delivery]: close({
	how:    string
	update: string
})
deliveries: {
	"github-npm": {
		how:    "an npm package on GitHub Packages, which the tool extends"
		update: "Renovate bumps the package (ADR 0022); installing needs a token with read:packages, even for a public package"
	}
	"go-proxy": {
		how:    "a Go module, served by the Go module proxy"
		update: "Renovate bumps go.mod"
	}
	pypi: {
		how:    "a package on PyPI"
		update: "Renovate bumps the lock file"
	}
	crates: {
		how:    "a crate on crates.io"
		update: "Renovate bumps Cargo.lock"
	}
	copier: {
		how:    "a day-0 file (code skeleton, README, docs) a template writes once"
		update: "`copier update` merges a newer template into the project, in a pull request CI checks"
	}
	actionshelf: {
		how:    "a file `actionshelf sync` writes from a utils release and the repository's overlay"
		update: "actionshelf rewrites it on the next sync"
	}
	"github-extends": {
		how:    "the tool extends a file of a GitHub repository at a pinned tag or commit"
		update: "moving the pin is a reviewed change"
	}
	"vale-package": {
		how:    "Vale downloads the style as a package from a release URL (`Packages` in .vale.ini)"
		update: "moving the URL to a new release is a reviewed change"
	}
	"org-defaults": {
		how:    "GregoireF/.github holds the file; GitHub uses it for every repository that has none"
		update: "a change in GregoireF/.github applies to every repository at once"
	}
}

// One entry per folder of configs/.
configDelivery: [string]: close({
	delivery: #Delivery
	why:      string
})
configDelivery: {
	biome:         {delivery: "github-npm", why: "Biome extends an installed package specifier."}
	typescript:    {delivery: "github-npm", why: "tsconfig extends a package."}
	go:            {delivery: "actionshelf", why: "golangci-lint reads a local file only."}
	rust:          {delivery: "actionshelf", why: "cargo-deny, rust-toolchain.toml and the workspace lints table are local files."}
	dotnet:        {delivery: "actionshelf", why: "global.json and Directory.Build.props are local files."}
	editorconfig:  {delivery: "actionshelf", why: "Editors read the nearest .editorconfig only."}
	gitattributes: {delivery: "actionshelf", why: "git reads .gitattributes from the work tree."}
	hadolint:      {delivery: "actionshelf", why: "hadolint reads a local file only."}
	lychee:        {delivery: "actionshelf", why: "lychee reads a local file only."}
	markdownlint:  {delivery: "actionshelf", why: "`extends` takes a local path only."}
	ryl:           {delivery: "actionshelf", why: "ryl reads a local file only."}
	typos:         {delivery: "actionshelf", why: "typos reads a local file; its extend-* keys add words, not files."}
	harper:        {delivery: "actionshelf", why: "harper-cli reads a local dictionary file."}
	vale:          {delivery: "vale-package", why: "Vale downloads styles from a URL, as utils does for Microsoft's style."}
	python:        {delivery: "actionshelf", why: "ruff extends a local file only, not a package."}
	dependabot:    {delivery: "actionshelf", why: "actionshelf writes dependabot.yml; a second writer would conflict."}
}

// The packages utils publishes. Each has its own SemVer version and tag
// (ADR 0018); a Go module in a subfolder must be tagged with its path.
publications: [string]: close({
	path:     string
	delivery: #Delivery
	registry: string
	tag:      string
})
publications: {
	go:        {path: "packages/go", delivery: "go-proxy", registry: "proxy.golang.org, listed on pkg.go.dev", tag: "packages/go/v<version>"}
	npm:       {path: "packages/npm", delivery: "github-npm", registry: "npm.pkg.github.com, scope @gregoiref", tag: "packages/npm/<name>/v<version>"}
	python:    {path: "packages/python", delivery: "pypi", registry: "pypi.org", tag: "packages/python/v<version>"}
	rust:      {path: "packages/rust", delivery: "crates", registry: "crates.io", tag: "packages/rust/v<version>"}
	renovate:  {path: "packages/renovate", delivery: "github-extends", registry: "this repository: Renovate reads default.json at a tag", tag: "packages/renovate/v<version>"}
	community: {path: "community", delivery: "org-defaults", registry: "the GregoireF/.github repository", tag: "none: the default branch applies"}
}
