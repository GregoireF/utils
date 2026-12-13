# Read the norms from a tool

Pick the first way that fits the tool.

## Use a generated configuration

If the tool reads a configuration file, take it from `configs/<tool>/`. Where
the tool extends a package, install the package instead of copying the file:

```json
{ "extends": ["@gregoiref/biome-config"] }
```

```json
{ "extends": "@gregoiref/tsconfig/bun.json" }
```

Both come from GitHub Packages, which asks for a token with
`read:packages` even for a public package
([ADR 0018](../adr/0018-distribution.md)).

## Read `packages/json/norms.json`

Any language can read this file. Validate it against
`packages/json/norms.schema.json`, and check `schemaVersion` before you use a
field: it changes only when a field is removed or changes meaning.

## Use a typed package

Each package embeds `norms.json` and its types, and refuses data its types
do not match ([ADR 0023](../adr/0023-language-packages.md)).

```ts
import norms from "@gregoiref/norms";

const types = norms.commits.types.map((t) => t.name);
```

```python
from gregoiref_norms import commit_type, get

feat = commit_type("feat")
labels = [label.name for label in get().labels]
```

```rust
let feat = gregoiref_norms::commit_type("feat");
let labels = &gregoiref_norms::get().labels;
```

## Use the Go package

```go
import "github.com/GregoireF/utils/packages/go/norms"

n := norms.Get()
ok := norms.HeaderRegexp().MatchString(message)
feat, found := norms.CommitTypeByName("feat")
```

The data is embedded, so the package reads no file.

## Vendor the Go package

When a program's core may not import another module, as in ship-it,
write the package into it with `norms.Vendor`:

```go
files, err := norms.Vendor("norms", version)
// write each file under internal/core/norms/
```

Each Go file is marked as generated from that version. Compare the
vendored files with a fresh `Vendor` result in a test, so a stale copy
fails the build. ship-it's `tools/gen` does this.

## Until utils is released

utils has no release yet. Point at a local checkout:

- Go: `replace github.com/GregoireF/utils/packages/go => ../utils/packages/go`;
- npm: `"@gregoiref/norms": "file:../utils/packages/npm/norms"`;
- Python: `gregoiref-norms = { path = "../utils/packages/python" }` under
  `[tool.uv.sources]`;
- Rust: `gregoiref-norms = { path = "../utils/packages/rust" }`.

Anywhere else, copy `packages/json/norms.json` and keep a test that compares
the copy with its source.
