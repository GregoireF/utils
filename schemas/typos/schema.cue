// Config
package typos

@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")

close({
	files?:   #Walk
	default?: #EngineConfig
	type?:    #TypeEngineConfig
})

#EngineConfig: {
	// Check binary files.
	binary?: null | bool

	// Verifying spelling in file names.
	"check-filename"?: null | bool

	// Verifying spelling in files.
	"check-file"?: null | bool

	// Allow unicode characters in identifiers (and not just ASCII)
	unicode?: null | bool

	// Do not check identifiers that appear to be hexadecimal values.
	"ignore-hex"?: null | bool

	// Allow identifiers to start with digits, in addition to letters.
	"identifier-leading-digits"?:    null | bool
	locale?:                         matchN(>=1, [#Locale, null])
	"extend-ignore-identifiers-re"?: [...string]
	"extend-identifiers"?: [string]: string
	"extend-ignore-words-re"?: [...string]
	"extend-words"?: [string]: string
	"extend-ignore-re"?: [...string]
	...
}

#GlobEngineConfig: {
	"extend-glob"?: [...string]

	// Check binary files.
	binary?: null | bool

	// Verifying spelling in file names.
	"check-filename"?: null | bool

	// Verifying spelling in files.
	"check-file"?: null | bool

	// Allow unicode characters in identifiers (and not just ASCII)
	unicode?: null | bool

	// Do not check identifiers that appear to be hexadecimal values.
	"ignore-hex"?: null | bool

	// Allow identifiers to start with digits, in addition to letters.
	"identifier-leading-digits"?:    null | bool
	locale?:                         matchN(>=1, [#Locale, null])
	"extend-ignore-identifiers-re"?: [...string]
	"extend-identifiers"?: [string]: string
	"extend-ignore-words-re"?: [...string]
	"extend-words"?: [string]: string
	"extend-ignore-re"?: [...string]
	...
}

#Locale: "en" | "en-us" | "en-gb" | "en-ca" | "en-au"

#TypeEngineConfig: [string]: #GlobEngineConfig

#Walk: close({
	"extend-exclude"?: [...string]

	// Skip hidden files and directories.
	"ignore-hidden"?: null | bool

	// Respect ignore files.
	"ignore-files"?: null | bool

	// Respect .ignore files.
	"ignore-dot"?: null | bool

	// Respect ignore files in vcs directories.
	"ignore-vcs"?: null | bool

	// Respect global ignore files.
	"ignore-global"?: null | bool

	// Respect ignore files in parent directories.
	"ignore-parent"?: null | bool
})
