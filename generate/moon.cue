package generate

import (
	"encoding/yaml"
	"list"
	"strings"

	schemaMoonProject "github.com/gregoiref/utils/schemas/moonproject"
	schemaMoonWorkspace "github.com/gregoiref/utils/schemas/moonworkspace"
)

// moon (ADR 0006): the project graph, the affected projects, and the cache.
// Each moon task calls the mise task of the same name, so a task runs the
// same way with or without moon; the inputs tell moon when to run it again.
// moon targets are project:task, so a mise task named a:b becomes a-b.

_moonSources: ["norms/**/*", "generate/**/*", "schemas/**/*", "tests/**/*", "tools/**/*", "third_party/**/*"]
_moonProse:   ["docs/**/*", "community/**/*", "README.md", "CHANGELOG.md", "changelog.d/**/*", "configs/vale/**/*", "configs/harper/**/*"]

_moonInputs: {
	gen:                 ["norms/**/*", "generate/**/*", "schemas/**/*", "tools/gen_bindings.py"]
	test:                list.Concat([_moonSources, ["packages/**/*", "configs/**/*", "community/**/*", "docs/reference/**/*", ".github/**/*", "REUSE.toml", "LICENSES/**/*"]])
	readback:            ["configs/**/*", "tests/readback/**/*", "tools/readback.py", ".github/actionshelf.yml"]
	"readback:lang":     ["configs/**/*", "tools/readback_lang.py"]
	"readback:packages": ["packages/**/*", "tools/readback_packages.py"]
	lint:                list.Concat([_moonProse, ["configs/markdownlint/**/*", "configs/typos/**/*", "configs/lychee/**/*", "third_party/**/*"]])
	docs:                _moonProse
}

_moonCheck: {
	workspace: schemaMoonWorkspace & {
		projects: {
			utils: "."
			for lang, p in _moonPackages {"norms-\(lang)": p.dir}
		}
		vcs: defaultBranch: "main"
	}
	root: schemaMoonProject & {
		tasks: {
			for name, inputs in _moonInputs {
				(strings.Replace(name, ":", "-", -1)): {
					command:  "mise run \(name)"
					"inputs": inputs
					if name != "gen" {deps: ["utils:gen"]}
					if name == "gen" {outputs: ["packages/json/**/*"]}
				}
			}
		}
	}
	for lang, p in _moonPackages {
		(lang): schemaMoonProject & {
			dependsOn: ["utils"]
			tasks: test: {
				command: "mise run test:\(lang)"
				inputs:  p.inputs
				deps:    ["utils:gen"]
			}
		}
	}
}

// The packages (ADR 0023), one moon project each; a test reruns when its
// sources or its generated data change.
_moonPackages: {
	go:     {dir: "packages/go", inputs: ["**/*.go", "go.mod", "norms/norms.json"]}
	npm:    {dir: "packages/npm", inputs: ["**/*.js", "**/*.ts", "**/package.json", "**/*.json"]}
	python: {dir: "packages/python", inputs: ["**/*.py", "pyproject.toml", "src/gregoiref_norms/norms.json"]}
	rust:   {dir: "packages/rust", inputs: ["src/**/*.rs", "Cargo.toml", "Cargo.lock", "norms.json", "deny.toml", "rust-toolchain.toml"]}
}

files: {
	".moon/workspace.yml": contents: "# \(_header)\n" + yaml.Marshal(_moonCheck.workspace)
	"moon.yml": contents:            "# \(_header)\n" + yaml.Marshal(_moonCheck.root)
	for lang, p in _moonPackages {
		"\(p.dir)/moon.yml": contents: "# \(_header)\n" + yaml.Marshal(_moonCheck[lang])
	}
}
