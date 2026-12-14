// Configures all aspects of the moon workspace. Docs: https://moonrepo.dev/docs/config/workspace
package moonworkspace

@jsonschema(schema="http://json-schema.org/draft-07/schema#")

close({
	// $schema
	$schema?: string

	// cache
	//
	// Configures aspects of the caching engine and layer. @since 2.3.0
	cache?: #CacheConfig

	// codeowners
	//
	// Configures code ownership rules for generating a CODEOWNERS file. @since 1.8.0
	codeowners?: #CodeownersConfig

	// constraints
	//
	// Configures boundaries and constraints between projects.
	constraints?: #ConstraintsConfig

	// defaultProject
	//
	// The default/main project within the workspace. When a task is ran without a
	// project, the default will be used. @since 2.0.0
	defaultProject?: matchN(>=1, [#Id, null])

	// docker
	//
	// Configures Docker integration for the workspace. @since 1.27.0
	docker?: #DockerConfig

	// experiments
	//
	// Configures experiments across the entire moon workspace. @since 1.11.0
	experiments?: #ExperimentsConfig

	// extends
	//
	// Extends one or many workspace configuration file. Supports a relative file
	// path or a secure URL. @since 1.12.0
	extends?: matchN(>=1, [#ExtendsFrom, null])

	// generator
	//
	// Configures the generator for scaffolding from templates.
	generator?: #GeneratorConfig

	// hasher
	//
	// Configures aspects of the content hashing engine.
	hasher?: #HasherConfig

	// notifier
	//
	// Configures how and where notifications are sent.
	notifier?: #NotifierConfig

	// pipeline
	//
	// Configures aspects of the action pipeline.
	pipeline?: #PipelineConfig

	// projects
	//
	// Configures all projects within the workspace to create a project graph.
	// Accepts a list of globs, a mapping of projects to relative file paths, or
	// both values.
	projects?: #WorkspaceProjects

	// remote
	//
	// Configures aspects of the remote service.
	remote?: #RemoteConfig

	// runner
	runner?: #PipelineConfig

	// telemetry
	//
	// Collects anonymous usage information, and checks for new moon versions.
	telemetry?: bool

	// unstable_daemon
	//
	// Enables a daemon that will process heavy tasks in the background, greatly
	// increasing performance of the main thread/executable. @since 2.2.0
	unstable_daemon?: bool

	// vcs
	//
	// Configures the version control system (VCS). Also known as source code management (SCM).
	vcs?: #VcsConfig

	// versionConstraint
	//
	// Requires a specific version of the moon binary.
	versionConstraint?: matchN(>=1, [#Range, null])
})

// Configures aspects of the content-addressable storage (CAS) cache.
#CacheCasConfig: close({
	// maxSize
	//
	// Maximum total size of the local cache, for example "10gb" or "512mib". When
	// exceeded, the least recently used cached task outputs are evicted. Unlimited
	// when unset. @since 2.4.0
	maxSize?: matchN(>=1, [string, null])

	// verifyIntegrity
	//
	// Verify hash on every read. When enabled, reads are slower but detect on-disk
	// corruption. @since 2.3.0
	verifyIntegrity?: bool
})

// Configures aspects of the caching engine and layer.
#CacheConfig: close({
	// cas
	//
	// Configures aspects of the content-addressable storage (CAS) cache. @since 2.3.0
	cas?: #CacheCasConfig

	// unstable_sharedWorktreeCache
	//
	// Whether to use a shared worktree cache. When enabled, the cache is shared
	// between all VCS worktrees on the same machine. When disabled, each worktree
	// has its own cache. Only blobs and manifests will be shared, as they are
	// portable. Hashes, locks, states, and more will not be, as they are
	// worktree-specific. @since 2.5.0
	unstable_sharedWorktreeCache?: bool
})

// Configures code ownership rules for generating a CODEOWNERS file.
#CodeownersConfig: close({
	// globalPaths
	//
	// A map of global file paths and glob patterns to a list of owners. Can be
	// relative from the workspace root, or a wildcard match for any depth.
	globalPaths?: {...} & {[string]: [...string]}

	// orderBy
	//
	// How to order ownership rules within the generated file.
	orderBy?: #CodeownersOrderBy

	// requiredApprovals
	//
	// bitbucket-legacy and GitLab only. The number of approvals required for the
	// request to be satisfied. This will be applied to all paths. @since 1.28.0
	requiredApprovals?: matchN(>=1, [number, null])

	// sync
	//
	// Automatically generate a CODEOWNERS file during a sync operation, after
	// aggregating all ownership rules from each project in the workspace.
	sync?: bool
})

