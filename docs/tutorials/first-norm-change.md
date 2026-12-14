# Your first norm change

In this tutorial you add a label to the norms, watch it reach every file
that carries labels, see the checks hold it, and then take it back. It
takes about ten minutes.

You need [mise](https://mise.jdx.dev) and a checkout of utils.

## 1. Install the tools

From the root of the repository:

```sh
mise install
mise run test
```

`mise install` fetches every pinned tool. `mise run test` should end
without an error: this is the state you start from.

## 2. Add a label

Open `norms/labels.cue` and add this line to the `labels` list, after the
other `kind/` labels:

```cue
{name: "kind/example", color: _color.work, description: "A label for the tutorial"},
```

`_color.work` is the neutral blue of the kinds of work. The color comes
from the palette, so it keeps its meaning.

## 3. Generate

```sh
mise run gen
```

Now look at what changed. The label is in:

- `packages/json/norms.json`, which every tool can read;
- `packages/go/norms/norms.json`, which the Go package embeds;
- `docs/reference/labels.md`, the page people read.

You wrote one line; the generator wrote the rest.

## 4. Break it on purpose

Change the color to `"blue"` and run `mise run test`. It fails: a label
color must be six hexadecimal digits (`#Label` in `norms/labels.cue`).
The bad value never reached a generated file.

Put `_color.work` back.

## 5. Take it back

Remove the line, then run:

```sh
mise run gen
mise run test
```

Both pass, and the generated files are as they were.

## What you did

You changed a norm in one place, and the generator carried it to the
JSON, the Go package and the docs. The schema of the norm refused a bad
value before any file changed. To change a real norm, follow
[Change a norm](../how-to/change-a-norm.md).
