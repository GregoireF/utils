package generate

import (
	pathpkg "path"
	"tool/file"
)

// `cue cmd gen ./generate` writes every generated file.
command: gen: {
	for p, f in files {
		"mkdir \(p)": file.MkdirAll & {path: pathpkg.Dir(p, pathpkg.Unix)}
		"write \(p)": file.Create & {
			$after:   command.gen["mkdir \(p)"]
			filename: p
			contents: f.contents
		}
	}
}