// How to order ownership rules within the generated file.
#CodeownersOrderBy: "file-source" | "project-id"

// Configures boundaries and constraints between projects.
#ConstraintsConfig: close({
	// enforceLayerRelationships
	//
	// Enforces relationships between projects based on each project's layer setting.
	enforceLayerRelationships?: bool

	// tagRelationships
	//
	// Enforces relationships between projects based on each project's tags setting.
	// Requires a mapping of tags, to acceptable tags.
	tagRelationships?: {[#Id]: _} & {[string]: [...#Id]}
})

// Configures our Docker integration.
#DockerConfig: close({
	// file
	//
	// Configures aspects of the Dockerfile generation process. @since 2.0.0
	file?: #DockerFileConfig

	// prune
	//
	// Configures aspects of the Docker pruning process.
	prune?: #DockerPruneConfig

	// scaffold
	//
	// Configures aspects of the Docker scaffolding process.
	scaffold?: #DockerScaffoldConfig
})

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

// Configures aspects of the Docker pruning process.
#DockerPruneConfig: close({
	// deleteVendorDirectories
	//
	// Automatically delete vendor directories (package manager dependencies, build
	// targets, etc) while pruning. This is handled by each toolchain plugin and
	// not moon directly.
	deleteVendorDirectories?: bool

	// installToolchainDependencies
	//
	// Automatically install production dependencies for all required toolchain's of
	// the focused projects within the Docker build.
	installToolchainDependencies?: bool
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

// Configures experiments across the entire moon workspace.
#ExperimentsConfig: close({
	// asyncAffectedTracking
	//
	// Track and determine affected projects and tasks asynchronously. @since 2.2.0
	asyncAffectedTracking?: bool

	// asyncGraphBuilding
	//
	// Build the project and task graphs asynchronously. @since 2.2.0
	asyncGraphBuilding?: bool

	// casOutputsCache
	//
	// Store task outputs in a local CAS (content-addressable storage) cache. @since 2.3.0
	casOutputsCache?: bool

	// explicitTaskOutputStyle
	//
	// Always use the task's outputStyle option, even when running the task as a
	// primary target. @since 2.6.0
	explicitTaskOutputStyle?: bool

	// nativeFileHashing
	//
	// Use native file hashing instead of using the VCS. @since 2.3.0
	nativeFileHashing?: bool
})

#ExtendsFrom: matchN(>=1, [string, [...string]])

// Configures the generator for scaffolding from templates.
#GeneratorConfig: close({
	// templates
	//
	// The list of file paths, relative from the workspace root, in which to locate templates.
	templates?: [...string]
})

// Configures aspects of the content hashing engine.
#HasherConfig: close({
	// ignoreMissingPatterns
	//
	// When warnOnMissingInputs is enabled, filters missing file paths from logging
	// a warning. @since 1.10.0
	ignoreMissingPatterns?: [...string]

	// ignorePatterns
	//
	// Filters file paths that match a configured glob pattern when a hash is being
	// generated. Patterns are workspace relative, so prefixing with ** is
	// recommended. @since 1.10.0
	ignorePatterns?: [...string]

	// optimization
	//
	// The optimization to use when hashing.
	optimization?: #HasherOptimization

	// walkStrategy
	//
	// The strategy to use when walking the file system.
	walkStrategy?: #HasherWalkStrategy

	// warnOnMissingInputs
	//
	// Logs a warning when a task has configured an explicit file path input, and
	// that file does not exist when hashing.
	warnOnMissingInputs?: bool
})

// The optimization to use when hashing.
#HasherOptimization: "accuracy" | "performance"

// The strategy to use when walking the file system.
#HasherWalkStrategy: "glob" | "vcs"

#Id: string

