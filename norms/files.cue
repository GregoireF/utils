package norms

// EditorConfig: UTF-8, LF, final newline, no trailing spaces; indentation
// as each language's own formatter writes it (gofmt tabs, rustfmt, Ruff and
// dotnet format 4 spaces); CRLF only where cmd.exe needs it.
editorconfig: [
	{glob: "*", settings: {
		charset:                  "utf-8"
		end_of_line:              "lf"
		insert_final_newline:     "true"
		trim_trailing_whitespace: "true"
		indent_style:             "space"
		indent_size:              "2"
	}},
	{glob: "{*.go,go.mod,Makefile}", settings: indent_style: "tab"},
	// Project files (csproj, props) keep 2, as telly writes them.
	{glob: "*.{py,rs,cs,ps1,psm1}", settings: indent_size: "4"},
	{glob: "*.{bat,cmd}", settings: end_of_line: "crlf"},
	{glob: "*.cs", settings: csharpStyle},
]

// .gitattributes: normalize text to LF, keep CRLF for cmd.exe scripts, and
// never diff or merge binaries.
gitattributes: [
	"* text=auto eol=lf",
	"*.bat text eol=crlf",
	"*.cmd text eol=crlf",
	for ext in ["png", "jpg", "jpeg", "gif", "webp", "ico", "pdf", "zip", "gz", "woff", "woff2", "ttf", "otf", "mp3", "mp4", "wav", "glb"] {
		"*.\(ext) binary"
	},
]
