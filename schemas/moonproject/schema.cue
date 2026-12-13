// Configures information and tasks for a project. Docs: https://moonrepo.dev/docs/config/project
package moonproject

import "regexp"

@jsonschema(schema="http://json-schema.org/draft-07/schema#")

close({
	// $schema
	$schema?: string

	// dependsOn
	//
	// Other projects that this project depends on.
	dependsOn?: [...#ProjectDependsOn]

	// deps
	//
	// Other projects that this project depends on.
	deps?: [...#ProjectDependsOn]

	// docker
	//
	// Configures Docker integration for this project. @since 1.27.0
	docker?: #ProjectDockerConfig

	// env
	//
	// A map of environment variables that will be inherited by all tasks within the project.
	env?: {...} & {[string]: matchN(>=1, [string, null])}

	// fileGroups
	//
	// A map of group identifiers to a list of file paths, globs, and environment
	// variables, that can be referenced from tasks.
	fileGroups?: {[#Id]: _} & {[string]: [...#Input]}

	// id
	//
	// Overrides the identifier within the project graph, as defined in the
	// workspace projects setting. @since 1.18.0
	id?: matchN(>=1, [#Id, null])

	// language
	//
	// The primary programming language of the project.
	language?: #LanguageType

	// layer
	//
	// The layer within the technology stack, for categorizing.
	layer?: #LayerType

	// owners
	//
	// Defines ownership of source code within the current project, by mapping file
	// paths and globs to owners. An owner is either a user, team, or group. @since
	// 1.8.0
	owners?: #OwnersConfig

	// project
	//
	// Expanded information about the project.
	project?: matchN(>=1, [#ProjectMetadataConfig, null])

	// stack
	//
	// The technology stack of the project, for categorizing. @since 1.22.0
	stack?: #StackType

	// tags
	//
	// A list of tags that this project belongs to, for categorizing, boundary
	// enforcement, and task inheritance.
	tags?: [...#Id]

	// taskOptions
	//
	// Shared task options for all tasks. Can be overriden per task. @since 2.4.0
	taskOptions?: matchN(>=1, [#TaskOptionsConfig, null])

	// tasks
	//
	// A map of identifiers to task objects. Tasks represent the work-unit of a
	// project, and can be ran in the action pipeline.
	tasks?: {[#Id]: _} & {[string]: #TaskConfig}

	// toolchains
	//
	// Overrides top-level toolchain settings, scoped to this project.
	toolchains?: #ProjectToolchainsConfig

	// workspace
	//
	// Overrides top-level workspace settings, scoped to this project.
	workspace?: #ProjectWorkspaceConfig
})

// The relationship scope of a dependency.
#DependencyScope: "build" | "development" | "peer" | "production" | "root"

// The source where the dependency comes from. Either explicitly defined in
// configuration, or implicitly derived from source files.
#DependencySource: "explicit" | "implicit"

// Configures Dockerfile generation. When configured at the workspace-level,
// applies to all projects, but can be overridden at the project-level.
#DockerFileConfig: close({
	// buildTask
	//
	// A task identifier within the current project for building the project. If not
	// defined, will skip the build step.
	buildTask?: matchN(>=1, [#Id, null])

	// image
	//
	// The base Docker image to use. If not defined, will use the provided image
	// from the first matching toolchain, otherwise defaults to "scratch".
	image?: matchN(>=1, [string, null])

	// runPrune
	//
	// Run the moon docker prune command after building the project, but before
	// starting it. @since 2.0.0
	runPrune?: matchN(>=1, [bool, null])

	// runSetup
	//
	// Run the moon docker setup command after scaffolding, but before building the
	// project. @since 2.0.0
	runSetup?: matchN(>=1, [bool, null])

	// startTask
	//
	// A task identifier within the current project for starting the project within
	// the CMD instruction. If not defined, will skip the start step and not
	// include the CMD instruction.
	startTask?: matchN(>=1, [#Id, null])

	// template
	//
	// A custom template file, relative from the workspace root, to use when
	// rendering the Dockerfile. Powered by Tera. @since 2.0.0
	template?: matchN(>=1, [string, null])
})

// Configures aspects of the Docker scaffolding process. When configured at the
// workspace-level, applies to all projects, but can be overridden at the
// project-level.
#DockerScaffoldConfig: close({
	// configsPhaseGlobs
	//
	// List of glob patterns in which to include/exclude files in the "configs"
	// skeleton. Applies to both project and workspace level scaffolding. @since
	// 2.0.0
	configsPhaseGlobs?: [...string]

	// sourcesPhaseGlobs
	//
	// List of glob patterns in which to include/exclude files in the "sources"
	// skeleton. Applies to both project and workspace level scaffolding. @since
	// 2.0.0
	sourcesPhaseGlobs?: [...string]
})

// A file group input.
#FileGroupInput: close({
	// as
	//
	// Format to resolve the file group into.
	as?: #FileGroupInputFormat

	// format
	//
	// Format to resolve the file group into.
	format?: #FileGroupInputFormat

	// group
	//
	// The file group identifier.
	group?: #Id
})

// Available formats to resolve the file group into.
#FileGroupInputFormat: "static" | "dirs" | "envs" | "files" | "globs" | "root"

// A file path input.
#FileInput: close({
	// content
	//
	// Regex pattern to match the file's contents against when determining affected status.
	content?: matchN(>=1, [regexp.Valid, null])

	// file
	//
	// The literal file path.
	file?: string

	// match
	//
	// Regex pattern to match the file's contents against when determining affected status.
	match?: matchN(>=1, [regexp.Valid, null])

	// matches
	//
	// Regex pattern to match the file's contents against when determining affected status.
	matches?: matchN(>=1, [regexp.Valid, null])

	// optional
	//
	// Mark the file as optional instead of logging a warning when hashing a task.
	optional?: matchN(>=1, [bool, null])
})

// A file path output.
#FileOutput: close({
	// file
	//
	// The literal file path.
	file?: string

	// optional
	//
	// Mark the file as optional instead of failing with an error after running a
	// task and the output doesn't exist.
	optional?: matchN(>=1, [bool, null])
})

// A glob pattern input.
#GlobInput: close({
	// cache
	//
	// Cache the glob walking result for increased performance.
	cache?: bool

	// glob
	//
	// The glob pattern.
	glob?: string
})

// A glob pattern output.
#GlobOutput: close({
	// glob
	//
	// The glob pattern.
	glob?: string

	// optional
	//
	// Mark the file as optional instead of failing with an error after running a
	// task and the output doesn't exist.
	optional?: matchN(>=1, [bool, null])
})

// A project referenced by identifier.
#Id: string

#Input: matchN(>=1, [string, #FileInput, #FileGroupInput, #GlobInput, #ProjectInput])

// Supported programming languages that each project can be written in.
#LanguageType: matchN(>=1, [
	"bash",
	"batch",
	"cplusplus",
	"csharp",
	"dotnet",
	"go",
	"java",
	"javascript",
	"kotlin",
	"php",
	"python",
	"ruby",
	"rust",
	"swift",
	"typescript",
	"unknown",
	string,
])

// The layer within the technology stack, for categorizing.
#LayerType: "application" | "automation" | "configuration" | "library" | "scaffolding" | "tool" | "unknown"

// The strategy in which to merge two configuration values.
#MergeStrategy: "append" | "prepend" | "preserve" | "replace"

#Output: matchN(>=1, [string, #FileOutput, #GlobOutput])

// Defines ownership of source code within the current project, by mapping file
// paths and glob patterns to owners. An owner is either a user, team, or
// group.
#OwnersConfig: close({
	// customGroups
	//
	// bitbucket-legacy only. A map of custom groups (prefixed with @@@), to a list
	// of user and normal groups.
	customGroups?: {...} & {[string]: [...string]}

	// defaultOwner
	//
	// The default owner for paths.
	defaultOwner?: matchN(>=1, [string, null])

	// optional
	//
	// GitLab only. Marks the code owners section as optional.
	optional?: bool

	// paths
	//
	// A list or map of file paths and glob patterns to owners. When a list, the
	// defaultOwner is the owner, and each item is a path. When a map, the key is a
	// path, and the value is a list of owners.
	paths?: #OwnersPaths

	// requiredApprovals
	//
	// bitbucket-legacy and GitLab only. The number of approvals required for the
	// request to be satisfied. For bitbucket-legacy, utilizes the Check()
	// condition. For GitLab, marks the code owners section as required.
	requiredApprovals?: matchN(>=1, [number, null])
})

