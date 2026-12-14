// Cargo.toml
//
// A schema for `Cargo.toml`.
package cargo

import "list"

@jsonschema(schema="http://json-schema.org/draft-07/schema#")
@jsonschema(id="https://www.schemastore.org/cargo.json")
close({
	"cargo-features"?: list.UniqueItems() & [...string]
	package?:          #Package
	project?:          #Package

	// [crates.io](https://crates.io) can display various badges for build status,
	// test coverage, etc. for
	// each crate. All badges are optional.
	//
	// - The badges pertaining to build status that are currently available are
	// Appveyor, CircleCI, Cirrus CI, GitLab, Azure DevOps, Travis CI and Bitbucket
	// Pipelines.
	// - Available badges pertaining to code test coverage are Codecov and Coveralls.
	// - There are also maintenance-related badges based on isitmaintained.com
	// which state the issue resolution time, percent of open issues, and future
	// maintenance intentions.
	//
	// Most badge specifications require a `repository` key. It is expected to be in
	// `user/repo` format.
	//
	// ```toml
	// [badges]
	//
	// # Appveyor: `repository` is required. `branch` is optional; default is `master`
	// # `service` is optional; valid values are `github` (default), `bitbucket`, and
	// # `gitlab`; `id` is optional; you can specify the appveyor project id if you
	// # want to use that instead. `project_name` is optional; use when the repository
	// # name differs from the appveyor project name.
	// appveyor = { repository = "...", branch = "master", service = "github" }
	//
	// # Circle CI: `repository` is required. `branch` is optional; default is `master`
	// circle-ci = { repository = "...", branch = "master" }
	//
	// # Cirrus CI: `repository` is required. `branch` is optional; default is `master`
	// cirrus-ci = { repository = "...", branch = "master" }
	//
	// # GitLab: `repository` is required. `branch` is optional; default is `master`
	// gitlab = { repository = "...", branch = "master" }
	//
	// # Azure DevOps: `project` is required. `pipeline` is required. `build` is
	// optional; default is `1`
	// # Note: project = `organization/project`, pipeline = `name_of_pipeline`, build = `definitionId`
	// azure-devops = { project = "...", pipeline = "...", build="2" }
	//
	// # Travis CI: `repository` in format "<user>/<project>" is required.
	// # `branch` is optional; default is `master`
	// travis-ci = { repository = "...", branch = "master" }
	//
	// # Bitbucket Pipelines: `repository` is required. `branch` is required
	// bitbucket-pipelines = { repository = "...", branch = "master" }
	//
	// # Codecov: `repository` is required. `branch` is optional; default is `master`
	// # `service` is optional; valid values are `github` (default), `bitbucket`, and
	// # `gitlab`.
	// codecov = { repository = "...", branch = "master", service = "github" }
	//
	// # Coveralls: `repository` is required. `branch` is optional; default is `master`
	// # `service` is optional; valid values are `github` (default) and `bitbucket`.
	// coveralls = { repository = "...", branch = "master", service = "github" }
	//
	// # Is it maintained resolution time: `repository` is required.
	// is-it-maintained-issue-resolution = { repository = "..." }
	//
	// # Is it maintained percentage of open issues: `repository` is required.
	// is-it-maintained-open-issues = { repository = "..." }
	//
	// # Maintenance: `status` is required. Available options are:
	// # - `actively-developed`: New features are being added and bugs are being fixed.
	// # - `passively-maintained`: There are no plans for new features, but the maintainer intends to
	// # respond to issues that get filed.
	// # - `as-is`: The crate is feature complete, the maintainer does not intend to continue working on
	// # it or providing support, but it works for the purposes it was designed for.
	// # - `experimental`: The author wants to share it with the community but is not intending to meet
	// # anyone's particular use case.
	// # - `looking-for-maintainer`: The current maintainer would like to transfer the crate to someone
	// # else.
	// # - `deprecated`: The maintainer does not recommend using this crate (the
	// description of the crate
	// # can describe why, there could be a better solution available or there could be problems with
	// # the crate that the author does not want to fix).
	// # - `none`: Displays no badge on crates.io, since the maintainer has not chosen to specify
	// # their intentions, potential crate users will need to investigate on their own.
	// maintenance = { status = "..." }
	// ```
	badges?: [string]: [string]: string

	// Cargo supports features to allow expression of:
	//
	// * conditional compilation options (usable through `cfg` attributes);
	// * optional dependencies, which enhance a package, but are not required; and
	// * clusters of optional dependencies, such as `postgres-all`, that would include the
	// `postgres` package, the `postgres-macros` package, and possibly other packages
	// (such as development-time mocking libraries, debugging tools, etc.).
	//
	// A feature of a package is either an optional dependency, or a set of other
	// features.
	features?: {
		// Default Feature
		//
		// The default features of the crate.
		default?: list.UniqueItems() & [...matchN(>=1, [=~"^dep:.+", string])]
		{[!~"^(default)$"]: list.UniqueItems() & [...matchN(>=1, [=~"^default$", =~"^dep:.+", string])]}
	}
	lib?: #Target

	// Binary targets are executable programs that can be run after being compiled.
	// The default binary filename is `src/main.rs`, which defaults to the name of
	// the package. Additional binaries are stored in the [`src/bin/`
	// directory](https://doc.rust-lang.org/cargo/guide/project-layout.html). The
	// settings for each binary can be
	// [customized](https://doc.rust-lang.org/cargo/reference/cargo-targets.html#configuring-a-target)
	// in the `[[bin]]` tables in `Cargo.toml`.
	//
	// Binaries can use the public API of the package's library. They are also linked
	// with the
	// [`[dependencies]`](https://doc.rust-lang.org/cargo/reference/specifying-dependencies.html)
	// defined in `Cargo.toml`.
	//
	// You can run individual binaries with the [`cargo
	// run`](https://doc.rust-lang.org/cargo/commands/cargo-run.html) command with
	// the `--bin
	// <bin-name>` option. [`cargo
	// install`](https://doc.rust-lang.org/cargo/commands/cargo-install.html) can
	// be used to copy the executable to a
	// common location.
	//
	// ```toml
	// # Example of customizing binaries in Cargo.toml.
	// [[bin]]
	// name = "cool-tool"
	// test = false
	// bench = false
	//
	// [[bin]]
	// name = "frobnicator"
	// required-features = ["frobnicate"]
	// ```
	bin?: [...#Target]

	// Files located under the [examples
	// directory](https://doc.rust-lang.org/cargo/guide/project-layout.html) are
	// example uses of the functionality provided by the library. When compiled,
	// they are placed in the[ target/debug/examples
	// directory](https://doc.rust-lang.org/cargo/guide/build-cache.html).
	//
	// Examples can use the public API of the package's library. They are also
	// linked with the
	// [dependencies](https://doc.rust-lang.org/cargo/reference/specifying-dependencies.html)
	// and
	// [dev-dependencies](https://doc.rust-lang.org/cargo/reference/specifying-dependencies.html#development-dependencies)
	// defined in `Cargo.toml`.
	//
	// By default, examples are executable binaries (with a `main()` function). You
	// can specify the [`crate-type`
	// field](https://doc.rust-lang.org/cargo/reference/cargo-targets.html#the-crate-type-field)
	// to make an example
	// be compiled as a library:
	//
	// ```toml
	// [[example]]
	// name = "foo"
	// crate-type = ["staticlib"]
	// ```
	//
	// You can run individual executable examples with the [`cargo
	// run`](https://doc.rust-lang.org/cargo/commands/cargo-run.html) command with
	// the `--example <example-name>` option. Library examples can be built with
	// [`cargo build`](https://doc.rust-lang.org/cargo/commands/cargo-build.html)
	// with the `--example <example-name>` option. [`cargo
	// install`](https://doc.rust-lang.org/cargo/commands/cargo-install.html)
	// with the `--example <example-name>` option can be used to copy executable
	// binaries to a common location. Examples are compiled by [`cargo
	// test`](https://doc.rust-lang.org/cargo/commands/cargo-test.html) by
	// default to protect them from bit-rotting. Set [the `test`
	// field](https://doc.rust-lang.org/cargo/reference/cargo-targets.html#the-test-field)
	// to `true` if you have `#[test]` functions in the
	// example that you want to run with [`cargo
	// test`](https://doc.rust-lang.org/cargo/commands/cargo-test.html).
	example?: [...#Target]

	// Files located under the [`tests`
	// directory](https://doc.rust-lang.org/cargo/guide/project-layout.html) are
	// integration
	// tests. When you run [`cargo
	// test`](https://doc.rust-lang.org/cargo/commands/cargo-test.html), Cargo will
	// compile each of these files as
	// a separate crate, and execute them.
	//
	// Integration tests can use the public API of the package's library. They are
	// also linked with the
	// [`[dependencies]`](https://doc.rust-lang.org/cargo/reference/specifying-dependencies.html)
	// and
	// [`[dev-dependencies]`](https://doc.rust-lang.org/cargo/reference/specifying-dependencies.html#development-dependencies)
	// defined in `Cargo.toml`.
	//
	// If you want to share code among multiple integration tests, you can place it
	// in a separate module such as `tests/common/mod.rs` and then put `mod common;`
	// in each test to import it.
	//
	// Each integration test results in a separate executable binary, and [`cargo
	// test`](https://doc.rust-lang.org/cargo/commands/cargo-test.html) will run
	// them serially. In some cases this can be inefficient, as it
	// can take longer to compile, and may not make full use of multiple CPUs when
	// running the tests. If you have a lot of integration tests, you may want to
	// consider creating a single integration test, and split the tests into multiple
	// modules. The libtest harness will automatically find all of the `#[test]`
	// annotated functions and run them in parallel. You can pass module names to
	// [`cargo test`](https://doc.rust-lang.org/cargo/commands/cargo-test.html) to
	// only run the tests within that module.
	//
	// Binary targets are automatically built if there is an integration test. This
	// allows an integration test to execute the binary to exercise and test its
	// behavior. The `CARGO_BIN_EXE_<name>` [environment
	// variable](https://doc.rust-lang.org/cargo/reference/environment-variables.html#environment-variables-cargo-sets-for-crates)
	// is set when the
	// integration test is built so that it can use the [`env`
	// macro](https://doc.rust-lang.org/std/macro.env.html) to locate the
	// executable.
	test?: [...#Target]

	// Benchmarks provide a way to test the performance of your code using the
	// [`cargo bench`](https://doc.rust-lang.org/cargo/commands/cargo-bench.html)
	// command. They follow the same structure as
	// [tests](https://doc.rust-lang.org/cargo/reference/cargo-targets.html#tests),
	// with each benchmark function annotated with the `#[bench]` attribute.
	// Similarly to tests:
	//
	// * Benchmarks are placed in the [`benches`
	// directory](https://doc.rust-lang.org/cargo/guide/project-layout.html).
	// * Benchmark functions defined in libraries and binaries have access to the
	// *private* API within the target they are defined in. Benchmarks in the
	// `benches` directory may use the *public* API.
	// * [The `bench`
	// field](https://doc.rust-lang.org/cargo/reference/cargo-targets.html#the-bench-field)
	// can be used to define which targets
	// are benchmarked by default.
	// * [The `harness`
	// field](https://doc.rust-lang.org/cargo/reference/cargo-targets.html#the-harness-field)
	// can be used to disable the
	// built-in harness.
	//
	// > **Note**: The [`#[bench]`
	// > attribute](https://doc.rust-lang.org/unstable-book/library-features/test.html) is currently
	// > unstable and only available on the [nightly
	// channel](https://doc.rust-lang.org/book/appendix-07-nightly-rust.html).
	// There are some
	// > packages available on [crates.io](https://crates.io/keywords/benchmark) that
	// > may help with running benchmarks on the stable channel, such as
	// > [Criterion](https://crates.io/crates/criterion).
	bench?:              [...#Target]
	dependencies?:       #DependencyTable
	"dev-dependencies"?: #DevDependencyTable

	// [dev_dependencies] is deprecated. Use [dev-dependencies] instead.
	dev_dependencies?: [string]: #Dependency
	"build-dependencies"?: #BuildDependencyTable

	// [build_dependencies] is deprecated. Use [build-dependencies] instead.
	build_dependencies?: [string]: #Dependency
	target?: [string]:             #Platform

	// Override the default level of lints from different tools by assigning them to
	// a new level in a table.
	lints?: matchN(>=1, [
		#Lints,
		close({
			// Inherit lints from the workspace manifest.
			workspace!: bool
		})
	])

	// Hints for compiling this package. Cargo warns about and ignores unknown hints or hint values.
	hints?: {
		"min-opt-level"?: _
		"mostly-unused"?: _
		...
	}
	workspace?: #Workspace
	profile?:   #Profiles

	// The `[patch]` section of `Cargo.toml` can be used to override dependencies
	// with other copies. The syntax is similar to the
	// [`[dependencies]`](https://doc.rust-lang.org/cargo/reference/specifying-dependencies.html)
	// section.
	patch?: {
		// Override the dependency on crates.io
		"crates-io"?: [string]: #Dependency
		{[!~"^(crates-io)$"]: [string]: #Dependency}
	}
	replace?: #HiddenDependencyTable
})

// Authors
//
// The optional `authors` field lists in an array the people or organizations that are considered
// the "authors" of the package. An optional email address may be included within angled brackets at
// the end of each author entry.
//
// ```toml
// [package]
// # ...
// authors = ["Graydon Hoare", "Fnu Lnu <no-reply@rust-lang.org>"]
// ```
//
// This field is surfaced in package metadata and in the `CARGO_PKG_AUTHORS`
// environment variable within `build.rs` for backwards compatibility.
#Authors: list.UniqueItems() & [...string]

// Build
//
// The `build` field specifies a file in the package root which is a [build
// script](https://doc.rust-lang.org/cargo/reference/build-scripts.html) for
// building native code. More information can be found in the [build script
// guide](https://doc.rust-lang.org/cargo/reference/build-scripts.html).
//
//
// ```toml
// [package]
// # ...
// build = "build.rs"
// ```
//
// The default is `"build.rs"`, which loads the script from a file named
// `build.rs` in the root of the package. Use `build = "custom_build_name.rs"` to
// specify a path to a different file or `build = false` to disable automatic
// detection of the build script.
#Build: matchN(>=1, [string, bool])

// You can depend on other Cargo-based crates for use in your build scripts.
// Dependencies are declared through the `build-dependencies` section of the
// manifest:
//
// ```toml
// [build-dependencies]
// cc = "1.0.3"
// ```
//
// The build script **does not** have access to the dependencies listed
// in the `dependencies` or `dev-dependencies` section. Build
// dependencies will likewise not be available to the package itself
// unless listed under the `dependencies` section as well. A package
// itself and its build script are built separately, so their
// dependencies need not coincide. Cargo is kept simpler and cleaner by
// using independent dependencies for independent purposes.
#BuildDependencyTable: [string]: #Dependency

// Build Override
//
// Profile settings can be overridden for specific packages and build-time
// crates. To override the settings for a specific package, use the `package`
// table to change the settings for the named package:
//
// ```toml
// # The `foo` package will use the -Copt-level=3 flag.
// [profile.dev.package.foo]
// opt-level = 3
// ```
//
// The package name is actually a [Package ID
// Spec](https://doc.rust-lang.org/cargo/reference/pkgid-spec.html), so you can
// target individual versions of a package with syntax such as
// `[profile.dev.package."foo:2.1.0"]`.
//
// To override the settings for all dependencies (but not any workspace member),
// use the `"*"` package name:
//
// ```toml
// # Set the default for dependencies.
// [profile.dev.package."*"]
// opt-level = 2
// ```
//
// To override the settings for build scripts, proc macros, and their
// dependencies, use the `build-override` table:
//
// ```toml
// # Set the settings for build scripts and proc-macros.
// [profile.dev.build-override]
// opt-level = 3
// ```
//
// > Note: When a dependency is both a normal dependency and a build dependency,
// > Cargo will try to only build it once when `--target` is not specified. When
// > using `build-override`, the dependency may need to be built twice, once as a
// > normal dependency and once with the overridden build settings. This may
// > increase initial build times.
#BuildOverride: #Profile

// Categories
//
// The `categories` field is an array of strings of the categories this package
// belongs to.
//
// ```toml
// categories = ["command-line-utilities", "development-tools::cargo-plugins"]
// ```
//
// > **Note**: [crates.io](https://crates.io) has a maximum of 5 categories. Each category should
// > match one of the strings available at https://crates.io/category_slugs, and
// > must match exactly.
#Categories: list.UniqueItems() & [...string]

// The `codegen-units` setting controls the [`-C codegen-units`
// flag](https://doc.rust-lang.org/rustc/codegen-options/index.html#codegen-units)
// which
// controls how many "code generation units" a crate will be split into. More
// code generation units allows more of a crate to be processed in parallel
// possibly reducing compile time, but may produce slower code.
//
// This option takes an integer greater than 0.
//
// The default is 256 for
// [incremental](https://doc.rust-lang.org/cargo/reference/profiles.html#incremental)
// builds, and 16 for
// non-incremental builds.
#CodegenUnits: int & >=0

// The `debug-assertions` setting controls the [`-C debug-assertions`
// flag](https://doc.rust-lang.org/rustc/codegen-options/index.html#debug-assertions)
// which
// turns `cfg(debug_assertions)` [conditional
// compilation](https://doc.rust-lang.org/reference/conditional-compilation.html#debug_assertions)
// on or off. Debug
// assertions are intended to include runtime validation which is only available
// in debug/development builds. These may be things that are too expensive or
// otherwise undesirable in a release build. Debug assertions enables the
// [`debug_assert!`
// macro](https://doc.rust-lang.org/std/macro.debug_assert.html) in the
// standard library.
#DebugAssertions: bool

// Debug Level
//
// The `debug` setting controls the [`-C debuginfo`
// flag](https://doc.rust-lang.org/rustc/codegen-options/index.html#debuginfo)
// which controls the
// amount of debug information included in the compiled binary.
#DebugLevel: matchN(1, [
	"none" | "line-directives-only" | "line-tables-only" | "limited" | "full",
	bool,
	(==0 | ==1 | ==2) & int,
])

// Dependency
#Dependency: matchN(>=1, [#SemVerRequirement, #DetailedDependency])

// Cargo is configured to look for dependencies on [crates.io](https://crates.io) by default. Only
// the name and a version string are required in this case. In [the cargo
// guide](https://doc.rust-lang.org/cargo/guide/index.html), we specified a
// dependency on the `time` crate:
//
// ```toml
// [dependencies]
// time = "0.1.12"
// ```
//
// The string `"0.1.12"` is a
// [semver](https://github.com/steveklabnik/semver#requirements) version
// requirement. Since this
// string does not have any operators in it, it is interpreted the same way as
// if we had specified `"^0.1.12"`, which is called a caret requirement.
//
// A dependency can also be defined by a table with additional options:
//
// ```toml
// [dependencies]
// time = { path = "../time", version = "0.1.12" }
// ```
#DependencyTable: [string]: #Dependency

// Description
//
// The description is a short blurb about the package. [crates.io](https://crates.io) will display
// this with your package. This should be plain text (not Markdown).
//
// ```toml
// [package]
// # ...
// description = "A short description of my package"
// ```
//
// > **Note**: [crates.io](https://crates.io) requires the `description` to be set.
#Description: string

// Detailed Dependency
#DetailedDependency: matchN(4, [
	matchN(>=1, [{
		version!: _
		...
	}, {
		path!: _
		...
	}, {
		git!: _
		...
	}, {
		workspace!: _
		...
	}]),
	matchN(0, [null | bool | number | string | [...] | {
		git!:  _
		path!: _
		...
	}]) & {...},
	matchN(0, [null | bool | number | string | [...] | {
		registry!:         _
		"registry-index"!: _
		...
	}]) & {...},
	matchN(0, [matchN(>=1, [
		null | bool | number | string | [...] | {
			branch!: _
			tag!:    _
			...
		},
		null | bool | number | string | [...] | {
			branch!: _
			rev!:    _
			...
		},
		null | bool | number | string | [...] | {
			tag!: _
			rev!: _
			...
		}
	])]) & {...}
]) & close({
	// Specify the name of the package.
	//
	// When writing a `[dependencies]` section in `Cargo.toml` the key you write for a
	// dependency typically matches up to the name of the crate you import from in the
	// code. For some projects, though, you may wish to reference the crate with a
	// different name in the code regardless of how it's published on crates.io. For
	// example you may wish to:
	//
	// * Avoid the need to `use foo as bar` in Rust source.
	// * Depend on multiple versions of a crate.
	// * Depend on crates with the same name from different registries.
	//
	// To support this Cargo supports a `package` key in the `[dependencies]` section
	// of which package should be depended on:
	//
	// ```toml
	// [package]
	// name = "mypackage"
	// version = "0.0.1"
	//
	// [dependencies]
	// foo = "0.1"
	// bar = { git = "https://github.com/example/project", package = "foo" }
	// baz = { version = "0.1", registry = "custom", package = "foo" }
	// ```
	//
	// In this example, three crates are now available in your Rust code:
	//
	// ```rust
	// extern crate foo; // crates.io
	// extern crate bar; // git repository
	// extern crate baz; // registry `custom`
	// ```
	//
	// All three of these crates have the package name of `foo` in their own
	// `Cargo.toml`, so we're explicitly using the `package` key to inform Cargo that
	// we want the `foo` package even though we're calling it something else locally.
	// The `package` key, if not specified, defaults to the name of the dependency
	// being requested.
	package?: string

	// Inherit this dependency from the workspace manifest.
	workspace?: true

	// Cargo supports **path dependencies** which are typically sub-crates that live
	// within one repository.
	// Let's start off by making a new crate inside of our `hello_world` package:
	//
	// ```console
	// # inside of hello_world/
	// $ cargo new hello_utils
	// ```
	//
	// This will create a new folder `hello_utils` inside of which a `Cargo.toml` and
	// `src` folder are ready to be configured. In order to tell Cargo about this, open
	// up `hello_world/Cargo.toml` and add `hello_utils` to your dependencies:
	//
	// ```toml
	// [dependencies]
	// hello_utils = { path = "hello_utils" }
	// ```
	//
	// This tells Cargo that we depend on a crate called `hello_utils` which is found
	// in the `hello_utils` folder (relative to the `Cargo.toml` it's written in).
	path?: string

	// To depend on a library located in a `git` repository, the minimum information
	// you need to specify is the location of the repository with the `git` key:
	//
	// ```toml
	// [dependencies]
	// rand = { git = "https://github.com/rust-lang-nursery/rand" }
	// ```
	//
	// Cargo will fetch the `git` repository at this location then look for a
	// `Cargo.toml` for the requested crate anywhere inside the `git` repository
	// (not necessarily at the root - for example, specifying a member crate name
	// of a workspace and setting `git` to the repository containing the workspace).
	//
	// Since we haven't specified any other information, Cargo assumes that
	// we intend to use the latest commit on the main branch to build our package.
	// You can combine the `git` key with the `rev`, `tag`, or `branch` keys to
	// specify something else. Here's an example of specifying that you want to use
	// the latest commit on a branch named `next`:
	//
	// ```toml
	// [dependencies]
	// rand = { git = "https://github.com/rust-lang-nursery/rand", branch = "next" }
	// ```
	//
	// See [Git
	// Authentication](https://doc.rust-lang.org/cargo/appendix/git-authentication.html)
	// for help with git authentication for private repos.
	//
	// > **Note**: [crates.io](https://crates.io/) does not allow packages to be published with `git`
	// > dependencies (`git`
	// [dev-dependencies](https://doc.rust-lang.org/cargo/reference/specifying-dependencies.html#development-dependencies)
	// are ignored). See the [Multiple
	// >
	// locations](https://doc.rust-lang.org/cargo/reference/specifying-dependencies.html#multiple-locations)
	// section for a fallback alternative.
	git?: string

	// Specify the Git branch to use in case of a [Git
	// dependency](https://doc.rust-lang.org/cargo/reference/specifying-dependencies.html#specifying-dependencies-from-git-repositories).
	branch?: string

	// Specify the Git revision to use in case of a [Git
	// dependency](https://doc.rust-lang.org/cargo/reference/specifying-dependencies.html#choice-of-commit).
	//
	// This can be a commit hash, or a named reference exposed by the remote
	// repository. GitHub Pull Requests may be specified using the
	// `refs/pull/ID/head` format.
	rev?: string

	// Specify the Git tag to use in case of a [Git
	// dependency](https://doc.rust-lang.org/cargo/reference/specifying-dependencies.html#specifying-dependencies-from-git-repositories).
	tag?:     string
	version?: #SemVerRequirement

	// Use the default features of the dependency.
	"default-features"?: bool

	// "default_features" is deprecated. Use "default-features" instead.
	default_features?: bool

	// List of features to activate in the dependency.
	features?: list.UniqueItems() & [...matchN(>=1, [=~"default", string])]

	// Mark the dependency as optional.
	//
	// Optional dependencies can be activated through features.
	optional?: true
	public?:   bool

	// Specifies the Cargo target to build for an artifact dependency.
	artifact?: matchN(>=1, [string, list.UniqueItems() & [...string]])

	// Whether to also build the dependency's library as a normal Rust lib
	// dependency. This field can only be specified when artifact is specified.
	lib?: bool

	// The platform target to build the artifact dependency for. This field can only
	// be specified when artifact is specified.
	target?: string

	// To specify a dependency from a registry other than [crates.io](https://crates.io), first the
	// registry must be configured in a `.cargo/config.toml` file. See the [registries
	// documentation](https://doc.rust-lang.org/cargo/reference/registries.html) for
	// more information. In the dependency, set the `registry` key
	// to the name of the registry to use.
	//
	// ```toml
	// [dependencies]
	// some-crate = { version = "1.0", registry = "my-registry" }
	// ```
	//
	// > **Note**: [crates.io](https://crates.io) does not allow packages to be published with
	// > dependencies on other registries.
	registry?:         string
	"registry-index"?: string
})

// Detailed Lint
#DetailedLint: {
	level?: #LintLevel

	// The priority that controls which lints or [lint
	// groups](https://doc.rust-lang.org/rustc/lints/groups.html) override other
	// lint groups. Lower (particularly negative) numbers have lower priority,
	// being overridden by higher numbers, and show up first on the command-line to
	// tools like rustc.
	priority?: int

	// A list of `cfg` expressions that this lint should check for.
	"check-cfg"?: [...string]
	...
}

