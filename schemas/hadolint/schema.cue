// JSON Schema for Hadolint, a Dockerfile linter tool
//
// Dockerfile linter, validate inline bash, written in Haskell
package hadolint

@jsonschema(schema="http://json-schema.org/draft-07/schema#")

close({
	// Disable inline ignore pragmas `# hadolint ignore=DLxxxx`
	"disable-ignore-pragma"?: bool

	// A threshold controlling how severe a rule violation must be before the return
	// code indicates failure.
	"failure-threshold"?: matchN(1, ["error", "warning", "info", "style", "ignore", "none"])

	// Output format
	format?: "tty" | "json" | "checkstyle" | "codeclimate" | "gitlab_codeclimate" | "gnu" | "codacy"

	// Strictly adhere to label-schem, don't allow additional labels.
	"strict-labels"?: bool

	// A label-schema. See https://github.com/hadolint/hadolint#linting-labels for reference.
	"label-schema"?: {...}

	// Don't colorize output.
	"no-color"?: bool

	// Don't exit with a failure status code when any rule is violated.
	"no-fail"?: bool
	override?: close({
		// A list of rules to be treated with "error" severity
		error?: [..._#defs."/properties/ignored/items"]

		// A list of rules to be treated with "warning" severity
		warning?: [..._#defs."/properties/ignored/items"]

		// A list of rules to be treated with "info" severity
		info?: [..._#defs."/properties/ignored/items"]

		// A list of rules to be treated with "style" severity
		style?: [..._#defs."/properties/ignored/items"]
	})

	// A list of rules to be ignored
	ignored?: [..._#defs."/properties/ignored/items"]

	// A list of trusted registries. Ex: docker.io
	trustedRegistries?: [...string]
})

_#defs: "/properties/ignored/items": matchN(1, [
	"DL3000",
	"DL3001",
	"DL3002",
	"DL3003",
	"DL3004",
	"DL3006",
	"DL3007",
	"DL3008",
	"DL3009",
	"DL3010",
	"DL3011",
	"DL3012",
	"DL3013",
	"DL3014",
	"DL3015",
	"DL3016",
	"DL3018",
	"DL3019",
	"DL3020",
	"DL3021",
	"DL3022",
	"DL3023",
	"DL3024",
	"DL3025",
	"DL3026",
	"DL3027",
	"DL3028",
	"DL3029",
	"DL3030",
	"DL3032",
	"DL3033",
	"DL3034",
	"DL3035",
	"DL3036",
	"DL3037",
	"DL3038",
	"DL3040",
	"DL3041",
	"DL3042",
	"DL3043",
	"DL3044",
	"DL3045",
	"DL3046",
	"DL3047",
	"DL3048",
	"DL3049",
	"DL3050",
	"DL3051",
	"DL3052",
	"DL3053",
	"DL3054",
	"DL3055",
	"DL3056",
	"DL3057",
	"DL3058",
	"DL3059",
	"DL3060",
	"DL3062",
	"DL4000",
	"DL4001",
	"DL4003",
	"DL4004",
	"DL4005",
	"DL4006",
	"SC1000",
	"SC1001",
	"SC1007",
	"SC1010",
	"SC1018",
	"SC1035",
	"SC1045",
	"SC1065",
	"SC1066",
	"SC1068",
	"SC1077",
	"SC1078",
	"SC1079",
	"SC1081",
	"SC1083",
	"SC1086",
	"SC1087",
	"SC1091",
	"SC1095",
	"SC1097",
	"SC1098",
	"SC1099",
	"SC2002",
	"SC2015",
	"SC2026",
	"SC2028",
	"SC2035",
	"SC2039",
	"SC2046",
	"SC2086",
	"SC2140",
	"SC2154",
	"SC2155",
	"SC2164",
	"SC3046",
])