// A mapping of file paths and file globs to owners.
#OwnersPaths: matchN(>=1, [[...string], {...} & {[string]: [...string]}])

// Strategies and protocols for locating plugins.
#PluginLocator: string

// A project referenced by identifier, with additional parameters.
#ProjectDependencyConfig: close({
	// id
	//
	// Identifier of the depended on project.
	id?: #Id

	// scope
	//
	// Scope of the dependency relationship.
	scope?: #DependencyScope

	// source
	//
	// Source of where the dependency came from.
	source?: #DependencySource

	// via
	//
	// Metadata about the source.
	via?: matchN(>=1, [string, null])
})

// Expanded information about a project dependency.
#ProjectDependsOn: matchN(>=1, [#Id, #ProjectDependencyConfig])

// Configures our Docker integration. @since 1.27.0
#ProjectDockerConfig: close({
	// file
	//
	// Configures aspects of the Dockerfile generation process. @since 1.27.0
	file?: #DockerFileConfig

	// scaffold
	//
	// Configures aspects of the Docker scaffolding process. @since 1.27.0
	scaffold?: #DockerScaffoldConfig
})

// An external project input.
#ProjectInput: close({
	// fileGroup
	//
	// A file group identifier within the project in which to determine affected status.
	fileGroup?: matchN(>=1, [#Id, null])

	// filter
	//
	// A list of globs, relative from the project's root, in which to determine affected status.
	filter?: [...string]

	// group
	//
	// A file group identifier within the project in which to determine affected status.
	group?: matchN(>=1, [#Id, null])

	// project
	//
	// The external project identifier.
	project?: string
})

// Expanded information about the project.
#ProjectMetadataConfig: {
	// channel
	//
	// The Slack, Discord, IRC, etc, channel to discuss the project. Must start with a #.
	channel?: matchN(>=1, [string, null])

	// description
	//
	// A description on what the project does and why it exists.
	description?: matchN(>=1, [string, null])

	// maintainers
	//
	// The individual maintainers of the project. The format is unspecified.
	maintainers?: [...string]

	// owner
	//
	// The owner of the project. Can be an individual, team, or organization. The format is unspecified.
	owner?: matchN(>=1, [string, null])

	// title
	//
	// A human-readable title of the project.
	title?: matchN(>=1, [string, null])
	{[!~"^(channel|description|maintainers|owner|title)$"]: bool | int | string | [...] | {...}}
}

// Variants a project-level toolchain can be configured.
#ProjectToolchainEntry: matchN(>=1, [null, bool, #ToolchainPluginConfig])

// Overrides top-level toolchain settings, scoped to this project.
#ProjectToolchainsConfig: {
	// default
	//
	// A single toolchain, or list of toolchains, to inherit for this project and
	// all of its tasks. @since 1.31.0
	default?: matchN(>=1, [matchN(>=1, [#Id, [...#Id]]), null])

	// defaults
	//
	// A single toolchain, or list of toolchains, to inherit for this project and
	// all of its tasks. @since 1.31.0
	defaults?: matchN(>=1, [matchN(>=1, [#Id, [...#Id]]), null])
	{[!~"^(default|defaults)$"]: #ProjectToolchainEntry}
}

// Overrides workspace settings, scoped to this project.
#ProjectWorkspaceConfig: close({
	// inheritedTasks
	//
	// Controls how tasks are inherited.
	inheritedTasks?: #ProjectWorkspaceInheritedTasksConfig

	// mergeStrategies
	//
	// Controls how project settings are merged with inherited workspace-level settings. @since 2.5.0
	mergeStrategies?: #ProjectWorkspaceMergeStrategiesConfig
})

// Controls how workspace-level tasks are inherited.
#ProjectWorkspaceInheritedTasksConfig: close({
	// exclude
	//
	// Excludes inheriting tasks by their identifier.
	exclude?: [...#Id]

	// include
	//
	// Only inherits tasks with the provided identifiers, and ignores the rest. When
	// not defined, inherits all matching tasks. When an empty list, inherits no
	// tasks.
	include?: matchN(>=1, [[...#Id], null])

	// rename
	//
	// Renames inherited tasks by mapping their existing identifier to a new
	// identifier, scoped to this project.
	rename?: {[#Id]: _} & {[string]: #Id}
})

// Controls how project settings are merged with inherited workspace-level settings.
#ProjectWorkspaceMergeStrategiesConfig: close({
	// env
	//
	// The strategy to use when merging env with inherited environment variables,
	// applied to the entire map. @since 2.5.0
	env?: matchN(>=1, [#MergeStrategy, null])

	// fileGroups
	//
	// The strategy to use when merging fileGroups with inherited file groups,
	// applied per group. @since 2.5.0
	fileGroups?: matchN(>=1, [#MergeStrategy, null])
})

// The technology stack of the project, for categorizing.
#StackType: "backend" | "data" | "frontend" | "infrastructure" | "systems" | "unknown"

#TaggedTaskCheck: matchN(>=1, [#TaskCheckConditionConfig, #TaskCheckRequirementConfig, #TaskCheckFingerprintConfig])

// Configures a command and its arguments to execute.
#TaskArgs: matchN(>=1, [null, string, [...string]])

#TaskCheck: matchN(>=1, [string, #TaggedTaskCheck])

// Task check configuration for conditions.
#TaskCheckConditionConfig: close({
	// check
	check?: "condition"

	// script
	//
	// The shell script to execute.
	script?: string
})

// Task check configuration for fingerprinting.
#TaskCheckFingerprintConfig: close({
	// check
	check?: "fingerprint"

	// hash
	//
	// The content hashing strategy.
	hash?: matchN(>=1, [bool, "exit-code" | "stderr" | "stdout"])

	// script
	//
	// The shell script to execute.
	script?: string
})

// Task check configuration for requirements.
#TaskCheckRequirementConfig: close({
	// check
	check?: "requirement"

	// script
	//
	// The shell script to execute.
	script?: string
})

// Configures a task to be ran within the action pipeline.
#TaskConfig: close({
	// args
	//
	// Arguments to pass to the command when it's ran. Can be defined as a string,
	// or a list of individual arguments.
	args?: #TaskArgs

	// checks
	//
	// Checks are shell scripts that run before the task is executed, and are
	// categorized into three types: conditions, requirements, and fingerprints.
	// Depending on the result of the script and the type of check, the task may be
	// skipped, will fail, or continue. @since 2.4.0
	checks?: matchN(>=1, [[...#TaskCheck], null])

	// command
	//
	// The command line to execute when the task is ran. Supports the command
	// (executable) with or without arguments. Can be defined as a string, or a
	// list of individual arguments.
	command?: #TaskArgs

	// dependsOn
	//
	// Other tasks that this task depends on, and must run to completion before this
	// task is ran. Can depend on sibling tasks, or tasks in other projects, using
	// targets.
	dependsOn?: matchN(>=1, [[...#TaskDependency], null])

	// deps
	//
	// Other tasks that this task depends on, and must run to completion before this
	// task is ran. Can depend on sibling tasks, or tasks in other projects, using
	// targets.
	deps?: matchN(>=1, [[...#TaskDependency], null])

	// description
	//
	// A human-readable description about the task. @since 1.22.0
	description?: matchN(>=1, [string, null])

	// env
	//
	// A map of environment variables that will be set in the child process when the task is ran.
	env?: matchN(>=1, [{...} & {[string]: matchN(>=1, [string, null])}, null])

	// extends
	//
	// Extends settings from a sibling task by identifier.
	extends?: matchN(>=1, [#Id, null])

	// inputs
	//
	// A list of inputs that will be hashing and compared against changed files to
	// determine affected status. If affected, the task will run, otherwise it will
	// exit early. An input can be a literal file path, a glob pattern, environment
	// variable, and more. When not provided, all files within the project are
	// considered inputs. When an empty list, no files are considered. Otherwise,
	// an explicit list of inputs are considered.
	inputs?: matchN(>=1, [[...#Input], null])

	// options
	//
	// Options to control task inheritance, execution, and more.
	options?: #TaskOptionsConfig

	// outputs
	//
	// A list of outputs that will be created when the task has successfully ran. An
	// output can be a literal file path, or a glob pattern.
	outputs?: matchN(>=1, [[...#Output], null])

	// preset
	//
	// The preset to apply for the task. Will inherit default options.
	preset?: matchN(>=1, [#TaskPreset, null])

	// script
	//
	// A script to run within a shell. A script is anything from a single command,
	// to multiple commands, or shell specific syntax. Does not support arguments,
	// merging, or inheritance. This overrides command and args. @since 1.27.0
	script?: matchN(>=1, [string, null])

	// tags
	//
	// A list of tags to categorize this task with. Tags are inherited and can be
	// used for querying and filtering tasks. @since 2.3.0
	tags?: matchN(>=1, [[...#Id], null])

	// toolchain
	//
	// A toolchain, or list of toolchains, in which the task will inherit functionality from.
	toolchain?: matchN(>=1, [matchN(>=1, [#Id, [...#Id]]), null])

	// toolchains
	//
	// A toolchain, or list of toolchains, in which the task will inherit functionality from.
	toolchains?: matchN(>=1, [matchN(>=1, [#Id, [...#Id]]), null])

	// type
	//
	// The type of task, primarily used for categorical reasons. When not provided,
	// will be automatically determined based on configured outputs.
	type?: matchN(>=1, [#TaskType, null])
})

// Configures another task that this task depends on.
#TaskDependency: matchN(>=1, [string, #TaskDependencyConfig])

// Controls how a task dependency invalidates the current task's cache entry.
// When omitted, the effective strategy is Hash if the dependency declares
// outputs, or Ignored otherwise. @since 2.3.0
#TaskDependencyCacheStrategy: "hash" | "ignored" | "outputs"

// A task referenced by target, with additional parameters to pass through.
#TaskDependencyConfig: close({
	// args
	//
	// Additional arguments to pass to this dependency when it's ran.
	args?: [...string]

	// cacheStrategy
	//
	// Controls how this dependency invalidates the current task's cache. When
	// omitted, defaults to hash if the dependency declares outputs, otherwise
	// ignored. @since 2.3.0
	cacheStrategy?: matchN(>=1, [#TaskDependencyCacheStrategy, null])

	// env
	//
	// A map of environment variables specific to this dependency.
	env?: {...} & {[string]: matchN(>=1, [string, null])}

	// optional
	//
	// Marks the dependency as optional when being inherited from the top-level. @since 1.20.0
	optional?: matchN(>=1, [bool, null])

	// target
	//
	// The target of the depended on task.
	target?: string

	// type
	//
	// Controls when this dependency is ran in relation to the current task. When
	// required, runs before the task and must complete successfully. When cleanup,
	// runs after the task has ran its command, even when the task fails (but not
	// when it was skipped, or hydrated from the cache). When wait, runs before the
	// task, but the task only waits for the dependency to have started running,
	// not to have completed. @since 2.6.0
	type?: #TaskDependencyType
})

// The task-to-task relationship of the dependency.
#TaskDependencyType: "cleanup" | "required" | "wait" | "optional"

// The operating system in which to only run this task on.
#TaskOperatingSystem: "linux" | "macos" | "windows"

// Expanded information about affected files handling.
#TaskOptionAffectedFilesConfig: close({
	// filter
	//
	// A list of glob patterns to filter the affected files list before passing to
	// the task as arguments or environment variables. Globs must start with ** to
	// match against absolute paths.
	filter?: [...string]

	// ignoreProjectBoundary
	//
	// When matching affected files, ignore the project boundary and include
	// workspace relative files. Otherwise, only files within the project are
	// matched.
	ignoreProjectBoundary?: matchN(>=1, [bool, null])

	// pass
	//
	// The pattern in which affected files will be passed to the affected task.
	pass?: matchN(>=1, [bool, "args" | "env"])

	// passDotWhenNoResults
	//
	// When there are no affected files after matching and filtering, use . instead of an empty value.
	passDotWhenNoResults?: matchN(>=1, [bool, null])

	// passInputsWhenNoMatch
	//
	// When there are no affected files after matching, use the task's inputs instead.
	passInputsWhenNoMatch?: matchN(>=1, [bool, null])
})

#TaskOptionAffectedFilesEntry: matchN(>=1, [matchN(>=1, [bool, "args" | "env"]), #TaskOptionAffectedFilesConfig])

#TaskOptionEnvFile: matchN(>=1, [bool, string, [...string]])

#TaskOptionEnvOverride: matchN(>=1, [bool, [...string]])

// Options to control task inheritance, execution, and more.
#TaskOptionsConfig: close({
	// affectedFiles
	//
	// The pattern in which affected files will be passed to the task.
	affectedFiles?: matchN(>=1, [#TaskOptionAffectedFilesEntry, null])

	// allowFailure
	//
	// Allow the task to fail without failing the entire action pipeline. @since 1.13.0
	allowFailure?: matchN(>=1, [bool, null])

	// cache
	//
	// Cache the outputs of the task for incremental builds. Defaults to true if
	// outputs are configured for the task.
	cache?: matchN(>=1, [matchN(>=1, [bool, "local" | "remote"]), null])

	// cacheKey
	//
	// A custom key to include in the cache hashing process. Can be used to
	// invalidate local and remote caches.
	cacheKey?: matchN(>=1, [string, null])

	// cacheLifetime
	//
	// Lifetime to cache the task itself, in the format of "1h", "30m", etc. If not
	// defined, caches live forever, or until inputs change. @since 1.29.0
	cacheLifetime?: matchN(>=1, [string, null])

	// envFile
	//
	// Loads and sets environment variables from the .env file(s) when running the task.
	envFile?: matchN(>=1, [#TaskOptionEnvFile, null])

	// envOverride
	//
	// Override system environment variables with the task's env, instead of only
	// setting them when missing. When a list of variable names, only those
	// variables will be overridden. @since 2.6.0
	envOverride?: matchN(>=1, [#TaskOptionEnvOverride, null])

	// expectFailure
	//
	// Expect the task to fail, and fail the entire action pipeline if it passes.
	// Useful for checks that are known to be broken, which should be re-enabled
	// once fixed. The task is never cached. @since 2.6.0
	expectFailure?: matchN(>=1, [bool, null])

	// inferInputs
	//
	// Automatically infer inputs from file groups or environment variables that
	// were utilized within command, script, args, and env. @since 1.31.0
	inferInputs?: matchN(>=1, [bool, null])

	// interactive
	//
	// Marks the task as interactive, so that it will run in isolation, and have
	// direct access to stdin. @since 1.12.0
	interactive?: matchN(>=1, [bool, null])

	// internal
	//
	// Marks the task as internal, which disables it from being ran from the command
	// line, but can still be depended on by other tasks. @since 1.23.0
	internal?: matchN(>=1, [bool, null])

	// merge
	//
	// The default strategy to use when merging args, deps, env, inputs, or outputs
	// with an inherited task. Can be overridden with the other field-specific
	// merge options.
	merge?: matchN(>=1, [#MergeStrategy, null])

	// mergeArgs
	//
	// The strategy to use when merging args with an inherited task.
	mergeArgs?: matchN(>=1, [#MergeStrategy, null])

	// mergeChecks
	//
	// The strategy to use when merging checks with an inherited task. @since 2.4.0
	mergeChecks?: matchN(>=1, [#MergeStrategy, null])

	// mergeDeps
	//
	// The strategy to use when merging deps with an inherited task.
	mergeDeps?: matchN(>=1, [#MergeStrategy, null])

	// mergeEnv
	//
	// The strategy to use when merging env with an inherited task.
	mergeEnv?: matchN(>=1, [#MergeStrategy, null])

	// mergeInputs
	//
	// The strategy to use when merging inputs with an inherited task.
	mergeInputs?: matchN(>=1, [#MergeStrategy, null])

	// mergeOutputs
	//
	// The strategy to use when merging outputs with an inherited task.
	mergeOutputs?: matchN(>=1, [#MergeStrategy, null])

	// mergeTags
	//
	// The strategy to use when merging tags with an inherited task. @since 2.3.0
	mergeTags?: matchN(>=1, [#MergeStrategy, null])

	// mergeToolchains
	//
	// The strategy to use when merging toolchains with an inherited task. @since 2.0.0
	mergeToolchains?: matchN(>=1, [#MergeStrategy, null])

	// mutex
	//
	// Creates an exclusive lock on a virtual resource, preventing other tasks using
	// the same resource from running concurrently. @since 1.24.0
	mutex?: matchN(>=1, [string, null])

	// os
	//
	// The operating system in which to only run this task on.
	os?: matchN(>=1, [matchN(>=1, [#TaskOperatingSystem, [...#TaskOperatingSystem]]), null])

	// outputStyle
	//
	// The style in which task output will be printed to the console.
	outputStyle?: matchN(>=1, [#TaskOutputStyle, null])

	// persistent
	//
	// Marks the task as persistent (continuously running). This is ideal for
	// watchers, servers, or never-ending processes. @since 1.6.0
	persistent?: matchN(>=1, [bool, null])

	// priority
	//
	// Marks the task with a certain priority, which determines the order in which
	// it is ran within the action pipeline.
	priority?: matchN(>=1, [#TaskPriority, null])

	// retryCount
	//
	// The number of times a failing task will be retried to succeed.
	retryCount?: matchN(>=1, [number, null])

	// runDepsInParallel
	//
	// Runs direct task dependencies (via deps) in sequential order. Each
	// dependency's own dependency subtree is also ordered, so that transitive
	// dependencies run after the preceding direct dependency.
	runDepsInParallel?: matchN(>=1, [bool, null])

	// runFromWorkspaceRoot
	//
	// Runs the task from the workspace root, instead of the project root.
	runFromWorkspaceRoot?: matchN(>=1, [bool, null])

	// runInCI
	//
	// Whether to run the task in CI or not, when executing moon ci, moon check, or moon run.
	runInCI?: matchN(>=1, [matchN(>=1, [bool, "always" | "affected" | "only" | "skip"]), null])

	// runInSyncPhase
	//
	// Runs the task automatically when executing moon sync.
	runInSyncPhase?: matchN(>=1, [bool, null])

	// shell
	//
	// Runs the task within a shell. When not defined, runs the task directly while
	// relying on native PATH resolution.
	shell?: matchN(>=1, [bool, null])

	// timeout
	//
	// The maximum time in seconds that a task can run before being cancelled.
	timeout?: matchN(>=1, [number, null])

	// unixShell
	//
	// The shell to run the task in when on a Unix-based machine. @since 1.21.0
	unixShell?: matchN(>=1, [#TaskUnixShell, null])

	// windowsShell
	//
	// The shell to run the task in when on a Windows machine. @since 1.21.0
	windowsShell?: matchN(>=1, [#TaskWindowsShell, null])
})

// The style in which task output will be printed to the console.
#TaskOutputStyle: "buffer" | "buffer-only-failure" | "hash" | "none" | "stream"

// Preset options to inherit.
#TaskPreset: "utility" | "server"

// The priority levels a task can be bucketed into when running in the action pipeline.
#TaskPriority: "critical" | "high" | "normal" | "low"

// The type of task.
#TaskType: "build" | "run" | "test"

// A list of available shells on Unix.
#TaskUnixShell: "bash" | "elvish" | "fish" | "ion" | "murex" | "nu" | "pwsh" | "sh" | "xonsh" | "zsh"

// A list of available shells on Windows.
#TaskWindowsShell: "bash" | "elvish" | "fish" | "murex" | "nu" | "pwsh" | "powershell" | "xonsh"

// Configures an individual toolchain.
#ToolchainPluginConfig: {
	// inheritAliases
	//
	// Inherit aliases (name derived from a manifest) for all projects associated
	// with this toolchain. @since 2.1.0
	inheritAliases?: bool

	// installDependencies
	//
	// Run the InstallDependencies actions for each running task when changes to
	// lockfiles and manifests are detected. @since 2.1.0
	installDependencies?: bool

	// plugin
	//
	// Location of the WASM plugin to use.
	plugin?: matchN(>=1, [#PluginLocator, null])

	// version
	//
	// The version of the toolchain to download and install.
	version?: matchN(>=1, [#UnresolvedVersionSpec, null])

	// versionFromPrototools
	//
	// Inherit the version from the root .prototools. When true, matches using the
	// same identifier, otherwise a string can be provided for a custom identifier.
	versionFromPrototools?: #ToolchainPluginVersionFrom
	{[!~"^(inheritAliases|installDependencies|plugin|version|versionFromPrototools)$"]: bool |
	int |
	string |
	[...] |
	{...}}
}

// The strategy in which to inherit a version from .prototools.
#ToolchainPluginVersionFrom: matchN(>=1, [bool, string])

// Represents an unresolved version or alias that must be resolved to a fully-qualified version.
#UnresolvedVersionSpec: string