// The format of `[dev-dependencies]` is equivalent to `[dependencies]`:
//
// ```toml
// [dev-dependencies]
// tempdir = "0.3"
// ```
//
// Dev-dependencies are not used when compiling
// a package for building, but are used for compiling tests, examples, and
// benchmarks.
//
// These dependencies are *not* propagated to other packages which depend on this
// package.
//
// You can also have target-specific development dependencies by using
// `dev-dependencies` in the target section header instead of `dependencies`. For
// example:
//
// ```toml
// [target.'cfg(unix)'.dev-dependencies]
// mio = "0.0.1"
// ```
//
// > **Note**: When a package is published, only dev-dependencies that specify a
// > `version` will be included in the published crate. For most use cases,
// > dev-dependencies are not needed when published, though some users (like OS
// > packagers) may want to run tests within a crate, so providing a `version` if
// > possible can still be beneficial.
#DevDependencyTable: [string]: #Dependency

// Documentation
//
//
// The `documentation` field specifies a URL to a website hosting the crate's
// documentation. If no URL is specified in the manifest file, [crates.io](https://crates.io) will
// automatically link your crate to the corresponding [docs.rs](https://docs.rs) page.
//
// ```toml
// [package]
// # ...
// documentation = "https://docs.rs/bitflags"
// ```
#Documentation: string

// Edition
//
// The `edition` key affects which edition your package is compiled with. Cargo
// will always generate packages via [`cargo
// new`](https://doc.rust-lang.org/cargo/commands/cargo-new.html) with the
// `edition` key set to the
// latest edition. Setting the `edition` key in `[package]` will affect all
// targets/crates in the package, including test suites, benchmarks, binaries,
// examples, etc.
#Edition: "2015" | "2018" | "2021" | "2024"

// Exclude
//
// You can explicitly specify that a set of file patterns should be ignored or
// included for the purposes of packaging. The patterns specified in the
// `exclude` field identify a set of files that are not included, and the
// patterns in `include` specify files that are explicitly included.
//
// The patterns should be [gitignore](https://git-scm.com/docs/gitignore)-style patterns. Briefly:
//
// - `foo` matches any file or directory with the name `foo` anywhere in the
// package. This is equivalent to the pattern `**/foo`.
// - `/foo` matches any file or directory with the name `foo` only in the root of
// the package.
// - `foo/` matches any *directory* with the name `foo` anywhere in the package.
// - Common glob patterns like `*`, `?`, and `[]` are supported:
// - `*` matches zero or more characters except `/`. For example, `*.html`
// matches any file or directory with the `.html` extension anywhere in the
// package.
// - `?` matches any character except `/`. For example, `foo?` matches `food`,
// but not `foo`.
// - `[]` allows for matching a range of characters. For example, `[ab]`
// matches either `a` or `b`. `[a-z]` matches letters a through z.
// - `**/` prefix matches in any directory. For example, `**/foo/bar` matches the
// file or directory `bar` anywhere that is directly under directory `foo`.
// - `/**` suffix matches everything inside. For example, `foo/**` matches all
// files inside directory `foo`, including all files in subdirectories below
// `foo`.
// - `/**/` matches zero or more directories. For example, `a/**/b` matches
// `a/b`, `a/x/b`, `a/x/y/b`, and so on.
// - `!` prefix negates a pattern. For example, a pattern of `src/**.rs` and
// `!foo.rs` would match all files with the `.rs` extension inside the `src`
// directory, except for any file named `foo.rs`.
//
// If git is being used for a package, the `exclude` field will be seeded with
// the `gitignore` settings from the repository.
//
// ```toml
// [package]
// # ...
// exclude = ["build/**/*.o", "doc/**/*.html"]
// ```
//
// ```toml
// [package]
// # ...
// include = ["src/**/*", "Cargo.toml"]
// ```
//
// The options are mutually exclusive: setting `include` will override an
// `exclude`. Note that `include` must be an exhaustive list of files as otherwise
// necessary source files may not be included. The package's `Cargo.toml` is
// automatically included.
//
// The include/exclude list is also used for change tracking in some situations.
// For targets built with `rustdoc`, it is used to determine the list of files to
// track to determine if the target should be rebuilt. If the package has a
// [build script](https://doc.rust-lang.org/cargo/reference/build-scripts.html)
// that does not emit any `rerun-if-*` directives, then the
// include/exclude list is used for tracking if the build script should be re-run
// if any of those files change.
#Exclude: list.UniqueItems() & [...#PackagePathPattern]

#HiddenDependencyTable: [string]: #Dependency

// Homepage
//
// The `homepage` field should be a URL to a site that is the home page for your
// package.
//
// ```toml
// [package]
// # ...
// homepage = "https://serde.rs/"
// ```
#Homepage: string

// You can explicitly specify that a set of file patterns should be ignored or
// included for the purposes of packaging. The patterns specified in the
// `exclude` field identify a set of files that are not included, and the
// patterns in `include` specify files that are explicitly included.
//
// The patterns should be [gitignore](https://git-scm.com/docs/gitignore)-style patterns. Briefly:
//
// - `foo` matches any file or directory with the name `foo` anywhere in the
// package. This is equivalent to the pattern `**/foo`.
// - `/foo` matches any file or directory with the name `foo` only in the root of
// the package.
// - `foo/` matches any *directory* with the name `foo` anywhere in the package.
// - Common glob patterns like `*`, `?`, and `[]` are supported:
// - `*` matches zero or more characters except `/`. For example, `*.html`
// matches any file or directory with the `.html` extension anywhere in the
// package.
// - `?` matches any character except `/`. For example, `foo?` matches `food`,
// but not `foo`.
// - `[]` allows for matching a range of characters. For example, `[ab]`
// matches either `a` or `b`. `[a-z]` matches letters a through z.
// - `**/` prefix matches in any directory. For example, `**/foo/bar` matches the
// file or directory `bar` anywhere that is directly under directory `foo`.
// - `/**` suffix matches everything inside. For example, `foo/**` matches all
// files inside directory `foo`, including all files in subdirectories below
// `foo`.
// - `/**/` matches zero or more directories. For example, `a/**/b` matches
// `a/b`, `a/x/b`, `a/x/y/b`, and so on.
// - `!` prefix negates a pattern. For example, a pattern of `src/**.rs` and
// `!foo.rs` would match all files with the `.rs` extension inside the `src`
// directory, except for any file named `foo.rs`.
//
// If git is being used for a package, the `exclude` field will be seeded with
// the `gitignore` settings from the repository.
//
// ```toml
// [package]
// # ...
// exclude = ["build/**/*.o", "doc/**/*.html"]
// ```
//
// ```toml
// [package]
// # ...
// include = ["src/**/*", "Cargo.toml"]
// ```
//
// The options are mutually exclusive: setting `include` will override an
// `exclude`. Note that `include` must be an exhaustive list of files as otherwise
// necessary source files may not be included. The package's `Cargo.toml` is
// automatically included.
//
// The include/exclude list is also used for change tracking in some situations.
// For targets built with `rustdoc`, it is used to determine the list of files to
// track to determine if the target should be rebuilt. If the package has a
// [build script](https://doc.rust-lang.org/cargo/reference/build-scripts.html)
// that does not emit any `rerun-if-*` directives, then the
// include/exclude list is used for tracking if the build script should be re-run
// if any of those files change.
#Include: list.UniqueItems() & [...#PackagePathPattern]

// The `incremental` setting controls the [`-C incremental`
// flag](https://doc.rust-lang.org/rustc/codegen-options/index.html#incremental)
// which controls
// whether or not incremental compilation is enabled. Incremental compilation
// causes `rustc` to to save additional information to disk which will be reused
// when recompiling the crate, improving re-compile times. The additional
// information is stored in the `target` directory.
//
// The valid options are:
//
// * `true`: enabled
// * `false`: disabled
//
// Incremental compilation is only used for workspace members and "path"
// dependencies.
//
// The incremental value can be overridden globally with the `CARGO_INCREMENTAL`
// [environment
// variable](https://doc.rust-lang.org/cargo/reference/environment-variables.html)
// or the
// [`build.incremental`](https://doc.rust-lang.org/cargo/reference/config.html#buildincremental)
// config variable.
#Incremental: bool

// Inherits
//
// In addition to the built-in profiles, additional custom profiles can be defined.
#Inherits: string

// Keywords
//
// The `keywords` field is an array of strings that describe this package. This
// can help when searching for the package on a registry, and you may choose any
// words that would help someone find this crate.
//
// ```toml
// [package]
// # ...
// keywords = ["gamedev", "graphics"]
// ```
//
// > **Note**: [crates.io](https://crates.io) has a maximum of 5 keywords. Each keyword must be
// > ASCII text, start with a letter, and only contain letters, numbers, `_` or
// > `-`, and have at most 20 characters.
#Keywords: list.UniqueItems() & [...string]

// License
//
// The `license` field contains the name of the software license that the package
// is released under.
//
// [crates.io](https://crates.io/) interprets the `license` field as an [SPDX 2.1 license
// expression](https://spdx.org/spdx-specification-21-web-version#h.jxpfx0ykyb60).
// The name must be a known license
// from the [SPDX license list
// 3.6](https://github.com/spdx/license-list-data/tree/v3.6). Parentheses are
// not
// currently supported. See the [SPDX site](https://spdx.org/license-list) for more information.
//
// SPDX license expressions support AND and OR operators to combine multiple
// licenses.
//
// ```toml
// [package]
// # ...
// license = "MIT OR Apache-2.0"
// ```
//
// Using `OR` indicates the user may choose either license. Using `AND` indicates
// the user must comply with both licenses simultaneously. The `WITH` operator
// indicates a license with a special exception. Some examples:
//
// * `MIT OR Apache-2.0`
// * `LGPL-2.1 AND MIT AND BSD-2-Clause`
// * `GPL-2.0+ WITH Bison-exception-2.2`
//
// If a package is using a nonstandard license, then the `license-file` field may
// be specified in lieu of the `license` field.
#License: string

// LicenseFile
//
// The `license-file` field contains the path to a file
// containing the text of the license (relative to this `Cargo.toml`).
//
// ```toml
// [package]
// # ...
// license-file = "LICENSE.txt"
// ```
//
// > **Note**: [crates.io](https://crates.io) requires either `license` or `license-file` to be set.
#LicenseFile: string

// Lint
#Lint: matchN(>=1, [#LintLevel, #DetailedLint])

// Lint Level
//
// Specify the [lint level](https://doc.rust-lang.org/rustc/lints/levels.html)
// for a lint or lint group.
#LintLevel: "forbid" | "deny" | "warn" | "allow"

#Lints: {
	rust?:    #ext0
	rustdoc?: #ext1
	clippy?:  #ext2
	cargo?:   #ext3
	{[!~"^(rust|rustdoc|clippy|cargo)$"]: [string]: #Lint}
}

// Lto
//
// The `lto` setting controls the [`-C lto`
// flag](https://doc.rust-lang.org/rustc/codegen-options/index.html#lto) which
// controls LLVM's [link time
// optimizations](https://llvm.org/docs/LinkTimeOptimization.html). LTO can
// produce better optimized code, using
// whole-program analysis, at the cost of longer linking time.
//
// See also the [`-C
// linker-plugin-lto`](https://doc.rust-lang.org/rustc/codegen-options/index.html#linker-plugin-lto)
// `rustc` flag for cross-language LTO.
#Lto: matchN(1, ["fat" | "thin" | "off", bool])

// Meta Build
#MetaBuild: list.UniqueItems() & [...string]

// Optimization Level
//
// The `opt-level` setting controls the [`-C opt-level`
// flag](https://doc.rust-lang.org/rustc/codegen-options/index.html#opt-level)
// which controls the level
// of optimization. Higher optimization levels may produce faster runtime code at
// the expense of longer compiler times. Higher levels may also change and
// rearrange the compiled code which may make it harder to use with a debugger.
//
// It is recommended to experiment with different levels to find the right
// balance for your project. There may be surprising results, such as level `3`
// being slower than `2`, or the `"s"` and `"z"` levels not being necessarily
// smaller. You may also want to reevaluate your settings over time as newer
// versions of `rustc` changes optimization behavior.
//
// See also [Profile Guided
// Optimization](https://doc.rust-lang.org/rustc/profile-guided-optimization.html)
// for more advanced optimization
// techniques.
#OptLevel: matchN(1, ["s" | "z", (==0 | ==1 | ==2 | ==3) & int])

// The `overflow-checks` setting controls the [`-C overflow-checks`
// flag](https://doc.rust-lang.org/rustc/codegen-options/index.html#overflow-checks)
// which
// controls the behavior of [runtime integer
// overflow](https://doc.rust-lang.org/reference/expressions/operator-expr.html#overflow).
// When overflow-checks are
// enabled, a panic will occur on overflow.
#OverflowChecks: bool

