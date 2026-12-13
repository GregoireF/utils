// JSON schema for the .NET global configuration file
package globaljson

@jsonschema(schema="http://json-schema.org/draft-07/schema#")
@jsonschema(id="https://json.schemastore.org/global.json")

// Specifies information about the .NET SDK to select.
// https://learn.microsoft.com/dotnet/core/tools/global-json#sdk
sdk?: {
	// The version of the .NET SDK to use. A full version number is required;
	// wildcards and version ranges aren't supported.
	// https://learn.microsoft.com/dotnet/core/tools/global-json#version
	version?:
		=~"^(?<major>0|[1-9]\\d*)\\.(?<minor>0|[1-9]\\d*)\\.(?<patch>0|[1-9]\\d*)(?:-(?<prerelease>(?:0|[1-9]\\d*|\\d*[a-zA-Z-][0-9a-zA-Z-]*)(?:\\.(?:0|[1-9]\\d*|\\d*[a-zA-Z-][0-9a-zA-Z-]*))*))?(?:\\+(?<buildmetadata>[0-9a-zA-Z-]+(?:\\.[0-9a-zA-Z-]+)*))?$"

	// Whether the SDK resolver should consider prerelease versions when selecting
	// the SDK version to use.
	// https://learn.microsoft.com/dotnet/core/tools/global-json#allowprerelease
	allowPrerelease?: bool

	// The roll-forward policy to use when selecting an SDK version. A version must
	// also be specified unless this is set to 'latestMajor'. When omitted, the
	// effective policy is 'patch' if a version is specified and 'latestMajor'
	// otherwise.
	// https://learn.microsoft.com/dotnet/core/tools/global-json#rollforward
	"rollForward"?: "patch" |
		"feature" |
		"minor" |
		"major" |
		"latestPatch" |
		"latestFeature" |
		"latestMinor" |
		"latestMajor" |
		"disable"

	// The locations to consider when searching for a compatible .NET SDK. Paths can
	// be absolute, relative to global.json, or the special value '$host$'.
	// Available since .NET 10 SDK.
	// https://learn.microsoft.com/dotnet/core/tools/global-json#paths
	paths?: [...string]

	// A custom error message to display when the SDK resolver can't find a
	// compatible .NET SDK. Available since .NET 10 SDK.
	// https://learn.microsoft.com/dotnet/core/tools/global-json#errormessage
	errorMessage?: string
	rollForward?:  _
	if rollForward != _|_ {
		matchN(>=1, [
			null | bool | number | string | [...] | {
				version!: _
				...
			},
			null | bool | number | string | [...] | {
				rollForward?: "latestMajor"
				...
			}
		])
	}
	{}
	...
}

// Controls project SDK versions in one place rather than in each individual
// project. Each property name is a project SDK name and its value is the
// version to use.
// https://learn.microsoft.com/dotnet/core/tools/global-json#msbuild-sdks
"msbuild-sdks"?: [string]: string

// Specifies information about tests.
// https://learn.microsoft.com/dotnet/core/tools/global-json#test
test?: {
	// The test runner that the 'dotnet test' command uses to discover and run
	// tests. Available since .NET 10 SDK.
	// https://learn.microsoft.com/dotnet/core/tools/global-json#runner
	runner?: "Microsoft.Testing.Platform" | "VSTest"
	...
}
...
