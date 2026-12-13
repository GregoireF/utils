package norms

// .NET (ADR 0012): telly's practice, the fleet's reference .NET project.

// global.json: the SDK band, rolled forward to the latest feature band.
globalJson: sdk: {
	version:         "10.0.100"
	rollForward:     "latestFeature"
	allowPrerelease: false
}

// Directory.Build.props, for every project of a repository: latest C#,
// nullable everywhere, the recommended analyzer set, code style checked at
// build time, warnings as errors, deterministic builds, and a lock file so
// CI restores exactly what was tested.
directoryBuildProps: {
	LangVersion:                 "latest"
	Nullable:                    "enable"
	ImplicitUsings:              "enable"
	AnalysisLevel:               "latest-recommended"
	EnforceCodeStyleInBuild:     "true"
	TreatWarningsAsErrors:       "true"
	Deterministic:               "true"
	RestorePackagesWithLockFile: "true"
}

// The C# style rules of telly's .editorconfig that are not about telly
// itself; its two CA suppressions stay in telly.
csharpStyle: {
	csharp_style_namespace_declarations:       "file_scoped:warning"
	csharp_prefer_braces:                      "when_multiline:suggestion"
	csharp_style_var_for_built_in_types:       "true:suggestion"
	csharp_style_var_when_type_is_apparent:    "true:suggestion"
	dotnet_style_prefer_collection_expression: "when_types_loosely_match:suggestion"
	dotnet_sort_system_directives_first:       "true"
}