// Package
//
// The only field required by Cargo is
// [`name`](https://doc.rust-lang.org/cargo/reference/manifest.html#the-name-field).
// If publishing to a registry, the registry may
// require additional fields. See the notes below and [the publishing
// chapter](https://doc.rust-lang.org/cargo/reference/publishing.html) for
// requirements for publishing to [crates.io](https://crates.io/).
#Package: close({
	// The package name is an identifier used to refer to the package. It is used
	// when listed as a dependency in another package, and as the default name of
	// inferred lib and bin targets.
	//
	// The name must use only
	// [alphanumeric](https://doc.rust-lang.org/std/primitive.char.html#method.is_alphanumeric)
	// characters or `-` or `_`, and cannot be empty.
	// Note that [`cargo
	// new`](https://doc.rust-lang.org/cargo/commands/cargo-new.html) and [`cargo
	// init`](https://doc.rust-lang.org/cargo/commands/cargo-init.html) impose some
	// additional restrictions on
	// the package name, such as enforcing that it is a valid Rust identifier and not
	// a keyword. [crates.io](https://crates.io) imposes even more restrictions, such as
	// enforcing only ASCII characters, not a reserved name, not a special Windows
	// name such as "nul", is not too long, etc.
	name!: string

	// Semantic Version
	//
	// Cargo bakes in the concept of [Semantic Versioning](https://semver.org/), so
	// make sure you follow some basic rules:
	//
	// * Before you reach 1.0.0, anything goes, but if you make breaking changes,
	// increment the minor version. In Rust, breaking changes include adding fields to
	// structs or variants to enums.
	// * After 1.0.0, only make breaking changes when you increment the major version.
	// Don't break the build.
	// * After 1.0.0, don't add any new public API (no new `pub` anything) in patch-level
	// versions. Always increment the minor version if you add any new `pub` structs,
	// traits, fields, types, functions, methods or anything else.
	// * Use version numbers with three numeric parts such as 1.0.0 rather than 1.0.
	version?: matchN(>=1, [#SemVer, #WorkspaceInheritance])

	// Authors
	//
	// The `authors` field lists people or organizations that are considered the
	// "authors" of the package. The exact meaning is open to interpretation — it may
	// list the original or primary authors, current maintainers, or owners of the
	// package. These names will be listed on the crate's page on
	// [crates.io](https://crates.io). An optional email address may be included within angled
	// brackets at the end of each author.
	//
	// > **Note**: This field is deprecated.
	authors?: matchN(>=1, [#Authors, #WorkspaceInheritance])

	// Edition
	//
	// The `edition` key affects which edition your package is compiled with. Cargo
	// will always generate packages via [`cargo
	// new`](https://doc.rust-lang.org/cargo/commands/cargo-new.html) with the
	// `edition` key set to the
	// latest edition. Setting the `edition` key in `[package]` will affect all
	// targets/crates in the package, including test suites, benchmarks, binaries,
	// examples, etc.
	edition?: matchN(>=1, [#Edition, #WorkspaceInheritance])

	// RustVersion
	//
	// The `rust-version` field is an optional key that tells cargo what version of the
	// Rust language and compiler your package can be compiled with. If the currently
	// selected version of the Rust compiler is older than the stated version, cargo
	// will exit with an error, telling the user what version is required.
	//
	// The first version of Cargo that supports this field was released with Rust 1.56.0.
	// In older releases, the field will be ignored, and Cargo will display a warning.
	//
	// ```toml
	// [package]
	// # ...
	// rust-version = "1.56"
	// ```
	//
	// The Rust version must be a bare version number with two or three components; it
	// cannot include semver operators or pre-release identifiers. Compiler pre-release
	// identifiers such as -nightly will be ignored while checking the Rust version.
	// The `rust-version` must be equal to or newer than the version that first
	// introduced the configured `edition`.
	//
	// The `rust-version` may be ignored using the `--ignore-rust-version` option.
	//
	// Setting the `rust-version` key in `[package]` will affect all targets/crates in
	// the package, including test suites, benchmarks, binaries, examples, etc.
	"rust-version"?: matchN(>=1, [#RustVersion, #WorkspaceInheritance])

	// Description
	//
	// The description is a short blurb about the package. [crates.io](https://crates.io) will display
	// this with your package. This should be plain text (not Markdown).
	//
	// ```toml
	// [package]
	// # ...
	// description = "A short description of my package"
	// ```
	//
	// > **Note**: [crates.io](https://crates.io) requires the `description` to be set.
	description?: matchN(>=1, [#Description, #WorkspaceInheritance])

	// Documentation
	//
	//
	// The `documentation` field specifies a URL to a website hosting the crate's
	// documentation. If no URL is specified in the manifest file, [crates.io](https://crates.io) will
	// automatically link your crate to the corresponding [docs.rs](https://docs.rs) page.
	//
	// ```toml
	// [package]
	// # ...
	// documentation = "https://docs.rs/bitflags"
	// ```
	documentation?: matchN(>=1, [#Documentation, #WorkspaceInheritance])

	// Readme
	//
	// The `readme` field should be the path to a file in the package root (relative
	// to this `Cargo.toml`) that contains general information about the package.
	// This file will be transferred to the registry when you publish. [crates.io](https://crates.io)
	// will interpret it as Markdown and render it on the crate's page.
	//
	// ```toml
	// [package]
	// # ...
	// readme = "README.md"
	// ```
	//
	// If no value is specified for this field, and a file named `README.md`,
	// `README.txt` or `README` exists in the package root, then the name of that
	// file will be used. You can suppress this behavior by setting this field to
	// `false`. If the field is set to `true`, a default value of `README.md` will
	// be assumed.
	readme?: matchN(>=1, [#Readme, #WorkspaceInheritance])

	// Homepage
	//
	// The `homepage` field should be a URL to a site that is the home page for your
	// package.
	//
	// ```toml
	// [package]
	// # ...
	// homepage = "https://serde.rs/"
	// ```
	homepage?: matchN(>=1, [#Homepage, #WorkspaceInheritance])

	// Repository
	//
	// The `repository` field should be a URL to the source repository for your
	// package.
	//
	// ```toml
	// [package]
	// # ...
	// repository = "https://github.com/rust-lang/cargo/"
	// ```
	repository?: matchN(>=1, [#Repository, #WorkspaceInheritance])

	// License
	//
	// The `license` field contains the name of the software license that the package
	// is released under.
	//
	// [crates.io](https://crates.io/) interprets the `license` field as an [SPDX 2.1 license
	// expression](https://spdx.org/spdx-specification-21-web-version#h.jxpfx0ykyb60).
	// The name must be a known license
	// from the [SPDX license list
	// 3.6](https://github.com/spdx/license-list-data/tree/v3.6). Parentheses are
	// not
	// currently supported. See the [SPDX site](https://spdx.org/license-list) for more information.
	//
	// SPDX license expressions support AND and OR operators to combine multiple
	// licenses.
	//
	// ```toml
	// [package]
	// # ...
	// license = "MIT OR Apache-2.0"
	// ```
	//
	// Using `OR` indicates the user may choose either license. Using `AND` indicates
	// the user must comply with both licenses simultaneously. The `WITH` operator
	// indicates a license with a special exception. Some examples:
	//
	// * `MIT OR Apache-2.0`
	// * `LGPL-2.1 AND MIT AND BSD-2-Clause`
	// * `GPL-2.0+ WITH Bison-exception-2.2`
	//
	// If a package is using a nonstandard license, then the `license-file` field may
	// be specified in lieu of the `license` field.
	license?: matchN(>=1, [#License, #WorkspaceInheritance])

	// LicenseFile
	//
	// The `license-file` field contains the path to a file
	// containing the text of the license (relative to this `Cargo.toml`).
	//
	// ```toml
	// [package]
	// # ...
	// license-file = "LICENSE.txt"
	// ```
	//
	// > **Note**: [crates.io](https://crates.io) requires either `license` or `license-file` to be set.
	"license-file"?: matchN(>=1, [#LicenseFile, #WorkspaceInheritance])

	// Keywords
	//
	// The `keywords` field is an array of strings that describe this package. This
	// can help when searching for the package on a registry, and you may choose any
	// words that would help someone find this crate.
	//
	// ```toml
	// [package]
	// # ...
	// keywords = ["gamedev", "graphics"]
	// ```
	//
	// > **Note**: [crates.io](https://crates.io) has a maximum of 5 keywords. Each keyword must be
	// > ASCII text, start with a letter, and only contain letters, numbers, `_` or
	// > `-`, and have at most 20 characters.
	keywords?: matchN(>=1, [#Keywords, #WorkspaceInheritance])

	// Categories
	//
	// The `categories` field is an array of strings of the categories this package
	// belongs to.
	//
	// ```toml
	// categories = ["command-line-utilities", "development-tools::cargo-plugins"]
	// ```
	//
	// > **Note**: [crates.io](https://crates.io) has a maximum of 5 categories. Each category should
	// > match one of the strings available at https://crates.io/category_slugs, and
	// > must match exactly.
	categories?: matchN(>=1, [#Categories, #WorkspaceInheritance])

	// The `workspace` field can be used to configure the workspace that this package
	// will be a member of. If not specified this will be inferred as the first
	// `Cargo.toml` with `[workspace]` upwards in the filesystem. Setting this is
	// useful if the member is not inside a subdirectory of the workspace root.
	//
	// ```toml
	// [package]
	// # ...
	// workspace = "path/to/workspace/root"
	// ```
	//
	// This field cannot be specified if the manifest already has a `[workspace]`
	// table defined. That is, a crate cannot both be a root crate in a workspace
	// (contain `[workspace]`) and also be a member crate of another workspace
	// (contain `package.workspace`).
	//
	// For more information, see the [workspaces
	// chapter](https://doc.rust-lang.org/cargo/reference/workspaces.html).
	workspace?: string
	build?:     #Build

	// The `links` field specifies the name of a native library that is being linked
	// to. More information can be found in the
	// [`links`](https://doc.rust-lang.org/cargo/reference/build-scripts.html#the-links-manifest-key)
	// section of the build
	// script guide.
	//
	// ```toml
	// [package]
	// # ...
	// links = "foo"
	// ```
	links?: string

	// Exclude
	//
	// You can explicitly specify that a set of file patterns should be ignored or
	// included for the purposes of packaging. The patterns specified in the
	// `exclude` field identify a set of files that are not included, and the
	// patterns in `include` specify files that are explicitly included.
	//
	// The patterns should be [gitignore](https://git-scm.com/docs/gitignore)-style patterns. Briefly:
	//
	// - `foo` matches any file or directory with the name `foo` anywhere in the
	// package. This is equivalent to the pattern `**/foo`.
	// - `/foo` matches any file or directory with the name `foo` only in the root of
	// the package.
	// - `foo/` matches any *directory* with the name `foo` anywhere in the package.
	// - Common glob patterns like `*`, `?`, and `[]` are supported:
	// - `*` matches zero or more characters except `/`. For example, `*.html`
	// matches any file or directory with the `.html` extension anywhere in the
	// package.
	// - `?` matches any character except `/`. For example, `foo?` matches `food`,
	// but not `foo`.
	// - `[]` allows for matching a range of characters. For example, `[ab]`
	// matches either `a` or `b`. `[a-z]` matches letters a through z.
	// - `**/` prefix matches in any directory. For example, `**/foo/bar` matches the
	// file or directory `bar` anywhere that is directly under directory `foo`.
	// - `/**` suffix matches everything inside. For example, `foo/**` matches all
	// files inside directory `foo`, including all files in subdirectories below
	// `foo`.
	// - `/**/` matches zero or more directories. For example, `a/**/b` matches
	// `a/b`, `a/x/b`, `a/x/y/b`, and so on.
	// - `!` prefix negates a pattern. For example, a pattern of `src/**.rs` and
	// `!foo.rs` would match all files with the `.rs` extension inside the `src`
	// directory, except for any file named `foo.rs`.
	//
	// If git is being used for a package, the `exclude` field will be seeded with
	// the `gitignore` settings from the repository.
	//
	// ```toml
	// [package]
	// # ...
	// exclude = ["build/**/*.o", "doc/**/*.html"]
	// ```
	//
	// ```toml
	// [package]
	// # ...
	// include = ["src/**/*", "Cargo.toml"]
	// ```
	//
	// The options are mutually exclusive: setting `include` will override an
	// `exclude`. Note that `include` must be an exhaustive list of files as otherwise
	// necessary source files may not be included. The package's `Cargo.toml` is
	// automatically included.
	//
	// The include/exclude list is also used for change tracking in some situations.
	// For targets built with `rustdoc`, it is used to determine the list of files to
	// track to determine if the target should be rebuilt. If the package has a
	// [build script](https://doc.rust-lang.org/cargo/reference/build-scripts.html)
	// that does not emit any `rerun-if-*` directives, then the
	// include/exclude list is used for tracking if the build script should be re-run
	// if any of those files change.
	exclude?: matchN(>=1, [#Exclude, #WorkspaceInheritance])

	// You can explicitly specify that a set of file patterns should be ignored or
	// included for the purposes of packaging. The patterns specified in the
	// `exclude` field identify a set of files that are not included, and the
	// patterns in `include` specify files that are explicitly included.
	//
	// The patterns should be [gitignore](https://git-scm.com/docs/gitignore)-style patterns. Briefly:
	//
	// - `foo` matches any file or directory with the name `foo` anywhere in the
	// package. This is equivalent to the pattern `**/foo`.
	// - `/foo` matches any file or directory with the name `foo` only in the root of
	// the package.
	// - `foo/` matches any *directory* with the name `foo` anywhere in the package.
	// - Common glob patterns like `*`, `?`, and `[]` are supported:
	// - `*` matches zero or more characters except `/`. For example, `*.html`
	// matches any file or directory with the `.html` extension anywhere in the
	// package.
	// - `?` matches any character except `/`. For example, `foo?` matches `food`,
	// but not `foo`.
	// - `[]` allows for matching a range of characters. For example, `[ab]`
	// matches either `a` or `b`. `[a-z]` matches letters a through z.
	// - `**/` prefix matches in any directory. For example, `**/foo/bar` matches the
	// file or directory `bar` anywhere that is directly under directory `foo`.
	// - `/**` suffix matches everything inside. For example, `foo/**` matches all
	// files inside directory `foo`, including all files in subdirectories below
	// `foo`.
	// - `/**/` matches zero or more directories. For example, `a/**/b` matches
	// `a/b`, `a/x/b`, `a/x/y/b`, and so on.
	// - `!` prefix negates a pattern. For example, a pattern of `src/**.rs` and
	// `!foo.rs` would match all files with the `.rs` extension inside the `src`
	// directory, except for any file named `foo.rs`.
	//
	// If git is being used for a package, the `exclude` field will be seeded with
	// the `gitignore` settings from the repository.
	//
	// ```toml
	// [package]
	// # ...
	// exclude = ["build/**/*.o", "doc/**/*.html"]
	// ```
	//
	// ```toml
	// [package]
	// # ...
	// include = ["src/**/*", "Cargo.toml"]
	// ```
	//
	// The options are mutually exclusive: setting `include` will override an
	// `exclude`. Note that `include` must be an exhaustive list of files as otherwise
	// necessary source files may not be included. The package's `Cargo.toml` is
	// automatically included.
	//
	// The include/exclude list is also used for change tracking in some situations.
	// For targets built with `rustdoc`, it is used to determine the list of files to
	// track to determine if the target should be rebuilt. If the package has a
	// [build script](https://doc.rust-lang.org/cargo/reference/build-scripts.html)
	// that does not emit any `rerun-if-*` directives, then the
	// include/exclude list is used for tracking if the build script should be re-run
	// if any of those files change.
	include?: matchN(>=1, [#Include, #WorkspaceInheritance])

	// Publish
	//
	// The `publish` field can be used to prevent a package from being published to
	// a package registry (like *crates.io*) by mistake, for instance to keep a
	// package
	// private in a company.
	//
	// ```toml
	// [package]
	// # ...
	// publish = false
	// ```
	//
	// The value may also be an array of strings which are registry names that are
	// allowed to be published to.
	//
	// ```toml
	// [package]
	// # ...
	// publish = ["some-registry-name"]
	// ```
	publish?: matchN(>=1, [#Publish, #WorkspaceInheritance])

	// Cargo by default will warn about unused keys in `Cargo.toml` to assist in
	// detecting typos and such. The `package.metadata` table, however, is completely
	// ignored by Cargo and will not be warned about. This section can be used for
	// tools which would like to store package configuration in `Cargo.toml`. For
	// example:
	//
	// ```toml
	// [package]
	// name = "..."
	// # ...
	//
	// # Metadata used when generating an Android APK, for example.
	// [package.metadata.android]
	// package-name = "my-awesome-android-app"
	// assets = "path/to/static"
	// ```
	metadata?: {
		playdate?: #PlaydateMetadata
		quikrun?:  #ext4
		...
	}

	// The `default-run` field in the `[package]` section of the manifest can be used
	// to specify a default binary picked by [`cargo
	// run`](https://doc.rust-lang.org/cargo/commands/cargo-run.html). For example,
	// when there is
	// both `src/bin/a.rs` and `src/bin/b.rs`:
	//
	// ```toml
	// [package]
	// default-run = "a"
	// ```
	"default-run"?: string

	// Disable automatic discovery of `lib` targets.
	//
	// Disabling automatic discovery should only be needed for specialized
	// situations. For example, if you have a library where you want a *module* named
	// `bin`, this would present a problem because Cargo would usually attempt to
	// compile anything in the `bin` directory as an executable. Here is a sample
	// layout of this scenario:
	//
	// ```
	// ├── Cargo.toml
	// └── src
	// ├── lib.rs
	// └── bin
	// └── mod.rs
	// ```
	autolib?: bool

	// Disable automatic discovery of `bin` targets.
	//
	// Disabling automatic discovery should only be needed for specialized
	// situations. For example, if you have a library where you want a *module* named
	// `bin`, this would present a problem because Cargo would usually attempt to
	// compile anything in the `bin` directory as an executable. Here is a sample
	// layout of this scenario:
	//
	// ```
	// ├── Cargo.toml
	// └── src
	// ├── lib.rs
	// └── bin
	// └── mod.rs
	// ```
	//
	// To prevent Cargo from inferring `src/bin/mod.rs` as an executable, set
	// this to `false` to disable auto-discovery.
	autobins?: bool

	// Disable automatic discovery of `example` targets.
	//
	// Disabling automatic discovery should only be needed for specialized
	// situations. For example, if you have a library where you want a *module* named
	// `bin`, this would present a problem because Cargo would usually attempt to
	// compile anything in the `bin` directory as an executable. Here is a sample
	// layout of this scenario:
	//
	// ```
	// ├── Cargo.toml
	// └── src
	// ├── lib.rs
	// └── bin
	// └── mod.rs
	// ```
	autoexamples?: bool

	// Disable automatic discovery of `test` targets.
	//
	// Disabling automatic discovery should only be needed for specialized
	// situations. For example, if you have a library where you want a *module* named
	// `bin`, this would present a problem because Cargo would usually attempt to
	// compile anything in the `bin` directory as an executable. Here is a sample
	// layout of this scenario:
	//
	// ```
	// ├── Cargo.toml
	// └── src
	// ├── lib.rs
	// └── bin
	// └── mod.rs
	// ```
	autotests?: bool

	// Disable automatic discovery of `bench` targets.
	//
	// Disabling automatic discovery should only be needed for specialized
	// situations. For example, if you have a library where you want a *module* named
	// `bin`, this would present a problem because Cargo would usually attempt to
	// compile anything in the `bin` directory as an executable. Here is a sample
	// layout of this scenario:
	//
	// ```
	// ├── Cargo.toml
	// └── src
	// ├── lib.rs
	// └── bin
	// └── mod.rs
	// ```
	autobenches?: bool
	resolver?:    #Resolver

	// Sets whether the current package is a teapot or something else that is not
	// capable of brewing tea.
	"im-a-teapot"?:         bool
	metabuild?:             #MetaBuild
	"namespaced-features"?: bool
	"publish-lockfile"?:    bool
})

// You can explicitly specify that a set of file patterns should be ignored or
// included for the purposes of packaging. The patterns specified in the
// `exclude` field identify a set of files that are not included, and the
// patterns in `include` specify files that are explicitly included.
//
// The patterns should be [gitignore](https://git-scm.com/docs/gitignore)-style patterns. Briefly:
//
// - `foo` matches any file or directory with the name `foo` anywhere in the
// package. This is equivalent to the pattern `**/foo`.
// - `/foo` matches any file or directory with the name `foo` only in the root of
// the package.
// - `foo/` matches any *directory* with the name `foo` anywhere in the package.
// - Common glob patterns like `*`, `?`, and `[]` are supported:
// - `*` matches zero or more characters except `/`. For example, `*.html`
// matches any file or directory with the `.html` extension anywhere in the
// package.
// - `?` matches any character except `/`. For example, `foo?` matches `food`,
// but not `foo`.
// - `[]` allows for matching a range of characters. For example, `[ab]`
// matches either `a` or `b`. `[a-z]` matches letters a through z.
// - `**/` prefix matches in any directory. For example, `**/foo/bar` matches the
// file or directory `bar` anywhere that is directly under directory `foo`.
// - `/**` suffix matches everything inside. For example, `foo/**` matches all
// files inside directory `foo`, including all files in subdirectories below
// `foo`.
// - `/**/` matches zero or more directories. For example, `a/**/b` matches
// `a/b`, `a/x/b`, `a/x/y/b`, and so on.
// - `!` prefix negates a pattern. For example, a pattern of `src/**.rs` and
// `!foo.rs` would match all files with the `.rs` extension inside the `src`
// directory, except for any file named `foo.rs`.
//
// If git is being used for a package, the `exclude` field will be seeded with
// the `gitignore` settings from the repository.
//
// ```toml
// [package]
// # ...
// exclude = ["build/**/*.o", "doc/**/*.html"]
// ```
//
// ```toml
// [package]
// # ...
// include = ["src/**/*", "Cargo.toml"]
// ```
//
// The options are mutually exclusive: setting `include` will override an
// `exclude`. Note that `include` must be an exhaustive list of files as otherwise
// necessary source files may not be included. The package's `Cargo.toml` is
// automatically included.
//
// The include/exclude list is also used for change tracking in some situations.
// For targets built with `rustdoc`, it is used to determine the list of files to
// track to determine if the target should be rebuilt. If the package has a
// [build script](https://doc.rust-lang.org/cargo/reference/build-scripts.html)
// that does not emit any `rerun-if-*` directives, then the
// include/exclude list is used for tracking if the build script should be re-run
// if any of those files change.
#PackagePathPattern: string

// Panic
//
// The `panic` setting controls the [`-C panic`
// flag](https://doc.rust-lang.org/rustc/codegen-options/index.html#panic)
// which controls which panic
// strategy to use.
//
// When set to `"unwind"`, the actual value depends on the default of the target
// platform. For example, the NVPTX platform does not support unwinding, so it
// always uses `"abort"`.
//
// Tests, benchmarks, build scripts, and proc macros ignore the `panic` setting.
// The `rustc` test harness currently requires `unwind` behavior. See the
// [`panic-abort-tests`](https://doc.rust-lang.org/cargo/reference/unstable.html#panic-abort-tests)
// unstable flag which enables `abort` behavior.
//
// Additionally, when using the `abort` strategy and building a test, all of the
// dependencies will also be forced to built with the `unwind` strategy.
#Panic: "unwind" | "abort" | "immediate-abort"

// Platform
#Platform: {
	dependencies?:         #DependencyTable
	"dev-dependencies"?:   #DevDependencyTable
	dev_dependencies?:     #HiddenDependencyTable
	"build-dependencies"?: #BuildDependencyTable
	build_dependencies?:   #HiddenDependencyTable
	...
}

// Playdate Package Metadata
//
// Metadata and build configuration.
#PlaydateMetadata: close({
	// A unique identifier for your game, in reverse DNS notation.
	"bundle-id"!: string

	// A game version number, formatted any way you wish, that is displayed to
	// players. It is not used to compute when updates should occur.
	name?:        string
	author?:      string
	description?: string
	version?:     string

	// A monotonically-increasing integer value used to indicate a unique version of
	// your game. This can be set using an automated build process like Continuous
	// Integration to avoid having to set the value by hand.
	//
	// For sideloaded games, buildNumber is required and is used to determine when a
	// newer version is available to download.
	"build-number"?: int & >0

	// A directory of images that will be used by the launcher.
	//
	// More in [official documentation](https://sdk.play.date/#pdxinfo).
	"image-path"?: string

	// Should point to the path of a short audio file to be played as the game
	// launch animation is taking place.
	//
	// More in [official documentation](https://sdk.play.date/#pdxinfo).
	"launch-sound-path"?: string

	// Optional. A content warning that displays when the user launches your game
	// for the first time. The user will have the option of backing out and not
	// launching your game if they choose.
	"content-warning"?: string

	// Optional. A second content warning that displays on a second screen when the
	// user launches your game for the first time. The user will have the option of
	// backing out and not launching your game if they choose.
	//
	// Note: `content-warning2` will only display if a `content-warning` attribute is also specified.
	//
	// The string displayed on the content warning screen can only be so long before
	// it will be truncated with an "…" character. Be sure to keep this in mind
	// when designing your `content-warning` and `content-warning2` text.
	"content-warning2"?: string
	assets?:             #PlaydateMetadataAssets
	"dev-assets"?:       #PlaydateMetadataAssets
	options?:            #PlaydateMetadataOptions
	support?:            {...}
})

#PlaydateMetadataAssets: matchN(>=1, [#PlaydateMetadataAssetsMap, #PlaydateMetadataAssetsArray])

// Assets list
//
// List of paths to include.
#PlaydateMetadataAssetsArray: list.UniqueItems() & [...string]

// Assets rules
//
// Rules used to resolve paths to include.
#PlaydateMetadataAssetsMap: {
	options?: #PlaydateMetadataAssetsOptions
	{[!~"^(options)$"]: matchN(>=1, [string, bool])}
}

// Assets Configuration
//
// Options for assets paths resolution and how to build assets collection
#PlaydateMetadataAssetsOptions: close({
	// Allow overwriting existing files.
	overwrite?:         bool
	"follow-symlinks"?: bool
	method?:            "copy" | "link"

	// Allow build assets for dependencies.
	dependencies?: bool
})

// Configuration
//
// Package build options.
#PlaydateMetadataOptions: {
	assets?: #PlaydateMetadataAssetsOptions
	...
}

// Profile
#Profile: {
	inherits?:           #Inherits
	"opt-level"?:        #OptLevel
	debug?:              #DebugLevel
	"split-debuginfo"?:  #SplitDebuginfo
	strip?:              #Strip
	"debug-assertions"?: #DebugAssertions
	"overflow-checks"?:  #OverflowChecks
	lto?:                #Lto
	panic?:              #Panic
	incremental?:        #Incremental
	"codegen-units"?:    #CodegenUnits
	rpath?:              #Rpath
	package?:            #ProfilePackageOverrides
	"dir-name"?:         string
	...
}

// Package-specific overrides.
//
// The package name is a [Package ID
// Spec](https://doc.rust-lang.org/cargo/reference/pkgid-spec.html), so you can
// target individual versions of a package with syntax such as `[profile.dev.package."foo:2.1.0"]`.
#ProfilePackageOverrides: [string]: #Profile

// Profile with Build Override
#ProfileWithBuildOverride: {
	inherits?:           #Inherits
	"opt-level"?:        #OptLevel
	debug?:              #DebugLevel
	"split-debuginfo"?:  #SplitDebuginfo
	strip?:              #Strip
	"debug-assertions"?: #DebugAssertions
	"overflow-checks"?:  #OverflowChecks
	lto?:                #Lto
	panic?:              #Panic
	incremental?:        #Incremental
	"codegen-units"?:    #CodegenUnits
	rpath?:              #Rpath
	package?:            #ProfilePackageOverrides
	"build-override"?:   #Profile
	...
}

// Profiles
//
// Profiles provide a way to alter the compiler settings, influencing things
// like optimizations and debugging symbols.
//
// Cargo has 4 built-in profiles: dev, release, test, and bench. It
// automatically chooses the profile based on which command is being run, the
// package and target that is being built, and command-line flags like
// --release.
#Profiles: {
	bench?:   #ProfileWithBuildOverride
	dev?:     #ProfileWithBuildOverride
	release?: #ProfileWithBuildOverride
	test?:    #ProfileWithBuildOverride
	{[!~"^(bench|dev|release|test)$"]: #ProfileWithBuildOverride}
}

// Publish
//
// The `publish` field can be used to prevent a package from being published to
// a package registry (like *crates.io*) by mistake, for instance to keep a
// package
// private in a company.
//
// ```toml
// [package]
// # ...
// publish = false
// ```
//
// The value may also be an array of strings which are registry names that are
// allowed to be published to.
//
// ```toml
// [package]
// # ...
// publish = ["some-registry-name"]
// ```
#Publish: matchN(>=1, [bool, list.UniqueItems() & [...string]])

// Readme
//
// The `readme` field should be the path to a file in the package root (relative
// to this `Cargo.toml`) that contains general information about the package.
// This file will be transferred to the registry when you publish. [crates.io](https://crates.io)
// will interpret it as Markdown and render it on the crate's page.
//
// ```toml
// [package]
// # ...
// readme = "README.md"
// ```
//
// If no value is specified for this field, and a file named `README.md`,
// `README.txt` or `README` exists in the package root, then the name of that
// file will be used. You can suppress this behavior by setting this field to
// `false`. If the field is set to `true`, a default value of `README.md` will
// be assumed.
#Readme: matchN(>=1, [string, bool])

// Repository
//
// The `repository` field should be a URL to the source repository for your
// package.
//
// ```toml
// [package]
// # ...
// repository = "https://github.com/rust-lang/cargo/"
// ```
#Repository: string

// Resolver
//
// A different feature resolver algorithm can be used by specifying the resolver
// version in `Cargo.toml` like this:
//
// [package]
// name = "my-package"
// version = "1.0.0"
// resolver = "2"
//
// The version "1" resolver is the original resolver that shipped with Cargo up
// to version 1.50. The default is "2" if the root package specifies edition =
// "2021" or a newer edition. Otherwise the default is "1".
//
// The version "2" resolver introduces changes in feature unification. See the
// features chapter for more details.
//
// The resolver is a global option that affects the entire workspace. The
// resolver version in dependencies is ignored, only the value in the top-level
// package will be used. If using a virtual workspace, the version should be
// specified in the [workspace] table, for example:
//
// [workspace]
// members = ["member1", "member2"]
// resolver = "2"
#Resolver: "1" | "2" | "3"

// The `rpath` setting controls the [`-C rpath`
// flag](https://doc.rust-lang.org/rustc/codegen-options/index.html#rpath)
// which controls
// whether or not [`rpath`](https://en.wikipedia.org/wiki/Rpath) is enabled.
#Rpath: bool

// RustVersion
//
// The `rust-version` field is an optional key that tells cargo what version of the
// Rust language and compiler your package can be compiled with. If the currently
// selected version of the Rust compiler is older than the stated version, cargo
// will exit with an error, telling the user what version is required.
//
// The first version of Cargo that supports this field was released with Rust 1.56.0.
// In older releases, the field will be ignored, and Cargo will display a warning.
//
// ```toml
// [package]
// # ...
// rust-version = "1.56"
// ```
//
// The Rust version must be a bare version number with two or three components; it
// cannot include semver operators or pre-release identifiers. Compiler pre-release
// identifiers such as -nightly will be ignored while checking the Rust version.
// The `rust-version` must be equal to or newer than the version that first
// introduced the configured `edition`.
//
// The `rust-version` may be ignored using the `--ignore-rust-version` option.
//
// Setting the `rust-version` key in `[package]` will affect all targets/crates in
// the package, including test suites, benchmarks, binaries, examples, etc.
#RustVersion: string

// Semantic Version
//
// Cargo bakes in the concept of [Semantic Versioning](https://semver.org/), so
// make sure you follow some basic rules:
//
// * Before you reach 1.0.0, anything goes, but if you make breaking changes,
// increment the minor version. In Rust, breaking changes include adding fields to
// structs or variants to enums.
// * After 1.0.0, only make breaking changes when you increment the major version.
// Don't break the build.
// * After 1.0.0, don't add any new public API (no new `pub` anything) in patch-level
// versions. Always increment the minor version if you add any new `pub` structs,
// traits, fields, types, functions, methods or anything else.
// * Use version numbers with three numeric parts such as 1.0.0 rather than 1.0.
#SemVer: string

// Semantic Version Requirement
//
// The [version
// requirement](https://doc.rust-lang.org/cargo/reference/specifying-dependencies.html)
// of the target dependency.
#SemVerRequirement: string

// SplitDebuginfo
//
// The split-debuginfo setting controls the -C split-debuginfo flag which
// controls whether debug information, if generated, is either placed in the
// executable itself or adjacent to it. This can be useful for reducing the
// size of the executable, but may make it harder to debug the executable.
#SplitDebuginfo: matchN(1, ["off", "packed", "unpacked"])

#Strip: matchN(1, ["none" | "debuginfo" | "symbols", true, false])

// Target
#Target: {
	// The `bench` field indicates whether or not the target is benchmarked by
	// default by [`cargo
	// bench`](https://doc.rust-lang.org/cargo/commands/cargo-bench.html). The
	// default is `true` for lib, bins, and
	// benchmarks.
	bench?: bool

	// The `crate-type` field defines the [crate
	// types](https://doc.rust-lang.org/reference/linkage.html) that will be
	// generated by the
	// target. It is an array of strings, allowing you to specify multiple crate
	// types for a single target. This can only be specified for libraries and
	// examples. Binaries, tests, and benchmarks are always the "bin" crate type.
	//
	// The available options are `bin`, `lib`, `rlib`, `dylib`, `cdylib`,
	// `staticlib`, and `proc-macro`. You can read more about the different crate
	// types in the [Rust Reference Manual](https://doc.rust-lang.org/reference/linkage.html).
	"crate-type"?: list.UniqueItems() & [..."bin" | "lib" | "rlib" | "dylib" | "cdylib" | "staticlib" | "proc-macro"]
	crate_type?:   list.UniqueItems() & [...string]

	// The `doc` field indicates whether or not the target is included in the
	// documentation generated by [`cargo
	// doc`](https://doc.rust-lang.org/cargo/commands/cargo-doc.html) by default.
	// The default is `true` for
	// libraries and binaries.
	//
	// > **Note**: The binary will be skipped if its name is the same as the lib
	// > target.
	doc?: bool

	// The `doctest` field indicates whether or not [documentation
	// examples](https://doc.rust-lang.org/rustdoc/documentation-tests.html) are
	// tested by default by [`cargo
	// test`](https://doc.rust-lang.org/cargo/commands/cargo-test.html). This is
	// only relevant for libraries, it
	// has no effect on other sections. The default is `true` for the library.
	doctest?: bool
	edition?: #Edition

	// The `harness` field indicates that the [`--test`
	// flag](https://doc.rust-lang.org/rustc/command-line-arguments.html#option-test)
	// will be passed to
	// `rustc` which will automatically include the libtest library which is the
	// driver for collecting and running tests marked with the [`#[test]`
	// attribute](https://doc.rust-lang.org/reference/attributes/testing.html#the-test-attribute)
	// or benchmarks with the `#[bench]` attribute. The
	// default is `true` for all targets.
	//
	// If set to `false`, then you are responsible for defining a `main()` function
	// to run tests and benchmarks.
	//
	// Tests have the [`cfg(test)` conditional
	// expression](https://doc.rust-lang.org/reference/conditional-compilation.html#test)
	// enabled whether
	// or not the harness is enabled.
	harness?: bool

	// The `name` field specifies the name of the target, which corresponds to the
	// filename of the artifact that will be generated. For a library, this is the
	// crate name that dependencies will use to reference it.
	//
	// For the `[lib]` and the default binary (`src/main.rs`), this defaults to the
	// name of the package, with any dashes replaced with underscores. For other
	// [auto
	// discovered](https://doc.rust-lang.org/cargo/reference/cargo-targets.html#target-auto-discovery)
	// targets, it defaults to the
	// directory or file name.
	//
	// This is required for all targets except `[lib]`.
	name?: string

	// The `path` field specifies where the source for the crate is located, relative
	// to the `Cargo.toml` file.
	//
	// If not specified, the [inferred
	// path](https://doc.rust-lang.org/cargo/reference/cargo-targets.html#target-auto-discovery)
	// is used based on
	// the target name.
	path?:   string
	plugin?: bool

	// The `proc-macro` field indicates that the library is a [procedural
	// macro](https://doc.rust-lang.org/book/ch19-06-macros.html)
	// ([reference](https://doc.rust-lang.org/reference/procedural-macros.html)).
	// This is only valid for the `[lib]`
	// target.
	"proc-macro"?: bool
	proc_macro?:   bool

	// The `required-features` field specifies which
	// [features](https://doc.rust-lang.org/cargo/reference/features.html) the
	// target needs in
	// order to be built. If any of the required features are not enabled, the
	// target will be skipped. This is only relevant for the `[[bin]]`, `[[bench]]`,
	// `[[test]]`, and `[[example]]` sections, it has no effect on `[lib]`.
	//
	// ```toml
	// [features]
	// # ...
	// postgres = []
	// sqlite = []
	// tools = []
	//
	// [[bin]]
	// name = "my-pg-tool"
	// required-features = ["postgres", "tools"]
	// ```
	"required-features"?: list.UniqueItems() & [...string]

	// The `test` field indicates whether or not the target is tested by default by
	// [`cargo test`](https://doc.rust-lang.org/cargo/commands/cargo-test.html). The
	// default is `true` for lib, bins, and tests.
	//
	// > **Note**: Examples are built by [`cargo
	// test`](https://doc.rust-lang.org/cargo/commands/cargo-test.html) by default
	// to ensure they
	// > continue to compile, but they are not *tested* by default. Setting `test =
	// > true` for an example will also build it as a test and run any
	// >
	// [`#[test]`](https://doc.rust-lang.org/reference/attributes/testing.html#the-test-attribute)
	// functions defined in the example.
	test?: bool
	...
}

// Workspace
//
// The `[workspace]` table in `Cargo.toml` defines which packages are members of
// the workspace:
//
// ```toml
// [workspace]
// members = ["member1", "path/to/member2", "crates/*"]
// exclude = ["crates/foo", "path/to/other"]
// ```
//
// An empty `[workspace]` table can be used with a `[package]` to conveniently
// create a workspace with the package and all of its path dependencies.
//
// All [`path`
// dependencies](https://doc.rust-lang.org/cargo/reference/specifying-dependencies.html#specifying-path-dependencies)
// residing in the workspace directory automatically
// become members. Additional members can be listed with the `members` key, which
// should be an array of strings containing directories with `Cargo.toml` files.
//
// The `members` list also supports
// [globs](https://docs.rs/glob/0.3.0/glob/struct.Pattern.html) to match
// multiple paths, using
// typical filename glob patterns like `*` and `?`.
//
// The `exclude` key can be used to prevent paths from being included in a
// workspace. This can be useful if some path dependencies aren't desired to be
// in the workspace at all, or using a glob pattern and you want to remove a
// directory.
//
// An empty `[workspace]` table can be used with a `[package]` to conveniently
// create a workspace with the package and all of its path dependencies.
#Workspace: {
	// The `workspace.package` table is where you define keys that can be
	// inherited by members of a workspace. These keys can be inherited by
	// defining them in the member package with `{key}.workspace = true`.
	//
	// Keys that are supported:
	//
	// | | |
	// |----------------|-----------------|
	// | `authors` | `categories` |
	// | `description` | `documentation` |
	// | `edition` | `exclude` |
	// | `homepage` | `include` |
	// | `keywords` | `license` |
	// | `license-file` | `publish` |
	// | `readme` | `repository` |
	// | `rust-version` | `version` |
	//
	// - `license-file` and `readme` are relative to the workspace root
	// - `include` and `exclude` are relative to your package root
	//
	// Example:
	// ```toml
	// # [PROJECT_DIR]/Cargo.toml
	// [workspace]
	// members = ["bar"]
	//
	// [workspace.package]
	// version = "1.2.3"
	// authors = ["Nice Folks"]
	// description = "A short description of my package"
	// documentation = "https://example.com/bar"
	// ```
	//
	// ```toml
	// # [PROJECT_DIR]/bar/Cargo.toml
	// [package]
	// name = "bar"
	// version.workspace = true
	// authors.workspace = true
	// description.workspace = true
	// documentation.workspace = true
	// ```
	package?: {
		version?:        #SemVer
		authors?:        #Authors
		edition?:        #Edition
		"rust-version"?: #RustVersion
		description?:    #Description
		documentation?:  #Documentation
		readme?:         #Readme
		homepage?:       #Homepage
		repository?:     #Repository
		license?:        #License
		"license-file"?: #LicenseFile
		keywords?:       #Keywords
		categories?:     #Categories
		exclude?:        #Exclude
		include?:        #Include
		publish?:        #Publish
		...
	}
	resolver?: #Resolver

	// All [`path` dependencies] residing in the workspace directory automatically
	// become members. Additional members can be listed with the `members` key, which
	// should be an array of strings containing directories with `Cargo.toml` files.
	//
	// The `members` list also supports [globs] to match multiple paths, using
	// typical filename glob patterns like `*` and `?`.
	members?: list.UniqueItems() & [...string]

	// The `exclude` key can be used to prevent paths from being included in a
	// workspace. This can be useful if some path dependencies aren't desired to be
	// in the workspace at all, or using a glob pattern and you want to remove a
	// directory.
	exclude?: list.UniqueItems() & [...string]

	// The optional `default-members` key can be specified to set the members to
	// operate on when in the workspace root and the package selection flags are not
	// used:
	//
	// ```toml
	// [workspace]
	// members = ["path/to/member1", "path/to/member2", "path/to/member3/*"]
	// default-members = ["path/to/member2", "path/to/member3/foo"]
	// ```
	//
	// When specified, `default-members` must expand to a subset of `members`.
	"default-members"?: list.UniqueItems() & [...string]

	// The `workspace.dependencies` table is where you define dependencies to be
	// inherited by members of a workspace.
	//
	// Specifying a workspace dependency is similar to [package
	// dependencies](https://doc.rust-lang.org/cargo/reference/specifying-dependencies.html)
	// except:
	// - Dependencies from this table cannot be declared as `optional`
	// - [`features`][features] declared in this table are additive with the
	// `features` from `[dependencies]`
	//
	// You can then [inherit the workspace dependency as a package
	// dependency](https://doc.rust-lang.org/cargo/reference/specifying-dependencies.html#inheriting-a-dependency-from-a-workspace)
	//
	// Example:
	// ```toml
	// # [PROJECT_DIR]/Cargo.toml
	// [workspace]
	// members = ["bar"]
	//
	// [workspace.dependencies]
	// cc = "1.0.73"
	// rand = "0.8.5"
	// regex = { version = "1.6.0", default-features = false, features = ["std"] }
	// ```
	//
	// ```toml
	// # [PROJECT_DIR]/bar/Cargo.toml
	// [package]
	// name = "bar"
	// version = "0.2.0"
	//
	// [dependencies]
	// regex = { workspace = true, features = ["unicode"] }
	//
	// [build-dependencies]
	// cc.workspace = true
	//
	// [dev-dependencies]
	// rand.workspace = true
	// ```
	dependencies?: [string]: #Dependency
	lints?: #Lints

	// The `workspace.metadata` table is ignored by Cargo and will not be warned
	// about. This section can be used for tools that would like to store workspace
	// configuration in `Cargo.toml`. For example:
	//
	// ```toml
	// [workspace]
	// members = ["member1", "member2"]
	//
	// [workspace.metadata.webcontents]
	// root = "path/to/webproject"
	// tool = ["npm", "run", "build"]
	// # ...
	// ```
	//
	// There is a similar set of tables at the package level at
	// `package.metadata`. While cargo does not specify a
	// format for the content of either of these tables, it is suggested that
	// external tools may wish to use them in a consistent fashion, such as referring
	// to the data in `workspace.metadata` if data is missing from `package.metadata`,
	// if that makes sense for the tool in question.
	metadata?: {...}
	...
}

#WorkspaceInheritance: close({
	// Workspace
	//
	// The `workspace` field allow keys to be inherited by defining them in the
	// member package with `{key}.workspace = true`
	workspace!: true
})

// Rust Compiler Lints
//
// Lint settings for Rust compiler individual lints and lint groups.
#ext0: {
	aarch64_softfloat_neon?:                                  _#defs."/$defs/ext0/definitions/Lint"
	absolute_paths_not_starting_with_crate?:                  _#defs."/$defs/ext0/definitions/Lint"
	ambiguous_associated_items?:                              _#defs."/$defs/ext0/definitions/Lint"
	ambiguous_glob_imports?:                                  _#defs."/$defs/ext0/definitions/Lint"
	ambiguous_glob_reexports?:                                _#defs."/$defs/ext0/definitions/Lint"
	ambiguous_negative_literals?:                             _#defs."/$defs/ext0/definitions/Lint"
	ambiguous_wide_pointer_comparisons?:                      _#defs."/$defs/ext0/definitions/Lint"
	anonymous_parameters?:                                    _#defs."/$defs/ext0/definitions/Lint"
	arithmetic_overflow?:                                     _#defs."/$defs/ext0/definitions/Lint"
	array_into_iter?:                                         _#defs."/$defs/ext0/definitions/Lint"
	asm_sub_register?:                                        _#defs."/$defs/ext0/definitions/Lint"
	async_fn_in_trait?:                                       _#defs."/$defs/ext0/definitions/Lint"
	bad_asm_style?:                                           _#defs."/$defs/ext0/definitions/Lint"
	bare_trait_objects?:                                      _#defs."/$defs/ext0/definitions/Lint"
	binary_asm_labels?:                                       _#defs."/$defs/ext0/definitions/Lint"
	bindings_with_variant_name?:                              _#defs."/$defs/ext0/definitions/Lint"
	boxed_slice_into_iter?:                                   _#defs."/$defs/ext0/definitions/Lint"
	break_with_label_and_loop?:                               _#defs."/$defs/ext0/definitions/Lint"
	clashing_extern_declarations?:                            _#defs."/$defs/ext0/definitions/Lint"
	closure_returning_async_block?:                           _#defs."/$defs/ext0/definitions/Lint"
	coherence_leak_check?:                                    _#defs."/$defs/ext0/definitions/Lint"
	conflicting_repr_hints?:                                  _#defs."/$defs/ext0/definitions/Lint"
	confusable_idents?:                                       _#defs."/$defs/ext0/definitions/Lint"
	const_evaluatable_unchecked?:                             _#defs."/$defs/ext0/definitions/Lint"
	const_item_interior_mutations?:                           _#defs."/$defs/ext0/definitions/Lint"
	const_item_mutation?:                                     _#defs."/$defs/ext0/definitions/Lint"
	dangerous_implicit_autorefs?:                             _#defs."/$defs/ext0/definitions/Lint"
	dangling_pointers_from_temporaries?:                      _#defs."/$defs/ext0/definitions/Lint"
	dead_code?:                                               _#defs."/$defs/ext0/definitions/Lint"
	default_overrides_default_fields?:                        _#defs."/$defs/ext0/definitions/Lint"
	dependency_on_unit_never_type_fallback?:                  _#defs."/$defs/ext0/definitions/Lint"
	deprecated?:                                              _#defs."/$defs/ext0/definitions/Lint"
	deprecated_in_future?:                                    _#defs."/$defs/ext0/definitions/Lint"
	deprecated_safe_2024?:                                    _#defs."/$defs/ext0/definitions/Lint"
	deprecated_where_clause_location?:                        _#defs."/$defs/ext0/definitions/Lint"
	deref_into_dyn_supertrait?:                               _#defs."/$defs/ext0/definitions/Lint"
	deref_nullptr?:                                           _#defs."/$defs/ext0/definitions/Lint"
	double_negations?:                                        _#defs."/$defs/ext0/definitions/Lint"
	drop_bounds?:                                             _#defs."/$defs/ext0/definitions/Lint"
	dropping_copy_types?:                                     _#defs."/$defs/ext0/definitions/Lint"
	dropping_references?:                                     _#defs."/$defs/ext0/definitions/Lint"
	duplicate_macro_attributes?:                              _#defs."/$defs/ext0/definitions/Lint"
	dyn_drop?:                                                _#defs."/$defs/ext0/definitions/Lint"
	edition_2024_expr_fragment_specifier?:                    _#defs."/$defs/ext0/definitions/Lint"
	elided_lifetimes_in_associated_constant?:                 _#defs."/$defs/ext0/definitions/Lint"
	elided_lifetimes_in_paths?:                               _#defs."/$defs/ext0/definitions/Lint"
	ellipsis_inclusive_range_patterns?:                       _#defs."/$defs/ext0/definitions/Lint"
	enum_intrinsics_non_enums?:                               _#defs."/$defs/ext0/definitions/Lint"
	explicit_builtin_cfgs_in_flags?:                          _#defs."/$defs/ext0/definitions/Lint"
	explicit_outlives_requirements?:                          _#defs."/$defs/ext0/definitions/Lint"
	exported_private_dependencies?:                           _#defs."/$defs/ext0/definitions/Lint"
	ffi_unwind_calls?:                                        _#defs."/$defs/ext0/definitions/Lint"
	for_loops_over_fallibles?:                                _#defs."/$defs/ext0/definitions/Lint"
	forbidden_lint_groups?:                                   _#defs."/$defs/ext0/definitions/Lint"
	forgetting_copy_types?:                                   _#defs."/$defs/ext0/definitions/Lint"
	forgetting_references?:                                   _#defs."/$defs/ext0/definitions/Lint"
	function_casts_as_integer?:                               _#defs."/$defs/ext0/definitions/Lint"
	function_item_references?:                                _#defs."/$defs/ext0/definitions/Lint"
	fuzzy_provenance_casts?:                                  _#defs."/$defs/ext0/definitions/Lint"
	hidden_glob_reexports?:                                   _#defs."/$defs/ext0/definitions/Lint"
	if_let_rescope?:                                          _#defs."/$defs/ext0/definitions/Lint"
	ill_formed_attribute_input?:                              _#defs."/$defs/ext0/definitions/Lint"
	impl_trait_overcaptures?:                                 _#defs."/$defs/ext0/definitions/Lint"
	impl_trait_redundant_captures?:                           _#defs."/$defs/ext0/definitions/Lint"
	improper_ctypes?:                                         _#defs."/$defs/ext0/definitions/Lint"
	improper_ctypes_definitions?:                             _#defs."/$defs/ext0/definitions/Lint"
	incomplete_features?:                                     _#defs."/$defs/ext0/definitions/Lint"
	incomplete_include?:                                      _#defs."/$defs/ext0/definitions/Lint"
	ineffective_unstable_trait_impl?:                         _#defs."/$defs/ext0/definitions/Lint"
	inline_no_sanitize?:                                      _#defs."/$defs/ext0/definitions/Lint"
	internal_features?:                                       _#defs."/$defs/ext0/definitions/Lint"
	invalid_atomic_ordering?:                                 _#defs."/$defs/ext0/definitions/Lint"
	invalid_doc_attributes?:                                  _#defs."/$defs/ext0/definitions/Lint"
	invalid_from_utf8?:                                       _#defs."/$defs/ext0/definitions/Lint"
	invalid_from_utf8_unchecked?:                             _#defs."/$defs/ext0/definitions/Lint"
	invalid_macro_export_arguments?:                          _#defs."/$defs/ext0/definitions/Lint"
	invalid_nan_comparisons?:                                 _#defs."/$defs/ext0/definitions/Lint"
	invalid_null_arguments?:                                  _#defs."/$defs/ext0/definitions/Lint"
	invalid_reference_casting?:                               _#defs."/$defs/ext0/definitions/Lint"
	invalid_type_param_default?:                              _#defs."/$defs/ext0/definitions/Lint"
	invalid_value?:                                           _#defs."/$defs/ext0/definitions/Lint"
	irrefutable_let_patterns?:                                _#defs."/$defs/ext0/definitions/Lint"
	keyword_idents_2018?:                                     _#defs."/$defs/ext0/definitions/Lint"
	keyword_idents_2024?:                                     _#defs."/$defs/ext0/definitions/Lint"
	large_assignments?:                                       _#defs."/$defs/ext0/definitions/Lint"
	late_bound_lifetime_arguments?:                           _#defs."/$defs/ext0/definitions/Lint"
	legacy_derive_helpers?:                                   _#defs."/$defs/ext0/definitions/Lint"
	let_underscore_drop?:                                     _#defs."/$defs/ext0/definitions/Lint"
	let_underscore_lock?:                                     _#defs."/$defs/ext0/definitions/Lint"
	linker_messages?:                                         _#defs."/$defs/ext0/definitions/Lint"
	long_running_const_eval?:                                 _#defs."/$defs/ext0/definitions/Lint"
	lossy_provenance_casts?:                                  _#defs."/$defs/ext0/definitions/Lint"
	macro_expanded_macro_exports_accessed_by_absolute_paths?: _#defs."/$defs/ext0/definitions/Lint"
	macro_use_extern_crate?:                                  _#defs."/$defs/ext0/definitions/Lint"
	malformed_diagnostic_attributes?:                         _#defs."/$defs/ext0/definitions/Lint"
	malformed_diagnostic_format_literals?:                    _#defs."/$defs/ext0/definitions/Lint"
	map_unit_fn?:                                             _#defs."/$defs/ext0/definitions/Lint"
	meta_variable_misuse?:                                    _#defs."/$defs/ext0/definitions/Lint"
	mismatched_lifetime_syntaxes?:                            _#defs."/$defs/ext0/definitions/Lint"
	misplaced_diagnostic_attributes?:                         _#defs."/$defs/ext0/definitions/Lint"
	missing_abi?:                                             _#defs."/$defs/ext0/definitions/Lint"
	missing_copy_implementations?:                            _#defs."/$defs/ext0/definitions/Lint"
	missing_debug_implementations?:                           _#defs."/$defs/ext0/definitions/Lint"
	missing_docs?:                                            _#defs."/$defs/ext0/definitions/Lint"
	missing_unsafe_on_extern?:                                _#defs."/$defs/ext0/definitions/Lint"
	mixed_script_confusables?:                                _#defs."/$defs/ext0/definitions/Lint"
	multiple_supertrait_upcastable?:                          _#defs."/$defs/ext0/definitions/Lint"
	must_not_suspend?:                                        _#defs."/$defs/ext0/definitions/Lint"
	mutable_transmutes?:                                      _#defs."/$defs/ext0/definitions/Lint"
	named_arguments_used_positionally?:                       _#defs."/$defs/ext0/definitions/Lint"
	named_asm_labels?:                                        _#defs."/$defs/ext0/definitions/Lint"
	never_type_fallback_flowing_into_unsafe?:                 _#defs."/$defs/ext0/definitions/Lint"
	no_mangle_const_items?:                                   _#defs."/$defs/ext0/definitions/Lint"
	no_mangle_generic_items?:                                 _#defs."/$defs/ext0/definitions/Lint"
	non_ascii_idents?:                                        _#defs."/$defs/ext0/definitions/Lint"
	non_camel_case_types?:                                    _#defs."/$defs/ext0/definitions/Lint"
	non_contiguous_range_endpoints?:                          _#defs."/$defs/ext0/definitions/Lint"
	non_exhaustive_omitted_patterns?:                         _#defs."/$defs/ext0/definitions/Lint"
	non_fmt_panics?:                                          _#defs."/$defs/ext0/definitions/Lint"
	non_local_definitions?:                                   _#defs."/$defs/ext0/definitions/Lint"
	non_shorthand_field_patterns?:                            _#defs."/$defs/ext0/definitions/Lint"
	non_snake_case?:                                          _#defs."/$defs/ext0/definitions/Lint"
	non_upper_case_globals?:                                  _#defs."/$defs/ext0/definitions/Lint"
	noop_method_call?:                                        _#defs."/$defs/ext0/definitions/Lint"
	opaque_hidden_inferred_bound?:                            _#defs."/$defs/ext0/definitions/Lint"
	out_of_scope_macro_calls?:                                _#defs."/$defs/ext0/definitions/Lint"
	overflowing_literals?:                                    _#defs."/$defs/ext0/definitions/Lint"
	overlapping_range_endpoints?:                             _#defs."/$defs/ext0/definitions/Lint"
	path_statements?:                                         _#defs."/$defs/ext0/definitions/Lint"
	patterns_in_fns_without_body?:                            _#defs."/$defs/ext0/definitions/Lint"
	private_bounds?:                                          _#defs."/$defs/ext0/definitions/Lint"
	private_interfaces?:                                      _#defs."/$defs/ext0/definitions/Lint"
	proc_macro_derive_resolution_fallback?:                   _#defs."/$defs/ext0/definitions/Lint"
	ptr_to_integer_transmute_in_consts?:                      _#defs."/$defs/ext0/definitions/Lint"
	pub_use_of_private_extern_crate?:                         _#defs."/$defs/ext0/definitions/Lint"
	redundant_imports?:                                       _#defs."/$defs/ext0/definitions/Lint"
	redundant_lifetimes?:                                     _#defs."/$defs/ext0/definitions/Lint"
	redundant_semicolons?:                                    _#defs."/$defs/ext0/definitions/Lint"
	refining_impl_trait_internal?:                            _#defs."/$defs/ext0/definitions/Lint"
	refining_impl_trait_reachable?:                           _#defs."/$defs/ext0/definitions/Lint"
	renamed_and_removed_lints?:                               _#defs."/$defs/ext0/definitions/Lint"
	repr_transparent_external_private_fields?:                _#defs."/$defs/ext0/definitions/Lint"
	rust_2021_incompatible_closure_captures?:                 _#defs."/$defs/ext0/definitions/Lint"
	rust_2021_incompatible_or_patterns?:                      _#defs."/$defs/ext0/definitions/Lint"
	rust_2021_prefixes_incompatible_syntax?:                  _#defs."/$defs/ext0/definitions/Lint"
	rust_2021_prelude_collisions?:                            _#defs."/$defs/ext0/definitions/Lint"
	rust_2024_guarded_string_incompatible_syntax?:            _#defs."/$defs/ext0/definitions/Lint"
	rust_2024_incompatible_pat?:                              _#defs."/$defs/ext0/definitions/Lint"
	rust_2024_prelude_collisions?:                            _#defs."/$defs/ext0/definitions/Lint"
	self_constructor_from_outer_item?:                        _#defs."/$defs/ext0/definitions/Lint"
	semicolon_in_expressions_from_macros?:                    _#defs."/$defs/ext0/definitions/Lint"
	single_use_lifetimes?:                                    _#defs."/$defs/ext0/definitions/Lint"
	soft_unstable?:                                           _#defs."/$defs/ext0/definitions/Lint"
	special_module_name?:                                     _#defs."/$defs/ext0/definitions/Lint"
	stable_features?:                                         _#defs."/$defs/ext0/definitions/Lint"
	static_mut_refs?:                                         _#defs."/$defs/ext0/definitions/Lint"
	supertrait_item_shadowing_definition?:                    _#defs."/$defs/ext0/definitions/Lint"
	supertrait_item_shadowing_usage?:                         _#defs."/$defs/ext0/definitions/Lint"
	suspicious_double_ref_op?:                                _#defs."/$defs/ext0/definitions/Lint"
	tail_expr_drop_order?:                                    _#defs."/$defs/ext0/definitions/Lint"
	test_unstable_lint?:                                      _#defs."/$defs/ext0/definitions/Lint"
	text_direction_codepoint_in_comment?:                     _#defs."/$defs/ext0/definitions/Lint"
	text_direction_codepoint_in_literal?:                     _#defs."/$defs/ext0/definitions/Lint"
	trivial_bounds?:                                          _#defs."/$defs/ext0/definitions/Lint"
	trivial_casts?:                                           _#defs."/$defs/ext0/definitions/Lint"
	trivial_numeric_casts?:                                   _#defs."/$defs/ext0/definitions/Lint"
	type_alias_bounds?:                                       _#defs."/$defs/ext0/definitions/Lint"
	tyvar_behind_raw_pointer?:                                _#defs."/$defs/ext0/definitions/Lint"
	uncommon_codepoints?:                                     _#defs."/$defs/ext0/definitions/Lint"
	unconditional_panic?:                                     _#defs."/$defs/ext0/definitions/Lint"
	unconditional_recursion?:                                 _#defs."/$defs/ext0/definitions/Lint"
	uncovered_param_in_projection?:                           _#defs."/$defs/ext0/definitions/Lint"
	undropped_manually_drops?:                                _#defs."/$defs/ext0/definitions/Lint"
	unexpected_cfgs?:                                         _#defs."/$defs/ext0/definitions/Lint"
	unfulfilled_lint_expectations?:                           _#defs."/$defs/ext0/definitions/Lint"
	ungated_async_fn_track_caller?:                           _#defs."/$defs/ext0/definitions/Lint"
	uninhabited_static?:                                      _#defs."/$defs/ext0/definitions/Lint"
	unit_bindings?:                                           _#defs."/$defs/ext0/definitions/Lint"
	unknown_crate_types?:                                     _#defs."/$defs/ext0/definitions/Lint"
	unknown_diagnostic_attributes?:                           _#defs."/$defs/ext0/definitions/Lint"
	unknown_lints?:                                           _#defs."/$defs/ext0/definitions/Lint"
	unnameable_test_items?:                                   _#defs."/$defs/ext0/definitions/Lint"
	unnameable_types?:                                        _#defs."/$defs/ext0/definitions/Lint"
	unnecessary_transmutes?:                                  _#defs."/$defs/ext0/definitions/Lint"
	unpredictable_function_pointer_comparisons?:              _#defs."/$defs/ext0/definitions/Lint"
	unqualified_local_imports?:                               _#defs."/$defs/ext0/definitions/Lint"
	unreachable_code?:                                        _#defs."/$defs/ext0/definitions/Lint"
	unreachable_patterns?:                                    _#defs."/$defs/ext0/definitions/Lint"
	unreachable_pub?:                                         _#defs."/$defs/ext0/definitions/Lint"
	unsafe_attr_outside_unsafe?:                              _#defs."/$defs/ext0/definitions/Lint"
	unsafe_code?:                                             _#defs."/$defs/ext0/definitions/Lint"
	unsafe_op_in_unsafe_fn?:                                  _#defs."/$defs/ext0/definitions/Lint"
	unstable_features?:                                       _#defs."/$defs/ext0/definitions/Lint"
	unstable_name_collisions?:                                _#defs."/$defs/ext0/definitions/Lint"
	unstable_syntax_pre_expansion?:                           _#defs."/$defs/ext0/definitions/Lint"
	unsupported_calling_conventions?:                         _#defs."/$defs/ext0/definitions/Lint"
	unused_allocation?:                                       _#defs."/$defs/ext0/definitions/Lint"
	unused_assignments?:                                      _#defs."/$defs/ext0/definitions/Lint"
	unused_associated_type_bounds?:                           _#defs."/$defs/ext0/definitions/Lint"
	unused_attributes?:                                       _#defs."/$defs/ext0/definitions/Lint"
	unused_braces?:                                           _#defs."/$defs/ext0/definitions/Lint"
	unused_comparisons?:                                      _#defs."/$defs/ext0/definitions/Lint"
	unused_crate_dependencies?:                               _#defs."/$defs/ext0/definitions/Lint"
	unused_doc_comments?:                                     _#defs."/$defs/ext0/definitions/Lint"
	unused_extern_crates?:                                    _#defs."/$defs/ext0/definitions/Lint"
	unused_features?:                                         _#defs."/$defs/ext0/definitions/Lint"
	unused_import_braces?:                                    _#defs."/$defs/ext0/definitions/Lint"
	unused_imports?:                                          _#defs."/$defs/ext0/definitions/Lint"
	unused_labels?:                                           _#defs."/$defs/ext0/definitions/Lint"
	unused_lifetimes?:                                        _#defs."/$defs/ext0/definitions/Lint"
	unused_macro_rules?:                                      _#defs."/$defs/ext0/definitions/Lint"
	unused_macros?:                                           _#defs."/$defs/ext0/definitions/Lint"
	unused_must_use?:                                         _#defs."/$defs/ext0/definitions/Lint"
	unused_mut?:                                              _#defs."/$defs/ext0/definitions/Lint"
	unused_parens?:                                           _#defs."/$defs/ext0/definitions/Lint"
	unused_qualifications?:                                   _#defs."/$defs/ext0/definitions/Lint"
	unused_results?:                                          _#defs."/$defs/ext0/definitions/Lint"
	unused_unsafe?:                                           _#defs."/$defs/ext0/definitions/Lint"
	unused_variables?:                                        _#defs."/$defs/ext0/definitions/Lint"
	unused_visibilities?:                                     _#defs."/$defs/ext0/definitions/Lint"
	useless_deprecated?:                                      _#defs."/$defs/ext0/definitions/Lint"
	useless_ptr_null_checks?:                                 _#defs."/$defs/ext0/definitions/Lint"
	uses_power_alignment?:                                    _#defs."/$defs/ext0/definitions/Lint"
	variant_size_differences?:                                _#defs."/$defs/ext0/definitions/Lint"
	warnings?:                                                _#defs."/$defs/ext0/definitions/Lint"
	while_true?:                                              _#defs."/$defs/ext0/definitions/Lint"
	"bad-style"?:                                             _#defs."/$defs/ext0/definitions/Lint"
	"deprecated-safe"?:                                       _#defs."/$defs/ext0/definitions/Lint"
	"future-incompatible"?:                                   _#defs."/$defs/ext0/definitions/Lint"
	"keyword-idents"?:                                        _#defs."/$defs/ext0/definitions/Lint"
	"let-underscore"?:                                        _#defs."/$defs/ext0/definitions/Lint"
	"nonstandard-style"?:                                     _#defs."/$defs/ext0/definitions/Lint"
	"refining-impl-trait"?:                                   _#defs."/$defs/ext0/definitions/Lint"
	"rust-2018-compatibility"?:                               _#defs."/$defs/ext0/definitions/Lint"
	"rust-2018-idioms"?:                                      _#defs."/$defs/ext0/definitions/Lint"
	"rust-2021-compatibility"?:                               _#defs."/$defs/ext0/definitions/Lint"
	"rust-2024-compatibility"?:                               _#defs."/$defs/ext0/definitions/Lint"
	"unknown-or-malformed-diagnostic-attributes"?:            _#defs."/$defs/ext0/definitions/Lint"
	unused?:                                                  _#defs."/$defs/ext0/definitions/Lint"
	{[!~"^(aarch64_softfloat_neon|absolute_paths_not_starting_with_crate|ambiguous_associated_items|ambiguous_glob_imports|ambiguous_glob_reexports|ambiguous_negative_literals|ambiguous_wide_pointer_comparisons|anonymous_parameters|arithmetic_overflow|array_into_iter|asm_sub_register|async_fn_in_trait|bad_asm_style|bare_trait_objects|binary_asm_labels|bindings_with_variant_name|boxed_slice_into_iter|break_with_label_and_loop|clashing_extern_declarations|closure_returning_async_block|coherence_leak_check|conflicting_repr_hints|confusable_idents|const_evaluatable_unchecked|const_item_interior_mutations|const_item_mutation|dangerous_implicit_autorefs|dangling_pointers_from_temporaries|dead_code|default_overrides_default_fields|dependency_on_unit_never_type_fallback|deprecated|deprecated_in_future|deprecated_safe_2024|deprecated_where_clause_location|deref_into_dyn_supertrait|deref_nullptr|double_negations|drop_bounds|dropping_copy_types|dropping_references|duplicate_macro_attributes|dyn_drop|edition_2024_expr_fragment_specifier|elided_lifetimes_in_associated_constant|elided_lifetimes_in_paths|ellipsis_inclusive_range_patterns|enum_intrinsics_non_enums|explicit_builtin_cfgs_in_flags|explicit_outlives_requirements|exported_private_dependencies|ffi_unwind_calls|for_loops_over_fallibles|forbidden_lint_groups|forgetting_copy_types|forgetting_references|function_casts_as_integer|function_item_references|fuzzy_provenance_casts|hidden_glob_reexports|if_let_rescope|ill_formed_attribute_input|impl_trait_overcaptures|impl_trait_redundant_captures|improper_ctypes|improper_ctypes_definitions|incomplete_features|incomplete_include|ineffective_unstable_trait_impl|inline_no_sanitize|internal_features|invalid_atomic_ordering|invalid_doc_attributes|invalid_from_utf8|invalid_from_utf8_unchecked|invalid_macro_export_arguments|invalid_nan_comparisons|invalid_null_arguments|invalid_reference_casting|invalid_type_param_default|invalid_value|irrefutable_let_patterns|keyword_idents_2018|keyword_idents_2024|large_assignments|late_bound_lifetime_arguments|legacy_derive_helpers|let_underscore_drop|let_underscore_lock|linker_messages|long_running_const_eval|lossy_provenance_casts|macro_expanded_macro_exports_accessed_by_absolute_paths|macro_use_extern_crate|malformed_diagnostic_attributes|malformed_diagnostic_format_literals|map_unit_fn|meta_variable_misuse|mismatched_lifetime_syntaxes|misplaced_diagnostic_attributes|missing_abi|missing_copy_implementations|missing_debug_implementations|missing_docs|missing_unsafe_on_extern|mixed_script_confusables|multiple_supertrait_upcastable|must_not_suspend|mutable_transmutes|named_arguments_used_positionally|named_asm_labels|never_type_fallback_flowing_into_unsafe|no_mangle_const_items|no_mangle_generic_items|non_ascii_idents|non_camel_case_types|non_contiguous_range_endpoints|non_exhaustive_omitted_patterns|non_fmt_panics|non_local_definitions|non_shorthand_field_patterns|non_snake_case|non_upper_case_globals|noop_method_call|opaque_hidden_inferred_bound|out_of_scope_macro_calls|overflowing_literals|overlapping_range_endpoints|path_statements|patterns_in_fns_without_body|private_bounds|private_interfaces|proc_macro_derive_resolution_fallback|ptr_to_integer_transmute_in_consts|pub_use_of_private_extern_crate|redundant_imports|redundant_lifetimes|redundant_semicolons|refining_impl_trait_internal|refining_impl_trait_reachable|renamed_and_removed_lints|repr_transparent_external_private_fields|rust_2021_incompatible_closure_captures|rust_2021_incompatible_or_patterns|rust_2021_prefixes_incompatible_syntax|rust_2021_prelude_collisions|rust_2024_guarded_string_incompatible_syntax|rust_2024_incompatible_pat|rust_2024_prelude_collisions|self_constructor_from_outer_item|semicolon_in_expressions_from_macros|single_use_lifetimes|soft_unstable|special_module_name|stable_features|static_mut_refs|supertrait_item_shadowing_definition|supertrait_item_shadowing_usage|suspicious_double_ref_op|tail_expr_drop_order|test_unstable_lint|text_direction_codepoint_in_comment|text_direction_codepoint_in_literal|trivial_bounds|trivial_casts|trivial_numeric_casts|type_alias_bounds|tyvar_behind_raw_pointer|uncommon_codepoints|unconditional_panic|unconditional_recursion|uncovered_param_in_projection|undropped_manually_drops|unexpected_cfgs|unfulfilled_lint_expectations|ungated_async_fn_track_caller|uninhabited_static|unit_bindings|unknown_crate_types|unknown_diagnostic_attributes|unknown_lints|unnameable_test_items|unnameable_types|unnecessary_transmutes|unpredictable_function_pointer_comparisons|unqualified_local_imports|unreachable_code|unreachable_patterns|unreachable_pub|unsafe_attr_outside_unsafe|unsafe_code|unsafe_op_in_unsafe_fn|unstable_features|unstable_name_collisions|unstable_syntax_pre_expansion|unsupported_calling_conventions|unused_allocation|unused_assignments|unused_associated_type_bounds|unused_attributes|unused_braces|unused_comparisons|unused_crate_dependencies|unused_doc_comments|unused_extern_crates|unused_features|unused_import_braces|unused_imports|unused_labels|unused_lifetimes|unused_macro_rules|unused_macros|unused_must_use|unused_mut|unused_parens|unused_qualifications|unused_results|unused_unsafe|unused_variables|unused_visibilities|useless_deprecated|useless_ptr_null_checks|uses_power_alignment|variant_size_differences|warnings|while_true|bad-style|deprecated-safe|future-incompatible|keyword-idents|let-underscore|nonstandard-style|refining-impl-trait|rust-2018-compatibility|rust-2018-idioms|rust-2021-compatibility|rust-2024-compatibility|unknown-or-malformed-diagnostic-attributes|unused)$"]: _#defs."/$defs/ext0/definitions/Lint"}
}

// Rustdoc Lints
//
// Lint settings for rustdoc individual lints and the `all` lint.
#ext1: {
	bare_urls?:                    _#defs."/$defs/ext1/definitions/Lint"
	broken_intra_doc_links?:       _#defs."/$defs/ext1/definitions/Lint"
	invalid_codeblock_attributes?: _#defs."/$defs/ext1/definitions/Lint"
	invalid_html_tags?:            _#defs."/$defs/ext1/definitions/Lint"
	invalid_rust_codeblocks?:      _#defs."/$defs/ext1/definitions/Lint"
	missing_crate_level_docs?:     _#defs."/$defs/ext1/definitions/Lint"
	missing_doc_code_examples?:    _#defs."/$defs/ext1/definitions/Lint"
	private_doc_tests?:            _#defs."/$defs/ext1/definitions/Lint"
	private_intra_doc_links?:      _#defs."/$defs/ext1/definitions/Lint"
	redundant_explicit_links?:     _#defs."/$defs/ext1/definitions/Lint"
	unescaped_backticks?:          _#defs."/$defs/ext1/definitions/Lint"
	all?:                          _#defs."/$defs/ext1/definitions/Lint"
	{[!~"^(bare_urls|broken_intra_doc_links|invalid_codeblock_attributes|invalid_html_tags|invalid_rust_codeblocks|missing_crate_level_docs|missing_doc_code_examples|private_doc_tests|private_intra_doc_links|redundant_explicit_links|unescaped_backticks|all)$"]: _#defs."/$defs/ext1/definitions/Lint"}
}

// Clippy Lints
//
// Lint settings for Clippy individual lints and lint groups.
#ext2: {
	absolute_paths?:                            _#defs."/$defs/ext2/definitions/Lint"
	absurd_extreme_comparisons?:                _#defs."/$defs/ext2/definitions/Lint"
	all?:                                       _#defs."/$defs/ext2/definitions/Lint"
	alloc_instead_of_core?:                     _#defs."/$defs/ext2/definitions/Lint"
	allow_attributes?:                          _#defs."/$defs/ext2/definitions/Lint"
	allow_attributes_without_reason?:           _#defs."/$defs/ext2/definitions/Lint"
	almost_complete_range?:                     _#defs."/$defs/ext2/definitions/Lint"
	almost_swapped?:                            _#defs."/$defs/ext2/definitions/Lint"
	approx_constant?:                           _#defs."/$defs/ext2/definitions/Lint"
	arbitrary_source_item_ordering?:            _#defs."/$defs/ext2/definitions/Lint"
	arc_with_non_send_sync?:                    _#defs."/$defs/ext2/definitions/Lint"
	arithmetic_side_effects?:                   _#defs."/$defs/ext2/definitions/Lint"
	as_conversions?:                            _#defs."/$defs/ext2/definitions/Lint"
	as_pointer_underscore?:                     _#defs."/$defs/ext2/definitions/Lint"
	as_ptr_cast_mut?:                           _#defs."/$defs/ext2/definitions/Lint"
	as_underscore?:                             _#defs."/$defs/ext2/definitions/Lint"
	assertions_on_constants?:                   _#defs."/$defs/ext2/definitions/Lint"
	assertions_on_result_states?:               _#defs."/$defs/ext2/definitions/Lint"
	assign_op_pattern?:                         _#defs."/$defs/ext2/definitions/Lint"
	assign_ops?:                                _#defs."/$defs/ext2/definitions/Lint"
	assigning_clones?:                          _#defs."/$defs/ext2/definitions/Lint"
	async_yields_async?:                        _#defs."/$defs/ext2/definitions/Lint"
	await_holding_invalid_type?:                _#defs."/$defs/ext2/definitions/Lint"
	await_holding_lock?:                        _#defs."/$defs/ext2/definitions/Lint"
	await_holding_refcell_ref?:                 _#defs."/$defs/ext2/definitions/Lint"
	bad_bit_mask?:                              _#defs."/$defs/ext2/definitions/Lint"
	big_endian_bytes?:                          _#defs."/$defs/ext2/definitions/Lint"
	bind_instead_of_map?:                       _#defs."/$defs/ext2/definitions/Lint"
	blanket_clippy_restriction_lints?:          _#defs."/$defs/ext2/definitions/Lint"
	blocks_in_conditions?:                      _#defs."/$defs/ext2/definitions/Lint"
	bool_assert_comparison?:                    _#defs."/$defs/ext2/definitions/Lint"
	bool_comparison?:                           _#defs."/$defs/ext2/definitions/Lint"
	bool_to_int_with_if?:                       _#defs."/$defs/ext2/definitions/Lint"
	borrow_as_ptr?:                             _#defs."/$defs/ext2/definitions/Lint"
	borrow_deref_ref?:                          _#defs."/$defs/ext2/definitions/Lint"
	borrow_interior_mutable_const?:             _#defs."/$defs/ext2/definitions/Lint"
	borrowed_box?:                              _#defs."/$defs/ext2/definitions/Lint"
	box_collection?:                            _#defs."/$defs/ext2/definitions/Lint"
	box_default?:                               _#defs."/$defs/ext2/definitions/Lint"
	boxed_local?:                               _#defs."/$defs/ext2/definitions/Lint"
	branches_sharing_code?:                     _#defs."/$defs/ext2/definitions/Lint"
	builtin_type_shadow?:                       _#defs."/$defs/ext2/definitions/Lint"
	byte_char_slices?:                          _#defs."/$defs/ext2/definitions/Lint"
	bytes_count_to_len?:                        _#defs."/$defs/ext2/definitions/Lint"
	bytes_nth?:                                 _#defs."/$defs/ext2/definitions/Lint"
	cargo?:                                     _#defs."/$defs/ext2/definitions/Lint"
	cargo_common_metadata?:                     _#defs."/$defs/ext2/definitions/Lint"
	case_sensitive_file_extension_comparisons?: _#defs."/$defs/ext2/definitions/Lint"
	cast_abs_to_unsigned?:                      _#defs."/$defs/ext2/definitions/Lint"
	cast_enum_constructor?:                     _#defs."/$defs/ext2/definitions/Lint"
	cast_enum_truncation?:                      _#defs."/$defs/ext2/definitions/Lint"
	cast_lossless?:                             _#defs."/$defs/ext2/definitions/Lint"
	cast_nan_to_int?:                           _#defs."/$defs/ext2/definitions/Lint"
	cast_possible_truncation?:                  _#defs."/$defs/ext2/definitions/Lint"
	cast_possible_wrap?:                        _#defs."/$defs/ext2/definitions/Lint"
	cast_precision_loss?:                       _#defs."/$defs/ext2/definitions/Lint"
	cast_ptr_alignment?:                        _#defs."/$defs/ext2/definitions/Lint"
	cast_sign_loss?:                            _#defs."/$defs/ext2/definitions/Lint"
	cast_slice_different_sizes?:                _#defs."/$defs/ext2/definitions/Lint"
	cast_slice_from_raw_parts?:                 _#defs."/$defs/ext2/definitions/Lint"
	cfg_not_test?:                              _#defs."/$defs/ext2/definitions/Lint"
	char_indices_as_byte_indices?:              _#defs."/$defs/ext2/definitions/Lint"
	char_lit_as_u8?:                            _#defs."/$defs/ext2/definitions/Lint"
	chars_last_cmp?:                            _#defs."/$defs/ext2/definitions/Lint"
	chars_next_cmp?:                            _#defs."/$defs/ext2/definitions/Lint"
	checked_conversions?:                       _#defs."/$defs/ext2/definitions/Lint"
	clear_with_drain?:                          _#defs."/$defs/ext2/definitions/Lint"
	clone_on_copy?:                             _#defs."/$defs/ext2/definitions/Lint"
	clone_on_ref_ptr?:                          _#defs."/$defs/ext2/definitions/Lint"
	cloned_instead_of_copied?:                  _#defs."/$defs/ext2/definitions/Lint"
	cloned_ref_to_slice_refs?:                  _#defs."/$defs/ext2/definitions/Lint"
	cmp_null?:                                  _#defs."/$defs/ext2/definitions/Lint"
	cmp_owned?:                                 _#defs."/$defs/ext2/definitions/Lint"
	coerce_container_to_any?:                   _#defs."/$defs/ext2/definitions/Lint"
	cognitive_complexity?:                      _#defs."/$defs/ext2/definitions/Lint"
	collapsible_else_if?:                       _#defs."/$defs/ext2/definitions/Lint"
	collapsible_if?:                            _#defs."/$defs/ext2/definitions/Lint"
	collapsible_match?:                         _#defs."/$defs/ext2/definitions/Lint"
	collapsible_str_replace?:                   _#defs."/$defs/ext2/definitions/Lint"
	collection_is_never_read?:                  _#defs."/$defs/ext2/definitions/Lint"
	comparison_chain?:                          _#defs."/$defs/ext2/definitions/Lint"
	comparison_to_empty?:                       _#defs."/$defs/ext2/definitions/Lint"
	complexity?:                                _#defs."/$defs/ext2/definitions/Lint"
	confusing_method_to_numeric_cast?:          _#defs."/$defs/ext2/definitions/Lint"
	const_is_empty?:                            _#defs."/$defs/ext2/definitions/Lint"
	copy_iterator?:                             _#defs."/$defs/ext2/definitions/Lint"
	correctness?:                               _#defs."/$defs/ext2/definitions/Lint"
	crate_in_macro_def?:                        _#defs."/$defs/ext2/definitions/Lint"
	create_dir?:                                _#defs."/$defs/ext2/definitions/Lint"
	crosspointer_transmute?:                    _#defs."/$defs/ext2/definitions/Lint"
	dbg_macro?:                                 _#defs."/$defs/ext2/definitions/Lint"
	debug_assert_with_mut_call?:                _#defs."/$defs/ext2/definitions/Lint"
	decimal_bitwise_operands?:                  _#defs."/$defs/ext2/definitions/Lint"
	decimal_literal_representation?:            _#defs."/$defs/ext2/definitions/Lint"
	declare_interior_mutable_const?:            _#defs."/$defs/ext2/definitions/Lint"
	default_constructed_unit_structs?:          _#defs."/$defs/ext2/definitions/Lint"
	default_instead_of_iter_empty?:             _#defs."/$defs/ext2/definitions/Lint"
	default_numeric_fallback?:                  _#defs."/$defs/ext2/definitions/Lint"
	default_trait_access?:                      _#defs."/$defs/ext2/definitions/Lint"
	default_union_representation?:              _#defs."/$defs/ext2/definitions/Lint"
	deprecated?:                                _#defs."/$defs/ext2/definitions/Lint"
	deprecated_cfg_attr?:                       _#defs."/$defs/ext2/definitions/Lint"
	deprecated_clippy_cfg_attr?:                _#defs."/$defs/ext2/definitions/Lint"
	deprecated_semver?:                         _#defs."/$defs/ext2/definitions/Lint"
	deref_addrof?:                              _#defs."/$defs/ext2/definitions/Lint"
	deref_by_slicing?:                          _#defs."/$defs/ext2/definitions/Lint"
	derivable_impls?:                           _#defs."/$defs/ext2/definitions/Lint"
	derive_ord_xor_partial_ord?:                _#defs."/$defs/ext2/definitions/Lint"
	derive_partial_eq_without_eq?:              _#defs."/$defs/ext2/definitions/Lint"
	derived_hash_with_manual_eq?:               _#defs."/$defs/ext2/definitions/Lint"
	disallowed_fields?:                         _#defs."/$defs/ext2/definitions/Lint"
	disallowed_macros?:                         _#defs."/$defs/ext2/definitions/Lint"
	disallowed_methods?:                        _#defs."/$defs/ext2/definitions/Lint"
	disallowed_names?:                          _#defs."/$defs/ext2/definitions/Lint"
	disallowed_script_idents?:                  _#defs."/$defs/ext2/definitions/Lint"
	disallowed_types?:                          _#defs."/$defs/ext2/definitions/Lint"
	diverging_sub_expression?:                  _#defs."/$defs/ext2/definitions/Lint"
	doc_broken_link?:                           _#defs."/$defs/ext2/definitions/Lint"
	doc_comment_double_space_linebreaks?:       _#defs."/$defs/ext2/definitions/Lint"
	doc_include_without_cfg?:                   _#defs."/$defs/ext2/definitions/Lint"
	doc_lazy_continuation?:                     _#defs."/$defs/ext2/definitions/Lint"
	doc_link_code?:                             _#defs."/$defs/ext2/definitions/Lint"
	doc_link_with_quotes?:                      _#defs."/$defs/ext2/definitions/Lint"
	doc_markdown?:                              _#defs."/$defs/ext2/definitions/Lint"
	doc_nested_refdefs?:                        _#defs."/$defs/ext2/definitions/Lint"
	doc_overindented_list_items?:               _#defs."/$defs/ext2/definitions/Lint"
	doc_paragraphs_missing_punctuation?:        _#defs."/$defs/ext2/definitions/Lint"
	doc_suspicious_footnotes?:                  _#defs."/$defs/ext2/definitions/Lint"
	double_comparisons?:                        _#defs."/$defs/ext2/definitions/Lint"
	double_ended_iterator_last?:                _#defs."/$defs/ext2/definitions/Lint"
	double_must_use?:                           _#defs."/$defs/ext2/definitions/Lint"
	double_parens?:                             _#defs."/$defs/ext2/definitions/Lint"
	drain_collect?:                             _#defs."/$defs/ext2/definitions/Lint"
	drop_non_drop?:                             _#defs."/$defs/ext2/definitions/Lint"
	duplicate_mod?:                             _#defs."/$defs/ext2/definitions/Lint"
	duplicate_underscore_argument?:             _#defs."/$defs/ext2/definitions/Lint"
	duplicated_attributes?:                     _#defs."/$defs/ext2/definitions/Lint"
	duration_suboptimal_units?:                 _#defs."/$defs/ext2/definitions/Lint"
	duration_subsec?:                           _#defs."/$defs/ext2/definitions/Lint"
	eager_transmute?:                           _#defs."/$defs/ext2/definitions/Lint"
	elidable_lifetime_names?:                   _#defs."/$defs/ext2/definitions/Lint"
	else_if_without_else?:                      _#defs."/$defs/ext2/definitions/Lint"
	empty_docs?:                                _#defs."/$defs/ext2/definitions/Lint"
	empty_drop?:                                _#defs."/$defs/ext2/definitions/Lint"
	empty_enum_variants_with_brackets?:         _#defs."/$defs/ext2/definitions/Lint"
	empty_enums?:                               _#defs."/$defs/ext2/definitions/Lint"
	empty_line_after_doc_comments?:             _#defs."/$defs/ext2/definitions/Lint"
	empty_line_after_outer_attr?:               _#defs."/$defs/ext2/definitions/Lint"
	empty_loop?:                                _#defs."/$defs/ext2/definitions/Lint"
	empty_structs_with_brackets?:               _#defs."/$defs/ext2/definitions/Lint"
	enum_clike_unportable_variant?:             _#defs."/$defs/ext2/definitions/Lint"
	enum_glob_use?:                             _#defs."/$defs/ext2/definitions/Lint"
	enum_variant_names?:                        _#defs."/$defs/ext2/definitions/Lint"
	eq_op?:                                     _#defs."/$defs/ext2/definitions/Lint"
	equatable_if_let?:                          _#defs."/$defs/ext2/definitions/Lint"
	erasing_op?:                                _#defs."/$defs/ext2/definitions/Lint"
	err_expect?:                                _#defs."/$defs/ext2/definitions/Lint"
	error_impl_error?:                          _#defs."/$defs/ext2/definitions/Lint"
	excessive_nesting?:                         _#defs."/$defs/ext2/definitions/Lint"
	excessive_precision?:                       _#defs."/$defs/ext2/definitions/Lint"
	exhaustive_enums?:                          _#defs."/$defs/ext2/definitions/Lint"
	exhaustive_structs?:                        _#defs."/$defs/ext2/definitions/Lint"
	exit?:                                      _#defs."/$defs/ext2/definitions/Lint"
	expect_fun_call?:                           _#defs."/$defs/ext2/definitions/Lint"
	expect_used?:                               _#defs."/$defs/ext2/definitions/Lint"
	expl_impl_clone_on_copy?:                   _#defs."/$defs/ext2/definitions/Lint"
	explicit_auto_deref?:                       _#defs."/$defs/ext2/definitions/Lint"
	explicit_counter_loop?:                     _#defs."/$defs/ext2/definitions/Lint"
	explicit_deref_methods?:                    _#defs."/$defs/ext2/definitions/Lint"
	explicit_into_iter_loop?:                   _#defs."/$defs/ext2/definitions/Lint"
	explicit_iter_loop?:                        _#defs."/$defs/ext2/definitions/Lint"
	explicit_write?:                            _#defs."/$defs/ext2/definitions/Lint"
	extend_from_slice?:                         _#defs."/$defs/ext2/definitions/Lint"
	extend_with_drain?:                         _#defs."/$defs/ext2/definitions/Lint"
	extra_unused_lifetimes?:                    _#defs."/$defs/ext2/definitions/Lint"
	extra_unused_type_parameters?:              _#defs."/$defs/ext2/definitions/Lint"
	fallible_impl_from?:                        _#defs."/$defs/ext2/definitions/Lint"
	field_reassign_with_default?:               _#defs."/$defs/ext2/definitions/Lint"
	field_scoped_visibility_modifiers?:         _#defs."/$defs/ext2/definitions/Lint"
	filetype_is_file?:                          _#defs."/$defs/ext2/definitions/Lint"
	filter_map_bool_then?:                      _#defs."/$defs/ext2/definitions/Lint"
	filter_map_identity?:                       _#defs."/$defs/ext2/definitions/Lint"
	filter_map_next?:                           _#defs."/$defs/ext2/definitions/Lint"
	filter_next?:                               _#defs."/$defs/ext2/definitions/Lint"
	flat_map_identity?:                         _#defs."/$defs/ext2/definitions/Lint"
	flat_map_option?:                           _#defs."/$defs/ext2/definitions/Lint"
	float_arithmetic?:                          _#defs."/$defs/ext2/definitions/Lint"
	float_cmp?:                                 _#defs."/$defs/ext2/definitions/Lint"
	float_cmp_const?:                           _#defs."/$defs/ext2/definitions/Lint"
	float_equality_without_abs?:                _#defs."/$defs/ext2/definitions/Lint"
	fn_params_excessive_bools?:                 _#defs."/$defs/ext2/definitions/Lint"
	fn_to_numeric_cast?:                        _#defs."/$defs/ext2/definitions/Lint"
	fn_to_numeric_cast_any?:                    _#defs."/$defs/ext2/definitions/Lint"
	fn_to_numeric_cast_with_truncation?:        _#defs."/$defs/ext2/definitions/Lint"
	for_kv_map?:                                _#defs."/$defs/ext2/definitions/Lint"
	forget_non_drop?:                           _#defs."/$defs/ext2/definitions/Lint"
	format_collect?:                            _#defs."/$defs/ext2/definitions/Lint"
	format_in_format_args?:                     _#defs."/$defs/ext2/definitions/Lint"
	format_push_string?:                        _#defs."/$defs/ext2/definitions/Lint"
	four_forward_slashes?:                      _#defs."/$defs/ext2/definitions/Lint"
	from_iter_instead_of_collect?:              _#defs."/$defs/ext2/definitions/Lint"
	from_over_into?:                            _#defs."/$defs/ext2/definitions/Lint"
	from_raw_with_void_ptr?:                    _#defs."/$defs/ext2/definitions/Lint"
	from_str_radix_10?:                         _#defs."/$defs/ext2/definitions/Lint"
	future_not_send?:                           _#defs."/$defs/ext2/definitions/Lint"
	get_first?:                                 _#defs."/$defs/ext2/definitions/Lint"
	get_last_with_len?:                         _#defs."/$defs/ext2/definitions/Lint"
	get_unwrap?:                                _#defs."/$defs/ext2/definitions/Lint"
	host_endian_bytes?:                         _#defs."/$defs/ext2/definitions/Lint"
	identity_op?:                               _#defs."/$defs/ext2/definitions/Lint"
	if_let_mutex?:                              _#defs."/$defs/ext2/definitions/Lint"
	if_not_else?:                               _#defs."/$defs/ext2/definitions/Lint"
	if_same_then_else?:                         _#defs."/$defs/ext2/definitions/Lint"
	if_then_some_else_none?:                    _#defs."/$defs/ext2/definitions/Lint"
	ifs_same_cond?:                             _#defs."/$defs/ext2/definitions/Lint"
	ignore_without_reason?:                     _#defs."/$defs/ext2/definitions/Lint"
	ignored_unit_patterns?:                     _#defs."/$defs/ext2/definitions/Lint"
	impl_hash_borrow_with_str_and_bytes?:       _#defs."/$defs/ext2/definitions/Lint"
	impl_trait_in_params?:                      _#defs."/$defs/ext2/definitions/Lint"
	implicit_clone?:                            _#defs."/$defs/ext2/definitions/Lint"
	implicit_hasher?:                           _#defs."/$defs/ext2/definitions/Lint"
	implicit_return?:                           _#defs."/$defs/ext2/definitions/Lint"
	implicit_saturating_add?:                   _#defs."/$defs/ext2/definitions/Lint"
	implicit_saturating_sub?:                   _#defs."/$defs/ext2/definitions/Lint"
	implied_bounds_in_impls?:                   _#defs."/$defs/ext2/definitions/Lint"
	impossible_comparisons?:                    _#defs."/$defs/ext2/definitions/Lint"
	imprecise_flops?:                           _#defs."/$defs/ext2/definitions/Lint"
	incompatible_msrv?:                         _#defs."/$defs/ext2/definitions/Lint"
	inconsistent_digit_grouping?:               _#defs."/$defs/ext2/definitions/Lint"
	inconsistent_struct_constructor?:           _#defs."/$defs/ext2/definitions/Lint"
	index_refutable_slice?:                     _#defs."/$defs/ext2/definitions/Lint"
	indexing_slicing?:                          _#defs."/$defs/ext2/definitions/Lint"
	ineffective_bit_mask?:                      _#defs."/$defs/ext2/definitions/Lint"
	ineffective_open_options?:                  _#defs."/$defs/ext2/definitions/Lint"
	inefficient_to_string?:                     _#defs."/$defs/ext2/definitions/Lint"
	infallible_destructuring_match?:            _#defs."/$defs/ext2/definitions/Lint"
	infallible_try_from?:                       _#defs."/$defs/ext2/definitions/Lint"
	infinite_iter?:                             _#defs."/$defs/ext2/definitions/Lint"
	infinite_loop?:                             _#defs."/$defs/ext2/definitions/Lint"
	inherent_to_string?:                        _#defs."/$defs/ext2/definitions/Lint"
	inherent_to_string_shadow_display?:         _#defs."/$defs/ext2/definitions/Lint"
	init_numbered_fields?:                      _#defs."/$defs/ext2/definitions/Lint"
	inline_always?:                             _#defs."/$defs/ext2/definitions/Lint"
	inline_asm_x86_att_syntax?:                 _#defs."/$defs/ext2/definitions/Lint"
	inline_asm_x86_intel_syntax?:               _#defs."/$defs/ext2/definitions/Lint"
	inline_fn_without_body?:                    _#defs."/$defs/ext2/definitions/Lint"
	inspect_for_each?:                          _#defs."/$defs/ext2/definitions/Lint"
	int_plus_one?:                              _#defs."/$defs/ext2/definitions/Lint"
	integer_division?:                          _#defs."/$defs/ext2/definitions/Lint"
	integer_division_remainder_used?:           _#defs."/$defs/ext2/definitions/Lint"
	into_iter_on_ref?:                          _#defs."/$defs/ext2/definitions/Lint"
	into_iter_without_iter?:                    _#defs."/$defs/ext2/definitions/Lint"
	invalid_regex?:                             _#defs."/$defs/ext2/definitions/Lint"
	invalid_upcast_comparisons?:                _#defs."/$defs/ext2/definitions/Lint"
	inverted_saturating_sub?:                   _#defs."/$defs/ext2/definitions/Lint"
	invisible_characters?:                      _#defs."/$defs/ext2/definitions/Lint"
	io_other_error?:                            _#defs."/$defs/ext2/definitions/Lint"
	ip_constant?:                               _#defs."/$defs/ext2/definitions/Lint"
	is_digit_ascii_radix?:                      _#defs."/$defs/ext2/definitions/Lint"
	items_after_statements?:                    _#defs."/$defs/ext2/definitions/Lint"
	items_after_test_module?:                   _#defs."/$defs/ext2/definitions/Lint"
	iter_cloned_collect?:                       _#defs."/$defs/ext2/definitions/Lint"
	iter_count?:                                _#defs."/$defs/ext2/definitions/Lint"
	iter_filter_is_ok?:                         _#defs."/$defs/ext2/definitions/Lint"
	iter_filter_is_some?:                       _#defs."/$defs/ext2/definitions/Lint"
	iter_kv_map?:                               _#defs."/$defs/ext2/definitions/Lint"
	iter_next_loop?:                            _#defs."/$defs/ext2/definitions/Lint"
	iter_next_slice?:                           _#defs."/$defs/ext2/definitions/Lint"
	iter_not_returning_iterator?:               _#defs."/$defs/ext2/definitions/Lint"
	iter_nth?:                                  _#defs."/$defs/ext2/definitions/Lint"
	iter_nth_zero?:                             _#defs."/$defs/ext2/definitions/Lint"
	iter_on_empty_collections?:                 _#defs."/$defs/ext2/definitions/Lint"
	iter_on_single_items?:                      _#defs."/$defs/ext2/definitions/Lint"
	iter_out_of_bounds?:                        _#defs."/$defs/ext2/definitions/Lint"
	iter_over_hash_type?:                       _#defs."/$defs/ext2/definitions/Lint"
	iter_overeager_cloned?:                     _#defs."/$defs/ext2/definitions/Lint"
	iter_skip_next?:                            _#defs."/$defs/ext2/definitions/Lint"
	iter_skip_zero?:                            _#defs."/$defs/ext2/definitions/Lint"
	iter_with_drain?:                           _#defs."/$defs/ext2/definitions/Lint"
	iter_without_into_iter?:                    _#defs."/$defs/ext2/definitions/Lint"
	iterator_step_by_zero?:                     _#defs."/$defs/ext2/definitions/Lint"
	join_absolute_paths?:                       _#defs."/$defs/ext2/definitions/Lint"
	just_underscores_and_digits?:               _#defs."/$defs/ext2/definitions/Lint"
	large_const_arrays?:                        _#defs."/$defs/ext2/definitions/Lint"
	large_digit_groups?:                        _#defs."/$defs/ext2/definitions/Lint"
	large_enum_variant?:                        _#defs."/$defs/ext2/definitions/Lint"
	large_futures?:                             _#defs."/$defs/ext2/definitions/Lint"
	large_include_file?:                        _#defs."/$defs/ext2/definitions/Lint"
	large_stack_arrays?:                        _#defs."/$defs/ext2/definitions/Lint"
	large_stack_frames?:                        _#defs."/$defs/ext2/definitions/Lint"
	large_types_passed_by_value?:               _#defs."/$defs/ext2/definitions/Lint"
	legacy_numeric_constants?:                  _#defs."/$defs/ext2/definitions/Lint"
	len_without_is_empty?:                      _#defs."/$defs/ext2/definitions/Lint"
	len_zero?:                                  _#defs."/$defs/ext2/definitions/Lint"
	let_and_return?:                            _#defs."/$defs/ext2/definitions/Lint"
	let_underscore_future?:                     _#defs."/$defs/ext2/definitions/Lint"
	let_underscore_lock?:                       _#defs."/$defs/ext2/definitions/Lint"
	let_underscore_must_use?:                   _#defs."/$defs/ext2/definitions/Lint"
	let_underscore_untyped?:                    _#defs."/$defs/ext2/definitions/Lint"
	let_unit_value?:                            _#defs."/$defs/ext2/definitions/Lint"
	let_with_type_underscore?:                  _#defs."/$defs/ext2/definitions/Lint"
	lines_filter_map_ok?:                       _#defs."/$defs/ext2/definitions/Lint"
	linkedlist?:                                _#defs."/$defs/ext2/definitions/Lint"
	lint_groups_priority?:                      _#defs."/$defs/ext2/definitions/Lint"
	literal_string_with_formatting_args?:       _#defs."/$defs/ext2/definitions/Lint"
	little_endian_bytes?:                       _#defs."/$defs/ext2/definitions/Lint"
	lossy_float_literal?:                       _#defs."/$defs/ext2/definitions/Lint"
	macro_metavars_in_unsafe?:                  _#defs."/$defs/ext2/definitions/Lint"
	macro_use_imports?:                         _#defs."/$defs/ext2/definitions/Lint"
	main_recursion?:                            _#defs."/$defs/ext2/definitions/Lint"
	manual_abs_diff?:                           _#defs."/$defs/ext2/definitions/Lint"
	manual_assert?:                             _#defs."/$defs/ext2/definitions/Lint"
	manual_async_fn?:                           _#defs."/$defs/ext2/definitions/Lint"
	manual_bits?:                               _#defs."/$defs/ext2/definitions/Lint"
	manual_c_str_literals?:                     _#defs."/$defs/ext2/definitions/Lint"
	manual_checked_ops?:                        _#defs."/$defs/ext2/definitions/Lint"
	manual_clamp?:                              _#defs."/$defs/ext2/definitions/Lint"
	manual_contains?:                           _#defs."/$defs/ext2/definitions/Lint"
	manual_dangling_ptr?:                       _#defs."/$defs/ext2/definitions/Lint"
	manual_div_ceil?:                           _#defs."/$defs/ext2/definitions/Lint"
	manual_filter?:                             _#defs."/$defs/ext2/definitions/Lint"
	manual_filter_map?:                         _#defs."/$defs/ext2/definitions/Lint"
	manual_find?:                               _#defs."/$defs/ext2/definitions/Lint"
	manual_find_map?:                           _#defs."/$defs/ext2/definitions/Lint"
	manual_flatten?:                            _#defs."/$defs/ext2/definitions/Lint"
	manual_hash_one?:                           _#defs."/$defs/ext2/definitions/Lint"
	manual_ignore_case_cmp?:                    _#defs."/$defs/ext2/definitions/Lint"
	manual_ilog2?:                              _#defs."/$defs/ext2/definitions/Lint"
	manual_inspect?:                            _#defs."/$defs/ext2/definitions/Lint"
	manual_instant_elapsed?:                    _#defs."/$defs/ext2/definitions/Lint"
	manual_is_ascii_check?:                     _#defs."/$defs/ext2/definitions/Lint"
	manual_is_finite?:                          _#defs."/$defs/ext2/definitions/Lint"
	manual_is_infinite?:                        _#defs."/$defs/ext2/definitions/Lint"
	manual_is_multiple_of?:                     _#defs."/$defs/ext2/definitions/Lint"
	manual_is_power_of_two?:                    _#defs."/$defs/ext2/definitions/Lint"
	manual_is_variant_and?:                     _#defs."/$defs/ext2/definitions/Lint"
	manual_let_else?:                           _#defs."/$defs/ext2/definitions/Lint"
	manual_main_separator_str?:                 _#defs."/$defs/ext2/definitions/Lint"
	manual_map?:                                _#defs."/$defs/ext2/definitions/Lint"
	manual_memcpy?:                             _#defs."/$defs/ext2/definitions/Lint"
	manual_midpoint?:                           _#defs."/$defs/ext2/definitions/Lint"
	manual_next_back?:                          _#defs."/$defs/ext2/definitions/Lint"
	manual_non_exhaustive?:                     _#defs."/$defs/ext2/definitions/Lint"
	manual_noop_waker?:                         _#defs."/$defs/ext2/definitions/Lint"
	manual_ok_err?:                             _#defs."/$defs/ext2/definitions/Lint"
	manual_ok_or?:                              _#defs."/$defs/ext2/definitions/Lint"
	manual_option_as_slice?:                    _#defs."/$defs/ext2/definitions/Lint"
	manual_option_zip?:                         _#defs."/$defs/ext2/definitions/Lint"
	manual_pattern_char_comparison?:            _#defs."/$defs/ext2/definitions/Lint"
	manual_pop_if?:                             _#defs."/$defs/ext2/definitions/Lint"
	manual_range_contains?:                     _#defs."/$defs/ext2/definitions/Lint"
	manual_range_patterns?:                     _#defs."/$defs/ext2/definitions/Lint"
	manual_rem_euclid?:                         _#defs."/$defs/ext2/definitions/Lint"
	manual_repeat_n?:                           _#defs."/$defs/ext2/definitions/Lint"
	manual_retain?:                             _#defs."/$defs/ext2/definitions/Lint"
	manual_rotate?:                             _#defs."/$defs/ext2/definitions/Lint"
	manual_saturating_arithmetic?:              _#defs."/$defs/ext2/definitions/Lint"
	manual_slice_fill?:                         _#defs."/$defs/ext2/definitions/Lint"
	manual_slice_size_calculation?:             _#defs."/$defs/ext2/definitions/Lint"
	manual_split_once?:                         _#defs."/$defs/ext2/definitions/Lint"
	manual_str_repeat?:                         _#defs."/$defs/ext2/definitions/Lint"
	manual_string_new?:                         _#defs."/$defs/ext2/definitions/Lint"
	manual_strip?:                              _#defs."/$defs/ext2/definitions/Lint"
	manual_swap?:                               _#defs."/$defs/ext2/definitions/Lint"
	manual_take?:                               _#defs."/$defs/ext2/definitions/Lint"
	manual_try_fold?:                           _#defs."/$defs/ext2/definitions/Lint"
	manual_unwrap_or?:                          _#defs."/$defs/ext2/definitions/Lint"
	manual_unwrap_or_default?:                  _#defs."/$defs/ext2/definitions/Lint"
	manual_while_let_some?:                     _#defs."/$defs/ext2/definitions/Lint"
	many_single_char_names?:                    _#defs."/$defs/ext2/definitions/Lint"
	map_all_any_identity?:                      _#defs."/$defs/ext2/definitions/Lint"
	map_clone?:                                 _#defs."/$defs/ext2/definitions/Lint"
	map_collect_result_unit?:                   _#defs."/$defs/ext2/definitions/Lint"
	map_entry?:                                 _#defs."/$defs/ext2/definitions/Lint"
	map_err_ignore?:                            _#defs."/$defs/ext2/definitions/Lint"
	map_flatten?:                               _#defs."/$defs/ext2/definitions/Lint"
	map_identity?:                              _#defs."/$defs/ext2/definitions/Lint"
	map_unwrap_or?:                             _#defs."/$defs/ext2/definitions/Lint"
	map_with_unused_argument_over_ranges?:      _#defs."/$defs/ext2/definitions/Lint"
	match_as_ref?:                              _#defs."/$defs/ext2/definitions/Lint"
	match_bool?:                                _#defs."/$defs/ext2/definitions/Lint"
	match_like_matches_macro?:                  _#defs."/$defs/ext2/definitions/Lint"
	match_on_vec_items?:                        _#defs."/$defs/ext2/definitions/Lint"
	match_overlapping_arm?:                     _#defs."/$defs/ext2/definitions/Lint"
	match_ref_pats?:                            _#defs."/$defs/ext2/definitions/Lint"
	match_result_ok?:                           _#defs."/$defs/ext2/definitions/Lint"
	match_same_arms?:                           _#defs."/$defs/ext2/definitions/Lint"
	match_single_binding?:                      _#defs."/$defs/ext2/definitions/Lint"
	match_str_case_mismatch?:                   _#defs."/$defs/ext2/definitions/Lint"
	match_wild_err_arm?:                        _#defs."/$defs/ext2/definitions/Lint"
	match_wildcard_for_single_variants?:        _#defs."/$defs/ext2/definitions/Lint"
	maybe_infinite_iter?:                       _#defs."/$defs/ext2/definitions/Lint"
	mem_forget?:                                _#defs."/$defs/ext2/definitions/Lint"
	mem_replace_option_with_none?:              _#defs."/$defs/ext2/definitions/Lint"
	mem_replace_option_with_some?:              _#defs."/$defs/ext2/definitions/Lint"
	mem_replace_with_default?:                  _#defs."/$defs/ext2/definitions/Lint"
	mem_replace_with_uninit?:                   _#defs."/$defs/ext2/definitions/Lint"
	min_ident_chars?:                           _#defs."/$defs/ext2/definitions/Lint"
	min_max?:                                   _#defs."/$defs/ext2/definitions/Lint"
	misaligned_transmute?:                      _#defs."/$defs/ext2/definitions/Lint"
	mismatching_type_param_order?:              _#defs."/$defs/ext2/definitions/Lint"
	misnamed_getters?:                          _#defs."/$defs/ext2/definitions/Lint"
	misrefactored_assign_op?:                   _#defs."/$defs/ext2/definitions/Lint"
	missing_assert_message?:                    _#defs."/$defs/ext2/definitions/Lint"
	missing_asserts_for_indexing?:              _#defs."/$defs/ext2/definitions/Lint"
	missing_const_for_fn?:                      _#defs."/$defs/ext2/definitions/Lint"
	missing_const_for_thread_local?:            _#defs."/$defs/ext2/definitions/Lint"
	missing_docs_in_private_items?:             _#defs."/$defs/ext2/definitions/Lint"
	missing_enforced_import_renames?:           _#defs."/$defs/ext2/definitions/Lint"
	missing_errors_doc?:                        _#defs."/$defs/ext2/definitions/Lint"
	missing_fields_in_debug?:                   _#defs."/$defs/ext2/definitions/Lint"
	missing_inline_in_public_items?:            _#defs."/$defs/ext2/definitions/Lint"
	missing_panics_doc?:                        _#defs."/$defs/ext2/definitions/Lint"
	missing_safety_doc?:                        _#defs."/$defs/ext2/definitions/Lint"
	missing_spin_loop?:                         _#defs."/$defs/ext2/definitions/Lint"
	missing_trait_methods?:                     _#defs."/$defs/ext2/definitions/Lint"
	missing_transmute_annotations?:             _#defs."/$defs/ext2/definitions/Lint"
	mistyped_literal_suffixes?:                 _#defs."/$defs/ext2/definitions/Lint"
	mixed_attributes_style?:                    _#defs."/$defs/ext2/definitions/Lint"
	mixed_case_hex_literals?:                   _#defs."/$defs/ext2/definitions/Lint"
	mixed_read_write_in_expression?:            _#defs."/$defs/ext2/definitions/Lint"
	mod_module_files?:                          _#defs."/$defs/ext2/definitions/Lint"
	module_inception?:                          _#defs."/$defs/ext2/definitions/Lint"
	module_name_repetitions?:                   _#defs."/$defs/ext2/definitions/Lint"
	modulo_arithmetic?:                         _#defs."/$defs/ext2/definitions/Lint"
	modulo_one?:                                _#defs."/$defs/ext2/definitions/Lint"
	multi_assignments?:                         _#defs."/$defs/ext2/definitions/Lint"
	multiple_bound_locations?:                  _#defs."/$defs/ext2/definitions/Lint"
	multiple_crate_versions?:                   _#defs."/$defs/ext2/definitions/Lint"
	multiple_inherent_impl?:                    _#defs."/$defs/ext2/definitions/Lint"
	multiple_unsafe_ops_per_block?:             _#defs."/$defs/ext2/definitions/Lint"
	must_use_candidate?:                        _#defs."/$defs/ext2/definitions/Lint"
	must_use_unit?:                             _#defs."/$defs/ext2/definitions/Lint"
	mut_from_ref?:                              _#defs."/$defs/ext2/definitions/Lint"
	mut_mut?:                                   _#defs."/$defs/ext2/definitions/Lint"
	mut_mutex_lock?:                            _#defs."/$defs/ext2/definitions/Lint"
	mut_range_bound?:                           _#defs."/$defs/ext2/definitions/Lint"
	mutable_key_type?:                          _#defs."/$defs/ext2/definitions/Lint"
	mutex_atomic?:                              _#defs."/$defs/ext2/definitions/Lint"
	mutex_integer?:                             _#defs."/$defs/ext2/definitions/Lint"
	naive_bytecount?:                           _#defs."/$defs/ext2/definitions/Lint"
	needless_arbitrary_self_type?:              _#defs."/$defs/ext2/definitions/Lint"
	needless_as_bytes?:                         _#defs."/$defs/ext2/definitions/Lint"
	needless_bitwise_bool?:                     _#defs."/$defs/ext2/definitions/Lint"
	needless_bool?:                             _#defs."/$defs/ext2/definitions/Lint"
	needless_bool_assign?:                      _#defs."/$defs/ext2/definitions/Lint"
	needless_borrow?:                           _#defs."/$defs/ext2/definitions/Lint"
	needless_borrowed_reference?:               _#defs."/$defs/ext2/definitions/Lint"
	needless_borrows_for_generic_args?:         _#defs."/$defs/ext2/definitions/Lint"
	needless_character_iteration?:              _#defs."/$defs/ext2/definitions/Lint"
	needless_collect?:                          _#defs."/$defs/ext2/definitions/Lint"
	needless_continue?:                         _#defs."/$defs/ext2/definitions/Lint"
	needless_doctest_main?:                     _#defs."/$defs/ext2/definitions/Lint"
	needless_else?:                             _#defs."/$defs/ext2/definitions/Lint"
	needless_for_each?:                         _#defs."/$defs/ext2/definitions/Lint"
	needless_ifs?:                              _#defs."/$defs/ext2/definitions/Lint"
	needless_late_init?:                        _#defs."/$defs/ext2/definitions/Lint"
	needless_lifetimes?:                        _#defs."/$defs/ext2/definitions/Lint"
	needless_match?:                            _#defs."/$defs/ext2/definitions/Lint"
	needless_maybe_sized?:                      _#defs."/$defs/ext2/definitions/Lint"
	needless_option_as_deref?:                  _#defs."/$defs/ext2/definitions/Lint"
	needless_option_take?:                      _#defs."/$defs/ext2/definitions/Lint"
	needless_parens_on_range_literals?:         _#defs."/$defs/ext2/definitions/Lint"
	needless_pass_by_ref_mut?:                  _#defs."/$defs/ext2/definitions/Lint"
	needless_pass_by_value?:                    _#defs."/$defs/ext2/definitions/Lint"
	needless_pub_self?:                         _#defs."/$defs/ext2/definitions/Lint"
	needless_question_mark?:                    _#defs."/$defs/ext2/definitions/Lint"
	needless_range_loop?:                       _#defs."/$defs/ext2/definitions/Lint"
	needless_raw_string_hashes?:                _#defs."/$defs/ext2/definitions/Lint"
	needless_raw_strings?:                      _#defs."/$defs/ext2/definitions/Lint"
	needless_return?:                           _#defs."/$defs/ext2/definitions/Lint"
	needless_return_with_question_mark?:        _#defs."/$defs/ext2/definitions/Lint"
	needless_splitn?:                           _#defs."/$defs/ext2/definitions/Lint"
	needless_type_cast?:                        _#defs."/$defs/ext2/definitions/Lint"
	needless_update?:                           _#defs."/$defs/ext2/definitions/Lint"
	neg_cmp_op_on_partial_ord?:                 _#defs."/$defs/ext2/definitions/Lint"
	neg_multiply?:                              _#defs."/$defs/ext2/definitions/Lint"
	negative_feature_names?:                    _#defs."/$defs/ext2/definitions/Lint"
	never_loop?:                                _#defs."/$defs/ext2/definitions/Lint"
	new_ret_no_self?:                           _#defs."/$defs/ext2/definitions/Lint"
	new_without_default?:                       _#defs."/$defs/ext2/definitions/Lint"
	no_effect?:                                 _#defs."/$defs/ext2/definitions/Lint"
	no_effect_replace?:                         _#defs."/$defs/ext2/definitions/Lint"
	no_effect_underscore_binding?:              _#defs."/$defs/ext2/definitions/Lint"
	no_mangle_with_rust_abi?:                   _#defs."/$defs/ext2/definitions/Lint"
	non_ascii_literal?:                         _#defs."/$defs/ext2/definitions/Lint"
	non_canonical_clone_impl?:                  _#defs."/$defs/ext2/definitions/Lint"
	non_canonical_partial_ord_impl?:            _#defs."/$defs/ext2/definitions/Lint"
	non_minimal_cfg?:                           _#defs."/$defs/ext2/definitions/Lint"
	non_octal_unix_permissions?:                _#defs."/$defs/ext2/definitions/Lint"
	non_send_fields_in_send_ty?:                _#defs."/$defs/ext2/definitions/Lint"
	non_std_lazy_statics?:                      _#defs."/$defs/ext2/definitions/Lint"
	non_zero_suggestions?:                      _#defs."/$defs/ext2/definitions/Lint"
	nonminimal_bool?:                           _#defs."/$defs/ext2/definitions/Lint"
	nonsensical_open_options?:                  _#defs."/$defs/ext2/definitions/Lint"
	nonstandard_macro_braces?:                  _#defs."/$defs/ext2/definitions/Lint"
	not_unsafe_ptr_arg_deref?:                  _#defs."/$defs/ext2/definitions/Lint"
	nursery?:                                   _#defs."/$defs/ext2/definitions/Lint"
	obfuscated_if_else?:                        _#defs."/$defs/ext2/definitions/Lint"
	octal_escapes?:                             _#defs."/$defs/ext2/definitions/Lint"
	ok_expect?:                                 _#defs."/$defs/ext2/definitions/Lint"
	only_used_in_recursion?:                    _#defs."/$defs/ext2/definitions/Lint"
	op_ref?:                                    _#defs."/$defs/ext2/definitions/Lint"
	option_as_ref_cloned?:                      _#defs."/$defs/ext2/definitions/Lint"
	option_as_ref_deref?:                       _#defs."/$defs/ext2/definitions/Lint"
	option_env_unwrap?:                         _#defs."/$defs/ext2/definitions/Lint"
	option_filter_map?:                         _#defs."/$defs/ext2/definitions/Lint"
	option_if_let_else?:                        _#defs."/$defs/ext2/definitions/Lint"
	option_map_or_err_ok?:                      _#defs."/$defs/ext2/definitions/Lint"
	option_map_or_none?:                        _#defs."/$defs/ext2/definitions/Lint"
	option_map_unit_fn?:                        _#defs."/$defs/ext2/definitions/Lint"
	option_option?:                             _#defs."/$defs/ext2/definitions/Lint"
	or_fun_call?:                               _#defs."/$defs/ext2/definitions/Lint"
	or_then_unwrap?:                            _#defs."/$defs/ext2/definitions/Lint"
	out_of_bounds_indexing?:                    _#defs."/$defs/ext2/definitions/Lint"
	overly_complex_bool_expr?:                  _#defs."/$defs/ext2/definitions/Lint"
	owned_cow?:                                 _#defs."/$defs/ext2/definitions/Lint"
	panic?:                                     _#defs."/$defs/ext2/definitions/Lint"
	panic_in_result_fn?:                        _#defs."/$defs/ext2/definitions/Lint"
	panicking_overflow_checks?:                 _#defs."/$defs/ext2/definitions/Lint"
	panicking_unwrap?:                          _#defs."/$defs/ext2/definitions/Lint"
	partial_pub_fields?:                        _#defs."/$defs/ext2/definitions/Lint"
	partialeq_ne_impl?:                         _#defs."/$defs/ext2/definitions/Lint"
	partialeq_to_none?:                         _#defs."/$defs/ext2/definitions/Lint"
	path_buf_push_overwrite?:                   _#defs."/$defs/ext2/definitions/Lint"
	path_ends_with_ext?:                        _#defs."/$defs/ext2/definitions/Lint"
	pathbuf_init_then_push?:                    _#defs."/$defs/ext2/definitions/Lint"
	pattern_type_mismatch?:                     _#defs."/$defs/ext2/definitions/Lint"
	pedantic?:                                  _#defs."/$defs/ext2/definitions/Lint"
	perf?:                                      _#defs."/$defs/ext2/definitions/Lint"
	permissions_set_readonly_false?:            _#defs."/$defs/ext2/definitions/Lint"
	pointer_format?:                            _#defs."/$defs/ext2/definitions/Lint"
	pointers_in_nomem_asm_block?:               _#defs."/$defs/ext2/definitions/Lint"
	possible_missing_comma?:                    _#defs."/$defs/ext2/definitions/Lint"
	possible_missing_else?:                     _#defs."/$defs/ext2/definitions/Lint"
	precedence?:                                _#defs."/$defs/ext2/definitions/Lint"
	precedence_bits?:                           _#defs."/$defs/ext2/definitions/Lint"
	print_in_format_impl?:                      _#defs."/$defs/ext2/definitions/Lint"
	print_literal?:                             _#defs."/$defs/ext2/definitions/Lint"
	print_stderr?:                              _#defs."/$defs/ext2/definitions/Lint"
	print_stdout?:                              _#defs."/$defs/ext2/definitions/Lint"
	print_with_newline?:                        _#defs."/$defs/ext2/definitions/Lint"
	println_empty_string?:                      _#defs."/$defs/ext2/definitions/Lint"
	ptr_arg?:                                   _#defs."/$defs/ext2/definitions/Lint"
	ptr_as_ptr?:                                _#defs."/$defs/ext2/definitions/Lint"
	ptr_cast_constness?:                        _#defs."/$defs/ext2/definitions/Lint"
	ptr_eq?:                                    _#defs."/$defs/ext2/definitions/Lint"
	ptr_offset_by_literal?:                     _#defs."/$defs/ext2/definitions/Lint"
	ptr_offset_with_cast?:                      _#defs."/$defs/ext2/definitions/Lint"
	pub_enum_variant_names?:                    _#defs."/$defs/ext2/definitions/Lint"
	pub_underscore_fields?:                     _#defs."/$defs/ext2/definitions/Lint"
	pub_use?:                                   _#defs."/$defs/ext2/definitions/Lint"
	pub_with_shorthand?:                        _#defs."/$defs/ext2/definitions/Lint"
	pub_without_shorthand?:                     _#defs."/$defs/ext2/definitions/Lint"
	question_mark?:                             _#defs."/$defs/ext2/definitions/Lint"
	question_mark_used?:                        _#defs."/$defs/ext2/definitions/Lint"
	range_minus_one?:                           _#defs."/$defs/ext2/definitions/Lint"
	range_plus_one?:                            _#defs."/$defs/ext2/definitions/Lint"
	range_step_by_zero?:                        _#defs."/$defs/ext2/definitions/Lint"
	range_zip_with_len?:                        _#defs."/$defs/ext2/definitions/Lint"
	rc_buffer?:                                 _#defs."/$defs/ext2/definitions/Lint"
	rc_clone_in_vec_init?:                      _#defs."/$defs/ext2/definitions/Lint"
	rc_mutex?:                                  _#defs."/$defs/ext2/definitions/Lint"
	read_line_without_trim?:                    _#defs."/$defs/ext2/definitions/Lint"
	read_zero_byte_vec?:                        _#defs."/$defs/ext2/definitions/Lint"
	readonly_write_lock?:                       _#defs."/$defs/ext2/definitions/Lint"
	recursive_format_impl?:                     _#defs."/$defs/ext2/definitions/Lint"
	redundant_allocation?:                      _#defs."/$defs/ext2/definitions/Lint"
	redundant_as_str?:                          _#defs."/$defs/ext2/definitions/Lint"
	redundant_async_block?:                     _#defs."/$defs/ext2/definitions/Lint"
	redundant_at_rest_pattern?:                 _#defs."/$defs/ext2/definitions/Lint"
	redundant_clone?:                           _#defs."/$defs/ext2/definitions/Lint"
	redundant_closure?:                         _#defs."/$defs/ext2/definitions/Lint"
	redundant_closure_call?:                    _#defs."/$defs/ext2/definitions/Lint"
	redundant_closure_for_method_calls?:        _#defs."/$defs/ext2/definitions/Lint"
	redundant_comparisons?:                     _#defs."/$defs/ext2/definitions/Lint"
	redundant_else?:                            _#defs."/$defs/ext2/definitions/Lint"
	redundant_feature_names?:                   _#defs."/$defs/ext2/definitions/Lint"
	redundant_field_names?:                     _#defs."/$defs/ext2/definitions/Lint"
	redundant_guards?:                          _#defs."/$defs/ext2/definitions/Lint"
	redundant_iter_cloned?:                     _#defs."/$defs/ext2/definitions/Lint"
	redundant_locals?:                          _#defs."/$defs/ext2/definitions/Lint"
	redundant_pattern?:                         _#defs."/$defs/ext2/definitions/Lint"
	redundant_pattern_matching?:                _#defs."/$defs/ext2/definitions/Lint"
	redundant_pub_crate?:                       _#defs."/$defs/ext2/definitions/Lint"
	redundant_slicing?:                         _#defs."/$defs/ext2/definitions/Lint"
	redundant_static_lifetimes?:                _#defs."/$defs/ext2/definitions/Lint"
	redundant_test_prefix?:                     _#defs."/$defs/ext2/definitions/Lint"
	redundant_type_annotations?:                _#defs."/$defs/ext2/definitions/Lint"
	ref_as_ptr?:                                _#defs."/$defs/ext2/definitions/Lint"
	ref_binding_to_reference?:                  _#defs."/$defs/ext2/definitions/Lint"
	ref_option?:                                _#defs."/$defs/ext2/definitions/Lint"
	ref_option_ref?:                            _#defs."/$defs/ext2/definitions/Lint"
	ref_patterns?:                              _#defs."/$defs/ext2/definitions/Lint"
	regex_creation_in_loops?:                   _#defs."/$defs/ext2/definitions/Lint"
	regex_macro?:                               _#defs."/$defs/ext2/definitions/Lint"
	renamed_function_params?:                   _#defs."/$defs/ext2/definitions/Lint"
	repeat_once?:                               _#defs."/$defs/ext2/definitions/Lint"
	repeat_vec_with_capacity?:                  _#defs."/$defs/ext2/definitions/Lint"
	replace_box?:                               _#defs."/$defs/ext2/definitions/Lint"
	replace_consts?:                            _#defs."/$defs/ext2/definitions/Lint"
	repr_packed_without_abi?:                   _#defs."/$defs/ext2/definitions/Lint"
	reserve_after_initialization?:              _#defs."/$defs/ext2/definitions/Lint"
	rest_pat_in_fully_bound_structs?:           _#defs."/$defs/ext2/definitions/Lint"
	restriction?:                               _#defs."/$defs/ext2/definitions/Lint"
	result_filter_map?:                         _#defs."/$defs/ext2/definitions/Lint"
	result_large_err?:                          _#defs."/$defs/ext2/definitions/Lint"
	result_map_or_into_option?:                 _#defs."/$defs/ext2/definitions/Lint"
	result_map_unit_fn?:                        _#defs."/$defs/ext2/definitions/Lint"
	result_unit_err?:                           _#defs."/$defs/ext2/definitions/Lint"
	return_and_then?:                           _#defs."/$defs/ext2/definitions/Lint"
	return_self_not_must_use?:                  _#defs."/$defs/ext2/definitions/Lint"
	reversed_empty_ranges?:                     _#defs."/$defs/ext2/definitions/Lint"
	same_functions_in_if_condition?:            _#defs."/$defs/ext2/definitions/Lint"
	same_item_push?:                            _#defs."/$defs/ext2/definitions/Lint"
	same_length_and_capacity?:                  _#defs."/$defs/ext2/definitions/Lint"
	same_name_method?:                          _#defs."/$defs/ext2/definitions/Lint"
	search_is_some?:                            _#defs."/$defs/ext2/definitions/Lint"
	seek_from_current?:                         _#defs."/$defs/ext2/definitions/Lint"
	seek_to_start_instead_of_rewind?:           _#defs."/$defs/ext2/definitions/Lint"
	self_assignment?:                           _#defs."/$defs/ext2/definitions/Lint"
	self_named_constructors?:                   _#defs."/$defs/ext2/definitions/Lint"
	self_named_module_files?:                   _#defs."/$defs/ext2/definitions/Lint"
	self_only_used_in_recursion?:               _#defs."/$defs/ext2/definitions/Lint"
	semicolon_if_nothing_returned?:             _#defs."/$defs/ext2/definitions/Lint"
	semicolon_inside_block?:                    _#defs."/$defs/ext2/definitions/Lint"
	semicolon_outside_block?:                   _#defs."/$defs/ext2/definitions/Lint"
	separated_literal_suffix?:                  _#defs."/$defs/ext2/definitions/Lint"
	serde_api_misuse?:                          _#defs."/$defs/ext2/definitions/Lint"
	set_contains_or_insert?:                    _#defs."/$defs/ext2/definitions/Lint"
	shadow_reuse?:                              _#defs."/$defs/ext2/definitions/Lint"
	shadow_same?:                               _#defs."/$defs/ext2/definitions/Lint"
	shadow_unrelated?:                          _#defs."/$defs/ext2/definitions/Lint"
	short_circuit_statement?:                   _#defs."/$defs/ext2/definitions/Lint"
	should_assert_eq?:                          _#defs."/$defs/ext2/definitions/Lint"
	should_implement_trait?:                    _#defs."/$defs/ext2/definitions/Lint"
	should_panic_without_expect?:               _#defs."/$defs/ext2/definitions/Lint"
	significant_drop_in_scrutinee?:             _#defs."/$defs/ext2/definitions/Lint"
	significant_drop_tightening?:               _#defs."/$defs/ext2/definitions/Lint"
	similar_names?:                             _#defs."/$defs/ext2/definitions/Lint"
	single_call_fn?:                            _#defs."/$defs/ext2/definitions/Lint"
	single_char_add_str?:                       _#defs."/$defs/ext2/definitions/Lint"
	single_char_lifetime_names?:                _#defs."/$defs/ext2/definitions/Lint"
	single_char_pattern?:                       _#defs."/$defs/ext2/definitions/Lint"
	single_component_path_imports?:             _#defs."/$defs/ext2/definitions/Lint"
	single_element_loop?:                       _#defs."/$defs/ext2/definitions/Lint"
	single_match?:                              _#defs."/$defs/ext2/definitions/Lint"
	single_match_else?:                         _#defs."/$defs/ext2/definitions/Lint"
	single_option_map?:                         _#defs."/$defs/ext2/definitions/Lint"
	single_range_in_vec_init?:                  _#defs."/$defs/ext2/definitions/Lint"
	size_of_in_element_count?:                  _#defs."/$defs/ext2/definitions/Lint"
	size_of_ref?:                               _#defs."/$defs/ext2/definitions/Lint"
	skip_while_next?:                           _#defs."/$defs/ext2/definitions/Lint"
	sliced_string_as_bytes?:                    _#defs."/$defs/ext2/definitions/Lint"
	slow_vector_initialization?:                _#defs."/$defs/ext2/definitions/Lint"
	stable_sort_primitive?:                     _#defs."/$defs/ext2/definitions/Lint"
	std_instead_of_alloc?:                      _#defs."/$defs/ext2/definitions/Lint"
	std_instead_of_core?:                       _#defs."/$defs/ext2/definitions/Lint"
	str_split_at_newline?:                      _#defs."/$defs/ext2/definitions/Lint"
	str_to_string?:                             _#defs."/$defs/ext2/definitions/Lint"
	string_add?:                                _#defs."/$defs/ext2/definitions/Lint"
	string_add_assign?:                         _#defs."/$defs/ext2/definitions/Lint"
	string_extend_chars?:                       _#defs."/$defs/ext2/definitions/Lint"
	string_from_utf8_as_bytes?:                 _#defs."/$defs/ext2/definitions/Lint"
	string_lit_as_bytes?:                       _#defs."/$defs/ext2/definitions/Lint"
	string_lit_chars_any?:                      _#defs."/$defs/ext2/definitions/Lint"
	string_slice?:                              _#defs."/$defs/ext2/definitions/Lint"
	string_to_string?:                          _#defs."/$defs/ext2/definitions/Lint"
	strlen_on_c_strings?:                       _#defs."/$defs/ext2/definitions/Lint"
	struct_excessive_bools?:                    _#defs."/$defs/ext2/definitions/Lint"
	struct_field_names?:                        _#defs."/$defs/ext2/definitions/Lint"
	style?:                                     _#defs."/$defs/ext2/definitions/Lint"
	suboptimal_flops?:                          _#defs."/$defs/ext2/definitions/Lint"
	suspicious?:                                _#defs."/$defs/ext2/definitions/Lint"
	suspicious_arithmetic_impl?:                _#defs."/$defs/ext2/definitions/Lint"
	suspicious_assignment_formatting?:          _#defs."/$defs/ext2/definitions/Lint"
	suspicious_command_arg_space?:              _#defs."/$defs/ext2/definitions/Lint"
	suspicious_doc_comments?:                   _#defs."/$defs/ext2/definitions/Lint"
	suspicious_else_formatting?:                _#defs."/$defs/ext2/definitions/Lint"
	suspicious_map?:                            _#defs."/$defs/ext2/definitions/Lint"
	suspicious_op_assign_impl?:                 _#defs."/$defs/ext2/definitions/Lint"
	suspicious_open_options?:                   _#defs."/$defs/ext2/definitions/Lint"
	suspicious_operation_groupings?:            _#defs."/$defs/ext2/definitions/Lint"
	suspicious_splitn?:                         _#defs."/$defs/ext2/definitions/Lint"
	suspicious_to_owned?:                       _#defs."/$defs/ext2/definitions/Lint"
	suspicious_unary_op_formatting?:            _#defs."/$defs/ext2/definitions/Lint"
	suspicious_xor_used_as_pow?:                _#defs."/$defs/ext2/definitions/Lint"
	swap_ptr_to_ref?:                           _#defs."/$defs/ext2/definitions/Lint"
	swap_with_temporary?:                       _#defs."/$defs/ext2/definitions/Lint"
	tabs_in_doc_comments?:                      _#defs."/$defs/ext2/definitions/Lint"
	temporary_assignment?:                      _#defs."/$defs/ext2/definitions/Lint"
	test_attr_in_doctest?:                      _#defs."/$defs/ext2/definitions/Lint"
	tests_outside_test_module?:                 _#defs."/$defs/ext2/definitions/Lint"
	to_digit_is_some?:                          _#defs."/$defs/ext2/definitions/Lint"
	to_string_in_format_args?:                  _#defs."/$defs/ext2/definitions/Lint"
	to_string_trait_impl?:                      _#defs."/$defs/ext2/definitions/Lint"
	todo?:                                      _#defs."/$defs/ext2/definitions/Lint"
	too_long_first_doc_paragraph?:              _#defs."/$defs/ext2/definitions/Lint"
	too_many_arguments?:                        _#defs."/$defs/ext2/definitions/Lint"
	too_many_lines?:                            _#defs."/$defs/ext2/definitions/Lint"
	toplevel_ref_arg?:                          _#defs."/$defs/ext2/definitions/Lint"
	trailing_empty_array?:                      _#defs."/$defs/ext2/definitions/Lint"
	trait_duplication_in_bounds?:               _#defs."/$defs/ext2/definitions/Lint"
	transmute_bytes_to_str?:                    _#defs."/$defs/ext2/definitions/Lint"
	transmute_int_to_bool?:                     _#defs."/$defs/ext2/definitions/Lint"
	transmute_int_to_non_zero?:                 _#defs."/$defs/ext2/definitions/Lint"
	transmute_null_to_fn?:                      _#defs."/$defs/ext2/definitions/Lint"
	transmute_ptr_to_ptr?:                      _#defs."/$defs/ext2/definitions/Lint"
	transmute_ptr_to_ref?:                      _#defs."/$defs/ext2/definitions/Lint"
	transmute_undefined_repr?:                  _#defs."/$defs/ext2/definitions/Lint"
	transmutes_expressible_as_ptr_casts?:       _#defs."/$defs/ext2/definitions/Lint"
	transmuting_null?:                          _#defs."/$defs/ext2/definitions/Lint"
	trim_split_whitespace?:                     _#defs."/$defs/ext2/definitions/Lint"
	trivial_regex?:                             _#defs."/$defs/ext2/definitions/Lint"
	trivially_copy_pass_by_ref?:                _#defs."/$defs/ext2/definitions/Lint"
	try_err?:                                   _#defs."/$defs/ext2/definitions/Lint"
	tuple_array_conversions?:                   _#defs."/$defs/ext2/definitions/Lint"
	type_complexity?:                           _#defs."/$defs/ext2/definitions/Lint"
	type_id_on_box?:                            _#defs."/$defs/ext2/definitions/Lint"
	type_repetition_in_bounds?:                 _#defs."/$defs/ext2/definitions/Lint"
	unbuffered_bytes?:                          _#defs."/$defs/ext2/definitions/Lint"
	unchecked_time_subtraction?:                _#defs."/$defs/ext2/definitions/Lint"
	unconditional_recursion?:                   _#defs."/$defs/ext2/definitions/Lint"
	undocumented_unsafe_blocks?:                _#defs."/$defs/ext2/definitions/Lint"
	unicode_not_nfc?:                           _#defs."/$defs/ext2/definitions/Lint"
	unimplemented?:                             _#defs."/$defs/ext2/definitions/Lint"
	uninhabited_references?:                    _#defs."/$defs/ext2/definitions/Lint"
	uninit_assumed_init?:                       _#defs."/$defs/ext2/definitions/Lint"
	uninit_vec?:                                _#defs."/$defs/ext2/definitions/Lint"
	uninlined_format_args?:                     _#defs."/$defs/ext2/definitions/Lint"
	unit_arg?:                                  _#defs."/$defs/ext2/definitions/Lint"
	unit_cmp?:                                  _#defs."/$defs/ext2/definitions/Lint"
	unit_hash?:                                 _#defs."/$defs/ext2/definitions/Lint"
	unit_return_expecting_ord?:                 _#defs."/$defs/ext2/definitions/Lint"
	unnecessary_box_returns?:                   _#defs."/$defs/ext2/definitions/Lint"
	unnecessary_cast?:                          _#defs."/$defs/ext2/definitions/Lint"
	unnecessary_clippy_cfg?:                    _#defs."/$defs/ext2/definitions/Lint"
	unnecessary_debug_formatting?:              _#defs."/$defs/ext2/definitions/Lint"
	unnecessary_fallible_conversions?:          _#defs."/$defs/ext2/definitions/Lint"
	unnecessary_filter_map?:                    _#defs."/$defs/ext2/definitions/Lint"
	unnecessary_find_map?:                      _#defs."/$defs/ext2/definitions/Lint"
	unnecessary_first_then_check?:              _#defs."/$defs/ext2/definitions/Lint"
	unnecessary_fold?:                          _#defs."/$defs/ext2/definitions/Lint"
	unnecessary_get_then_check?:                _#defs."/$defs/ext2/definitions/Lint"
	unnecessary_join?:                          _#defs."/$defs/ext2/definitions/Lint"
	unnecessary_lazy_evaluations?:              _#defs."/$defs/ext2/definitions/Lint"
	unnecessary_literal_bound?:                 _#defs."/$defs/ext2/definitions/Lint"
	unnecessary_literal_unwrap?:                _#defs."/$defs/ext2/definitions/Lint"
	unnecessary_map_on_constructor?:            _#defs."/$defs/ext2/definitions/Lint"
	unnecessary_map_or?:                        _#defs."/$defs/ext2/definitions/Lint"
	unnecessary_min_or_max?:                    _#defs."/$defs/ext2/definitions/Lint"
	unnecessary_mut_passed?:                    _#defs."/$defs/ext2/definitions/Lint"
	unnecessary_operation?:                     _#defs."/$defs/ext2/definitions/Lint"
	unnecessary_option_map_or_else?:            _#defs."/$defs/ext2/definitions/Lint"
	unnecessary_owned_empty_strings?:           _#defs."/$defs/ext2/definitions/Lint"
	unnecessary_result_map_or_else?:            _#defs."/$defs/ext2/definitions/Lint"
	unnecessary_safety_comment?:                _#defs."/$defs/ext2/definitions/Lint"
	unnecessary_safety_doc?:                    _#defs."/$defs/ext2/definitions/Lint"
	unnecessary_self_imports?:                  _#defs."/$defs/ext2/definitions/Lint"
	unnecessary_semicolon?:                     _#defs."/$defs/ext2/definitions/Lint"
	unnecessary_sort_by?:                       _#defs."/$defs/ext2/definitions/Lint"
	unnecessary_struct_initialization?:         _#defs."/$defs/ext2/definitions/Lint"
	unnecessary_to_owned?:                      _#defs."/$defs/ext2/definitions/Lint"
	unnecessary_trailing_comma?:                _#defs."/$defs/ext2/definitions/Lint"
	unnecessary_unwrap?:                        _#defs."/$defs/ext2/definitions/Lint"
	unnecessary_wraps?:                         _#defs."/$defs/ext2/definitions/Lint"
	unneeded_field_pattern?:                    _#defs."/$defs/ext2/definitions/Lint"
	unneeded_struct_pattern?:                   _#defs."/$defs/ext2/definitions/Lint"
	unneeded_wildcard_pattern?:                 _#defs."/$defs/ext2/definitions/Lint"
	unnested_or_patterns?:                      _#defs."/$defs/ext2/definitions/Lint"
	unreachable?:                               _#defs."/$defs/ext2/definitions/Lint"
	unreadable_literal?:                        _#defs."/$defs/ext2/definitions/Lint"
	unsafe_derive_deserialize?:                 _#defs."/$defs/ext2/definitions/Lint"
	unsafe_removed_from_name?:                  _#defs."/$defs/ext2/definitions/Lint"
	unsafe_vector_initialization?:              _#defs."/$defs/ext2/definitions/Lint"
	unseparated_literal_suffix?:                _#defs."/$defs/ext2/definitions/Lint"
	unsound_collection_transmute?:              _#defs."/$defs/ext2/definitions/Lint"
	unstable_as_mut_slice?:                     _#defs."/$defs/ext2/definitions/Lint"
	unstable_as_slice?:                         _#defs."/$defs/ext2/definitions/Lint"
	unused_async?:                              _#defs."/$defs/ext2/definitions/Lint"
	unused_collect?:                            _#defs."/$defs/ext2/definitions/Lint"
	unused_enumerate_index?:                    _#defs."/$defs/ext2/definitions/Lint"
	unused_format_specs?:                       _#defs."/$defs/ext2/definitions/Lint"
	unused_io_amount?:                          _#defs."/$defs/ext2/definitions/Lint"
	unused_peekable?:                           _#defs."/$defs/ext2/definitions/Lint"
	unused_result_ok?:                          _#defs."/$defs/ext2/definitions/Lint"
	unused_rounding?:                           _#defs."/$defs/ext2/definitions/Lint"
	unused_self?:                               _#defs."/$defs/ext2/definitions/Lint"
	unused_trait_names?:                        _#defs."/$defs/ext2/definitions/Lint"
	unused_unit?:                               _#defs."/$defs/ext2/definitions/Lint"
	unusual_byte_groupings?:                    _#defs."/$defs/ext2/definitions/Lint"
	unwrap_in_result?:                          _#defs."/$defs/ext2/definitions/Lint"
	unwrap_or_default?:                         _#defs."/$defs/ext2/definitions/Lint"
	unwrap_used?:                               _#defs."/$defs/ext2/definitions/Lint"
	upper_case_acronyms?:                       _#defs."/$defs/ext2/definitions/Lint"
	use_debug?:                                 _#defs."/$defs/ext2/definitions/Lint"
	use_self?:                                  _#defs."/$defs/ext2/definitions/Lint"
	used_underscore_binding?:                   _#defs."/$defs/ext2/definitions/Lint"
	used_underscore_items?:                     _#defs."/$defs/ext2/definitions/Lint"
	useless_asref?:                             _#defs."/$defs/ext2/definitions/Lint"
	useless_attribute?:                         _#defs."/$defs/ext2/definitions/Lint"
	useless_concat?:                            _#defs."/$defs/ext2/definitions/Lint"
	useless_conversion?:                        _#defs."/$defs/ext2/definitions/Lint"
	useless_format?:                            _#defs."/$defs/ext2/definitions/Lint"
	useless_let_if_seq?:                        _#defs."/$defs/ext2/definitions/Lint"
	useless_nonzero_new_unchecked?:             _#defs."/$defs/ext2/definitions/Lint"
	useless_transmute?:                         _#defs."/$defs/ext2/definitions/Lint"
	useless_vec?:                               _#defs."/$defs/ext2/definitions/Lint"
	vec_box?:                                   _#defs."/$defs/ext2/definitions/Lint"
	vec_init_then_push?:                        _#defs."/$defs/ext2/definitions/Lint"
	vec_resize_to_zero?:                        _#defs."/$defs/ext2/definitions/Lint"
	verbose_bit_mask?:                          _#defs."/$defs/ext2/definitions/Lint"
	verbose_file_reads?:                        _#defs."/$defs/ext2/definitions/Lint"
	volatile_composites?:                       _#defs."/$defs/ext2/definitions/Lint"
	waker_clone_wake?:                          _#defs."/$defs/ext2/definitions/Lint"
	while_float?:                               _#defs."/$defs/ext2/definitions/Lint"
	while_immutable_condition?:                 _#defs."/$defs/ext2/definitions/Lint"
	while_let_loop?:                            _#defs."/$defs/ext2/definitions/Lint"
	while_let_on_iterator?:                     _#defs."/$defs/ext2/definitions/Lint"
	wildcard_dependencies?:                     _#defs."/$defs/ext2/definitions/Lint"
	wildcard_enum_match_arm?:                   _#defs."/$defs/ext2/definitions/Lint"
	wildcard_imports?:                          _#defs."/$defs/ext2/definitions/Lint"
	wildcard_in_or_patterns?:                   _#defs."/$defs/ext2/definitions/Lint"
	write_literal?:                             _#defs."/$defs/ext2/definitions/Lint"
	write_with_newline?:                        _#defs."/$defs/ext2/definitions/Lint"
	writeln_empty_string?:                      _#defs."/$defs/ext2/definitions/Lint"
	wrong_pub_self_convention?:                 _#defs."/$defs/ext2/definitions/Lint"
	wrong_self_convention?:                     _#defs."/$defs/ext2/definitions/Lint"
	wrong_transmute?:                           _#defs."/$defs/ext2/definitions/Lint"
	zero_divided_by_zero?:                      _#defs."/$defs/ext2/definitions/Lint"
	zero_prefixed_literal?:                     _#defs."/$defs/ext2/definitions/Lint"
	zero_ptr?:                                  _#defs."/$defs/ext2/definitions/Lint"
	zero_repeat_side_effects?:                  _#defs."/$defs/ext2/definitions/Lint"
	zero_sized_map_values?:                     _#defs."/$defs/ext2/definitions/Lint"
	zombie_processes?:                          _#defs."/$defs/ext2/definitions/Lint"
	zst_offset?:                                _#defs."/$defs/ext2/definitions/Lint"
	{[!~"^(absolute_paths|absurd_extreme_comparisons|all|alloc_instead_of_core|allow_attributes|allow_attributes_without_reason|almost_complete_range|almost_swapped|approx_constant|arbitrary_source_item_ordering|arc_with_non_send_sync|arithmetic_side_effects|as_conversions|as_pointer_underscore|as_ptr_cast_mut|as_underscore|assertions_on_constants|assertions_on_result_states|assign_op_pattern|assign_ops|assigning_clones|async_yields_async|await_holding_invalid_type|await_holding_lock|await_holding_refcell_ref|bad_bit_mask|big_endian_bytes|bind_instead_of_map|blanket_clippy_restriction_lints|blocks_in_conditions|bool_assert_comparison|bool_comparison|bool_to_int_with_if|borrow_as_ptr|borrow_deref_ref|borrow_interior_mutable_const|borrowed_box|box_collection|box_default|boxed_local|branches_sharing_code|builtin_type_shadow|byte_char_slices|bytes_count_to_len|bytes_nth|cargo|cargo_common_metadata|case_sensitive_file_extension_comparisons|cast_abs_to_unsigned|cast_enum_constructor|cast_enum_truncation|cast_lossless|cast_nan_to_int|cast_possible_truncation|cast_possible_wrap|cast_precision_loss|cast_ptr_alignment|cast_sign_loss|cast_slice_different_sizes|cast_slice_from_raw_parts|cfg_not_test|char_indices_as_byte_indices|char_lit_as_u8|chars_last_cmp|chars_next_cmp|checked_conversions|clear_with_drain|clone_on_copy|clone_on_ref_ptr|cloned_instead_of_copied|cloned_ref_to_slice_refs|cmp_null|cmp_owned|coerce_container_to_any|cognitive_complexity|collapsible_else_if|collapsible_if|collapsible_match|collapsible_str_replace|collection_is_never_read|comparison_chain|comparison_to_empty|complexity|confusing_method_to_numeric_cast|const_is_empty|copy_iterator|correctness|crate_in_macro_def|create_dir|crosspointer_transmute|dbg_macro|debug_assert_with_mut_call|decimal_bitwise_operands|decimal_literal_representation|declare_interior_mutable_const|default_constructed_unit_structs|default_instead_of_iter_empty|default_numeric_fallback|default_trait_access|default_union_representation|deprecated|deprecated_cfg_attr|deprecated_clippy_cfg_attr|deprecated_semver|deref_addrof|deref_by_slicing|derivable_impls|derive_ord_xor_partial_ord|derive_partial_eq_without_eq|derived_hash_with_manual_eq|disallowed_fields|disallowed_macros|disallowed_methods|disallowed_names|disallowed_script_idents|disallowed_types|diverging_sub_expression|doc_broken_link|doc_comment_double_space_linebreaks|doc_include_without_cfg|doc_lazy_continuation|doc_link_code|doc_link_with_quotes|doc_markdown|doc_nested_refdefs|doc_overindented_list_items|doc_paragraphs_missing_punctuation|doc_suspicious_footnotes|double_comparisons|double_ended_iterator_last|double_must_use|double_parens|drain_collect|drop_non_drop|duplicate_mod|duplicate_underscore_argument|duplicated_attributes|duration_suboptimal_units|duration_subsec|eager_transmute|elidable_lifetime_names|else_if_without_else|empty_docs|empty_drop|empty_enum_variants_with_brackets|empty_enums|empty_line_after_doc_comments|empty_line_after_outer_attr|empty_loop|empty_structs_with_brackets|enum_clike_unportable_variant|enum_glob_use|enum_variant_names|eq_op|equatable_if_let|erasing_op|err_expect|error_impl_error|excessive_nesting|excessive_precision|exhaustive_enums|exhaustive_structs|exit|expect_fun_call|expect_used|expl_impl_clone_on_copy|explicit_auto_deref|explicit_counter_loop|explicit_deref_methods|explicit_into_iter_loop|explicit_iter_loop|explicit_write|extend_from_slice|extend_with_drain|extra_unused_lifetimes|extra_unused_type_parameters|fallible_impl_from|field_reassign_with_default|field_scoped_visibility_modifiers|filetype_is_file|filter_map_bool_then|filter_map_identity|filter_map_next|filter_next|flat_map_identity|flat_map_option|float_arithmetic|float_cmp|float_cmp_const|float_equality_without_abs|fn_params_excessive_bools|fn_to_numeric_cast|fn_to_numeric_cast_any|fn_to_numeric_cast_with_truncation|for_kv_map|forget_non_drop|format_collect|format_in_format_args|format_push_string|four_forward_slashes|from_iter_instead_of_collect|from_over_into|from_raw_with_void_ptr|from_str_radix_10|future_not_send|get_first|get_last_with_len|get_unwrap|host_endian_bytes|identity_op|if_let_mutex|if_not_else|if_same_then_else|if_then_some_else_none|ifs_same_cond|ignore_without_reason|ignored_unit_patterns|impl_hash_borrow_with_str_and_bytes|impl_trait_in_params|implicit_clone|implicit_hasher|implicit_return|implicit_saturating_add|implicit_saturating_sub|implied_bounds_in_impls|impossible_comparisons|imprecise_flops|incompatible_msrv|inconsistent_digit_grouping|inconsistent_struct_constructor|index_refutable_slice|indexing_slicing|ineffective_bit_mask|ineffective_open_options|inefficient_to_string|infallible_destructuring_match|infallible_try_from|infinite_iter|infinite_loop|inherent_to_string|inherent_to_string_shadow_display|init_numbered_fields|inline_always|inline_asm_x86_att_syntax|inline_asm_x86_intel_syntax|inline_fn_without_body|inspect_for_each|int_plus_one|integer_division|integer_division_remainder_used|into_iter_on_ref|into_iter_without_iter|invalid_regex|invalid_upcast_comparisons|inverted_saturating_sub|invisible_characters|io_other_error|ip_constant|is_digit_ascii_radix|items_after_statements|items_after_test_module|iter_cloned_collect|iter_count|iter_filter_is_ok|iter_filter_is_some|iter_kv_map|iter_next_loop|iter_next_slice|iter_not_returning_iterator|iter_nth|iter_nth_zero|iter_on_empty_collections|iter_on_single_items|iter_out_of_bounds|iter_over_hash_type|iter_overeager_cloned|iter_skip_next|iter_skip_zero|iter_with_drain|iter_without_into_iter|iterator_step_by_zero|join_absolute_paths|just_underscores_and_digits|large_const_arrays|large_digit_groups|large_enum_variant|large_futures|large_include_file|large_stack_arrays|large_stack_frames|large_types_passed_by_value|legacy_numeric_constants|len_without_is_empty|len_zero|let_and_return|let_underscore_future|let_underscore_lock|let_underscore_must_use|let_underscore_untyped|let_unit_value|let_with_type_underscore|lines_filter_map_ok|linkedlist|lint_groups_priority|literal_string_with_formatting_args|little_endian_bytes|lossy_float_literal|macro_metavars_in_unsafe|macro_use_imports|main_recursion|manual_abs_diff|manual_assert|manual_async_fn|manual_bits|manual_c_str_literals|manual_checked_ops|manual_clamp|manual_contains|manual_dangling_ptr|manual_div_ceil|manual_filter|manual_filter_map|manual_find|manual_find_map|manual_flatten|manual_hash_one|manual_ignore_case_cmp|manual_ilog2|manual_inspect|manual_instant_elapsed|manual_is_ascii_check|manual_is_finite|manual_is_infinite|manual_is_multiple_of|manual_is_power_of_two|manual_is_variant_and|manual_let_else|manual_main_separator_str|manual_map|manual_memcpy|manual_midpoint|manual_next_back|manual_non_exhaustive|manual_noop_waker|manual_ok_err|manual_ok_or|manual_option_as_slice|manual_option_zip|manual_pattern_char_comparison|manual_pop_if|manual_range_contains|manual_range_patterns|manual_rem_euclid|manual_repeat_n|manual_retain|manual_rotate|manual_saturating_arithmetic|manual_slice_fill|manual_slice_size_calculation|manual_split_once|manual_str_repeat|manual_string_new|manual_strip|manual_swap|manual_take|manual_try_fold|manual_unwrap_or|manual_unwrap_or_default|manual_while_let_some|many_single_char_names|map_all_any_identity|map_clone|map_collect_result_unit|map_entry|map_err_ignore|map_flatten|map_identity|map_unwrap_or|map_with_unused_argument_over_ranges|match_as_ref|match_bool|match_like_matches_macro|match_on_vec_items|match_overlapping_arm|match_ref_pats|match_result_ok|match_same_arms|match_single_binding|match_str_case_mismatch|match_wild_err_arm|match_wildcard_for_single_variants|maybe_infinite_iter|mem_forget|mem_replace_option_with_none|mem_replace_option_with_some|mem_replace_with_default|mem_replace_with_uninit|min_ident_chars|min_max|misaligned_transmute|mismatching_type_param_order|misnamed_getters|misrefactored_assign_op|missing_assert_message|missing_asserts_for_indexing|missing_const_for_fn|missing_const_for_thread_local|missing_docs_in_private_items|missing_enforced_import_renames|missing_errors_doc|missing_fields_in_debug|missing_inline_in_public_items|missing_panics_doc|missing_safety_doc|missing_spin_loop|missing_trait_methods|missing_transmute_annotations|mistyped_literal_suffixes|mixed_attributes_style|mixed_case_hex_literals|mixed_read_write_in_expression|mod_module_files|module_inception|module_name_repetitions|modulo_arithmetic|modulo_one|multi_assignments|multiple_bound_locations|multiple_crate_versions|multiple_inherent_impl|multiple_unsafe_ops_per_block|must_use_candidate|must_use_unit|mut_from_ref|mut_mut|mut_mutex_lock|mut_range_bound|mutable_key_type|mutex_atomic|mutex_integer|naive_bytecount|needless_arbitrary_self_type|needless_as_bytes|needless_bitwise_bool|needless_bool|needless_bool_assign|needless_borrow|needless_borrowed_reference|needless_borrows_for_generic_args|needless_character_iteration|needless_collect|needless_continue|needless_doctest_main|needless_else|needless_for_each|needless_ifs|needless_late_init|needless_lifetimes|needless_match|needless_maybe_sized|needless_option_as_deref|needless_option_take|needless_parens_on_range_literals|needless_pass_by_ref_mut|needless_pass_by_value|needless_pub_self|needless_question_mark|needless_range_loop|needless_raw_string_hashes|needless_raw_strings|needless_return|needless_return_with_question_mark|needless_splitn|needless_type_cast|needless_update|neg_cmp_op_on_partial_ord|neg_multiply|negative_feature_names|never_loop|new_ret_no_self|new_without_default|no_effect|no_effect_replace|no_effect_underscore_binding|no_mangle_with_rust_abi|non_ascii_literal|non_canonical_clone_impl|non_canonical_partial_ord_impl|non_minimal_cfg|non_octal_unix_permissions|non_send_fields_in_send_ty|non_std_lazy_statics|non_zero_suggestions|nonminimal_bool|nonsensical_open_options|nonstandard_macro_braces|not_unsafe_ptr_arg_deref|nursery|obfuscated_if_else|octal_escapes|ok_expect|only_used_in_recursion|op_ref|option_as_ref_cloned|option_as_ref_deref|option_env_unwrap|option_filter_map|option_if_let_else|option_map_or_err_ok|option_map_or_none|option_map_unit_fn|option_option|or_fun_call|or_then_unwrap|out_of_bounds_indexing|overly_complex_bool_expr|owned_cow|panic|panic_in_result_fn|panicking_overflow_checks|panicking_unwrap|partial_pub_fields|partialeq_ne_impl|partialeq_to_none|path_buf_push_overwrite|path_ends_with_ext|pathbuf_init_then_push|pattern_type_mismatch|pedantic|perf|permissions_set_readonly_false|pointer_format|pointers_in_nomem_asm_block|possible_missing_comma|possible_missing_else|precedence|precedence_bits|print_in_format_impl|print_literal|print_stderr|print_stdout|print_with_newline|println_empty_string|ptr_arg|ptr_as_ptr|ptr_cast_constness|ptr_eq|ptr_offset_by_literal|ptr_offset_with_cast|pub_enum_variant_names|pub_underscore_fields|pub_use|pub_with_shorthand|pub_without_shorthand|question_mark|question_mark_used|range_minus_one|range_plus_one|range_step_by_zero|range_zip_with_len|rc_buffer|rc_clone_in_vec_init|rc_mutex|read_line_without_trim|read_zero_byte_vec|readonly_write_lock|recursive_format_impl|redundant_allocation|redundant_as_str|redundant_async_block|redundant_at_rest_pattern|redundant_clone|redundant_closure|redundant_closure_call|redundant_closure_for_method_calls|redundant_comparisons|redundant_else|redundant_feature_names|redundant_field_names|redundant_guards|redundant_iter_cloned|redundant_locals|redundant_pattern|redundant_pattern_matching|redundant_pub_crate|redundant_slicing|redundant_static_lifetimes|redundant_test_prefix|redundant_type_annotations|ref_as_ptr|ref_binding_to_reference|ref_option|ref_option_ref|ref_patterns|regex_creation_in_loops|regex_macro|renamed_function_params|repeat_once|repeat_vec_with_capacity|replace_box|replace_consts|repr_packed_without_abi|reserve_after_initialization|rest_pat_in_fully_bound_structs|restriction|result_filter_map|result_large_err|result_map_or_into_option|result_map_unit_fn|result_unit_err|return_and_then|return_self_not_must_use|reversed_empty_ranges|same_functions_in_if_condition|same_item_push|same_length_and_capacity|same_name_method|search_is_some|seek_from_current|seek_to_start_instead_of_rewind|self_assignment|self_named_constructors|self_named_module_files|self_only_used_in_recursion|semicolon_if_nothing_returned|semicolon_inside_block|semicolon_outside_block|separated_literal_suffix|serde_api_misuse|set_contains_or_insert|shadow_reuse|shadow_same|shadow_unrelated|short_circuit_statement|should_assert_eq|should_implement_trait|should_panic_without_expect|significant_drop_in_scrutinee|significant_drop_tightening|similar_names|single_call_fn|single_char_add_str|single_char_lifetime_names|single_char_pattern|single_component_path_imports|single_element_loop|single_match|single_match_else|single_option_map|single_range_in_vec_init|size_of_in_element_count|size_of_ref|skip_while_next|sliced_string_as_bytes|slow_vector_initialization|stable_sort_primitive|std_instead_of_alloc|std_instead_of_core|str_split_at_newline|str_to_string|string_add|string_add_assign|string_extend_chars|string_from_utf8_as_bytes|string_lit_as_bytes|string_lit_chars_any|string_slice|string_to_string|strlen_on_c_strings|struct_excessive_bools|struct_field_names|style|suboptimal_flops|suspicious|suspicious_arithmetic_impl|suspicious_assignment_formatting|suspicious_command_arg_space|suspicious_doc_comments|suspicious_else_formatting|suspicious_map|suspicious_op_assign_impl|suspicious_open_options|suspicious_operation_groupings|suspicious_splitn|suspicious_to_owned|suspicious_unary_op_formatting|suspicious_xor_used_as_pow|swap_ptr_to_ref|swap_with_temporary|tabs_in_doc_comments|temporary_assignment|test_attr_in_doctest|tests_outside_test_module|to_digit_is_some|to_string_in_format_args|to_string_trait_impl|todo|too_long_first_doc_paragraph|too_many_arguments|too_many_lines|toplevel_ref_arg|trailing_empty_array|trait_duplication_in_bounds|transmute_bytes_to_str|transmute_int_to_bool|transmute_int_to_non_zero|transmute_null_to_fn|transmute_ptr_to_ptr|transmute_ptr_to_ref|transmute_undefined_repr|transmutes_expressible_as_ptr_casts|transmuting_null|trim_split_whitespace|trivial_regex|trivially_copy_pass_by_ref|try_err|tuple_array_conversions|type_complexity|type_id_on_box|type_repetition_in_bounds|unbuffered_bytes|unchecked_time_subtraction|unconditional_recursion|undocumented_unsafe_blocks|unicode_not_nfc|unimplemented|uninhabited_references|uninit_assumed_init|uninit_vec|uninlined_format_args|unit_arg|unit_cmp|unit_hash|unit_return_expecting_ord|unnecessary_box_returns|unnecessary_cast|unnecessary_clippy_cfg|unnecessary_debug_formatting|unnecessary_fallible_conversions|unnecessary_filter_map|unnecessary_find_map|unnecessary_first_then_check|unnecessary_fold|unnecessary_get_then_check|unnecessary_join|unnecessary_lazy_evaluations|unnecessary_literal_bound|unnecessary_literal_unwrap|unnecessary_map_on_constructor|unnecessary_map_or|unnecessary_min_or_max|unnecessary_mut_passed|unnecessary_operation|unnecessary_option_map_or_else|unnecessary_owned_empty_strings|unnecessary_result_map_or_else|unnecessary_safety_comment|unnecessary_safety_doc|unnecessary_self_imports|unnecessary_semicolon|unnecessary_sort_by|unnecessary_struct_initialization|unnecessary_to_owned|unnecessary_trailing_comma|unnecessary_unwrap|unnecessary_wraps|unneeded_field_pattern|unneeded_struct_pattern|unneeded_wildcard_pattern|unnested_or_patterns|unreachable|unreadable_literal|unsafe_derive_deserialize|unsafe_removed_from_name|unsafe_vector_initialization|unseparated_literal_suffix|unsound_collection_transmute|unstable_as_mut_slice|unstable_as_slice|unused_async|unused_collect|unused_enumerate_index|unused_format_specs|unused_io_amount|unused_peekable|unused_result_ok|unused_rounding|unused_self|unused_trait_names|unused_unit|unusual_byte_groupings|unwrap_in_result|unwrap_or_default|unwrap_used|upper_case_acronyms|use_debug|use_self|used_underscore_binding|used_underscore_items|useless_asref|useless_attribute|useless_concat|useless_conversion|useless_format|useless_let_if_seq|useless_nonzero_new_unchecked|useless_transmute|useless_vec|vec_box|vec_init_then_push|vec_resize_to_zero|verbose_bit_mask|verbose_file_reads|volatile_composites|waker_clone_wake|while_float|while_immutable_condition|while_let_loop|while_let_on_iterator|wildcard_dependencies|wildcard_enum_match_arm|wildcard_imports|wildcard_in_or_patterns|write_literal|write_with_newline|writeln_empty_string|wrong_pub_self_convention|wrong_self_convention|wrong_transmute|zero_divided_by_zero|zero_prefixed_literal|zero_ptr|zero_repeat_side_effects|zero_sized_map_values|zombie_processes|zst_offset)$"]: _#defs."/$defs/ext2/definitions/Lint"}
}

// Cargo Lints
//
// Lint settings for Cargo individual lints and lint groups.
#ext3: {
	blanket_hint_mostly_unused?:   _#defs."/$defs/ext3/definitions/Lint"
	implicit_minimum_version_req?: _#defs."/$defs/ext3/definitions/Lint"
	unknown_lints?:                _#defs."/$defs/ext3/definitions/Lint"
	complexity?:                   _#defs."/$defs/ext3/definitions/Lint"
	correctness?:                  _#defs."/$defs/ext3/definitions/Lint"
	nursery?:                      _#defs."/$defs/ext3/definitions/Lint"
	pedantic?:                     _#defs."/$defs/ext3/definitions/Lint"
	perf?:                         _#defs."/$defs/ext3/definitions/Lint"
	restriction?:                  _#defs."/$defs/ext3/definitions/Lint"
	style?:                        _#defs."/$defs/ext3/definitions/Lint"
	suspicious?:                   _#defs."/$defs/ext3/definitions/Lint"
	{[!~"^(blanket_hint_mostly_unused|implicit_minimum_version_req|unknown_lints|complexity|correctness|nursery|pedantic|perf|restriction|style|suspicious)$"]: _#defs."/$defs/ext3/definitions/Lint"}
}

// quikrun
//
// Configuration for quikrun, a CLI tool to run code files instantly without
// typing complex commands in terminal.
#ext4: close({
	// Path to the JSON schema
	$schema?: string

	// Custom shell to run commands in
	shell?: matchN(>=1, [
		string,
		close({
			// Custom shell for Windows
			win?: string

			// Custom shell for Linux
			linux?: string

			// Custom shell for macOS (Darwin)
			darwin?: string
		})
	])

	// Clear the terminal before executing commands
	clear_terminal?: bool

	// Show time taken to execute the script
	show_time_took?: bool

	// Show the actual command that is being run
	show_command?: bool

	// Show the shell being used for execution
	show_shell?: bool

	// Show the divider line before command stdout/stderr
	show_divider?: bool

	// Directory to store temporary execution files
	temp_dir?: matchN(>=1, [string, null])

	// Change directory to the folder containing the file before execution
	cd_to_file_dir?: bool

	// Keep generated binaries or temporary files after execution
	keep_artifacts?: bool

	// Controls closing behavior after execution
	auto_close?: matchN(>=1, ["always" | "never" | "on_success", >=0])

	// Command Templates by file extension
	commands?: [string]: _#defs."/$defs/ext4/definitions/commandValue"
})

// Detailed Lint
_#defs: "/$defs/ext0/definitions/DetailedLint": {
	level?: _#defs."/$defs/ext0/definitions/LintLevel"

	// The priority that controls which lints or [lint
	// groups](https://doc.rust-lang.org/rustc/lints/groups.html) override other
	// lint groups. Lower (particularly negative) numbers have lower priority,
	// being overridden by higher numbers, and show up first on the command-line to
	// tools like rustc.
	priority?: int

	// A list of `cfg` expressions that this lint should check for.
	"check-cfg"?: [...string]
	...
}

// Lint
_#defs: "/$defs/ext0/definitions/Lint": matchN(>=1, [
	_#defs."/$defs/ext0/definitions/LintLevel",
	_#defs."/$defs/ext0/definitions/DetailedLint",
])

// Lint Level
//
// Specify the [lint level](https://doc.rust-lang.org/rustc/lints/levels.html)
// for a lint or lint group.
_#defs: "/$defs/ext0/definitions/LintLevel": "forbid" | "deny" | "warn" | "allow"

// Detailed Lint
_#defs: "/$defs/ext1/definitions/DetailedLint": {
	level?: _#defs."/$defs/ext1/definitions/LintLevel"

	// The priority that controls which lints or [lint
	// groups](https://doc.rust-lang.org/rustc/lints/groups.html) override other
	// lint groups. Lower (particularly negative) numbers have lower priority,
	// being overridden by higher numbers, and show up first on the command-line to
	// tools like rustc.
	priority?: int
	...
}

// Lint
_#defs: "/$defs/ext1/definitions/Lint": matchN(>=1, [
	_#defs."/$defs/ext1/definitions/LintLevel",
	_#defs."/$defs/ext1/definitions/DetailedLint",
])

// Lint Level
//
// Specify the [lint level](https://doc.rust-lang.org/rustc/lints/levels.html)
// for a lint or lint group.
_#defs: "/$defs/ext1/definitions/LintLevel": "forbid" | "deny" | "warn" | "allow"

// Detailed Lint
_#defs: "/$defs/ext2/definitions/DetailedLint": {
	level?: _#defs."/$defs/ext2/definitions/LintLevel"

	// The priority that controls which lints or [lint
	// groups](https://doc.rust-lang.org/rustc/lints/groups.html) override other
	// lint groups. Lower (particularly negative) numbers have lower priority,
	// being overridden by higher numbers, and show up first on the command-line to
	// tools like rustc.
	priority?: int

	// A list of `cfg` expressions that this lint should check for.
	"check-cfg"?: [...string]
	...
}

// Lint
_#defs: "/$defs/ext2/definitions/Lint": matchN(>=1, [
	_#defs."/$defs/ext2/definitions/LintLevel",
	_#defs."/$defs/ext2/definitions/DetailedLint",
])

// Lint Level
//
// Specify the [lint level](https://doc.rust-lang.org/rustc/lints/levels.html)
// for a lint or lint group.
_#defs: "/$defs/ext2/definitions/LintLevel": "forbid" | "deny" | "warn" | "allow"

// Detailed Lint
_#defs: "/$defs/ext3/definitions/DetailedLint": {
	level?: _#defs."/$defs/ext3/definitions/LintLevel"

	// The priority that controls which lints or lint groups override other lint
	// groups. Lower (particularly negative) numbers have lower priority, being
	// overridden by higher numbers, and show up first on the command-line to tools
	// like rustc.
	priority?: int
	...
}

// Lint
_#defs: "/$defs/ext3/definitions/Lint": matchN(>=1, [
	_#defs."/$defs/ext3/definitions/LintLevel",
	_#defs."/$defs/ext3/definitions/DetailedLint",
])

// Lint Level
//
// Specify the lint level for a lint or lint group.
_#defs: "/$defs/ext3/definitions/LintLevel": "forbid" | "deny" | "warn" | "allow"

// Command string, fallback array, or platform-specific object
_#defs: "/$defs/ext4/definitions/commandValue": matchN(>=1, [
	_#defs."/$defs/ext4/definitions/singleCommand",
	[..._#defs."/$defs/ext4/definitions/commandValue"],
	_#defs."/$defs/ext4/definitions/shellFamilySpecific",
])

_#defs: "/$defs/ext4/definitions/compileRun": close({
	// Command template to compile the file before running (e.g. 'g++ {file} -o {out}')
	compile?: string

	// Command template to execute the compiled binary (e.g. '{out}')
	run?: string
})

_#defs: "/$defs/ext4/definitions/osSpecific": close({
	linux?:  _#defs."/$defs/ext4/definitions/commandValue"
	darwin?: _#defs."/$defs/ext4/definitions/commandValue"
	win?:    _#defs."/$defs/ext4/definitions/commandValue"
})

_#defs: "/$defs/ext4/definitions/shellFamilySpecific": close({
	// Command for POSIX shells (bash, zsh, sh, etc.)
	posix?: matchN(>=1, [_#defs."/$defs/ext4/definitions/commandValue", _#defs."/$defs/ext4/definitions/osSpecific"])

	// Command for Windows Command Prompt (cmd.exe)
	cmd?: matchN(>=1, [_#defs."/$defs/ext4/definitions/commandValue", _#defs."/$defs/ext4/definitions/osSpecific"])

	// Command for PowerShell Core (pwsh)
	pwsh?: matchN(>=1, [_#defs."/$defs/ext4/definitions/commandValue", _#defs."/$defs/ext4/definitions/osSpecific"])
})

_#defs: "/$defs/ext4/definitions/singleCommand": matchN(>=1, [
	=~"^@.+$",
	string,
	_#defs."/$defs/ext4/definitions/compileRun",
])