// Configures how and where notifications are sent.
#NotifierConfig: close({
	// terminalNotifications
	//
	// Display an OS notification for certain action pipeline events. @since 1.38.0
	terminalNotifications?: matchN(>=1, [#NotifierEventType, null])

	// webhookAcknowledge
	//
	// Whether webhook requests require acknowledgment (2xx response). When enabled,
	// will bypass the daemon and send webhooks in the main process. @since 1.38.0
	webhookAcknowledge?: bool

	// webhookUrl
	//
	// A secure URL in which to send webhooks to.
	webhookUrl?: matchN(>=1, [string, null])
})

// The types of events in which to send notifications.
#NotifierEventType: "never" | "always" | "failure" | "success" | "task-failure"

// Toggles the state of actions within the pipeline.
#PipelineActionSwitch: matchN(>=1, [null, bool, [...#Id]])

// Configures aspects of the action pipeline.
#PipelineConfig: close({
	// autoCleanCache
	//
	// Automatically clean the cache after every task run. @since 1.24.0
	autoCleanCache?: bool

	// cacheLifetime
	//
	// The lifetime in which task outputs will be cached.
	cacheLifetime?: string

	// inheritColorsForPipedTasks
	//
	// Automatically inherit color settings for all tasks being ran.
	inheritColorsForPipedTasks?: bool

	// installDependencies
	//
	// Run the InstallDependencies actions for each running task when changes to
	// lockfiles and manifests are detected. @since 1.34.0
	installDependencies?: #PipelineActionSwitch

	// killProcessThreshold
	//
	// A threshold in milliseconds in which to force kill running child processes
	// after the pipeline receives an external signal. A value of 0 will not kill
	// the process and let them run to completion.
	killProcessThreshold?: number

	// logRunningCommand
	//
	// Logs the task's command and arguments when running the task.
	logRunningCommand?: bool

	// syncProjectDependencies
	//
	// When creating SyncProject actions, recursively create a SyncProject action
	// for each project dependency, and link them as a relationship. @since 1.34.0
	syncProjectDependencies?: bool

	// syncProjects
	//
	// Run the SyncProject actions in the pipeline for each owning project of a
	// running task. @since 1.34.0
	syncProjects?: #PipelineActionSwitch

	// syncWorkspace
	//
	// Run the SyncWorkspace action before all actions in the pipeline. @since 1.34.0
	syncWorkspace?: bool
})

#Range: string

// The API format of the remote service. @since 1.32.0
#RemoteApi: "grpc" | "http"

// Configures basic HTTP authentication. @since 1.32.0
#RemoteAuthConfig: close({
	// headers
	//
	// A map of HTTP headers to inject into every request.
	headers?: {...} & {[string]: string}

	// token
	//
	// The name of an environment variable to use as a bearer token.
	token?: matchN(>=1, [string, null])
})

// Configures the action cache (AC) and content-addressable cache (CAS). @since 1.30.0
#RemoteCacheConfig: close({
	// compression
	//
	// The compression format to use when uploading/downloading blobs. @since 1.31.0
	compression?: #RemoteCompression

	// instanceName
	//
	// Unique instance name for blobs. Will be used as a folder name.
	instanceName?: string

	// localReadOnly
	//
	// When local, only download matching blobs and do not upload new blobs. Blobs
	// will only be uploaded in CI environments. @since 1.40.0
	localReadOnly?: bool

	// retryCount
	//
	// The maximum number of times to retry a request that failed with a transient
	// error (connection failure, timeout, 5xx, 429, etc), using exponential
	// backoff. Only applies to HTTP APIs. @since 2.6.0
	retryCount?: number

	// verifyIntegrity
	//
	// When downloading blobs, verify the digests/hashes in the response match the
	// associated blob contents. This will reduce performance but ensure partial or
	// corrupted blobs won't cause failures. @since 1.36.0
	verifyIntegrity?: bool
})

// Supported blob compression levels for gRPC APIs. @since 1.31.0
#RemoteCompression: "none" | "zstd"

