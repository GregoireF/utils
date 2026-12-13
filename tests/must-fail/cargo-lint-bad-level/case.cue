package mustfail

import s "github.com/gregoiref/utils/schemas/cargo"

p: s & {workspace: lints: clippy: all: "loud"}