// Configures the remote service, powered by the Bazel Remote Execution API. @since 1.30.0
#RemoteConfig: close({
	// api
	//
	// The API format of the remote service. @since 1.32.0
	api?: #RemoteApi

	// auth
	//
	// Connect to the host using basic HTTP authentication. @since 1.32.0
	auth?: matchN(>=1, [#RemoteAuthConfig, null])

	// cache
	//
	// Configures the action cache (AC) and content-addressable cache (CAS).
	cache?: #RemoteCacheConfig

	// host
	//
	// The remote host to connect and send requests to. Supports gRPC protocols.
	host?: matchN(>=1, [string, null])

	// mtls
	//
	// Connect to the host using server and client authentication with mTLS. This
	// takes precedence over normal TLS.
	mtls?: matchN(>=1, [#RemoteMtlsConfig, null])

	// tls
	//
	// Connect to the host using server-only authentication with TLS.
	tls?: matchN(>=1, [#RemoteTlsConfig, null])
})

// Configures for both server and client authentication with mTLS. @since 1.30.0
#RemoteMtlsConfig: close({
	// assumeHttp2
	//
	// If true, assume that the server supports HTTP/2, even if it doesn't provide
	// protocol negotiation via ALPN.
	assumeHttp2?: bool

	// caCert
	//
	// A file path, relative from the workspace root, to the certificate authority
	// PEM encoded X509 certificate.
	caCert?: string

	// clientCert
	//
	// A file path, relative from the workspace root, to the client's PEM encoded X509 certificate.
	clientCert?: string

	// clientKey
	//
	// A file path, relative from the workspace root, to the client's PEM encoded X509 private key.
	clientKey?: string

	// domain
	//
	// The domain name in which to verify the TLS certificate.
	domain?: matchN(>=1, [string, null])
})

// Configures for server-only authentication with TLS. @since 1.30.0
#RemoteTlsConfig: close({
	// assumeHttp2
	//
	// If true, assume that the server supports HTTP/2, even if it doesn't provide
	// protocol negotiation via ALPN.
	assumeHttp2?: bool

	// cert
	//
	// A file path, relative from the workspace root, to the certificate authority
	// PEM encoded X509 certificate.
	cert?: string

	// domain
	//
	// The domain name in which to verify the TLS certificate.
	domain?: matchN(>=1, [string, null])
})

// The VCS being utilized by the repository.
#VcsClient: "git"

// Configures the version control system (VCS).
#VcsConfig: close({
	// client
	//
	// The VCS client being utilized by the repository.
	client?: #VcsClient

	// defaultBranch
	//
	// The default branch / base.
	defaultBranch?: string

	// hookFormat
	//
	// The format to use for generated VCS hook files. @since 1.29.0
	hookFormat?: #VcsHookFormat

	// hooks
	//
	// A map of hooks to a list of commands to run when the hook is triggered. @since 1.9.0
	hooks?: {...} & {[string]: [...string]}

	// provider
	//
	// The upstream version control provider, where the repository source code is stored. @since 1.8.0
	provider?: #VcsProvider

	// remoteCandidates
	//
	// List of remote's in which to compare branches against.
	remoteCandidates?: [...string]

	// sync
	//
	// Automatically generate hooks and scripts during a sync operation, based on
	// the hooks setting. @since 1.9.0
	sync?: bool
})

// The format to use for generated VCS hook files. @since 1.29.0
#VcsHookFormat: "bash" | "native"

// The upstream version control provider, where the repository source code is stored.
#VcsProvider: "bitbucket" | "bitbucket-legacy" | "github" | "gitlab" | "other"

// The project identifier format for glob located projects.
#WorkspaceProjectGlobFormat: "dir-name" | "source-path"

// Configures projects in the workspace.
#WorkspaceProjects: matchN(>=1, [#WorkspaceProjectsConfig, [...string], {[#Id]: _} & {[string]: string}])

// Using both glob patterns and file source paths.
#WorkspaceProjectsConfig: close({
	// globFormat
	//
	// The project identifier format for glob located projects. @since 2.0.0
	globFormat?: #WorkspaceProjectGlobFormat

	// globs
	//
	// A list of glob patterns in which to locate project directories. Can be
	// suffixed with a moon.* config file to only find distinct projects.
	globs?: [...string]

	// sources
	//
	// A map of project identifiers to relative file paths to each project directory.
	sources?: {[#Id]: _} & {[string]: string}
})
