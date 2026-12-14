// Configuration
//
// The configuration contained in `biome.json` or `biome.jsonc`.
package biome

import (
	"list"
	"struct"
)

@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")

close({
	// The JSON Schema used to validate the configuration and provide editor completion. Biome
	// emits a diagnostic when a `biomejs.dev` schema URL specifies a version that differs from the
	// running CLI version.
	$schema?: matchN(>=1, [#Schema, null])

	// The assist configuration.
	assist?: matchN(>=1, [#AssistConfiguration, null])

	// Configuration specific to CSS.
	css?: matchN(>=1, [#CssConfiguration, null])

	// Extends the current configuration with settings from one or more other Biome configurations.
	// Use `"//"` in a nested configuration to extend the root configuration at any nesting depth.
	// Use an array to extend configurations by relative path or installed package specifier.
	//
	// Biome merges configurations from left to right. Later configurations take precedence for
	// single-value options, list entries are combined, and the current file is applied last.
	extends?: matchN(>=1, [#Extends, null])

	// Configures which files Biome can discover and process.
	files?: matchN(>=1, [#FilesConfiguration, null])

	// Configures formatting for selected files.
	formatter?: matchN(>=1, [#FormatterConfiguration, null])

	// Configuration specific to GraphQL.
	graphql?: matchN(>=1, [#GraphqlConfiguration, null])

	// Configuration specific to GritQL.
	grit?: matchN(>=1, [#GritConfiguration, null])

	// Configuration specific to HTML.
	html?: matchN(>=1, [#HtmlConfiguration, null])

	// Configuration specific to JavaScript.
	javascript?: matchN(>=1, [#JsConfiguration, null])

	// Configuration specific to JSON.
	json?: matchN(>=1, [#JsonConfiguration, null])

	// The linter configuration.
	linter?: matchN(>=1, [#LinterConfiguration, null])

	// Configuration specific to Markdown.
	markdown?: matchN(>=1, [#MarkdownConfiguration, null])

	// Configures settings for files selected by each override. When multiple overrides configure
	// the same single-value setting, the last matching override takes precedence.
	overrides?: matchN(>=1, [#Overrides, null])

	// A list of GritQL plugins to load.
	plugins?: matchN(>=1, [#Plugins, null])

	// Marks whether this file is the root configuration for a Biome project. The root configuration
	// establishes the project's base settings, while `false` marks a configuration found inside the
	// project as nested rather than a second project root.
	//
	// Defaults to `true`. Biome implicitly treats `root` as `false` when a nested configuration uses
	// `"extends": "//"`. All other nested configurations must explicitly set `root` to `false`.
	root?: matchN(>=1, [#Bool, null])

	// Configures how Biome recognizes Tailwind class strings.
	tailwind?: matchN(>=1, [#TailwindConfiguration, null])

	// The version control integration configuration.
	vcs?: matchN(>=1, [#VcsConfiguration, null])

	// Configuration specific to YAML.
	yaml?: matchN(>=1, [#YamlConfiguration, null])
})

// Configures all rules in one lint group.
#A11y: close({
	// Disallow the accesskey attribute.
	// See https://biomejs.dev/linter/rules/no-access-key
	noAccessKey?: matchN(>=1, [#NoAccessKeyConfiguration, null])

	// Disallow ambiguous anchor descriptions.
	// See https://biomejs.dev/linter/rules/no-ambiguous-anchor-text
	noAmbiguousAnchorText?: matchN(>=1, [#NoAmbiguousAnchorTextConfiguration, null])

	// Enforce that aria-hidden="true" is not set on focusable elements.
	// See https://biomejs.dev/linter/rules/no-aria-hidden-on-focusable
	noAriaHiddenOnFocusable?: matchN(>=1, [#NoAriaHiddenOnFocusableConfiguration, null])

	// Disallow ARIA attributes on elements that cannot use them.
	// See https://biomejs.dev/linter/rules/no-aria-unsupported-elements
	noAriaUnsupportedElements?: matchN(>=1, [#NoAriaUnsupportedElementsConfiguration, null])

	// Enforce that the autofocus attribute is not used on elements.
	// See https://biomejs.dev/linter/rules/no-autofocus
	noAutofocus?: matchN(>=1, [#NoAutofocusConfiguration, null])

	// Enforces that no distracting elements are used.
	// See https://biomejs.dev/linter/rules/no-distracting-elements
	noDistractingElements?: matchN(>=1, [#NoDistractingElementsConfiguration, null])

	// The scope prop should be used only on \<th> elements.
	// See https://biomejs.dev/linter/rules/no-header-scope
	noHeaderScope?: matchN(>=1, [#NoHeaderScopeConfiguration, null])

	// Enforce that non-interactive ARIA roles are not assigned to interactive HTML elements.
	// See https://biomejs.dev/linter/rules/no-interactive-element-to-noninteractive-role
	noInteractiveElementToNoninteractiveRole?: matchN(>=1, [
		#NoInteractiveElementToNoninteractiveRoleConfiguration,
		null,
	])

	// Enforce that a label element or component has a text label and an associated input.
	// See https://biomejs.dev/linter/rules/no-label-without-control
	noLabelWithoutControl?: matchN(>=1, [#NoLabelWithoutControlConfiguration, null])

	// Disallow use event handlers on non-interactive elements.
	// See https://biomejs.dev/linter/rules/no-noninteractive-element-interactions
	noNoninteractiveElementInteractions?: matchN(>=1, [#NoNoninteractiveElementInteractionsConfiguration, null])

	// Enforce that interactive ARIA roles are not assigned to non-interactive HTML elements.
	// See https://biomejs.dev/linter/rules/no-noninteractive-element-to-interactive-role
	noNoninteractiveElementToInteractiveRole?: matchN(>=1, [
		#NoNoninteractiveElementToInteractiveRoleConfiguration,
		null,
	])

	// Require a negative integer tabindex on non-interactive elements.
	// See https://biomejs.dev/linter/rules/no-noninteractive-tabindex
	noNoninteractiveTabindex?: matchN(>=1, [#NoNoninteractiveTabindexConfiguration, null])

	// Disallow positive values for the tabindex attribute.
	// See https://biomejs.dev/linter/rules/no-positive-tabindex
	noPositiveTabindex?: matchN(>=1, [#NoPositiveTabindexConfiguration, null])

	// Enforce img alt prop does not contain the word "image", "picture", or "photo".
	// See https://biomejs.dev/linter/rules/no-redundant-alt
	noRedundantAlt?: matchN(>=1, [#NoRedundantAltConfiguration, null])

	// Enforce explicit role property is not the same as implicit/default role property on an element.
	// See https://biomejs.dev/linter/rules/no-redundant-roles
	noRedundantRoles?: matchN(>=1, [#NoRedundantRolesConfiguration, null])

	// Require an appropriate role when a non-interactive element has event handlers.
	// See https://biomejs.dev/linter/rules/no-static-element-interactions
	noStaticElementInteractions?: matchN(>=1, [#NoStaticElementInteractionsConfiguration, null])

	// Require a supported labeling pattern for non-decorative SVG elements.
	// See https://biomejs.dev/linter/rules/no-svg-without-title
	noSvgWithoutTitle?: matchN(>=1, [#NoSvgWithoutTitleConfiguration, null])

	// Selects the baseline set of lint rules for a non-nursery group. `recommended`
	// enables the group's recommended rules, `all` enables all rules in the group, and
	// `none` starts with no rules enabled in the group. Explicit rule settings override
	// this group preset, which overrides `linter.rules.preset` for the group.
	preset?: matchN(>=1, [#PresetConfig, null])

	// Enables or disables the recommended rules in a non-nursery group. The group's
	// `preset` setting takes precedence when both options are set.
	recommended?: null | bool

	// Enforce that all elements that require alternative text have meaningful
	// information to relay back to the end user.
	// See https://biomejs.dev/linter/rules/use-alt-text
	useAltText?: matchN(>=1, [#UseAltTextConfiguration, null])

	// Enforce that anchors have content and that the content is accessible to screen readers.
	// See https://biomejs.dev/linter/rules/use-anchor-content
	useAnchorContent?: matchN(>=1, [#UseAnchorContentConfiguration, null])

	// Enforce that tabindex is assigned to non-interactive HTML elements with aria-activedescendant.
	// See https://biomejs.dev/linter/rules/use-aria-activedescendant-with-tabindex
	useAriaActivedescendantWithTabindex?: matchN(>=1, [#UseAriaActivedescendantWithTabindexConfiguration, null])

	// Enforce that elements with ARIA roles must have all required ARIA attributes for that role.
	// See https://biomejs.dev/linter/rules/use-aria-props-for-role
	useAriaPropsForRole?: matchN(>=1, [#UseAriaPropsForRoleConfiguration, null])

	// Enforce that ARIA properties are valid for the roles that are supported by the element.
	// See https://biomejs.dev/linter/rules/use-aria-props-supported-by-role
	useAriaPropsSupportedByRole?: matchN(>=1, [#UseAriaPropsSupportedByRoleConfiguration, null])

	// Require an explicit, valid type on every \<button>.
	// See https://biomejs.dev/linter/rules/use-button-type
	useButtonType?: matchN(>=1, [#UseButtonTypeConfiguration, null])

	// Elements with an interactive role and interaction handlers must be focusable.
	// See https://biomejs.dev/linter/rules/use-focusable-interactive
	useFocusableInteractive?: matchN(>=1, [#UseFocusableInteractiveConfiguration, null])

	// Require a generic fallback in font-family lists.
	// See https://biomejs.dev/linter/rules/use-generic-font-names
	useGenericFontNames?: matchN(>=1, [#UseGenericFontNamesConfiguration, null])

	// Enforce that heading elements (h1, h2, etc.) have content and that the
	// content is accessible to screen readers.
	// See https://biomejs.dev/linter/rules/use-heading-content
	useHeadingContent?: matchN(>=1, [#UseHeadingContentConfiguration, null])

	// Require a lang attribute on the \<html> element.
	// See https://biomejs.dev/linter/rules/use-html-lang
	useHtmlLang?: matchN(>=1, [#UseHtmlLangConfiguration, null])

	// Require a title on every \<iframe>.
	// See https://biomejs.dev/linter/rules/use-iframe-title
	useIframeTitle?: matchN(>=1, [#UseIframeTitleConfiguration, null])

	// Enforce elements with a click event handler to also have at least one keyboard event handler.
	// See https://biomejs.dev/linter/rules/use-key-with-click-events
	useKeyWithClickEvents?: matchN(>=1, [#UseKeyWithClickEventsConfiguration, null])

	// Require keyboard equivalents for mouse hover events.
	// See https://biomejs.dev/linter/rules/use-key-with-mouse-events
	useKeyWithMouseEvents?: matchN(>=1, [#UseKeyWithMouseEventsConfiguration, null])

	// Enforces that audio and video elements must have a track for captions.
	// See https://biomejs.dev/linter/rules/use-media-caption
	useMediaCaption?: matchN(>=1, [#UseMediaCaptionConfiguration, null])

	// Enforces using semantic DOM elements over the ARIA role property.
	// See https://biomejs.dev/linter/rules/use-semantic-elements
	useSemanticElements?: matchN(>=1, [#UseSemanticElementsConfiguration, null])

	// Require anchors to provide a real navigation destination.
	// See https://biomejs.dev/linter/rules/use-valid-anchor
	useValidAnchor?: matchN(>=1, [#UseValidAnchorConfiguration, null])

	// Disallow unknown aria-* attributes.
	// See https://biomejs.dev/linter/rules/use-valid-aria-props
	useValidAriaProps?: matchN(>=1, [#UseValidAriaPropsConfiguration, null])

	// Elements with ARIA roles must use a valid, non-abstract ARIA role.
	// See https://biomejs.dev/linter/rules/use-valid-aria-role
	useValidAriaRole?: matchN(>=1, [#UseValidAriaRoleConfiguration, null])

	// Enforce that ARIA state and property values are valid.
	// See https://biomejs.dev/linter/rules/use-valid-aria-values
	useValidAriaValues?: matchN(>=1, [#UseValidAriaValuesConfiguration, null])

	// Use valid values for the autocomplete attribute on input elements.
	// See https://biomejs.dev/linter/rules/use-valid-autocomplete
	useValidAutocomplete?: matchN(>=1, [#UseValidAutocompleteConfiguration, null])

	// Require a supported language tag on the \<html> element.
	// See https://biomejs.dev/linter/rules/use-valid-lang
	useValidLang?: matchN(>=1, [#UseValidLangConfiguration, null])
})

#Accessibility: "noPublic" | "explicit" | "none"

#Actions: close({
	// Selects the baseline set of assist actions. `recommended` enables Biome's
	// recommended actions, `all` enables all actions, and `none` starts with no actions
	// enabled. Group presets and explicit action settings override this preset.
	// Defaults to `recommended`.
	preset?: matchN(>=1, [#PresetConfig, null])

	// Enables or disables Biome's recommended assist actions across all action groups.
	// Defaults to `true`.
	recommended?: null | bool

	// Configures source-level actions such as organizing imports and sorting
	// declarations. These actions are exposed through editor source actions and
	// through CLI checking and application.
	source?: matchN(>=1, [#Source, null])
})

#ArrowParentheses: matchN(1, ["always", "asNeeded"])

#AssistConfiguration: close({
	// The assist-action configuration.
	actions?: matchN(>=1, [#Actions, null])

	// Enables configured assist actions in the CLI and editor integrations. Defaults to `true`.
	enabled?: matchN(>=1, [#Bool, null])

	// A list of glob patterns selecting files on which assist actions can run. If omitted, all files
	// selected by `files.includes` remain eligible for assist actions. An empty list selects no
	// files. This option can only narrow the files selected by `files.includes`.
	includes?: null | [...#NormalizedGlob]
})

// An operator that compares an attribute's value in an attribute selector.
#AttributeMatcherOperator: matchN(1, ["=", "~=", "|=", "^=", "$=", "*="])

// Controls attribute placement in HTML-like languages.
#AttributePosition: matchN(1, ["auto", "multiline"])

// Named Baseline availability tiers.
#AvailabilityNamed: matchN(1, ["widely", "newly"])

// The Baseline availability level to target.
//
// - `"widely"` – warn on anything not Baseline widely available.
// - `"newly"` – warn on anything not at least Baseline newly available.
// - A year (e.g. `2023`) – warn on anything whose `baseline_low_date` is after
// that year (i.e. became newly available after that year).
#AvailabilityTarget: matchN(>=1, [#AvailabilityNamed, int & <=65535 & >=0])

// The checks for one top-level block.
#BlockLangOptions: close({
	// When `true`, the block may also omit the `lang` attribute.
	//
	// Only applies when `lang` is set. Defaults to `false`.
	allowNoLang?: null | bool

	// The values allowed for the `lang` attribute of the block, such as `["ts"]`.
	//
	// When set, it must contain at least one value. Values must match exactly,
	// so `"ts"` doesn't allow `lang="TS"`. When omitted, the `lang` attribute
	// of the block isn't checked.
	lang?: null | list.MinItems(1) & [...string]

	// When `true`, every component must contain at least one block with this
	// tag name.
	//
	// Works with or without `lang`. Defaults to `false`.
	required?: null | bool
})

// One position in the configured block order.
#BlockOrderEntry: matchN(>=1, [string, [...string]])

#Bool: bool

#BooleanPropStyle: matchN(1, ["shorthand", "longhand"])

// Controls the placement of the closing bracket for multiline HTML and JSX opening tags. Biome
// places the bracket at the end of the last attribute line when enabled and on its own line after
// the last attribute when disabled. This option also affects self-closing HTML elements, but
// self-closing JSX elements are unaffected.
#BracketSameLine: bool

#BracketSpacing: bool

#CheckInputType: matchN(1, ["off", "loose", "strict"])

// Controls which functions React Compiler analyzes.
#CompilationMode: matchN(1, ["infer", "annotation", "all"])

// Configures all rules in one lint group.
#Complexity: close({
	// Disallow unclear usage of consecutive space characters in regular expression literals.
	// See https://biomejs.dev/linter/rules/no-adjacent-spaces-in-regex
	noAdjacentSpacesInRegex?: matchN(>=1, [#NoAdjacentSpacesInRegexConfiguration, null])

	// Disallow the use of arguments.
	// See https://biomejs.dev/linter/rules/no-arguments
	noArguments?: matchN(>=1, [#NoArgumentsConfiguration, null])

	// Disallow primitive type aliases and misleading types.
	// See https://biomejs.dev/linter/rules/no-banned-types
	noBannedTypes?: matchN(>=1, [#NoBannedTypesConfiguration, null])

	// Disallow comma operator.
	// See https://biomejs.dev/linter/rules/no-comma-operator
	noCommaOperator?: matchN(>=1, [#NoCommaOperatorConfiguration, null])

	// Disallow equal signs explicitly at the beginning of regular expressions.
	// See https://biomejs.dev/linter/rules/no-div-regex
	noDivRegex?: matchN(>=1, [#NoDivRegexConfiguration, null])

	// Disallow empty type parameters in type aliases and interfaces.
	// See https://biomejs.dev/linter/rules/no-empty-type-parameters
	noEmptyTypeParameters?: matchN(>=1, [#NoEmptyTypeParametersConfiguration, null])

	// Disallow functions that exceed a given Cognitive Complexity score.
	// See https://biomejs.dev/linter/rules/no-excessive-cognitive-complexity
	noExcessiveCognitiveComplexity?: matchN(>=1, [#NoExcessiveCognitiveComplexityConfiguration, null])

	// Restrict the number of lines of code in a function.
	// See https://biomejs.dev/linter/rules/no-excessive-lines-per-function
	noExcessiveLinesPerFunction?: matchN(>=1, [#NoExcessiveLinesPerFunctionConfiguration, null])

	// Enforce a maximum depth that callbacks can be nested.
	// See https://biomejs.dev/linter/rules/no-excessive-nested-callbacks
	noExcessiveNestedCallbacks?: matchN(>=1, [#NoExcessiveNestedCallbacksConfiguration, null])

	// This rule enforces a maximum depth to nested describe() in test files.
	// See https://biomejs.dev/linter/rules/no-excessive-nested-test-suites
	noExcessiveNestedTestSuites?: matchN(>=1, [#NoExcessiveNestedTestSuitesConfiguration, null])

	// Limit the number of classes in a selector.
	// See https://biomejs.dev/linter/rules/no-excessive-selector-classes
	noExcessiveSelectorClasses?: matchN(>=1, [#NoExcessiveSelectorClassesConfiguration, null])

	// Disallow unnecessary boolean casts.
	// See https://biomejs.dev/linter/rules/no-extra-boolean-cast
	noExtraBooleanCast?: matchN(>=1, [#NoExtraBooleanCastConfiguration, null])

	// Disallow to use unnecessary callback on flatMap.
	// See https://biomejs.dev/linter/rules/no-flat-map-identity
	noFlatMapIdentity?: matchN(>=1, [#NoFlatMapIdentityConfiguration, null])

	// Prefer for...of statement instead of Array.forEach.
	// See https://biomejs.dev/linter/rules/no-for-each
	noForEach?: matchN(>=1, [#NoForEachConfiguration, null])

	// Encourage use of explicit type conversion functions over their shorthand counterparts.
	// See https://biomejs.dev/linter/rules/no-implicit-coercions
	noImplicitCoercions?: matchN(>=1, [#NoImplicitCoercionsConfiguration, null])

	// Disallow !important declarations.
	// See https://biomejs.dev/linter/rules/no-important-styles
	noImportantStyles?: matchN(>=1, [#NoImportantStylesConfiguration, null])

	// Disallow unnecessary await for Playwright methods that don't return promises.
	// See https://biomejs.dev/linter/rules/no-playwright-useless-await
	noPlaywrightUselessAwait?: matchN(>=1, [#NoPlaywrightUselessAwaitConfiguration, null])

	// Checks if a default export exports the same symbol as a named export.
	// See https://biomejs.dev/linter/rules/no-redundant-default-export
	noRedundantDefaultExport?: matchN(>=1, [#NoRedundantDefaultExportConfiguration, null])

	// This rule reports when a class has no non-static members, such as for a class
	// used exclusively as a static namespace.
	// See https://biomejs.dev/linter/rules/no-static-only-class
	noStaticOnlyClass?: matchN(>=1, [#NoStaticOnlyClassConfiguration, null])

	// Disallow this and super in static contexts.
	// See https://biomejs.dev/linter/rules/no-this-in-static
	noThisInStatic?: matchN(>=1, [#NoThisInStaticConfiguration, null])

	// Disallow unnecessary template expressions.
	// See https://biomejs.dev/linter/rules/no-unnecessary-template-expression
	noUnnecessaryTemplateExpression?: matchN(>=1, [#NoUnnecessaryTemplateExpressionConfiguration, null])

	// Disallow unnecessary catch clauses.
	// See https://biomejs.dev/linter/rules/no-useless-catch
	noUselessCatch?: matchN(>=1, [#NoUselessCatchConfiguration, null])

	// Disallow unused error parameters in catch clauses.
	// See https://biomejs.dev/linter/rules/no-useless-catch-binding
	noUselessCatchBinding?: matchN(>=1, [#NoUselessCatchBindingConfiguration, null])

	// Disallow unnecessary constructors.
	// See https://biomejs.dev/linter/rules/no-useless-constructor
	noUselessConstructor?: matchN(>=1, [#NoUselessConstructorConfiguration, null])

	// Avoid using unnecessary continue.
	// See https://biomejs.dev/linter/rules/no-useless-continue
	noUselessContinue?: matchN(>=1, [#NoUselessContinueConfiguration, null])

	// Disallow empty exports that don't change anything in a module file.
	// See https://biomejs.dev/linter/rules/no-useless-empty-export
	noUselessEmptyExport?: matchN(>=1, [#NoUselessEmptyExportConfiguration, null])

	// Disallow unnecessary escape sequence in regular expression literals.
	// See https://biomejs.dev/linter/rules/no-useless-escape-in-regex
	noUselessEscapeInRegex?: matchN(>=1, [#NoUselessEscapeInRegexConfiguration, null])

	// Disallow unnecessary JSX fragments.
	// See https://biomejs.dev/linter/rules/no-useless-fragments
	noUselessFragments?: matchN(>=1, [#NoUselessFragmentsConfiguration, null])

	// Disallow unnecessary labels.
	// See https://biomejs.dev/linter/rules/no-useless-label
	noUselessLabel?: matchN(>=1, [#NoUselessLabelConfiguration, null])

	// Disallow unnecessary nested block statements.
	// See https://biomejs.dev/linter/rules/no-useless-lone-block-statements
	noUselessLoneBlockStatements?: matchN(>=1, [#NoUselessLoneBlockStatementsConfiguration, null])

	// Disallow renaming import, export, and destructured assignments to the same name.
	// See https://biomejs.dev/linter/rules/no-useless-rename
	noUselessRename?: matchN(>=1, [#NoUselessRenameConfiguration, null])

	// Disallow redundant return statements.
	// See https://biomejs.dev/linter/rules/no-useless-return
	noUselessReturn?: matchN(>=1, [#NoUselessReturnConfiguration, null])

	// Disallow unnecessary concatenation of string or template literals.
	// See https://biomejs.dev/linter/rules/no-useless-string-concat
	noUselessStringConcat?: matchN(>=1, [#NoUselessStringConcatConfiguration, null])

	// Disallow unnecessary String.raw function in template string literals without any escape sequence.
	// See https://biomejs.dev/linter/rules/no-useless-string-raw
	noUselessStringRaw?: matchN(>=1, [#NoUselessStringRawConfiguration, null])

	// Disallow useless case in switch statements.
	// See https://biomejs.dev/linter/rules/no-useless-switch-case
	noUselessSwitchCase?: matchN(>=1, [#NoUselessSwitchCaseConfiguration, null])

	// Disallow ternary operators when simpler alternatives exist.
	// See https://biomejs.dev/linter/rules/no-useless-ternary
	noUselessTernary?: matchN(>=1, [#NoUselessTernaryConfiguration, null])

	// Disallow aliases for this when this can be used directly.
	// See https://biomejs.dev/linter/rules/no-useless-this-alias
	noUselessThisAlias?: matchN(>=1, [#NoUselessThisAliasConfiguration, null])

	// Disallow using any or unknown as type constraint.
	// See https://biomejs.dev/linter/rules/no-useless-type-constraint
	noUselessTypeConstraint?: matchN(>=1, [#NoUselessTypeConstraintConfiguration, null])

	// Disallow the use of useless undefined.
	// See https://biomejs.dev/linter/rules/no-useless-undefined
	noUselessUndefined?: matchN(>=1, [#NoUselessUndefinedConfiguration, null])

	// Disallow initializing variables to undefined.
	// See https://biomejs.dev/linter/rules/no-useless-undefined-initialization
	noUselessUndefinedInitialization?: matchN(>=1, [#NoUselessUndefinedInitializationConfiguration, null])

	// Disallow the use of void operators, which is not a familiar operator.
	// See https://biomejs.dev/linter/rules/no-void
	noVoid?: matchN(>=1, [#NoVoidConfiguration, null])

	// Selects the baseline set of lint rules for a non-nursery group. `recommended`
	// enables the group's recommended rules, `all` enables all rules in the group, and
	// `none` starts with no rules enabled in the group. Explicit rule settings override
	// this group preset, which overrides `linter.rules.preset` for the group.
	preset?: matchN(>=1, [#PresetConfig, null])

	// Enables or disables the recommended rules in a non-nursery group. The group's
	// `preset` setting takes precedence when both options are set.
	recommended?: null | bool

	// Enforce the use of Array.prototype.find() over Array.prototype.filter()
	// followed by [0] when looking for a single result.
	// See https://biomejs.dev/linter/rules/use-array-find
	useArrayFind?: matchN(>=1, [#UseArrayFindConfiguration, null])

	// Prefer Array.prototype.some() over verbose existence checks.
	// See https://biomejs.dev/linter/rules/use-array-some
	useArraySome?: matchN(>=1, [#UseArraySomeConfiguration, null])

	// Use arrow functions over function expressions.
	// See https://biomejs.dev/linter/rules/use-arrow-function
	useArrowFunction?: matchN(>=1, [#UseArrowFunctionConfiguration, null])

	// Use Date.now() to get the number of milliseconds since the Unix Epoch.
	// See https://biomejs.dev/linter/rules/use-date-now
	useDateNow?: matchN(>=1, [#UseDateNowConfiguration, null])

	// Promotes the use of .flatMap() when map().flat() are used together.
	// See https://biomejs.dev/linter/rules/use-flat-map
	useFlatMap?: matchN(>=1, [#UseFlatMapConfiguration, null])

	// Prefer Array#{indexOf,lastIndexOf}() over Array#{findIndex,findLastIndex}()
	// when looking for the index of an item.
	// See https://biomejs.dev/linter/rules/use-index-of
	useIndexOf?: matchN(>=1, [#UseIndexOfConfiguration, null])

	// Enforce the usage of a literal access to properties over computed property access.
	// See https://biomejs.dev/linter/rules/use-literal-keys
	useLiteralKeys?: matchN(>=1, [#UseLiteralKeysConfiguration, null])

	// Prefer Math.min() and Math.max() over ternaries for simple comparisons.
	// See https://biomejs.dev/linter/rules/use-math-min-max
	useMathMinMax?: matchN(>=1, [#UseMathMinMaxConfiguration, null])

	// Enforce a maximum number of parameters in function definitions.
	// See https://biomejs.dev/linter/rules/use-max-params
	useMaxParams?: matchN(>=1, [#UseMaxParamsConfiguration, null])

	// Disallow parseInt() and Number.parseInt() in favor of binary, octal, and hexadecimal literals.
	// See https://biomejs.dev/linter/rules/use-numeric-literals
	useNumericLiterals?: matchN(>=1, [#UseNumericLiteralsConfiguration, null])

	// Enforce using concise optional chain instead of chained logical expressions.
	// See https://biomejs.dev/linter/rules/use-optional-chain
	useOptionalChain?: matchN(>=1, [#UseOptionalChainConfiguration, null])

	// Enforce the use of the regular expression literals instead of the RegExp constructor if possible.
	// See https://biomejs.dev/linter/rules/use-regex-literals
	useRegexLiterals?: matchN(>=1, [#UseRegexLiteralsConfiguration, null])

	// Enforce the use of RegExp.prototype.test() over String.prototype.match() and
	// RegExp.prototype.exec() in boolean contexts.
	// See https://biomejs.dev/linter/rules/use-regexp-test
	useRegexpTest?: matchN(>=1, [#UseRegexpTestConfiguration, null])

	// Disallow number literal object member names which are not base 10 or use underscore as separator.
	// See https://biomejs.dev/linter/rules/use-simple-number-keys
	useSimpleNumberKeys?: matchN(>=1, [#UseSimpleNumberKeysConfiguration, null])

	// Discard redundant terms from logical expressions.
	// See https://biomejs.dev/linter/rules/use-simplified-logic-expression
	useSimplifiedLogicExpression?: matchN(>=1, [#UseSimplifiedLogicExpressionConfiguration, null])

	// Enforce the use of while loops instead of for loops when the initializer and
	// update expressions are not needed.
	// See https://biomejs.dev/linter/rules/use-while
	useWhile?: matchN(>=1, [#UseWhileConfiguration, null])
})

#ComponentDefinitionStyle: matchN(1, ["functionDeclaration", "functionExpression", "arrowFunction"])

#ConsistentArrayType: matchN(1, ["shorthand", "generic"])

#ConsistentTypeDefinition: matchN(1, ["interface", "type"])

#Convention: close({
	// String cases to enforce
	formats?: #Formats

	// Regular expression to enforce
	match?: matchN(>=1, [#Regex, null])

	// Declarations concerned by this convention
	selector?: #Selector
})

// Configures all rules in one lint group.
#Correctness: close({
	// Prevent usage of next/script's beforeInteractive strategy outside of
	// pages/_document.js in a Next.js project.
	// See https://biomejs.dev/linter/rules/no-before-interactive-script-outside-document
	noBeforeInteractiveScriptOutsideDocument?: matchN(>=1, [
		#NoBeforeInteractiveScriptOutsideDocumentConfiguration,
		null,
	])

	// Prevent passing of children as props.
	// See https://biomejs.dev/linter/rules/no-children-prop
	noChildrenProp?: matchN(>=1, [#NoChildrenPropConfiguration, null])

	// Disallows defining React components or custom hooks inside other functions.
	// See https://biomejs.dev/linter/rules/no-component-hook-factories
	noComponentHookFactories?: matchN(>=1, [#NoComponentHookFactoriesConfiguration, null])

	// Prevents from having const variables being re-assigned.
	// See https://biomejs.dev/linter/rules/no-const-assign
	noConstAssign?: matchN(>=1, [#NoConstAssignConfiguration, null])

	// Disallow constant expressions in conditions.
	// See https://biomejs.dev/linter/rules/no-constant-condition
	noConstantCondition?: matchN(>=1, [#NoConstantConditionConfiguration, null])

	// Disallow the use of Math.min and Math.max to clamp a value where the result itself is constant.
	// See https://biomejs.dev/linter/rules/no-constant-math-min-max-clamp
	noConstantMathMinMaxClamp?: matchN(>=1, [#NoConstantMathMinMaxClampConfiguration, null])

	// Disallow returning a value from a constructor.
	// See https://biomejs.dev/linter/rules/no-constructor-return
	noConstructorReturn?: matchN(>=1, [#NoConstructorReturnConfiguration, null])

	// Require unique argument names for fields and directives.
	// See https://biomejs.dev/linter/rules/no-duplicate-argument-names
	noDuplicateArgumentNames?: matchN(>=1, [#NoDuplicateArgumentNamesConfiguration, null])

	// Disallow duplication of attributes.
	// See https://biomejs.dev/linter/rules/no-duplicate-attributes
	noDuplicateAttributes?: matchN(>=1, [#NoDuplicateAttributesConfiguration, null])

	// Disallow duplicate names in GraphQL enums.
	// See https://biomejs.dev/linter/rules/no-duplicate-enum-value-names
	noDuplicateEnumValueNames?: matchN(>=1, [#NoDuplicateEnumValueNamesConfiguration, null])

	// Require all fields of a type to be unique.
	// See https://biomejs.dev/linter/rules/no-duplicate-field-definition-names
	noDuplicateFieldDefinitionNames?: matchN(>=1, [#NoDuplicateFieldDefinitionNamesConfiguration, null])

	// Require fields within an input object to be unique.
	// See https://biomejs.dev/linter/rules/no-duplicate-input-field-names
	noDuplicateInputFieldNames?: matchN(>=1, [#NoDuplicateInputFieldNamesConfiguration, null])

	// Require all variable definitions to be unique.
	// See https://biomejs.dev/linter/rules/no-duplicate-variable-names
	noDuplicateVariableNames?: matchN(>=1, [#NoDuplicateVariableNamesConfiguration, null])

	// Disallow empty character classes in regular expression literals.
	// See https://biomejs.dev/linter/rules/no-empty-character-class-in-regex
	noEmptyCharacterClassInRegex?: matchN(>=1, [#NoEmptyCharacterClassInRegexConfiguration, null])

	// Disallow empty object and array destructuring patterns.
	// See https://biomejs.dev/linter/rules/no-empty-pattern
	noEmptyPattern?: matchN(>=1, [#NoEmptyPatternConfiguration, null])

	// Disallow the use of __dirname and __filename in the global scope.
	// See https://biomejs.dev/linter/rules/no-global-dirname-filename
	noGlobalDirnameFilename?: matchN(>=1, [#NoGlobalDirnameFilenameConfiguration, null])

	// Disallow calling global object properties as functions.
	// See https://biomejs.dev/linter/rules/no-global-object-calls
	noGlobalObjectCalls?: matchN(>=1, [#NoGlobalObjectCallsConfiguration, null])

	// Disallow function and var declarations that are accessible outside their block.
	// See https://biomejs.dev/linter/rules/no-inner-declarations
	noInnerDeclarations?: matchN(>=1, [#NoInnerDeclarationsConfiguration, null])

	// Ensure that builtins are correctly instantiated.
	// See https://biomejs.dev/linter/rules/no-invalid-builtin-instantiation
	noInvalidBuiltinInstantiation?: matchN(>=1, [#NoInvalidBuiltinInstantiationConfiguration, null])

	// Prevents the incorrect use of super() inside classes. It also checks whether
	// a call super() is missing from classes that extends other constructors.
	// See https://biomejs.dev/linter/rules/no-invalid-constructor-super
	noInvalidConstructorSuper?: matchN(>=1, [#NoInvalidConstructorSuperConfiguration, null])

	// Disallow non-standard directions in linear gradients.
	// See https://biomejs.dev/linter/rules/no-invalid-direction-in-linear-gradient
	noInvalidDirectionInLinearGradient?: matchN(>=1, [#NoInvalidDirectionInLinearGradientConfiguration, null])

	// Disallow invalid named areas in CSS grid templates.
	// See https://biomejs.dev/linter/rules/no-invalid-grid-areas
	noInvalidGridAreas?: matchN(>=1, [#NoInvalidGridAreasConfiguration, null])

	// Disallow @import after other rules.
	// See https://biomejs.dev/linter/rules/no-invalid-position-at-import-rule
	noInvalidPositionAtImportRule?: matchN(>=1, [#NoInvalidPositionAtImportRuleConfiguration, null])

	// Disallow the use of variables, function parameters, classes, and enums before their declaration.
	// See https://biomejs.dev/linter/rules/no-invalid-use-before-declaration
	noInvalidUseBeforeDeclaration?: matchN(>=1, [#NoInvalidUseBeforeDeclarationConfiguration, null])

	// Disallow JSX namespace syntax.
	// See https://biomejs.dev/linter/rules/no-jsx-namespace
	noJsxNamespace?: matchN(>=1, [#NoJsxNamespaceConfiguration, null])

	// Require var() when using a declared CSS custom property.
	// See https://biomejs.dev/linter/rules/no-missing-var-function
	noMissingVarFunction?: matchN(>=1, [#NoMissingVarFunctionConfiguration, null])

	// Disallows defining React components inside other components.
	// See https://biomejs.dev/linter/rules/no-nested-component-definitions
	noNestedComponentDefinitions?: matchN(>=1, [#NoNestedComponentDefinitionsConfiguration, null])

	// Prevent client components from being async functions.
	// See https://biomejs.dev/linter/rules/no-next-async-client-component
	noNextAsyncClientComponent?: matchN(>=1, [#NoNextAsyncClientComponentConfiguration, null])

	// Forbid the use of Node.js builtin modules.
	// See https://biomejs.dev/linter/rules/no-nodejs-modules
	noNodejsModules?: matchN(>=1, [#NoNodejsModulesConfiguration, null])

	// Disallow \8 and \9 escape sequences in string literals.
	// See https://biomejs.dev/linter/rules/no-nonoctal-decimal-escape
	noNonoctalDecimalEscape?: matchN(>=1, [#NoNonoctalDecimalEscapeConfiguration, null])

	// Enforce Playwright async APIs to be awaited or returned.
	// See https://biomejs.dev/linter/rules/no-playwright-missing-await
	noPlaywrightMissingAwait?: matchN(>=1, [#NoPlaywrightMissingAwaitConfiguration, null])

	// Disallow literal numbers that lose precision.
	// See https://biomejs.dev/linter/rules/no-precision-loss
	noPrecisionLoss?: matchN(>=1, [#NoPrecisionLossConfiguration, null])

	// Restrict imports of private exports.
	// See https://biomejs.dev/linter/rules/no-private-imports
	noPrivateImports?: matchN(>=1, [#NoPrivateImportsConfiguration, null])

	// Disallow the use of process global.
	// See https://biomejs.dev/linter/rules/no-process-global
	noProcessGlobal?: matchN(>=1, [#NoProcessGlobalConfiguration, null])

	// Disallow useVisibleTask$() functions in Qwik components.
	// See https://biomejs.dev/linter/rules/no-qwik-use-visible-task
	noQwikUseVisibleTask?: matchN(>=1, [#NoQwikUseVisibleTaskConfiguration, null])

	// Disallow raw text outside \<Text> components in React Native.
	// See https://biomejs.dev/linter/rules/no-react-native-raw-text
	noReactNativeRawText?: matchN(>=1, [#NoReactNativeRawTextConfiguration, null])

	// Disallow assigning to React component props.
	// See https://biomejs.dev/linter/rules/no-react-prop-assignments
	noReactPropAssignments?: matchN(>=1, [#NoReactPropAssignmentsConfiguration, null])

	// Prevent the usage of the return value of React.render.
	// See https://biomejs.dev/linter/rules/no-render-return-value
	noRenderReturnValue?: matchN(>=1, [#NoRenderReturnValueConfiguration, null])

	// Disallow the use of configured elements.
	// See https://biomejs.dev/linter/rules/no-restricted-elements
	noRestrictedElements?: matchN(>=1, [#NoRestrictedElementsConfiguration, null])

	// Disallow assignments where both sides are exactly the same.
	// See https://biomejs.dev/linter/rules/no-self-assign
	noSelfAssign?: matchN(>=1, [#NoSelfAssignConfiguration, null])

	// Disallow returning a value from a setter.
	// See https://biomejs.dev/linter/rules/no-setter-return
	noSetterReturn?: matchN(>=1, [#NoSetterReturnConfiguration, null])

	// Disallow destructuring props inside JSX components in Solid projects.
	// See https://biomejs.dev/linter/rules/no-solid-destructured-props
	noSolidDestructuredProps?: matchN(>=1, [#NoSolidDestructuredPropsConfiguration, null])

	// Disallow comparison of expressions modifying the string case with non-compliant value.
	// See https://biomejs.dev/linter/rules/no-string-case-mismatch
	noStringCaseMismatch?: matchN(>=1, [#NoStringCaseMismatchConfiguration, null])

	// Disallow declarations directly inside switch clauses.
	// See https://biomejs.dev/linter/rules/no-switch-declarations
	noSwitchDeclarations?: matchN(>=1, [#NoSwitchDeclarationsConfiguration, null])

	// Disallow the use of dependencies that aren't specified in the package.json.
	// See https://biomejs.dev/linter/rules/no-undeclared-dependencies
	noUndeclaredDependencies?: matchN(>=1, [#NoUndeclaredDependenciesConfiguration, null])

	// Prevents the usage of variables that haven't been declared inside the document.
	// See https://biomejs.dev/linter/rules/no-undeclared-variables
	noUndeclaredVariables?: matchN(>=1, [#NoUndeclaredVariablesConfiguration, null])

	// Disallow unrecognized CSS value functions.
	// See https://biomejs.dev/linter/rules/no-unknown-function
	noUnknownFunction?: matchN(>=1, [#NoUnknownFunctionConfiguration, null])

	// Disallow unrecognized feature names in media queries.
	// See https://biomejs.dev/linter/rules/no-unknown-media-feature-name
	noUnknownMediaFeatureName?: matchN(>=1, [#NoUnknownMediaFeatureNameConfiguration, null])

	// Disallow unrecognized CSS properties.
	// See https://biomejs.dev/linter/rules/no-unknown-property
	noUnknownProperty?: matchN(>=1, [#NoUnknownPropertyConfiguration, null])

	// Disallow unrecognized pseudo-class selectors.
	// See https://biomejs.dev/linter/rules/no-unknown-pseudo-class
	noUnknownPseudoClass?: matchN(>=1, [#NoUnknownPseudoClassConfiguration, null])

	// Disallow unrecognized pseudo-element selectors.
	// See https://biomejs.dev/linter/rules/no-unknown-pseudo-element
	noUnknownPseudoElement?: matchN(>=1, [#NoUnknownPseudoElementConfiguration, null])

	// Disallow unrecognized element names in type selectors.
	// See https://biomejs.dev/linter/rules/no-unknown-type-selector
	noUnknownTypeSelector?: matchN(>=1, [#NoUnknownTypeSelectorConfiguration, null])

	// Disallow unrecognized CSS units.
	// See https://biomejs.dev/linter/rules/no-unknown-unit
	noUnknownUnit?: matchN(>=1, [#NoUnknownUnitConfiguration, null])

	// Disallow An+B formulas that cannot select an element.
	// See https://biomejs.dev/linter/rules/no-unmatchable-anb-selector
	noUnmatchableAnbSelector?: matchN(>=1, [#NoUnmatchableAnbSelectorConfiguration, null])

	// Disallow code that can never run.
	// See https://biomejs.dev/linter/rules/no-unreachable
	noUnreachable?: matchN(>=1, [#NoUnreachableConfiguration, null])

	// Ensures the super() constructor is called exactly once on every code path in
	// a class constructor before this is accessed if the class has a superclass.
	// See https://biomejs.dev/linter/rules/no-unreachable-super
	noUnreachableSuper?: matchN(>=1, [#NoUnreachableSuperConfiguration, null])

	// Warn when importing non-existing exports.
	// See https://biomejs.dev/linter/rules/no-unresolved-imports
	noUnresolvedImports?: matchN(>=1, [#NoUnresolvedImportsConfiguration, null])

	// Disallow control flow statements in finally blocks.
	// See https://biomejs.dev/linter/rules/no-unsafe-finally
	noUnsafeFinally?: matchN(>=1, [#NoUnsafeFinallyConfiguration, null])

	// Disallow optional chaining where undefined is not a valid result.
	// See https://biomejs.dev/linter/rules/no-unsafe-optional-chaining
	noUnsafeOptionalChaining?: matchN(>=1, [#NoUnsafeOptionalChainingConfiguration, null])

	// Disallow unused function parameters.
	// See https://biomejs.dev/linter/rules/no-unused-function-parameters
	noUnusedFunctionParameters?: matchN(>=1, [#NoUnusedFunctionParametersConfiguration, null])

	// Disallow unused imports.
	// See https://biomejs.dev/linter/rules/no-unused-imports
	noUnusedImports?: matchN(>=1, [#NoUnusedImportsConfiguration, null])

	// Disallow new operators outside of assignments or comparisons.
	// See https://biomejs.dev/linter/rules/no-unused-instantiation
	noUnusedInstantiation?: matchN(>=1, [#NoUnusedInstantiationConfiguration, null])

	// Disallow unused labels.
	// See https://biomejs.dev/linter/rules/no-unused-labels
	noUnusedLabels?: matchN(>=1, [#NoUnusedLabelsConfiguration, null])

	// Disallow unused private class members.
	// See https://biomejs.dev/linter/rules/no-unused-private-class-members
	noUnusedPrivateClassMembers?: matchN(>=1, [#NoUnusedPrivateClassMembersConfiguration, null])

	// Disallow unused variables.
	// See https://biomejs.dev/linter/rules/no-unused-variables
	noUnusedVariables?: matchN(>=1, [#NoUnusedVariablesConfiguration, null])

	// Disallow children on HTML void elements.
	// See https://biomejs.dev/linter/rules/no-void-elements-with-children
	noVoidElementsWithChildren?: matchN(>=1, [#NoVoidElementsWithChildrenConfiguration, null])

	// Disallow returning a value from a function with the return type 'void'.
	// See https://biomejs.dev/linter/rules/no-void-type-return
	noVoidTypeReturn?: matchN(>=1, [#NoVoidTypeReturnConfiguration, null])

	// Enforce that Vue component data options are declared as functions.
	// See https://biomejs.dev/linter/rules/no-vue-data-object-declaration
	noVueDataObjectDeclaration?: matchN(>=1, [#NoVueDataObjectDeclarationConfiguration, null])

	// Disallow duplicate keys in Vue component data, methods, computed properties, and other options.
	// See https://biomejs.dev/linter/rules/no-vue-duplicate-keys
	noVueDuplicateKeys?: matchN(>=1, [#NoVueDuplicateKeysConfiguration, null])

	// Disallow importing Vue compiler macros.
	// See https://biomejs.dev/linter/rules/no-vue-import-compiler-macros
	noVueImportCompilerMacros?: matchN(>=1, [#NoVueImportCompilerMacrosConfiguration, null])

	// Disallow the use of value wrapped by ref()(Composition API) as operand.
	// See https://biomejs.dev/linter/rules/no-vue-ref-as-operand
	noVueRefAsOperand?: matchN(>=1, [#NoVueRefAsOperandConfiguration, null])

	// Disallow reserved keys in Vue component data and computed properties.
	// See https://biomejs.dev/linter/rules/no-vue-reserved-keys
	noVueReservedKeys?: matchN(>=1, [#NoVueReservedKeysConfiguration, null])

	// Disallow reserved names to be used as props.
	// See https://biomejs.dev/linter/rules/no-vue-reserved-props
	noVueReservedProps?: matchN(>=1, [#NoVueReservedPropsConfiguration, null])

	// Disallow destructuring of props passed to setup in Vue projects.
	// See https://biomejs.dev/linter/rules/no-vue-setup-props-reactivity-loss
	noVueSetupPropsReactivityLoss?: matchN(>=1, [#NoVueSetupPropsReactivityLossConfiguration, null])

	// Disallow using v-if, v-else-if, or v-else and v-for directives on the same element.
	// See https://biomejs.dev/linter/rules/no-vue-v-if-with-v-for
	noVueVIfWithVFor?: matchN(>=1, [#NoVueVIfWithVForConfiguration, null])

	// Disallow deprecated number modifiers on Vue v-on directives.
	// See https://biomejs.dev/linter/rules/no-vue-v-on-number-values
	noVueVOnNumberValues?: matchN(>=1, [#NoVueVOnNumberValuesConfiguration, null])

	// Selects the baseline set of lint rules for a non-nursery group. `recommended`
	// enables the group's recommended rules, `all` enables all rules in the group, and
	// `none` starts with no rules enabled in the group. Explicit rule settings override
	// this group preset, which overrides `linter.rules.preset` for the group.
	preset?: matchN(>=1, [#PresetConfig, null])

	// Enables or disables the recommended rules in a non-nursery group. The group's
	// `preset` setting takes precedence when both options are set.
	recommended?: null | bool

	// Enforce correct dependency usage within React hooks.
	// See https://biomejs.dev/linter/rules/use-exhaustive-dependencies
	useExhaustiveDependencies?: matchN(>=1, [#UseExhaustiveDependenciesConfiguration, null])

	// Require a name for every explicit GraphQL operation definition.
	// See https://biomejs.dev/linter/rules/use-graphql-named-operations
	useGraphqlNamedOperations?: matchN(>=1, [#UseGraphqlNamedOperationsConfiguration, null])

	// Enforce that all React hooks are being called from the Top Level component functions.
	// See https://biomejs.dev/linter/rules/use-hook-at-top-level
	useHookAtTopLevel?: matchN(>=1, [#UseHookAtTopLevelConfiguration, null])

	// Enforces that \<img> elements have both width and height attributes.
	// See https://biomejs.dev/linter/rules/use-image-size
	useImageSize?: matchN(>=1, [#UseImageSizeConfiguration, null])

	// Enforce file extensions for relative imports.
	// See https://biomejs.dev/linter/rules/use-import-extensions
	useImportExtensions?: matchN(>=1, [#UseImportExtensionsConfiguration, null])

	// Enforce id attribute on next/script components with inline content or dangerouslySetInnerHTML.
	// See https://biomejs.dev/linter/rules/use-inline-script-id
	useInlineScriptId?: matchN(>=1, [#UseInlineScriptIdConfiguration, null])

	// Require calls to isNaN() when checking for NaN.
	// See https://biomejs.dev/linter/rules/use-is-nan
	useIsNan?: matchN(>=1, [#UseIsNanConfiguration, null])

	// Enforces the use of with { type: "json" } for JSON module imports.
	// See https://biomejs.dev/linter/rules/use-json-import-attributes
	useJsonImportAttributes?: matchN(>=1, [#UseJsonImportAttributesConfiguration, null])

	// Disallow missing key props in iterators/collection literals.
	// See https://biomejs.dev/linter/rules/use-jsx-key-in-iterable
	useJsxKeyInIterable?: matchN(>=1, [#UseJsxKeyInIterableConfiguration, null])

	// Disallow an anonymous operation in a document with other operations.
	// See https://biomejs.dev/linter/rules/use-lone-anonymous-operation
	useLoneAnonymousOperation?: matchN(>=1, [#UseLoneAnonymousOperationConfiguration, null])

	// Enforce the consistent use of the radix argument when using parseInt().
	// See https://biomejs.dev/linter/rules/use-parse-int-radix
	useParseIntRadix?: matchN(>=1, [#UseParseIntRadixConfiguration, null])

	// Enforce valid describe() callback.
	// See https://biomejs.dev/linter/rules/use-playwright-valid-describe-callback
	usePlaywrightValidDescribeCallback?: matchN(>=1, [#UsePlaywrightValidDescribeCallbackConfiguration, null])

	// Prefer using the class prop as a classlist over the classnames helper.
	// See https://biomejs.dev/linter/rules/use-qwik-classlist
	useQwikClasslist?: matchN(>=1, [#UseQwikClasslistConfiguration, null])

	// Enforce that Qwik loader functions are declared in the correct location.
	// See https://biomejs.dev/linter/rules/use-qwik-loader-location
	useQwikLoaderLocation?: matchN(>=1, [#UseQwikLoaderLocationConfiguration, null])

	// Disallow use* hooks outside of component$ or other use* hooks in Qwik applications.
	// See https://biomejs.dev/linter/rules/use-qwik-method-usage
	useQwikMethodUsage?: matchN(>=1, [#UseQwikMethodUsageConfiguration, null])

	// Disallow unserializable expressions in Qwik dollar ($) scopes.
	// See https://biomejs.dev/linter/rules/use-qwik-valid-lexical-scope
	useQwikValidLexicalScope?: matchN(>=1, [#UseQwikValidLexicalScopeConfiguration, null])

	// Require functions with the "use server" directive to be async.
	// See https://biomejs.dev/linter/rules/use-react-async-server-function
	useReactAsyncServerFunction?: matchN(>=1, [#UseReactAsyncServerFunctionConfiguration, null])

	// Ensure that platform-specific React Native components are only imported in
	// files named for that platform.
	// See https://biomejs.dev/linter/rules/use-react-native-platform-components
	useReactNativePlatformComponents?: matchN(>=1, [#UseReactNativePlatformComponentsConfiguration, null])

	// Enforce JSDoc comment lines to start with a single asterisk, except for the first one.
	// See https://biomejs.dev/linter/rules/use-single-js-doc-asterisk
	useSingleJsDocAsterisk?: matchN(>=1, [#UseSingleJsDocAsteriskConfiguration, null])

	// Disallow static id values on elements outside SVG contexts.
	// See https://biomejs.dev/linter/rules/use-unique-element-ids
	useUniqueElementIds?: matchN(>=1, [#UseUniqueElementIdsConfiguration, null])

	// Enforce "for" loop update clause moving the counter in the right direction.
	// See https://biomejs.dev/linter/rules/use-valid-for-direction
	useValidForDirection?: matchN(>=1, [#UseValidForDirectionConfiguration, null])

	// This rule checks that the result of a typeof expression is compared to a valid value.
	// See https://biomejs.dev/linter/rules/use-valid-typeof
	useValidTypeof?: matchN(>=1, [#UseValidTypeofConfiguration, null])

	// Enforce that elements using v-for also specify a unique key.
	// See https://biomejs.dev/linter/rules/use-vue-v-for-key
	useVueVForKey?: matchN(>=1, [#UseVueVForKeyConfiguration, null])

	// Enforce valid Vue \<template> root usage.
	// See https://biomejs.dev/linter/rules/use-vue-valid-template-root
	useVueValidTemplateRoot?: matchN(>=1, [#UseVueValidTemplateRootConfiguration, null])

	// Forbids v-bind directives with missing values or invalid modifiers.
	// See https://biomejs.dev/linter/rules/use-vue-valid-v-bind
	useVueValidVBind?: matchN(>=1, [#UseVueValidVBindConfiguration, null])

	// Enforce valid v-cloak Vue directives.
	// See https://biomejs.dev/linter/rules/use-vue-valid-v-cloak
	useVueValidVCloak?: matchN(>=1, [#UseVueValidVCloakConfiguration, null])

	// Enforce valid usage of v-else.
	// See https://biomejs.dev/linter/rules/use-vue-valid-v-else
	useVueValidVElse?: matchN(>=1, [#UseVueValidVElseConfiguration, null])

	// Enforce valid v-else-if directives.
	// See https://biomejs.dev/linter/rules/use-vue-valid-v-else-if
	useVueValidVElseIf?: matchN(>=1, [#UseVueValidVElseIfConfiguration, null])

	// Enforces valid v-for directives in Vue templates.
	// See https://biomejs.dev/linter/rules/use-vue-valid-v-for
	useVueValidVFor?: matchN(>=1, [#UseVueValidVForConfiguration, null])

	// Enforce valid v-html directives.
	// See https://biomejs.dev/linter/rules/use-vue-valid-v-html
	useVueValidVHtml?: matchN(>=1, [#UseVueValidVHtmlConfiguration, null])

	// Enforces valid v-if usage for Vue templates.
	// See https://biomejs.dev/linter/rules/use-vue-valid-v-if
	useVueValidVIf?: matchN(>=1, [#UseVueValidVIfConfiguration, null])

	// Enforce valid v-on directives with proper arguments, modifiers, and handlers.
	// See https://biomejs.dev/linter/rules/use-vue-valid-v-on
	useVueValidVOn?: matchN(>=1, [#UseVueValidVOnConfiguration, null])

	// Enforce valid v-once Vue directives.
	// See https://biomejs.dev/linter/rules/use-vue-valid-v-once
	useVueValidVOnce?: matchN(>=1, [#UseVueValidVOnceConfiguration, null])

	// Enforce valid v-pre Vue directives.
	// See https://biomejs.dev/linter/rules/use-vue-valid-v-pre
	useVueValidVPre?: matchN(>=1, [#UseVueValidVPreConfiguration, null])

	// Enforce valid v-text Vue directives.
	// See https://biomejs.dev/linter/rules/use-vue-valid-v-text
	useVueValidVText?: matchN(>=1, [#UseVueValidVTextConfiguration, null])

	// Require generator functions to contain yield.
	// See https://biomejs.dev/linter/rules/use-yield
	useYield?: matchN(>=1, [#UseYieldConfiguration, null])
})

// Options that change how CSS assist behaves.
#CssAssistConfiguration: close({
	// Enables or disables assist actions for CSS.
	enabled?: matchN(>=1, [#Bool, null])
})

// Options applied to CSS and languages that extend it.
//
// Language-specific settings take precedence over corresponding global settings. Global settings
// apply when their language-specific counterparts are omitted, unless stated otherwise.
#CssConfiguration: close({
	// CSS assist options.
	assist?: matchN(>=1, [#CssAssistConfiguration, null])

	// CSS formatter options.
	formatter?: matchN(>=1, [#CssFormatterConfiguration, null])

	// Reserved for future CSS analyzer support. This option currently has no effect.
	globals?: null | list.UniqueItems() & [...string]

	// CSS linter options.
	linter?: matchN(>=1, [#CssLinterConfiguration, null])

	// CSS parsing options.
	parser?: matchN(>=1, [#CssParserConfiguration, null])
})

// Options that change how the CSS formatter behaves.
#CssFormatterConfiguration: close({
	// Controls spaces inside CSS parentheses and square brackets when their content fits on one
	// line. When enabled, `rgb(0, 0, 0)` becomes `rgb( 0, 0, 0 )` and `[data-attr]` becomes
	// `[ data-attr ]`. Empty delimiters are unchanged.
	//
	// If unset, inherits the global delimiter spacing setting.
	delimiterSpacing?: matchN(>=1, [#DelimiterSpacing, null])

	// Enables or disables the formatter for CSS and languages that extend it.
	enabled?: matchN(>=1, [#Bool, null])

	// The indent style applied to CSS and languages that extend it. If unset, inherits the global
	// indentation style.
	indentStyle?: matchN(>=1, [#IndentStyle, null])

	// The indentation width applied to CSS and languages that extend it. If unset, inherits the
	// global indentation width.
	indentWidth?: matchN(>=1, [#IndentWidth, null])

	// The line ending applied to CSS and languages that extend it. If unset, inherits the global
	// line ending.
	lineEnding?: matchN(>=1, [#LineEnding, null])

	// The preferred maximum line width for CSS and languages that extend it. If unset, inherits
	// the global line width.
	lineWidth?: matchN(>=1, [#LineWidth, null])

	// Selects the preferred quote style for CSS strings. Biome may use the alternate quote when
	// that avoids additional escaping. Quotes in `@charset` rules are currently preserved.
	// Defaults to `double`.
	quoteStyle?: matchN(>=1, [#QuoteStyle, null])

	// Whether to add a trailing newline at the end of the file. If unset, inherits the global
	// trailing newline setting.
	trailingNewline?: matchN(>=1, [#TrailingNewline, null])
})

// Options that change how the CSS linter behaves.
#CssLinterConfiguration: close({
	// Enables or disables the linter for CSS.
	enabled?: matchN(>=1, [#Bool, null])
})

// Options that change how the CSS parser behaves.
#CssParserConfiguration: close({
	// Enables `//` line comments in plain CSS. Standard CSS treats `//` as delimiter characters
	// rather than as a comment, and SCSS accepts `//` comments independently of this option.
	// Defaults to `false`.
	allowWrongLineComments?: matchN(>=1, [#Bool, null])

	// Enables CSS Modules-specific syntax such as `:local`, `:global`, `composes`, and `@value`.
	// When unset, Biome enables this syntax automatically for files whose names end in
	// `.module.css` or `.module.scss; otherwise, it defaults to `false`. Enable it
	// explicitly when CSS Module files
	// use another naming convention.
	cssModules?: matchN(>=1, [#Bool, null])

	// Enables parsing Tailwind CSS 4.0 directives and functions, including `@theme`, `@utility`,
	// `@variant`, `@source`, and `@apply`. Defaults to `false`.
	tailwindDirectives?: matchN(>=1, [#Bool, null])
})

// Elements to restrict. Each key is the element name, and the value is the
// message to show when the element is used.
#CustomRestrictedElements: struct.MinFields(1) & {[string]: string}

#CustomRestrictedType: matchN(>=1, [string, #CustomRestrictedTypeOptions])

#CustomRestrictedTypeOptions: close({
	message?: string
	use?:     null | string
})

#DeclarationStyle: matchN(1, ["type", "runtime"])

#DefineEmitsDeclarationStyle: matchN(1, ["type", "typeLiteral", "runtime"])

// Whether to insert spaces inside delimiters (after the opening delimiter and before the closing
// delimiter), such as parentheses, brackets, angle brackets, and template literal interpolations.
// Spaces are not added before the opening delimiter, and empty delimiters are not affected.
// Only applies when the content fits on a single line; when content breaks across multiple lines,
// no extra spaces are added. The specific delimiters affected depend on the language.
#DelimiterSpacing: bool

#DependencyAvailability: matchN(1, [bool, list.MinItems(1) & [...string]])

#DestructuringConfig: close({
	array?:  null | bool
	object?: null | bool
})

#EventHyphenation: matchN(1, ["always", "never"])

#Expand: matchN(1, ["auto", "always", "never"])

// Extends the current configuration with settings from other Biome
// configurations. `//` extends the root configuration from any nesting depth.
// A list extends configurations by relative path or installed package
// specifier. Biome merges list entries from left to right: later
// configurations take precedence for single-value options, list entries are
// combined, and the current configuration is applied last.
#Extends: matchN(1, [[...string], "//"])

// Supported cases for file names.
#FilenameCase: matchN(1, ["camelCase", "export", "kebab-case", "PascalCase", "snake_case"])

#FilenameCases: list.UniqueItems() & [...#FilenameCase]

// The file handling configuration.
#FilesConfiguration: close({
	// **Deprecated:** Please use _force-ignore syntax_ in `files.includes`
	// instead: <https://biomejs.dev/reference/configuration/#filesincludes>
	//
	// File or directory names that the scanner ignores unconditionally while crawling. Each value
	// matches a complete path component, not a glob. Ignored files are not added to the module graph,
	// so types are not inferred from them.
	experimentalScannerIgnores?: null | [...string]

	// Prevents Biome from emitting diagnostics for unrecognized file types. Defaults to `false`.
	ignoreUnknown?: matchN(>=1, [#Bool, null])

	// A list of glob patterns selecting which files and directories Biome can process. If omitted,
	// this option does not further restrict the supported files Biome can process. An empty list
	// selects no files. Biome ignores files under `node_modules` even when they match a pattern.
	//
	// The scanner uses these patterns and, when enabled, VCS ignore files while discovering nested
	// configuration and ignore files. When enabled rules use the `project` or `types` domains, it
	// also indexes source files and project dependencies. It may still discover required metadata or
	// index excluded source files needed for analysis. A pattern beginning with `!!` prevents the
	// scanner from indexing matching paths. Patterns are evaluated in order, and a pattern beginning
	// with `!` excludes matches.
	includes?: null | [...#NormalizedGlob]

	// The maximum source-file size in bytes. Biome skips larger files and emits a warning
	// diagnostic. Defaults to `1 MiB`.
	maxSize?: matchN(>=1, [#MaxSize, null])
})

// Used to identify the kind of code action emitted by a rule
#FixKind: matchN(1, ["none", "safe", "unsafe"])

#FontWeightNotation: matchN(1, ["numeric", "namedWherePossible"])

// Supported cases.
#Format: "camelCase" | "CONSTANT_CASE" | "PascalCase" | "snake_case"

#Formats: list.UniqueItems() & [...#Format]

// Configures formatting for selected files.
#FormatterConfiguration: close({
	// The attribute position style in HTML-like languages. Defaults to `auto`.
	attributePosition?: matchN(>=1, [#AttributePosition, null])

	// Controls the placement of the closing bracket for multiline HTML and JSX opening tags. Biome
	// places the bracket at the end of the last attribute line when enabled and on its own line when
	// disabled. This also affects self-closing HTML elements, but self-closing JSX elements are
	// unaffected. Defaults to `false`.
	bracketSameLine?: matchN(>=1, [#BracketSameLine, null])

	// Controls spaces inside braces in supported single-line structures. The affected structures
	// vary by language. Defaults to `true`.
	bracketSpacing?: matchN(>=1, [#BracketSpacing, null])

	// Controls spaces immediately inside supported delimiters when their content fits on one line.
	// It doesn't add spaces before opening delimiters or inside empty delimiters.
	//
	// The affected delimiters vary by language. Defaults to `false`.
	delimiterSpacing?: matchN(>=1, [#DelimiterSpacing, null])

	// Enables or disables the formatter. Defaults to `true`.
	enabled?: matchN(>=1, [#Bool, null])

	// Controls whether arrays and objects are formatted on one line or multiple lines.
	//
	// `auto` formats objects on multiple lines if the first property has a newline, and arrays on
	// one line if they fit.
	//
	// `always` formats arrays and objects on multiple lines.
	//
	// `never` formats arrays and objects on one line if they fit.
	//
	// Defaults to `auto`.
	//
	// When formatting `package.json`, Biome uses `always` unless configured otherwise.
	expand?: matchN(>=1, [#Expand, null])

	// Allows formatting files that contain syntax errors when set to `true`. Defaults to `false`.
	formatWithErrors?: matchN(>=1, [#Bool, null])

	// A list of glob patterns selecting files to format. If omitted, all files selected by
	// `files.includes` remain eligible for formatting. An empty list selects no files. This option
	// can only narrow the files selected by `files.includes`.
	includes?: null | [...#NormalizedGlob]

	// Uses tabs or spaces for indentation. Defaults to `tab`.
	indentStyle?: matchN(>=1, [#IndentStyle, null])

	// Sets the indentation width. With space indentation, this is the number of spaces emitted per
	// indentation level. With tab indentation, Biome emits one tab per level and uses this value as
	// the tab's display width when calculating line length. Accepted values are `0` through `24`.
	// Defaults to `2`.
	indentWidth?: matchN(>=1, [#IndentWidth, null])

	// Selects the line ending. `auto` uses the platform convention. Defaults to `lf`.
	lineEnding?: matchN(>=1, [#LineEnding, null])

	// Sets the preferred maximum line width used when deciding where to wrap code. Some content,
	// such as long unbreakable strings, may still exceed this width. Accepted values are `1` through
	// `320`. Defaults to `80`.
	lineWidth?: matchN(>=1, [#LineWidth, null])

	// Whether to add a trailing newline at the end of the file. Defaults to `true`. Disabling
	// this option can cause compatibility problems with other tools.
	trailingNewline?: matchN(>=1, [#TrailingNewline, null])

	// Controls whether Biome loads formatter settings from an `.editorconfig` file. Biome reads
	// `indent_style`, `indent_size`, `end_of_line`, and `insert_final_newline`. Settings in
	// `biome.json` or `biome.jsonc` take precedence. Biome loads only one `.editorconfig`. Nested
	// cascading configurations and the EditorConfig `root` property are not supported. Defaults to
	// `false`.
	useEditorconfig?: matchN(>=1, [#Bool, null])
})

// The required form for function definitions: `"expression"` or `"declaration"`.
#FunctionStyle: matchN(1, ["expression", "declaration"])

// Matches case-sensitive paths with `/` separators. Supports `*` within a path segment,
// segment-only `**`, brace alternatives such as `{js,ts}`, backslash escaping, and leading `!` or
// `!!` negation. Does not support `?`, character classes, nested brace alternatives, partial
// globstars, or consecutive globstars.
#Glob: string

// Options that change how GraphQL assist behaves.
#GraphqlAssistConfiguration: close({
	// Enables or disables assist actions for GraphQL. Defaults to `false`.
	enabled?: matchN(>=1, [#Bool, null])
})

// Options applied to GraphQL files.
//
// Language-specific settings take precedence over corresponding global settings. Global settings
// apply when their language-specific counterparts are omitted, unless stated otherwise.
#GraphqlConfiguration: close({
	// GraphQL assist options.
	assist?: matchN(>=1, [#GraphqlAssistConfiguration, null])

	// GraphQL formatter options.
	formatter?: matchN(>=1, [#GraphqlFormatterConfiguration, null])

	// GraphQL linter options.
	linter?: matchN(>=1, [#GraphqlLinterConfiguration, null])
})

// Options that change how the GraphQL formatter behaves.
#GraphqlFormatterConfiguration: close({
	// Controls spaces inside the braces of single-line GraphQL object values. Biome formats
	// `{name: "Biome"}` when disabled and `{ name: "Biome" }` when enabled. If unset, inherits the
	// global bracket spacing setting.
	bracketSpacing?: matchN(>=1, [#BracketSpacing, null])

	// Enables or disables the formatter for GraphQL.
	enabled?: matchN(>=1, [#Bool, null])

	// The indent style applied to GraphQL files. If unset, inherits the global indentation style.
	indentStyle?: matchN(>=1, [#IndentStyle, null])

	// The indentation width applied to GraphQL files. If unset, inherits the global indentation
	// width.
	indentWidth?: matchN(>=1, [#IndentWidth, null])

	// The line ending applied to GraphQL files. If unset, inherits the global line ending.
	lineEnding?: matchN(>=1, [#LineEnding, null])

	// The preferred maximum line width for GraphQL files. If unset, inherits the global line
	// width.
	lineWidth?: matchN(>=1, [#LineWidth, null])

	// Reserved for future formatter support. The current formatter preserves standard
	// double-quoted GraphQL strings and does not use this setting.
	quoteStyle?: matchN(>=1, [#QuoteStyle, null])

	// Whether to add a trailing newline at the end of the file. If unset, inherits the global
	// trailing newline setting.
	trailingNewline?: matchN(>=1, [#TrailingNewline, null])
})

// Options that change how the GraphQL linter behaves.
#GraphqlLinterConfiguration: close({
	// Enables or disables the linter for GraphQL.
	enabled?: matchN(>=1, [#Bool, null])
})

// Options that change how GritQL assist behaves.
#GritAssistConfiguration: close({
	// Enables or disables assist actions for GritQL.
	enabled?: matchN(>=1, [#Bool, null])
})

// Options applied to GritQL files.
//
// Language-specific settings take precedence over corresponding global settings. Global settings
// apply when their language-specific counterparts are omitted, unless stated otherwise.
#GritConfiguration: close({
	// GritQL assist options.
	assist?: matchN(>=1, [#GritAssistConfiguration, null])

	// GritQL formatter options.
	formatter?: matchN(>=1, [#GritFormatterConfiguration, null])

	// GritQL linter options.
	linter?: matchN(>=1, [#GritLinterConfiguration, null])
})

// Options that change how the GritQL formatter behaves.
#GritFormatterConfiguration: close({
	// Enables or disables the formatter for GritQL.
	enabled?: matchN(>=1, [#Bool, null])

	// The indent style applied to GritQL files. If unset, inherits the global indentation style.
	indentStyle?: matchN(>=1, [#IndentStyle, null])

	// The indentation width applied to GritQL files. If unset, inherits the global indentation
	// width.
	indentWidth?: matchN(>=1, [#IndentWidth, null])

	// The line ending applied to GritQL files. If unset, inherits the global line ending.
	lineEnding?: matchN(>=1, [#LineEnding, null])

	// The preferred maximum line width for GritQL files. If unset, inherits the global line width.
	lineWidth?: matchN(>=1, [#LineWidth, null])

	// Whether to add a trailing newline at the end of the file. If unset, inherits the global
	// trailing newline setting.
	trailingNewline?: matchN(>=1, [#TrailingNewline, null])
})

// Options that change how the GritQL linter behaves.
#GritLinterConfiguration: close({
	// Enables or disables the linter for GritQL.
	enabled?: matchN(>=1, [#Bool, null])
})

#GroupMatcher: matchN(>=1, [#ImportMatcher, #SourceMatcher])

#GroupPlainConfiguration: matchN(1, ["off", "on", "info", "warn", "error"])

#Hook: close({
	// The "position" of the closure function, starting from zero.
	//
	// For example, for React's `useEffect()` hook, the closure index is 0.
	closureIndex?: null | int & <=255 & >=0

	// The "position" of the array of dependencies, starting from zero.
	//
	// For example, for React's `useEffect()` hook, the dependencies index is 1.
	dependenciesIndex?: null | int & <=255 & >=0

	// The name of the hook.
	name?: string

	// Whether the result of the hook is stable.
	//
	// Set to `true` to mark the identity of the hook's return value as stable,
	// or use a number/an array of numbers to mark the "positions" in the
	// return array as stable.
	//
	// For example, for React's `useRef()` hook the value would be `true`,
	// while for `useState()` it would be `[1]`.
	stableResult?: matchN(>=1, [#StableHookResult, null])
})

// Options that change how HTML assist behaves.
#HtmlAssistConfiguration: close({
	// Enables or disables assist actions for HTML and languages that extend it.
	enabled?: matchN(>=1, [#Bool, null])
})

// Options applied to HTML and languages that extend it.
//
// Full HTML support and the HTML formatter are experimental. Biome aims to minimize breaking
// changes, but bug fixes and new features may change formatting output or diagnostics.
//
// Language-specific settings take precedence over corresponding global settings. Global settings
// apply when their language-specific counterparts are omitted, unless stated otherwise.
#HtmlConfiguration: close({
	// HTML assist options.
	assist?: matchN(>=1, [#HtmlAssistConfiguration, null])

	// Enables Biome's experimental full support for `.html`, `.vue`, `.svelte`, and `.astro` files.
	// In this mode, Biome parses the complete document and can analyze or format its markup and
	// supported embedded languages.
	//
	// When disabled, `.vue`, `.svelte`, and `.astro` files use legacy handling, which extracts their
	// JavaScript or TypeScript portions and leaves the rest unchanged. This option selects how
	// these files are processed. It does not enable the HTML formatter. Set
	// `html.formatter.enabled` to `true` to format complete HTML, Vue, Svelte, and Astro files.
	// Defaults to `false`.
	experimentalFullSupportEnabled?: matchN(>=1, [#Bool, null])

	// HTML formatter options.
	formatter?: matchN(>=1, [#HtmlFormatterConfiguration, null])

	// HTML linter options.
	linter?: matchN(>=1, [#HtmlLinterConfiguration, null])

	// HTML parsing options.
	parser?: matchN(>=1, [#HtmlParserConfiguration, null])
})

// Options that change how the HTML formatter behaves.
#HtmlFormatterConfiguration: close({
	// The attribute position style in HTML elements. If unset, inherits the global attribute
	// position setting.
	attributePosition?: matchN(>=1, [#AttributePosition, null])

	// Controls the placement of the closing bracket for multiline HTML opening tags. Biome places
	// the bracket at the end of the last attribute line when enabled and on its own line after the
	// last attribute when disabled. This option also affects self-closing HTML elements. If unset,
	// inherits the global `bracketSameLine` setting.
	bracketSameLine?: matchN(>=1, [#BracketSameLine, null])

	// Enables or disables the formatter for HTML and languages that extend it. The formatter is
	// experimental and disabled by default. Formatting complete HTML, Vue, Svelte, and Astro files
	// requires `html.experimentalFullSupportEnabled` to be `true`.
	enabled?: matchN(>=1, [#Bool, null])

	// Controls whether the content of `<script>` and `<style>` tags is indented by one level in
	// HTML, Vue, Svelte, and Astro files. Defaults to `false`.
	indentScriptAndStyle?: matchN(>=1, [#IndentScriptAndStyle, null])

	// The indent style applied to HTML and languages that extend it. If unset, inherits the global
	// indentation style.
	indentStyle?: matchN(>=1, [#IndentStyle, null])

	// The indentation width applied to HTML and languages that extend it. If unset, inherits the
	// global indentation width.
	indentWidth?: matchN(>=1, [#IndentWidth, null])

	// The line ending applied to HTML and languages that extend it. If unset, inherits the global
	// line ending.
	lineEnding?: matchN(>=1, [#LineEnding, null])

	// The preferred maximum line width for HTML and languages that extend it. If unset, inherits
	// the global line width.
	lineWidth?: matchN(>=1, [#LineWidth, null])

	// Controls whether void elements are self-closed. Defaults to `never`.
	selfCloseVoidElements?: matchN(>=1, [#SelfCloseVoidElements, null])

	// Whether to add a trailing newline at the end of the file. Unlike other language-specific
	// trailing newline settings, this option defaults to `true` instead of inheriting the global
	// setting.
	trailingNewline?: matchN(>=1, [#TrailingNewline, null])

	// Controls how the formatter treats whitespace around text and child elements in HTML, Vue,
	// Svelte, and Astro markup. The `ignore` setting should be used only when whitespace cannot
	// affect rendered output. Defaults to `css`.
	whitespaceSensitivity?: matchN(>=1, [#WhitespaceSensitivity, null])
})

// Options that change how the HTML linter behaves.
#HtmlLinterConfiguration: close({
	// Enables or disables the linter for HTML and languages that extend it.
	enabled?: matchN(>=1, [#Bool, null])
})

// Options that change how the HTML parser behaves.
#HtmlParserConfiguration: close({
	// Enables double-curly interpolation expressions such as `{{ expression }}` in `.html` files.
	// Defaults to `false`.
	interpolation?: matchN(>=1, [#Bool, null])

	// Enables parsing Vue syntax (`v-if`, `v-bind`, etc.) in `.html` files. Enabling this option
	// also enables `interpolation` implicitly.
	//
	// Biome will already automatically enable Vue parsing in `.vue` files, so you probably don't need
	// to enable this option. This only affects `.html` files, and does not change
	// how `.vue`, `.svelte`,
	// or `.astro` files are parsed. Defaults to `false`.
	vue?: matchN(>=1, [#Bool, null])
})

// Controls how `useThisInClassMethods` treats classes that implement interfaces.
#IgnoreClassesWithImplements: matchN(1, ["none", "all", "public-fields"])

#IgnorePrimitives: matchN(1, [
	bool,
	close({
		bigint?:  bool
		boolean?: bool
		number?:  bool
		string?:  bool
	})
])

#ImportGroup: matchN(>=1, [null, #GroupMatcher, [...#GroupMatcher]])

#ImportGroups: [...#ImportGroup]

#ImportMatcher: {
	kind?:   matchN(>=1, [#NegatableImportKindMatcher, null])
	source?: matchN(>=1, [#SourcesMatcher, null])
	type?:   null | bool
	...
}

// Glob to match against import sources.
#ImportSourceGlob: #Glob

// Controls whether the content of `<script>` and `<style>` tags is indented by one level in HTML,
// Vue, Svelte, and Astro files.
#IndentScriptAndStyle: bool

#IndentStyle: matchN(1, ["tab", "space"])

// Sets the indentation width. With space indentation, this is the number of spaces emitted per
// indentation level. With tab indentation, Biome emits one tab per level and uses this value as the
// tab's display width when calculating line length.
//
// Accepted values range from 0 through 24.
#IndentWidth: int & <=24 & >=0

// Assist options specific to the JavaScript assist
#JsAssistConfiguration: close({
	// Enables or disables assist actions for JavaScript and languages that extend it.
	enabled?: matchN(>=1, [#Bool, null])
})

// Options applied to JavaScript, TypeScript, JSX, TSX, and supported languages that embed
// JavaScript.
//
// Language-specific settings take precedence over corresponding global settings. Global settings
// apply when their language-specific counterparts are omitted, unless stated otherwise.
#JsConfiguration: close({
	// JavaScript assist options.
	assist?: matchN(>=1, [#JsAssistConfiguration, null])

	// Enables experimental parsing, formatting, linting, diagnostics, and fixes for CSS and
	// GraphQL snippets embedded in JavaScript and TypeScript template literals.
	//
	// Biome recognizes CSS in `css` and `styled` templates and GraphQL in `gql` and `graphql`
	// templates or calls. Templates containing interpolations are not currently supported.
	// Defaults to `false`.
	experimentalEmbeddedSnippetsEnabled?: matchN(>=1, [#Bool, null])

	// JavaScript formatter options.
	formatter?: matchN(>=1, [#JsFormatterConfiguration, null])

	// A list of additional names that Biome's JavaScript linter treats as predefined global
	// bindings.
	//
	// Use this for globals supplied by a runtime, framework, or external script that are not
	// declared in the source file.
	globals?: null | list.UniqueItems() & [...string]

	// Configures how the analyzer accounts for imports used by JSX. This option does not transform
	// JSX or select a runtime for a build tool. Defaults to `transparent`.
	jsxRuntime?: matchN(>=1, [#JsxRuntime, null])

	// JavaScript linter options.
	linter?: matchN(>=1, [#JsLinterConfiguration, null])

	// JavaScript parser options.
	parser?: matchN(>=1, [#JsParserConfiguration, null])

	// JavaScript module and dependency resolver options.
	resolver?: matchN(>=1, [#JsResolverConfiguration, null])
})

// Formatting options specific to JavaScript and languages that extend it.
#JsFormatterConfiguration: close({
	// Controls parentheses around arrow-function parameters. `always` always prints parentheses,
	// while `asNeeded` omits them when an arrow function has one parameter and the syntax permits
	// it. Defaults to `always`.
	arrowParentheses?: matchN(>=1, [#ArrowParentheses, null])

	// The attribute position style in JSX elements. If unset, inherits the global attribute
	// position setting.
	attributePosition?: matchN(>=1, [#AttributePosition, null])

	// Controls the placement of the closing bracket for multiline JSX opening tags. Biome places
	// the bracket at the end of the last attribute line when enabled and on its own line after the
	// last attribute when disabled. Self-closing JSX elements are unaffected. If unset, inherits
	// the global bracket placement setting.
	bracketSameLine?: matchN(>=1, [#BracketSameLine, null])

	// Controls spaces inside the braces of single-line object literals. Biome formats `{value: 1}`
	// when disabled and `{ value: 1 }` when enabled. If unset, inherits the global bracket spacing
	// setting.
	bracketSpacing?: matchN(>=1, [#BracketSpacing, null])

	// Controls spaces immediately inside supported JavaScript and TypeScript delimiters when their
	// content fits on one line. This affects parentheses, square brackets, template
	// interpolations, TypeScript angle brackets, and JSX expression braces. Empty delimiters are
	// unchanged.
	//
	// It also controls spacing after logical NOT operators. In a chain of logical NOT operators,
	// only the final operator receives a following space. Biome doesn't add spaces before opening
	// delimiters.
	//
	// If unset, inherits the global delimiter spacing setting.
	delimiterSpacing?: matchN(>=1, [#DelimiterSpacing, null])

	// Enables or disables the formatter for JavaScript and languages that extend it.
	enabled?: matchN(>=1, [#Bool, null])

	// Uses the same `auto`, `always`, and `never` behavior as the global expansion setting.
	//
	// If unset, inherits the global expansion setting.
	expand?: matchN(>=1, [#Expand, null])

	// The indent style applied to JavaScript and languages that extend it. If unset, inherits the
	// global indentation style.
	indentStyle?: matchN(>=1, [#IndentStyle, null])

	// The indentation width applied to JavaScript and languages that extend it. If unset,
	// inherits the global indentation width.
	indentWidth?: matchN(>=1, [#IndentWidth, null])

	// Selects the preferred quote style for JSX attribute values. Defaults to `double`.
	jsxQuoteStyle?: matchN(>=1, [#QuoteStyle, null])

	// The line ending applied to JavaScript and languages that extend it. If unset, inherits the
	// global line ending.
	lineEnding?: matchN(>=1, [#LineEnding, null])

	// The preferred maximum line width applied to JavaScript and languages that extend it. If
	// unset, inherits the global line width.
	lineWidth?: matchN(>=1, [#LineWidth, null])

	// When breaking binary expressions into multiple lines, whether to break them before or after
	// the binary operator. Defaults to `after`.
	operatorLinebreak?: matchN(>=1, [#OperatorLinebreak, null])

	// Controls whether quotes around object property names are preserved. `asNeeded` removes
	// quotes when the property name is valid without them, while `preserve` keeps quotes around
	// property names that were quoted in the input. Defaults to `asNeeded` in configuration
	// (`as-needed` on the CLI).
	quoteProperties?: matchN(>=1, [#QuoteProperties, null])

	// Selects the preferred quote style for JavaScript and TypeScript string literals. Biome may
	// use the alternate quote when that avoids additional escaping. Defaults to `double`.
	quoteStyle?: matchN(>=1, [#QuoteStyle, null])

	// Prints semicolons after every statement or only where needed to avoid automatic semicolon
	// insertion hazards. Defaults to `always`.
	semicolons?: matchN(>=1, [#Semicolons, null])

	// Controls trailing commas in multiline comma-separated structures. `all` adds trailing commas
	// wherever syntax permits, including function parameters and calls. `es5` adds them only in
	// constructs supported by ES5, such as array and object literals, and excludes function
	// parameters, function calls, and TypeScript type parameters. `none` removes trailing commas.
	// Defaults to `all`.
	trailingCommas?: matchN(>=1, [#JsTrailingCommas, null])

	// Whether to add a trailing newline at the end of the file. If unset, inherits the global
	// trailing newline setting.
	trailingNewline?: matchN(>=1, [#TrailingNewline, null])
})

// Linter options specific to the JavaScript linter
#JsLinterConfiguration: close({
	// Enables or disables the linter for JavaScript and languages that extend it.
	enabled?: matchN(>=1, [#Bool, null])
})

// Options that change how the JavaScript parser behaves.
#JsParserConfiguration: close({
	// Controls whether `.js`, `.mjs`, and `.cjs` files may contain JSX syntax. Disabling this
	// option causes JSX in those files to raise a diagnostic. Defaults to `true`.
	jsxEverywhere?: matchN(>=1, [#Bool, null])

	// Enables parsing decorators on class parameters. This syntax belongs to an old experimental
	// proposal and may change. Defaults to `false`.
	unsafeParameterDecoratorsEnabled?: matchN(>=1, [#Bool, null])
})

// Resolver options specific to JavaScript files
#JsResolverConfiguration: close({
	// Enables pnpm workspace catalog resolution for JavaScript package manifests.
	//
	// Opt-in:
	// - Set `javascript.resolver.experimentalPnpmCatalogs` to `true`.
	//
	// Scope:
	// - Resolves `catalog:` and `catalog:<name>` dependency versions from
	// `package.json`.
	// - Applies to `dependencies`, `devDependencies`, and `peerDependencies`.
	//
	// Fail-safe behavior:
	// - If `pnpm-workspace.yaml` is missing, unreadable, or cannot be parsed,
	// Biome silently falls back to the default behavior (as if this option
	// were disabled).
	// - Unknown keys and unsupported value shapes in `pnpm-workspace.yaml` are
	// ignored.
	//
	// Limitations:
	// - Only `pnpm-workspace.yaml` is read.
	// - Biome only reads top-level `catalog` / `catalogs` mappings and scalar
	// string entries.
	//
	// Defaults to `false`.
	experimentalPnpmCatalogs?: matchN(>=1, [#Bool, null])
})

// Print trailing commas wherever possible in multi-line comma-separated
// syntactic structures for JavaScript/TypeScript files.
#JsTrailingCommas: "all" | "es5" | "none"

// Assist options specific to the JSON linter
#JsonAssistConfiguration: close({
	// Enables or disables assist actions for JSON and languages that extend it.
	enabled?: matchN(>=1, [#Bool, null])
})

// Options applied to JSON, JSONC, and recognized JSON-based configuration files.
//
// Language-specific settings take precedence over corresponding global settings. Global settings
// apply when their language-specific counterparts are omitted, unless stated otherwise.
#JsonConfiguration: close({
	// Assist options
	assist?: matchN(>=1, [#JsonAssistConfiguration, null])

	// Formatting options
	formatter?: matchN(>=1, [#JsonFormatterConfiguration, null])

	// Linting options
	linter?: matchN(>=1, [#JsonLinterConfiguration, null])

	// Parsing options
	parser?: matchN(>=1, [#JsonParserConfiguration, null])
})

#JsonFileReadAs: matchN(1, ["string", "buffer"])

#JsonFormatterConfiguration: close({
	// Whether to insert spaces inside braces in object literals. If unset, inherits the global
	// bracket spacing setting.
	bracketSpacing?: matchN(>=1, [#BracketSpacing, null])

	// Controls spaces inside JSON square brackets when their content fits on one line. When
	// enabled, `[1, 2, 3]` becomes `[ 1, 2, 3 ]`. Empty brackets are unchanged.
	//
	// If unset, inherits the global delimiter spacing setting.
	delimiterSpacing?: matchN(>=1, [#DelimiterSpacing, null])

	// Enables or disables the formatter for JSON and languages that extend it.
	enabled?: matchN(>=1, [#Bool, null])

	// Uses the same `auto`, `always`, and `never` behavior as the global expansion setting.
	//
	// If unset, inherits the global expansion setting.
	//
	// When formatting `package.json`, Biome uses `always` unless configured otherwise.
	expand?: matchN(>=1, [#Expand, null])

	// The indent style applied to JSON and languages that extend it. If unset, inherits the global
	// indentation style.
	indentStyle?: matchN(>=1, [#IndentStyle, null])

	// The indentation width applied to JSON and languages that extend it. If unset, inherits the
	// global indentation width.
	indentWidth?: matchN(>=1, [#IndentWidth, null])

	// The line ending applied to JSON and languages that extend it. If unset, inherits the global
	// line ending.
	lineEnding?: matchN(>=1, [#LineEnding, null])

	// The preferred maximum line width applied to JSON and languages that extend it. If unset,
	// inherits the global line width.
	lineWidth?: matchN(>=1, [#LineWidth, null])

	// Controls trailing commas in multiline JSON arrays and objects. `none` removes trailing
	// commas, while `all` adds them wherever the JSON formatter supports them. Use `all` only for
	// JSON variants that allow trailing commas, and ensure `json.parser.allowTrailingCommas` is
	// enabled or automatically detected for those files. Defaults to `none`.
	trailingCommas?: matchN(>=1, [#JsonTrailingCommas, null])

	// Whether to add a trailing newline at the end of the file. If unset, inherits the global
	// trailing newline setting.
	trailingNewline?: matchN(>=1, [#TrailingNewline, null])
})

// Linter options specific to the JSON linter
#JsonLinterConfiguration: close({
	// Enables or disables the linter for JSON and languages that extend it.
	enabled?: matchN(>=1, [#Bool, null])
})

// Options that change how the JSON parser behaves.
#JsonParserConfiguration: close({
	// Controls whether comments are allowed in files parsed as JSON. When unset, Biome follows the
	// file type's default behavior. An explicit value overrides that behavior, except that
	// `biome.jsonc` always allows comments.
	allowComments?: matchN(>=1, [#Bool, null])

	// Controls whether trailing commas are allowed in files parsed as JSON. When unset, Biome
	// follows the file type's default behavior. An explicit value overrides that behavior, except
	// that `biome.jsonc` always allows trailing commas.
	allowTrailingCommas?: matchN(>=1, [#Bool, null])
})

// Controls trailing commas in multiline JSON arrays and objects. Use `all` only
// for JSON variants that allow trailing commas, and ensure
// `json.parser.allowTrailingCommas` is enabled or automatically detected for
// those files.
#JsonTrailingCommas: "none" | "all"

// How Biome's analyzer accounts for imports used by JSX.
#JsxRuntime: matchN(1, ["transparent", "reactClassic"])

#Kind: matchN(1, [
	"class" |
		"enum" |
		"interface" |
		"enumMember" |
		"importNamespace" |
		"exportNamespace" |
		"variable" |
		"const" |
		"let" |
		"using" |
		"var" |
		"catchParameter" |
		"indexParameter" |
		"exportAlias" |
		"importAlias" |
		"classGetter" |
		"classSetter" |
		"classMethod" |
		"objectLiteralProperty" |
		"objectLiteralGetter" |
		"objectLiteralSetter" |
		"objectLiteralMethod" |
		"typeAlias",
	"any",
	"typeLike",
	"function",
	"namespaceLike",
	"namespace",
	"functionParameter",
	"typeParameter",
	"classMember",
	"classProperty",
	"objectLiteralMember",
	"typeMember",
	"typeGetter",
	"typeProperty",
	"typeSetter",
	"typeMethod",
])

#LightnessNotation: matchN(1, ["percentage", "number"])

#LineEnding: matchN(1, ["lf", "crlf", "cr", "auto"])

// Sets the preferred maximum line width used when deciding where to wrap code. Some content, such
// as long unbreakable strings, may still exceed this width.
//
// Accepted values range from 1 through 320.
#LineWidth: int & <=320 & >=1

#LinterConfiguration: close({
	// Configures rules associated with a framework, library, project-wide analysis, or type
	// analysis. Keys are domain names and values are `all`, `recommended`, or `none`.
	// Enabling rules from the `project` or `types` domains activates project and dependency
	// scanning. The `types` domain also enables type-aware resolution.
	domains?: matchN(>=1, [#RuleDomains, null])

	// Enables or disables the linter. Defaults to `true`.
	enabled?: matchN(>=1, [#Bool, null])

	// A list of glob patterns selecting files to lint. If omitted, all files selected by
	// `files.includes` remain eligible for linting. An empty list selects no files. This option can
	// only narrow the files selected by `files.includes`.
	includes?: null | [...#NormalizedGlob]

	// The lint-rule configuration.
	rules?: matchN(>=1, [#Rules, null])
})

// Options applied to Markdown files
#MarkdownConfiguration: close({
	// Runs the linter and assist actions on the code inside fenced code blocks, frontmatter, and
	// HTML blocks, with the rules and actions of the code's language. Defaults to `false`.
	analyzeEmbeds?: matchN(>=1, [#Bool, null])

	// Formatter options
	formatter?: matchN(>=1, [#MarkdownFormatterConfiguration, null])

	// Linter options
	linter?: matchN(>=1, [#MarkdownLinterConfiguration, null])

	// Parsing options
	parser?: matchN(>=1, [#MarkdownParserConfiguration, null])
})

// Options that change how the Markdown formatter behaves
#MarkdownFormatterConfiguration: close({
	// Control the formatter for Markdown (and its super languages) files.
	enabled?: matchN(>=1, [#Bool, null])

	// Formats the code inside fenced code blocks, frontmatter, and HTML blocks with the formatter
	// of the code's language. Defaults to `true`.
	//
	// A block with a syntax error stays as written, and Biome still formats the rest of the file.
	//
	// When this option is `false`, Biome keeps every block as written.
	formatEmbeds?: matchN(>=1, [#Bool, null])

	// The indent style applied to Markdown files.
	indentStyle?: matchN(>=1, [#IndentStyle, null])

	// The size of the indentation applied to Markdown files. Defaults to 2.
	indentWidth?: matchN(>=1, [#IndentWidth, null])

	// The type of line ending applied to Markdown (and its super languages) files.
	// `auto` uses CRLF on Windows and LF on other platforms.
	lineEnding?: matchN(>=1, [#LineEnding, null])

	// What's the max width of a line applied to Markdown files. Defaults to 80.
	lineWidth?: matchN(>=1, [#LineWidth, null])

	// Controls whether Biome keeps, adds, or removes line breaks in Markdown paragraphs.
	//
	// Manual line breaks are always kept. In Markdown, a manual line break is created by ending a
	// line with two spaces or a backslash.
	proseWrap?: matchN(>=1, [#ProseWrap, null])

	// Whether to add a trailing newline at the end of the file.
	//
	// Setting this option to `false` is **highly discouraged** because it could
	// cause many problems with other tools:
	// - https://thoughtbot.com/blog/no-newline-at-end-of-file
	// -
	// https://callmeryan.medium.com/no-newline-at-end-of-file-navigating-gits-warning-for-android-developers-af14e73dd804
	// -
	// https://unix.stackexchange.com/questions/345548/how-to-cat-files-together-adding-missing-newlines-at-end-of-some-files
	//
	// Disable the option at your own risk.
	//
	// Defaults to true.
	trailingNewline?: matchN(>=1, [#TrailingNewline, null])
})

// Options that change how the Markdown linter behaves
#MarkdownLinterConfiguration: close({
	// Control the linter for Markdown files.
	enabled?: matchN(>=1, [#Bool, null])
})

// Options that change how the Markdown parser behaves
#MarkdownParserConfiguration: close({
	// Recognizes bold, italic, and strikethrough markers placed directly next to
	// Chinese, Japanese, or Korean text. Defaults to `false`.
	//
	// Standard Markdown doesn't treat `**テスト。**テスト` as bold text, because the closing `**`
	// is between a punctuation mark and a letter with no space around it. Languages that don't
	// put spaces between words run into this often. When enabled, Biome follows the
	// [CommonMark CJK-friendly
	// amendments](https://github.com/tats-u/markdown-cjk-friendly/blob/main/specification.md)
	// and treats such text as bold or italic. The option applies to `*`, `_`, and `~~` markers.
	// After a variation selector (an invisible character that picks a glyph style for the
	// character before it), Biome classifies a marker by the character before the selector.
	//
	// The option can also change markers that aren't next to Chinese, Japanese, or Korean text,
	// because a marker that can now open or close formatting can take another marker's partner
	// in the same paragraph, heading, or table cell. For example, standard Markdown shows
	// `**テスト。**テスト a**` with `テスト a` in bold. With the option enabled, `テスト。` is bold
	// and the last `**` is shown as written.
	//
	// The formatter and the linter both use this reading of the document. Enable the option only
	// when the tool that renders your Markdown also supports these amendments. Otherwise, Biome
	// treats as bold some text that your renderer shows with literal `**`, and formatting can
	// change what your renderer shows. For example, the option makes `__` after a variation
	// selector a bold marker, and the formatter rewrites it as `**`, which standard Markdown
	// shows as bold even where it showed the original `__` as written.
	cjkFriendlyEmphasis?: matchN(>=1, [#Bool, null])

	// Enables parsing frontmatter at the start of the file. Defaults to `false`.
	frontmatter?: matchN(>=1, [#Bool, null])

	// Enables GitHub Flavored Markdown extensions. Defaults to `true`.
	gfm?: matchN(>=1, [#Bool, null])
})

#MaxSize: int & >=1

#MethodSignatureStyle: matchN(1, ["property", "method"])

#Modifiers: list.UniqueItems() & [...#RestrictedModifier]

#NegatableImportKindMatcher: "bare" | "!bare"

#NegatablePredefinedSourceMatcher: ":ALIAS:" |
	":BUN:" |
	":NODE:" |
	":PACKAGE:" |
	":PACKAGE_WITH_PROTOCOL:" |
	":PATH:" |
	":STYLE:" |
	":URL:" |
	"!:ALIAS:" |
	"!:BUN:" |
	"!:NODE:" |
	"!:PACKAGE:" |
	"!:PACKAGE_WITH_PROTOCOL:" |
	"!:PATH:" |
	"!:STYLE:" |
	"!:URL:"

#NoAccessKeyConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoAccessKeyOptions])

#NoAccessKeyOptions: close({})

#NoAccidentalBitwiseOperatorsConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoAccidentalBitwiseOperatorsOptions,
])

#NoAccidentalBitwiseOperatorsOptions: close({})

#NoAccumulatingSpreadConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoAccumulatingSpreadOptions])

#NoAccumulatingSpreadOptions: close({})

#NoAdjacentSpacesInRegexConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoAdjacentSpacesInRegexOptions])

#NoAdjacentSpacesInRegexOptions: close({})

#NoAlertConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoAlertOptions])

#NoAlertOptions: close({})

#NoAmbiguousAnchorTextConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoAmbiguousAnchorTextOptions])

#NoAmbiguousAnchorTextOptions: close({
	// It allows users to modify the strings that can be checked for in the anchor
	// text. Useful for specifying other words in other languages
	words?: null | [...string]
})

#NoApproximativeNumericConstantConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoApproximativeNumericConstantOptions,
])

#NoApproximativeNumericConstantOptions: close({})

#NoArgumentsCallerOrCalleeConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoArgumentsCallerOrCalleeOptions])

#NoArgumentsCallerOrCalleeOptions: close({})

#NoArgumentsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoArgumentsOptions])

#NoArgumentsOptions: close({})

#NoAriaHiddenOnFocusableConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoAriaHiddenOnFocusableOptions])

#NoAriaHiddenOnFocusableOptions: close({})

#NoAriaUnsupportedElementsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoAriaUnsupportedElementsOptions])

#NoAriaUnsupportedElementsOptions: close({})

#NoArrayForEachConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoArrayForEachOptions])

#NoArrayForEachOptions: close({})

#NoArrayIndexKeyConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoArrayIndexKeyOptions])

#NoArrayIndexKeyOptions: close({})

#NoArrayMethodsOnArgumentsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoArrayMethodsOnArgumentsOptions])

#NoArrayMethodsOnArgumentsOptions: close({})

#NoArraySortForMinMaxConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoArraySortForMinMaxOptions])

#NoArraySortForMinMaxOptions: close({})

#NoAssignInExpressionsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoAssignInExpressionsOptions])

#NoAssignInExpressionsOptions: close({})

#NoAstroConflictingSetDirectivesConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoAstroConflictingSetDirectivesOptions,
])

#NoAstroConflictingSetDirectivesOptions: close({})

#NoAstroSetHtmlDirectiveConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoAstroSetHtmlDirectiveOptions])

#NoAstroSetHtmlDirectiveOptions: close({})

#NoAsyncPromiseExecutorConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoAsyncPromiseExecutorOptions])

#NoAsyncPromiseExecutorOptions: close({})

#NoAsyncPromiseFinallyConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoAsyncPromiseFinallyOptions])

#NoAsyncPromiseFinallyOptions: close({})

#NoAutofocusConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoAutofocusOptions])

#NoAutofocusOptions: close({})

#NoAwaitInLoopsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoAwaitInLoopsOptions])

#NoAwaitInLoopsOptions: close({})

#NoAwaitInPromiseMethodsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoAwaitInPromiseMethodsOptions])

#NoAwaitInPromiseMethodsOptions: close({})

#NoBannedTypesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoBannedTypesOptions])

#NoBannedTypesOptions: close({})

#NoBarrelFileConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoBarrelFileOptions])

#NoBarrelFileOptions: close({})

#NoBaseToStringConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoBaseToStringOptions])

#NoBaseToStringOptions: close({ignoredTypeNames?: null | [...string]})

#NoBeforeInteractiveScriptOutsideDocumentConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoBeforeInteractiveScriptOutsideDocumentOptions,
])

#NoBeforeInteractiveScriptOutsideDocumentOptions: close({})

#NoBiomeFirstExceptionConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoBiomeFirstExceptionOptions])

#NoBiomeFirstExceptionOptions: close({})

#NoBitwiseOperatorsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoBitwiseOperatorsOptions])

#NoBitwiseOperatorsOptions: close({
	// Allows a list of bitwise operators to be used as exceptions.
	allow?: null | [...string]
})

#NoBlankTargetConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoBlankTargetOptions])

#NoBlankTargetOptions: close({
	// List of domains where `target="_blank"` is allowed without
	// `rel="noopener"`.
	allowDomains?: [...string]

	// Whether `noreferrer` is allowed in addition to `noopener`.
	allowNoReferrer?: null | bool
})

#NoBooleanSortComparatorConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoBooleanSortComparatorOptions])

#NoBooleanSortComparatorOptions: close({})

#NoBufferConstructorConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoBufferConstructorOptions])

#NoBufferConstructorOptions: close({})

#NoBunModulesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoBunModulesOptions])

#NoBunModulesOptions: close({})

#NoCatchAssignConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoCatchAssignOptions])

#NoCatchAssignOptions: close({})

#NoChainedComparisonConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoChainedComparisonOptions])

#NoChainedComparisonOptions: close({})

#NoChildrenPropConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoChildrenPropOptions])

#NoChildrenPropOptions: close({})

#NoClassAssignConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoClassAssignOptions])

#NoClassAssignOptions: close({})

#NoCommaOperatorConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoCommaOperatorOptions])

#NoCommaOperatorOptions: close({})

#NoCommentTextConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoCommentTextOptions])

#NoCommentTextOptions: close({})

#NoCommonJsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoCommonJsOptions])

#NoCommonJsOptions: close({})

#NoCompareNegZeroConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoCompareNegZeroOptions])

#NoCompareNegZeroOptions: close({})

#NoComponentHookFactoriesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoComponentHookFactoriesOptions])

#NoComponentHookFactoriesOptions: close({})

#NoConditionalExpectConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoConditionalExpectOptions])

#NoConditionalExpectOptions: close({})

#NoConfusingArraySpliceConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoConfusingArraySpliceOptions])

#NoConfusingArraySpliceOptions: close({})

#NoConfusingLabelsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoConfusingLabelsOptions])

#NoConfusingLabelsOptions: close({
	// A list of (non-confusing) labels that should be allowed
	allowedLabels?: null | [...string]
})

#NoConfusingVoidTypeConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoConfusingVoidTypeOptions])

#NoConfusingVoidTypeOptions: close({})

#NoConsoleConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoConsoleOptions])

#NoConsoleOptions: close({
	// Allowed calls on the console object.
	allow?: null | [...string]
})

#NoConsoleSpacesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoConsoleSpacesOptions])

#NoConsoleSpacesOptions: close({})

#NoConstAssignConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoConstAssignOptions])

#NoConstAssignOptions: close({})

#NoConstEnumConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoConstEnumOptions])

#NoConstEnumOptions: close({})

#NoConstantBinaryExpressionsConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoConstantBinaryExpressionsOptions,
])

#NoConstantBinaryExpressionsOptions: close({})

#NoConstantComparisonsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoConstantComparisonsOptions])

#NoConstantComparisonsOptions: close({})

#NoConstantConditionConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoConstantConditionOptions])

#NoConstantConditionOptions: close({})

#NoConstantMathMinMaxClampConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoConstantMathMinMaxClampOptions])

#NoConstantMathMinMaxClampOptions: close({})

#NoConstructorReturnConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoConstructorReturnOptions])

#NoConstructorReturnOptions: close({})

#NoContinueConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoContinueOptions])

#NoContinueOptions: close({})

#NoControlCharactersInRegexConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoControlCharactersInRegexOptions,
])

#NoControlCharactersInRegexOptions: close({})

#NoDangerouslySetInnerHtmlConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoDangerouslySetInnerHtmlOptions])

#NoDangerouslySetInnerHtmlOptions: close({})

#NoDangerouslySetInnerHtmlWithChildrenConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoDangerouslySetInnerHtmlWithChildrenOptions,
])

#NoDangerouslySetInnerHtmlWithChildrenOptions: close({})

#NoDanglingUnderscoreConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoDanglingUnderscoreOptions])

#NoDanglingUnderscoreOptions: close({})

#NoDebuggerConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoDebuggerOptions])

#NoDebuggerOptions: close({})

#NoDefaultExportConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoDefaultExportOptions])

#NoDefaultExportOptions: close({})

#NoDeleteConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoDeleteOptions])

#NoDeleteOptions: close({})

#NoDeprecatedImportsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoDeprecatedImportsOptions])

#NoDeprecatedImportsOptions: close({})

#NoDeprecatedMediaTypeConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoDeprecatedMediaTypeOptions])

#NoDeprecatedMediaTypeOptions: close({
	// Media types to allow (case-insensitive).
	allow?: null | [...string]
})

#NoDescendingSpecificityConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoDescendingSpecificityOptions])

#NoDescendingSpecificityOptions: close({})

#NoDisabledAttributeConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoDisabledAttributeOptions])

#NoDisabledAttributeOptions: close({})

#NoDistractingElementsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoDistractingElementsOptions])

#NoDistractingElementsOptions: close({})

#NoDivRegexConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoDivRegexOptions])

#NoDivRegexOptions: close({})

#NoDocumentCookieConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoDocumentCookieOptions])

#NoDocumentCookieOptions: close({})

#NoDocumentImportInPageConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoDocumentImportInPageOptions])

#NoDocumentImportInPageOptions: close({})

#NoDoneCallbackConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoDoneCallbackOptions])

#NoDoneCallbackOptions: close({})

#NoDoubleComparisonConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoDoubleComparisonOptions])

#NoDoubleComparisonOptions: close({})

#NoDoubleEqualsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoDoubleEqualsOptions])

#NoDoubleEqualsOptions: close({
	// If `true`, an exception is made when comparing with `null`, as it's often relied on to check
	// both for `null` or `undefined`.
	//
	// If `false`, no such exception will be made.
	ignoreNull?: null | bool
})

#NoDrizzleDbObjectInsideTransactionConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoDrizzleDbObjectInsideTransactionOptions,
])

#NoDrizzleDbObjectInsideTransactionOptions: close({
	// List of variable names to consider as Drizzle ORM instances.
	drizzleObjectName?: null | [...string]
})

#NoDrizzleDeleteWithoutWhereConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoDrizzleDeleteWithoutWhereOptions,
])

#NoDrizzleDeleteWithoutWhereOptions: close({
	// List of variable names to consider as Drizzle ORM instances.
	drizzleObjectName?: null | [...string]
})

#NoDrizzleUpdateWithoutWhereConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoDrizzleUpdateWithoutWhereOptions,
])

#NoDrizzleUpdateWithoutWhereOptions: close({
	// List of variable names to consider as Drizzle ORM instances.
	drizzleObjectName?: null | [...string]
})

#NoDuplicateArgumentNamesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoDuplicateArgumentNamesOptions])

#NoDuplicateArgumentNamesOptions: close({})

#NoDuplicateAtImportRulesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoDuplicateAtImportRulesOptions])

#NoDuplicateAtImportRulesOptions: close({})

#NoDuplicateAttributesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoDuplicateAttributesOptions])

#NoDuplicateAttributesOptions: close({})

#NoDuplicateCaseConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoDuplicateCaseOptions])

#NoDuplicateCaseOptions: close({})

#NoDuplicateClassMembersConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoDuplicateClassMembersOptions])

#NoDuplicateClassMembersOptions: close({})

#NoDuplicateClassesConfiguration: matchN(1, [#RuleAssistPlainConfiguration, #RuleAssistWithNoDuplicateClassesOptions])

// Options for the `noDuplicateClasses` assist action.
//
// Controls which JSX attributes and utility functions are checked for duplicate classes.
#NoDuplicateClassesOptions: close({
	// Additional attributes whose classes are checked for duplicates.
	attributes?: null | [...string]

	// Names of the functions or tagged templates whose classes are checked for
	// duplicates.
	functions?: null | [...string]
})

#NoDuplicateCustomPropertiesConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoDuplicateCustomPropertiesOptions,
])

#NoDuplicateCustomPropertiesOptions: close({})

#NoDuplicateDependenciesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoDuplicateDependenciesOptions])

#NoDuplicateDependenciesOptions: close({})

#NoDuplicateElseIfConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoDuplicateElseIfOptions])

#NoDuplicateElseIfOptions: close({})

#NoDuplicateEnumValueNamesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoDuplicateEnumValueNamesOptions])

#NoDuplicateEnumValueNamesOptions: close({})

#NoDuplicateEnumValuesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoDuplicateEnumValuesOptions])

#NoDuplicateEnumValuesOptions: close({})

#NoDuplicateFieldDefinitionNamesConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoDuplicateFieldDefinitionNamesOptions,
])

#NoDuplicateFieldDefinitionNamesOptions: close({})

#NoDuplicateFieldsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoDuplicateFieldsOptions])

#NoDuplicateFieldsOptions: close({})

#NoDuplicateFontNamesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoDuplicateFontNamesOptions])

#NoDuplicateFontNamesOptions: close({})

#NoDuplicateGraphqlOperationNameConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoDuplicateGraphqlOperationNameOptions,
])

#NoDuplicateGraphqlOperationNameOptions: close({})

#NoDuplicateInputFieldNamesConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoDuplicateInputFieldNamesOptions,
])

#NoDuplicateInputFieldNamesOptions: close({})

#NoDuplicateJsxPropsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoDuplicateJsxPropsOptions])

#NoDuplicateJsxPropsOptions: close({})

#NoDuplicateMapKeysConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoDuplicateMapKeysOptions])

#NoDuplicateMapKeysOptions: close({})

#NoDuplicateObjectKeysConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoDuplicateObjectKeysOptions])

#NoDuplicateObjectKeysOptions: close({})

#NoDuplicateParametersConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoDuplicateParametersOptions])

#NoDuplicateParametersOptions: close({})

#NoDuplicatePropertiesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoDuplicatePropertiesOptions])

#NoDuplicatePropertiesOptions: close({})

#NoDuplicateSelectorsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoDuplicateSelectorsOptions])

#NoDuplicateSelectorsKeyframeBlockConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoDuplicateSelectorsKeyframeBlockOptions,
])

#NoDuplicateSelectorsKeyframeBlockOptions: close({})

#NoDuplicateSelectorsOptions: close({})

#NoDuplicateTestHooksConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoDuplicateTestHooksOptions])

#NoDuplicateTestHooksOptions: close({})

#NoDuplicateTypeConstituentsConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoDuplicateTypeConstituentsOptions,
])

#NoDuplicateTypeConstituentsOptions: close({
	// Whether to skip checking intersection types (`A & B`).
	ignoreIntersections?: null | bool

	// Whether to skip checking union types (`A | B`), including `undefined` in
	// the type of an optional parameter.
	ignoreUnions?: null | bool
})

#NoDuplicateVariableNamesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoDuplicateVariableNamesOptions])

#NoDuplicateVariableNamesOptions: close({})

#NoDuplicatedSpreadPropsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoDuplicatedSpreadPropsOptions])

#NoDuplicatedSpreadPropsOptions: close({})

#NoDynamicDeleteConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoDynamicDeleteOptions])

#NoDynamicDeleteOptions: close({})

#NoDynamicNamespaceImportAccessConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoDynamicNamespaceImportAccessOptions,
])

#NoDynamicNamespaceImportAccessOptions: close({})

#NoDynamicRequireConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoDynamicRequireOptions])

#NoDynamicRequireOptions: close({
	// Also report `import()` calls whose module name isn't a fixed string.
	// Disabled by default.
	checkDynamicImports?: null | bool
})

#NoEagerArrayMethodsInLoopsConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoEagerArrayMethodsInLoopsOptions,
])

#NoEagerArrayMethodsInLoopsOptions: close({})

#NoEmptyBlockConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoEmptyBlockOptions])

#NoEmptyBlockOptions: close({})

#NoEmptyBlockStatementsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoEmptyBlockStatementsOptions])

#NoEmptyBlockStatementsOptions: close({})

#NoEmptyCharacterClassInRegexConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoEmptyCharacterClassInRegexOptions,
])

#NoEmptyCharacterClassInRegexOptions: close({})

#NoEmptyInterfaceConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoEmptyInterfaceOptions])

#NoEmptyInterfaceOptions: close({})

#NoEmptyObjectKeysConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoEmptyObjectKeysOptions])

#NoEmptyObjectKeysOptions: close({})

#NoEmptyPatternConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoEmptyPatternOptions])

#NoEmptyPatternOptions: close({})

#NoEmptySourceConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoEmptySourceOptions])

#NoEmptySourceOptions: close({
	// Whether comments are considered meaningful
	allowComments?: null | bool
})

#NoEmptyTypeParametersConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoEmptyTypeParametersOptions])

#NoEmptyTypeParametersOptions: close({})

#NoEnumConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoEnumOptions])

#NoEnumOptions: close({})

#NoEqualsToNullConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoEqualsToNullOptions])

#NoEqualsToNullOptions: close({})

#NoErasingOperationConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoErasingOperationOptions])

#NoErasingOperationOptions: close({})

#NoEvolvingTypesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoEvolvingTypesOptions])

#NoEvolvingTypesOptions: close({})

#NoExcessiveClassesPerFileConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoExcessiveClassesPerFileOptions])

#NoExcessiveClassesPerFileOptions: close({
	// The maximum number of classes allowed in a file.
	maxClasses?: null | int & <=65535 & >=1
})

#NoExcessiveCognitiveComplexityConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoExcessiveCognitiveComplexityOptions,
])

#NoExcessiveCognitiveComplexityOptions: close({
	// The maximum complexity score that we allow. Anything higher is considered excessive.
	maxAllowedComplexity?: null | int & <=255 & >=1
})

#NoExcessiveLinesPerFileConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoExcessiveLinesPerFileOptions])

#NoExcessiveLinesPerFileOptions: close({
	// The maximum number of lines allowed in a file.
	maxLines?: null | int & <=65535 & >=1

	// When this option is set to `true`, blank lines are not counted towards the maximum line limit.
	skipBlankLines?: null | bool
})

#NoExcessiveLinesPerFunctionConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoExcessiveLinesPerFunctionOptions,
])

#NoExcessiveLinesPerFunctionOptions: close({
	// The maximum number of lines allowed in a function body.
	maxLines?: null | int & <=65535 & >=1

	// When this options is set to `true`, blank lines in the function body are not
	// counted towards the maximum line limit.
	skipBlankLines?: null | bool

	// When this option is set to `true`, Immediately Invoked Function Expressions
	// (IIFEs) are not checked for the maximum line limit.
	skipIifes?: null | bool
})

#NoExcessiveNestedBlocksConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoExcessiveNestedBlocksOptions])

#NoExcessiveNestedBlocksOptions: close({
	// Names of at-rules whose blocks don't count as a nesting level and are never reported,
	// without the leading `@` (case-insensitive). Only applies to CSS.
	ignoreAtRules?: null | [...string]

	// Maximum block nesting depth allowed (default: 4)
	max?: null | int & <=255 & >=0
})

#NoExcessiveNestedCallbacksConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoExcessiveNestedCallbacksOptions,
])

#NoExcessiveNestedCallbacksOptions: close({
	// Maximum callback nesting depth allowed (default: 5)
	max?: null | int & <=255 & >=0
})

#NoExcessiveNestedTestSuitesConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoExcessiveNestedTestSuitesOptions,
])

#NoExcessiveNestedTestSuitesOptions: close({})

#NoExcessiveSelectorClassesConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoExcessiveSelectorClassesOptions,
])

#NoExcessiveSelectorClassesOptions: close({
	// The maximum number of class selectors allowed in a single selector.
	//
	// This option is required to enable the rule.
	// Use `0` to disallow class selectors entirely.
	maxClasses?: null | int & <=65535 & >=0
})

#NoExcessiveSelectorComplexityConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoExcessiveSelectorComplexityOptions,
])

#NoExcessiveSelectorComplexityOptions: close({
	// Attribute selector operators that aren't allowed.
	//
	// Accepted values are `"="`, `"~="`, `"|="`, `"^="`, `"$="`, and `"*="`.
	disallowAttributeMatchers?: null | [...#AttributeMatcherOperator]

	// Attribute names that aren't allowed in attribute selectors, such as `"class"`.
	// Names must match exactly, including letter case.
	disallowAttributes?: null | [...string]

	// Combinators that aren't allowed in selectors.
	//
	// Accepted values are `" "` (a space, which selects descendants), `">"`, `"+"`, `"~"`,
	// and `"||"`.
	disallowCombinators?: null | [...#SelectorCombinator]

	// Pseudo-classes that aren't allowed in selectors, written without the leading colon,
	// such as `"hover"`. Names are compared without regard to letter case.
	disallowPseudoClasses?: null | [...string]

	// Pseudo-elements that aren't allowed in selectors, written without the leading colons,
	// such as `"before"`. Names are compared without regard to letter case.
	//
	// The older single-colon forms `:before`, `:after`, `:first-line`, and `:first-letter`
	// count as pseudo-elements.
	disallowPseudoElements?: null | [...string]

	// The maximum number of attribute selectors, such as `[type="text"]`, allowed in a single
	// selector.
	//
	// When this option isn't set, any number of attribute selectors is allowed.
	maxAttributes?: null | int & <=65535 & >=0

	// The maximum number of combinators allowed in a single selector.
	//
	// A combinator joins two compound selectors: a space, `>`, `+`, `~`, or `||`.
	//
	// When this option isn't set, any number of combinators is allowed.
	maxCombinators?: null | int & <=65535 & >=0

	// The maximum number of compound selectors allowed in a single selector.
	//
	// A compound selector is a group of selectors written together without spaces or
	// combinators, such as `a.link:hover`.
	//
	// When this option isn't set, any number of compound selectors is allowed.
	maxCompounds?: null | int & <=65535 & >=0

	// The maximum number of ID selectors, such as `#main`, allowed in a single selector.
	//
	// When this option isn't set, any number of ID selectors is allowed.
	maxIds?: null | int & <=65535 & >=0

	// The maximum number of pseudo-classes, such as `:hover`, allowed in a single selector.
	//
	// When this option isn't set, any number of pseudo-classes is allowed.
	maxPseudoClasses?: null | int & <=65535 & >=0

	// The maximum number of type selectors, such as `div` or `a`, allowed in a single selector.
	//
	// When this option isn't set, any number of type selectors is allowed.
	maxTypes?: null | int & <=65535 & >=0

	// The maximum number of universal selectors (`*`) allowed in a single selector.
	//
	// When this option isn't set, any number of universal selectors is allowed.
	maxUniversals?: null | int & <=65535 & >=0
})

#NoExcessiveStatementsPerFunctionConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoExcessiveStatementsPerFunctionOptions,
])

#NoExcessiveStatementsPerFunctionOptions: close({
	// When this option is set to `true`, a function that isn't nested in another function is
	// not checked, as long as it's the only such function in the file (default: false).
	ignoreTopLevelFunctions?: null | bool

	// The maximum number of statements allowed in a function (default: 10).
	max?: null | int & <=65535 & >=0
})

#NoExplicitAnyConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoExplicitAnyOptions])

#NoExplicitAnyOptions: close({})

#NoExportedImportsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoExportedImportsOptions])

#NoExportedImportsOptions: close({})

#NoExportsInTestConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoExportsInTestOptions])

#NoExportsInTestOptions: close({})

#NoExtendNativeConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoExtendNativeOptions])

// Options for the `noExtendNative` rule.
#NoExtendNativeOptions: close({
	// Built-in names to ignore. Extending the prototype of an ignored
	// name will not trigger this rule.
	ignore?: null | [...string]
})

#NoExtraBooleanCastConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoExtraBooleanCastOptions])

#NoExtraBooleanCastOptions: close({})

#NoExtraNonNullAssertionConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoExtraNonNullAssertionOptions])

#NoExtraNonNullAssertionOptions: close({})

#NoFallthroughSwitchClauseConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoFallthroughSwitchClauseOptions])

#NoFallthroughSwitchClauseOptions: close({})

#NoFlatMapIdentityConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoFlatMapIdentityOptions])

#NoFlatMapIdentityOptions: close({})

#NoFloatingPromisesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoFloatingPromisesOptions])

#NoFloatingPromisesOptions: close({})

#NoFocusedTestsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoFocusedTestsOptions])

#NoFocusedTestsOptions: close({})

#NoForEachConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoForEachOptions])

#NoForEachOptions: close({
	// A list of variable names allowed for `forEach` calls.
	allowedIdentifiers?: null | [...string]
})

#NoForInConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoForInOptions])

#NoForInOptions: close({})

#NoFunctionAssignConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoFunctionAssignOptions])

#NoFunctionAssignOptions: close({})

#NoGlobalAssignConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoGlobalAssignOptions])

#NoGlobalAssignOptions: close({})

#NoGlobalDirnameFilenameConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoGlobalDirnameFilenameOptions])

#NoGlobalDirnameFilenameOptions: close({})

#NoGlobalEvalConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoGlobalEvalOptions])

#NoGlobalEvalOptions: close({})

#NoGlobalIsFiniteConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoGlobalIsFiniteOptions])

#NoGlobalIsFiniteOptions: close({})

#NoGlobalIsNanConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoGlobalIsNanOptions])

#NoGlobalIsNanOptions: close({})

#NoGlobalObjectCallsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoGlobalObjectCallsOptions])

#NoGlobalObjectCallsOptions: close({})

#NoHeadElementConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoHeadElementOptions])

#NoHeadElementOptions: close({})

#NoHeadImportInDocumentConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoHeadImportInDocumentOptions])

#NoHeadImportInDocumentOptions: close({})

#NoHeaderScopeConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoHeaderScopeOptions])

#NoHeaderScopeOptions: close({})

#NoHexColorsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoHexColorsOptions])

#NoHexColorsOptions: close({})

#NoIdenticalTestTitleConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoIdenticalTestTitleOptions])

#NoIdenticalTestTitleOptions: close({})

#NoImgElementConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoImgElementOptions])

#NoImgElementOptions: close({})

#NoImplicitAnyLetConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoImplicitAnyLetOptions])

#NoImplicitAnyLetOptions: close({})

#NoImplicitBooleanConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoImplicitBooleanOptions])

#NoImplicitBooleanOptions: close({})

#NoImplicitCoercionsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoImplicitCoercionsOptions])

#NoImplicitCoercionsOptions: close({
	// Whether to allow implicitly coercing values to booleans via `!!value`.
	allowDoubleNegation?: null | bool
})

#NoImpliedEvalConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoImpliedEvalOptions])

#NoImpliedEvalOptions: close({})

#NoImportAssignConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoImportAssignOptions])

#NoImportAssignOptions: close({})

#NoImportCyclesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoImportCyclesOptions])

#NoImportCyclesOptions: close({
	// Ignores type-only imports when finding an import cycle. A type-only import (`import type`)
	// will be removed by the compiler, so it cuts an import cycle at runtime. Note that named type
	// imports (`import { type Foo }`) aren't considered as type-only because it's not removed by
	// the compiler if the `verbatimModuleSyntax` option is enabled. Enabled by default.
	ignoreTypes?: null | bool
})

#NoImportantInKeyframeConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoImportantInKeyframeOptions])

#NoImportantInKeyframeOptions: close({})

#NoImportantStylesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoImportantStylesOptions])

#NoImportantStylesOptions: close({})

#NoIncrementDecrementConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoIncrementDecrementOptions])

#NoIncrementDecrementOptions: close({
	// Allows unary operators ++ and -- in the afterthought (final expression) of a for loop.
	allowForLoopAfterthoughts?: null | bool
})

#NoInferrableTypesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoInferrableTypesOptions])

#NoInferrableTypesOptions: close({})

#NoInlineStylesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoInlineStylesOptions])

#NoInlineStylesOptions: close({})

#NoInnerDeclarationsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoInnerDeclarationsOptions])

#NoInnerDeclarationsOptions: close({})

#NoInteractiveElementToNoninteractiveRoleConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoInteractiveElementToNoninteractiveRoleOptions,
])

#NoInteractiveElementToNoninteractiveRoleOptions: close({})

#NoInvalidBuiltinInstantiationConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoInvalidBuiltinInstantiationOptions,
])

#NoInvalidBuiltinInstantiationOptions: close({})

#NoInvalidConstructorSuperConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoInvalidConstructorSuperOptions])

#NoInvalidConstructorSuperOptions: close({})

#NoInvalidDirectionInLinearGradientConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoInvalidDirectionInLinearGradientOptions,
])

#NoInvalidDirectionInLinearGradientOptions: close({})

#NoInvalidFetchOptionsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoInvalidFetchOptionsOptions])

#NoInvalidFetchOptionsOptions: close({})

#NoInvalidFileInputAcceptConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoInvalidFileInputAcceptOptions])

#NoInvalidFileInputAcceptOptions: close({})

#NoInvalidGridAreasConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoInvalidGridAreasOptions])

#NoInvalidGridAreasOptions: close({})

#NoInvalidPositionAtImportRuleConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoInvalidPositionAtImportRuleOptions,
])

#NoInvalidPositionAtImportRuleOptions: close({})

#NoInvalidPropertyInitValueConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoInvalidPropertyInitValueOptions,
])

#NoInvalidPropertyInitValueOptions: close({})

#NoInvalidRemoveEventListenerConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoInvalidRemoveEventListenerOptions,
])

#NoInvalidRemoveEventListenerOptions: close({})

#NoInvalidThisConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoInvalidThisOptions])

#NoInvalidThisOptions: close({})

#NoInvalidUseBeforeDeclarationConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoInvalidUseBeforeDeclarationOptions,
])

#NoInvalidUseBeforeDeclarationOptions: close({})

#NoIrregularWhitespaceConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoIrregularWhitespaceOptions])

#NoIrregularWhitespaceOptions: close({})

#NoJsRestrictedPropertiesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoJsRestrictedPropertiesOptions])

#NoJsRestrictedPropertiesOptions: close({
	// Restriction entries for object/property access.
	//
	// Each entry can describe one of these cases:
	//
	// - exact object/property match:
	// `{ "object": "require", "property": "ensure" }`
	// - property-wide restriction with allowed objects:
	// `{ "property": "__defineGetter__", "allowObjects": ["Object"] }`
	// - object-wide restriction with allowed properties:
	// `{ "object": "arguments", "allowProperties": ["length"] }`
	entries?: null | [...#RestrictedPropertyEntry]
})

#NoJsonUnsafeValuesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoJsonUnsafeValuesOptions])

#NoJsonUnsafeValuesOptions: close({})

#NoJsxLeakedDollarConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoJsxLeakedDollarOptions])

#NoJsxLeakedDollarOptions: close({})

#NoJsxLiteralsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoJsxLiteralsOptions])

#NoJsxLiteralsOptions: close({
	// An array of strings that won't trigger the rule. Surrounding whitespace is ignored.
	allowedStrings?: null | [...string]

	// When enabled, strings inside props are always ignored
	ignoreProps?: null | bool

	// When enabled, also flag string literals inside JSX expressions and attributes
	noStrings?: null | bool
})

#NoJsxNamespaceConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoJsxNamespaceOptions])

#NoJsxNamespaceOptions: close({})

#NoJsxPropsBindConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoJsxPropsBindOptions])

#NoJsxPropsBindOptions: close({})

#NoLabelVarConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoLabelVarOptions])

#NoLabelVarOptions: close({})

#NoLabelWithoutControlConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoLabelWithoutControlOptions])

#NoLabelWithoutControlOptions: close({
	// Array of component names that should be considered the same as an `input` element.
	inputComponents?: null | [...string]

	// Array of attributes that should be treated as the `label` accessible text content.
	labelAttributes?: null | [...string]

	// Array of component names that should be considered the same as a `label` element.
	labelComponents?: null | [...string]
})

#NoLateCurrentTargetAccessConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoLateCurrentTargetAccessOptions])

#NoLateCurrentTargetAccessOptions: close({})

#NoLateEventControlConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoLateEventControlOptions])

#NoLateEventControlOptions: close({})

#NoLeakedRenderConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoLeakedRenderOptions])

#NoLeakedRenderOptions: {...}

#NoLoopFuncConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoLoopFuncOptions])

#NoLoopFuncOptions: close({})

#NoMagicArrayFlatDepthConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoMagicArrayFlatDepthOptions])

#NoMagicArrayFlatDepthOptions: close({})

#NoMagicNumbersConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoMagicNumbersOptions])

#NoMagicNumbersOptions: close({})

#NoMapSpreadConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoMapSpreadOptions])

#NoMapSpreadOptions: close({
	// Ignores `map()` and `flatMap()` calls on a function parameter. The caller owns the
	// array, so changing its items in place could affect code outside the
	// function. Enabled by default.
	ignoreArgs?: null | bool

	// Ignores `map()` and `flatMap()` calls on a variable that is read again after the call.
	// Code that reads the original array later may rely on the copies to keep
	// the original items unchanged. Enabled by default.
	ignoreRereads?: null | bool
})

#NoMeaninglessVoidOperatorConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoMeaninglessVoidOperatorOptions])

#NoMeaninglessVoidOperatorOptions: close({})

#NoMisleadingCharacterClassConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoMisleadingCharacterClassOptions,
])

#NoMisleadingCharacterClassOptions: close({})

#NoMisleadingInstantiatorConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoMisleadingInstantiatorOptions])

#NoMisleadingInstantiatorOptions: close({})

#NoMisleadingReturnTypeConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoMisleadingReturnTypeOptions])

#NoMisleadingReturnTypeOptions: close({})

#NoMismatchedMapKeyConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoMismatchedMapKeyOptions])

#NoMismatchedMapKeyOptions: close({})

#NoMisplacedAssertionConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoMisplacedAssertionOptions])

#NoMisplacedAssertionOptions: close({})

#NoMisplacedListElementsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoMisplacedListElementsOptions])

#NoMisplacedListElementsOptions: close({})

#NoMisrefactoredShorthandAssignConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoMisrefactoredShorthandAssignOptions,
])

#NoMisrefactoredShorthandAssignOptions: close({})

#NoMissingScssInterpolationConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoMissingScssInterpolationOptions,
])

#NoMissingScssInterpolationOptions: close({})

#NoMissingThrowConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoMissingThrowOptions])

#NoMissingThrowOptions: close({})

#NoMissingVarFunctionConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoMissingVarFunctionOptions])

#NoMissingVarFunctionOptions: close({})

#NoMisusedPromisesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoMisusedPromisesOptions])

#NoMisusedPromisesOptions: close({})

#NoMisusedSpreadConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoMisusedSpreadOptions])

#NoMisusedSpreadOptions: close({})

#NoMultiAssignConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoMultiAssignOptions])

#NoMultiAssignOptions: close({})

#NoMultilineStringConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoMultilineStringOptions])

#NoMultilineStringOptions: close({})

#NoNamespaceConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoNamespaceOptions])

#NoNamespaceImportConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoNamespaceImportOptions])

#NoNamespaceImportOptions: close({})

#NoNamespaceOptions: close({})

#NoNegatedArrayPredicateConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoNegatedArrayPredicateOptions])

#NoNegatedArrayPredicateOptions: close({})

#NoNegationElseConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoNegationElseOptions])

#NoNegationElseOptions: close({})

#NoNegationInEqualityCheckConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoNegationInEqualityCheckOptions])

#NoNegationInEqualityCheckOptions: close({})

#NoNestedComponentDefinitionsConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoNestedComponentDefinitionsOptions,
])

#NoNestedComponentDefinitionsOptions: close({})

#NoNestedPromisesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoNestedPromisesOptions])

#NoNestedPromisesOptions: close({})

#NoNestedSwitchConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoNestedSwitchOptions])

#NoNestedSwitchOptions: close({})

#NoNestedTemplateLiteralsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoNestedTemplateLiteralsOptions])

#NoNestedTemplateLiteralsOptions: close({})

#NoNestedTernaryConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoNestedTernaryOptions])

#NoNestedTernaryOptions: close({})

#NoNewArrayConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoNewArrayOptions])

#NoNewArrayOptions: close({})

#NoNewRequireConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoNewRequireOptions])

#NoNewRequireOptions: close({})

#NoNextAsyncClientComponentConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoNextAsyncClientComponentOptions,
])

#NoNextAsyncClientComponentOptions: close({})

#NoNodejsModulesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoNodejsModulesOptions])

#NoNodejsModulesOptions: close({})

#NoNonNullAssertedOptionalChainConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoNonNullAssertedOptionalChainOptions,
])

#NoNonNullAssertedOptionalChainOptions: close({})

#NoNonNullAssertionConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoNonNullAssertionOptions])

#NoNonNullAssertionOptions: close({})

#NoNonScalableViewportConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoNonScalableViewportOptions])

#NoNonScalableViewportOptions: close({})

#NoNoninteractiveElementInteractionsConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoNoninteractiveElementInteractionsOptions,
])

#NoNoninteractiveElementInteractionsOptions: close({})

#NoNoninteractiveElementToInteractiveRoleConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoNoninteractiveElementToInteractiveRoleOptions,
])

#NoNoninteractiveElementToInteractiveRoleOptions: close({})

#NoNoninteractiveTabindexConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoNoninteractiveTabindexOptions])

#NoNoninteractiveTabindexOptions: close({})

#NoNonoctalDecimalEscapeConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoNonoctalDecimalEscapeOptions])

#NoNonoctalDecimalEscapeOptions: close({})

#NoNullConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoNullOptions])

#NoNullOptions: close({})

#NoNumberArgumentOutOfRangeConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoNumberArgumentOutOfRangeOptions,
])

#NoNumberArgumentOutOfRangeOptions: close({})

#NoObjectConstructorConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoObjectConstructorOptions])

#NoObjectConstructorOptions: close({})

#NoObjectLiteralComparisonConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoObjectLiteralComparisonOptions])

#NoObjectLiteralComparisonOptions: close({})

#NoObsoleteAttributesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoObsoleteAttributesOptions])

#NoObsoleteAttributesOptions: close({})

#NoObsoleteTagsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoObsoleteTagsOptions])

#NoObsoleteTagsOptions: close({})

#NoOctalConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoOctalOptions])

#NoOctalEscapeConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoOctalEscapeOptions])

#NoOctalEscapeOptions: close({})

#NoOctalOptions: close({})

#NoParameterAssignConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoParameterAssignOptions])

#NoParameterAssignOptions: close({
	// Whether to report an error when a dependency is listed in the dependencies
	// array but isn't used. Defaults to `allow`.
	propertyAssignment?: matchN(>=1, [#PropertyAssignmentMode, null])
})

#NoParameterPropertiesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoParameterPropertiesOptions])

#NoParameterPropertiesOptions: close({})

#NoParametersOnlyUsedInRecursionConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoParametersOnlyUsedInRecursionOptions,
])

#NoParametersOnlyUsedInRecursionOptions: close({})

#NoPathConcatConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoPathConcatOptions])

#NoPathConcatOptions: close({})

#NoPlaywrightElementHandleConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoPlaywrightElementHandleOptions])

#NoPlaywrightElementHandleOptions: close({})

#NoPlaywrightEvalConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoPlaywrightEvalOptions])

#NoPlaywrightEvalOptions: close({})

#NoPlaywrightForceOptionConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoPlaywrightForceOptionOptions])

#NoPlaywrightForceOptionOptions: close({})

#NoPlaywrightMissingAwaitConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoPlaywrightMissingAwaitOptions])

#NoPlaywrightMissingAwaitOptions: close({})

#NoPlaywrightNetworkidleConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoPlaywrightNetworkidleOptions])

#NoPlaywrightNetworkidleOptions: close({})

#NoPlaywrightNthMethodsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoPlaywrightNthMethodsOptions])

#NoPlaywrightNthMethodsOptions: close({})

#NoPlaywrightPagePauseConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoPlaywrightPagePauseOptions])

#NoPlaywrightPagePauseOptions: close({})

#NoPlaywrightUnsafeReferencesConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoPlaywrightUnsafeReferencesOptions,
])

#NoPlaywrightUnsafeReferencesOptions: close({})

#NoPlaywrightUselessAwaitConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoPlaywrightUselessAwaitOptions])

#NoPlaywrightUselessAwaitOptions: close({})

#NoPlaywrightWaitForNavigationConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoPlaywrightWaitForNavigationOptions,
])

#NoPlaywrightWaitForNavigationOptions: close({})

#NoPlaywrightWaitForSelectorConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoPlaywrightWaitForSelectorOptions,
])

#NoPlaywrightWaitForSelectorOptions: close({})

#NoPlaywrightWaitForTimeoutConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoPlaywrightWaitForTimeoutOptions,
])

#NoPlaywrightWaitForTimeoutOptions: close({})

#NoPositiveTabindexConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoPositiveTabindexOptions])

#NoPositiveTabindexOptions: close({})

#NoPrecisionLossConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoPrecisionLossOptions])

#NoPrecisionLossOptions: close({})

#NoPrivateImportsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoPrivateImportsOptions])

#NoPrivateImportsOptions: close({
	// The default visibility to assume for symbols without visibility tag.
	//
	// Default: **public**.
	defaultVisibility?: matchN(>=1, [#Visibility, null])
})

#NoProcessEnvConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoProcessEnvOptions])

#NoProcessEnvOptions: close({})

#NoProcessExitConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoProcessExitOptions])

#NoProcessExitOptions: close({})

#NoProcessGlobalConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoProcessGlobalOptions])

#NoProcessGlobalOptions: close({})

#NoPromiseExecutorReturnConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoPromiseExecutorReturnOptions])

#NoPromiseExecutorReturnOptions: close({})

#NoProtoConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoProtoOptions])

#NoProtoOptions: close({})

#NoPrototypeBuiltinsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoPrototypeBuiltinsOptions])

#NoPrototypeBuiltinsOptions: close({})

#NoPseudoElementInFunctionalPseudoClassConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoPseudoElementInFunctionalPseudoClassOptions,
])

#NoPseudoElementInFunctionalPseudoClassOptions: close({})

#NoQuickfixBiomeConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoQuickfixBiomeOptions])

#NoQuickfixBiomeOptions: close({
	// A list of additional JSON files that should be checked.
	additionalPaths?: [...string]
})

#NoQwikUseVisibleTaskConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoQwikUseVisibleTaskOptions])

#NoQwikUseVisibleTaskOptions: close({})

#NoReExportAllConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoReExportAllOptions])

#NoReExportAllOptions: close({})

#NoReactDirectStateMutationConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoReactDirectStateMutationOptions,
])

#NoReactDirectStateMutationOptions: close({})

#NoReactForwardRefConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoReactForwardRefOptions])

#NoReactForwardRefOptions: close({})

#NoReactNativeDeepImportsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoReactNativeDeepImportsOptions])

#NoReactNativeDeepImportsOptions: close({})

#NoReactNativeLiteralColorsConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoReactNativeLiteralColorsOptions,
])

#NoReactNativeLiteralColorsOptions: close({})

#NoReactNativeRawTextConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoReactNativeRawTextOptions])

#NoReactNativeRawTextOptions: close({
	// Names of additional components that are allowed to contain raw text.
	skip?: null | [...string]
})

#NoReactObjectTypeAsDefaultPropConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoReactObjectTypeAsDefaultPropOptions,
])

#NoReactObjectTypeAsDefaultPropOptions: close({})

#NoReactPropAssignmentsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoReactPropAssignmentsOptions])

#NoReactPropAssignmentsOptions: close({})

#NoReactSpecificPropsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoReactSpecificPropsOptions])

#NoReactSpecificPropsOptions: close({})

#NoReactStringRefsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoReactStringRefsOptions])

#NoReactStringRefsOptions: close({})

#NoRedeclareConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoRedeclareOptions])

#NoRedeclareOptions: close({})

#NoRedundantAltConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoRedundantAltOptions])

#NoRedundantAltOptions: close({})

#NoRedundantDefaultExportConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoRedundantDefaultExportOptions])

#NoRedundantDefaultExportOptions: close({})

#NoRedundantRolesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoRedundantRolesOptions])

#NoRedundantRolesOptions: close({
	// Array of element names that the rule should ignore.
	ignoreElements?: null | [...string]
})

#NoRedundantTypeConstituentsConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoRedundantTypeConstituentsOptions,
])

#NoRedundantTypeConstituentsOptions: close({})

#NoRedundantUseStrictConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoRedundantUseStrictOptions])

#NoRedundantUseStrictOptions: close({})

#NoRenderReturnValueConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoRenderReturnValueOptions])

#NoRenderReturnValueOptions: close({})

#NoRestrictedDependenciesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoRestrictedDependenciesOptions])

#NoRestrictedDependenciesOptions: close({})

#NoRestrictedElementsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoRestrictedElementsOptions])

#NoRestrictedElementsOptions: close({
	// Elements to restrict.
	// Each key is the element name, and the value is the message to show when the element is used.
	elements?: matchN(>=1, [#CustomRestrictedElements, null])
})

#NoRestrictedGlobalsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoRestrictedGlobalsOptions])

#NoRestrictedGlobalsOptions: close({
	// A list of names that should trigger the rule
	deniedGlobals?: null | {[string]: string}
})

#NoRestrictedImportsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoRestrictedImportsOptions])

#NoRestrictedImportsOptions: close({
	// A list of import paths that should trigger the rule.
	paths?: null | {[string]: #Paths}

	// gitignore-style patterns that should trigger the rule.
	patterns?: null | [...#Patterns]
})

#NoRestrictedTypesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoRestrictedTypesOptions])

#NoRestrictedTypesOptions: close({types?: null | {[string]: #CustomRestrictedType}})

#NoReturnArrayPushConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoReturnArrayPushOptions])

#NoReturnArrayPushOptions: close({})

#NoReturnAssignConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoReturnAssignOptions])

#NoReturnAssignOptions: close({})

#NoReturnInFinallyConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoReturnInFinallyOptions])

#NoReturnInFinallyOptions: close({})

#NoRootTypeConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoRootTypeOptions])

#NoRootTypeOptions: close({
	// A list of disallowed root types (e.g. "mutation" and/or "subscription").
	// The values of the list are case-insensitive.
	disallow?: [...string]
})

#NoScriptUrlConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoScriptUrlOptions])

#NoScriptUrlOptions: close({})

#NoScssNullComparisonConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoScssNullComparisonOptions])

#NoScssNullComparisonOptions: close({})

#NoSecretsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoSecretsOptions])

#NoSecretsOptions: close({
	// Set entropy threshold (default is 41).
	entropyThreshold?: null | int & <=65535 & >=0
})

#NoSelfAssignConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoSelfAssignOptions])

#NoSelfAssignOptions: close({})

#NoSelfCompareConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoSelfCompareOptions])

#NoSelfCompareOptions: close({})

#NoSelfImportConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoSelfImportOptions])

#NoSelfImportOptions: close({})

#NoSelfNestedLayerConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoSelfNestedLayerOptions])

#NoSelfNestedLayerOptions: close({})

#NoSetterReturnConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoSetterReturnOptions])

#NoSetterReturnOptions: close({})

#NoShadowConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoShadowOptions])

#NoShadowOptions: close({
	// Ignore parameter names in function type annotations.
	//
	// Function type parameters (e.g. `(x: string) => void`) only create
	// bindings within the type scope and rarely cause confusion.
	//
	// Defaults to `true`.
	ignoreFunctionTypeParameterNameValueShadow?: null | bool

	// Ignore cases where a type and a value share the same name.
	//
	// Types and values live in separate namespaces in TypeScript, so a
	// variable named `Foo` and a `type Foo` cannot collide at runtime.
	//
	// Defaults to `true`.
	ignoreTypeValueShadow?: null | bool
})

#NoShadowRestrictedNamesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoShadowRestrictedNamesOptions])

#NoShadowRestrictedNamesOptions: close({})

#NoSharedBranchCodeConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoSharedBranchCodeOptions])

#NoSharedBranchCodeOptions: close({})

#NoShortTimeValuesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoShortTimeValuesOptions])

#NoShortTimeValuesOptions: close({
	// The shortest time allowed for animations and transitions, as a whole number of milliseconds.
	//
	// This option is required to enable the rule.
	minimum?: null | int & >=0
})

#NoShorthandPropertyOverridesConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoShorthandPropertyOverridesOptions,
])

#NoShorthandPropertyOverridesOptions: close({})

#NoShoutyConstantsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoShoutyConstantsOptions])

#NoShoutyConstantsOptions: close({})

#NoSinglePromiseInPromiseMethodsConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoSinglePromiseInPromiseMethodsOptions,
])

#NoSinglePromiseInPromiseMethodsOptions: close({})

#NoSkippedTestsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoSkippedTestsOptions])

#NoSkippedTestsOptions: close({})

#NoSolidDestructuredPropsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoSolidDestructuredPropsOptions])

#NoSolidDestructuredPropsOptions: close({})

#NoSparseArrayConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoSparseArrayOptions])

#NoSparseArrayOptions: close({})

#NoStaticElementInteractionsConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoStaticElementInteractionsOptions,
])

#NoStaticElementInteractionsOptions: close({})

#NoStaticOnlyClassConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoStaticOnlyClassOptions])

#NoStaticOnlyClassOptions: close({})

#NoStringCaseMismatchConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoStringCaseMismatchOptions])

#NoStringCaseMismatchOptions: close({})

#NoSubstrConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoSubstrOptions])

#NoSubstrOptions: close({})

#NoSubtractionComparisonConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoSubtractionComparisonOptions])

#NoSubtractionComparisonOptions: close({})

#NoSuspiciousSemicolonInJsxConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoSuspiciousSemicolonInJsxOptions,
])

#NoSuspiciousSemicolonInJsxOptions: close({})

#NoSvelteAddEventListenerConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoSvelteAddEventListenerOptions])

#NoSvelteAddEventListenerOptions: close({})

#NoSvelteAsyncStoreConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoSvelteAsyncStoreOptions])

#NoSvelteAsyncStoreOptions: close({})

#NoSvelteAtDebugTagsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoSvelteAtDebugTagsOptions])

#NoSvelteAtDebugTagsOptions: close({})

#NoSvelteAtHtmlTagsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoSvelteAtHtmlTagsOptions])

#NoSvelteAtHtmlTagsOptions: close({})

#NoSvelteBindValueOnCheckableInputsConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoSvelteBindValueOnCheckableInputsOptions,
])

#NoSvelteBindValueOnCheckableInputsOptions: close({})

#NoSvelteClassDirectiveConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoSvelteClassDirectiveOptions])

#NoSvelteClassDirectiveOptions: close({})

#NoSvelteExportLetConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoSvelteExportLetOptions])

#NoSvelteExportLetOptions: close({})

#NoSvelteIgnoredUnsubscribeConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoSvelteIgnoredUnsubscribeOptions,
])

#NoSvelteIgnoredUnsubscribeOptions: close({})

#NoSvelteInspectConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoSvelteInspectOptions])

#NoSvelteInspectOptions: close({})

#NoSvelteInternalConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoSvelteInternalOptions])

#NoSvelteInternalOptions: close({})

#NoSvelteLegacyConstConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoSvelteLegacyConstOptions])

#NoSvelteLegacyConstOptions: close({})

#NoSvelteObjectInTextMustachesConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoSvelteObjectInTextMustachesOptions,
])

#NoSvelteObjectInTextMustachesOptions: close({})

#NoSvelteUnnecessaryStateWrapConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoSvelteUnnecessaryStateWrapOptions,
])

#NoSvelteUnnecessaryStateWrapOptions: close({
	// Additional class names to treat as already reactive (beyond the built-in
	// `svelte/reactivity` classes).
	additionalReactiveClasses?: null | [...string]

	// When `true`, allows `$state()` wrapping for variables that are reassigned after declaration.
	allowReassign?: null | bool
})

#NoSvelteUselessDerivedByConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoSvelteUselessDerivedByOptions])

#NoSvelteUselessDerivedByOptions: close({})

#NoSvgWithoutTitleConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoSvgWithoutTitleOptions])

#NoSvgWithoutTitleOptions: close({})

#NoSwitchDeclarationsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoSwitchDeclarationsOptions])

#NoSwitchDeclarationsOptions: close({})

#NoSyncMethodsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoSyncMethodsOptions])

// Options for the `noSyncMethods` rule.
#NoSyncMethodsOptions: close({
	// Allows synchronous calls at the top level of a file, outside of any function.
	//
	// Defaults to `false`.
	allowAtRootLevel?: null | bool

	// Names of synchronous functions that the rule doesn't report, such as `readFileSync`.
	//
	// Defaults to `[]`.
	ignore?: null | [...string]
})

#NoSyncScriptsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoSyncScriptsOptions])

#NoSyncScriptsOptions: close({})

#NoTailwindArbitraryValueConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoTailwindArbitraryValueOptions])

#NoTailwindArbitraryValueOptions: close({
	// Categories of utilities that may use arbitrary values. Defaults to an empty list.
	allowedCategories?: null | [...#TailwindUtilityCategory]

	// Classes that may use arbitrary values, such as `w-[320px]`. Defaults to an empty list.
	allowedClasses?: null | [...string]
})

#NoTailwindLegacyUtilitiesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoTailwindLegacyUtilitiesOptions])

#NoTailwindLegacyUtilitiesOptions: close({})

#NoTailwindRawColorsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoTailwindRawColorsOptions])

#NoTailwindRawColorsOptions: close({
	// Whether to allow `black` and `white`, such as `bg-white` or `text-black`. Defaults to `true`.
	allowBlackAndWhite?: null | bool

	// Exact palette colors to allow, such as `slate-950` or `pink-500`. Defaults to none.
	allowedColors?: null | list.UniqueItems() & [...string]
})

#NoTailwindRestrictedClassesConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoTailwindRestrictedClassesOptions,
])

#NoTailwindRestrictedClassesOptions: close({
	// Classes to restrict.
	//
	// Each key is a class without variants or `!`, such as `text-green-500`.
	// A `*` can stand for the whole utility name, as in `*-md`, the whole
	// value, as in `bg-*`, or the value of an arbitrary property, as in
	// `[color:*]`. Each value is either the message to show, or an object with
	// an optional `message` and an optional `use` replacement.
	classes?: null | {[string]: #TailwindRestriction}

	// Variants to restrict.
	//
	// Each key is a variant, such as `dark` or `group-hover`. A `*` can stand
	// for the parts at the end, as in `group-*`, or at the start, as in
	// `*-hover`, and `[*]` matches any arbitrary variant. Each value is either
	// the message to show, or an object with an optional `message` and an
	// optional `use` replacement.
	variants?: null | {[string]: #TailwindRestriction}
})

#NoTailwindRestyledComponentsConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoTailwindRestyledComponentsOptions,
])

#NoTailwindRestyledComponentsOptions: close({
	// Additional component-specific exceptions. Defaults to an empty list.
	allow?: null | [...#TailwindComponentAllowance]
})

#NoTanstackQueryRestDestructuringConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoTanstackQueryRestDestructuringOptions,
])

#NoTanstackQueryRestDestructuringOptions: close({})

#NoTanstackQueryVoidQueryFnConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoTanstackQueryVoidQueryFnOptions,
])

#NoTanstackQueryVoidQueryFnOptions: close({})

#NoTemplateCurlyInStringConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoTemplateCurlyInStringOptions])

#NoTemplateCurlyInStringOptions: close({})

#NoTernaryConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoTernaryOptions])

#NoTernaryOptions: close({})

#NoThenPropertyConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoThenPropertyOptions])

#NoThenPropertyOptions: close({})

#NoThisInStaticConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoThisInStaticOptions])

#NoThisInStaticOptions: close({})

#NoThisOutsideOfClassConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoThisOutsideOfClassOptions])

#NoThisOutsideOfClassOptions: close({})

#NoTopLevelLiteralsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoTopLevelLiteralsOptions])

#NoTopLevelLiteralsOptions: close({})

#NoTripleSlashReferenceConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoTripleSlashReferenceOptions])

#NoTripleSlashReferenceOptions: close({
	// Whether `/// <reference lib="..." />` comments are allowed.
	// Set it to `"never"` to report all of them. Defaults to `"always"`.
	lib?: matchN(>=1, [#TripleSlashReferenceUsage, null])

	// Whether `/// <reference path="..." />` comments are allowed.
	// Set it to `"always"` to allow all of them. Defaults to `"never"`.
	path?: matchN(>=1, [#TripleSlashReferenceUsage, null])

	// Whether `/// <reference types="..." />` comments are allowed.
	// With `"preferImport"`, a comment is reported only when the file also imports the same
	// package. Defaults to `"preferImport"`.
	types?: matchN(>=1, [#TripleSlashTypesReferenceUsage, null])
})

#NoTsIgnoreConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoTsIgnoreOptions])

#NoTsIgnoreOptions: close({})

#NoUnassignedVariablesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUnassignedVariablesOptions])

#NoUnassignedVariablesOptions: close({})

#NoUndeclaredClassesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUndeclaredClassesOptions])

// Options for the `noUndeclaredClasses` rule.
#NoUndeclaredClassesOptions: close({})

#NoUndeclaredCustomPropertiesConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoUndeclaredCustomPropertiesOptions,
])

#NoUndeclaredCustomPropertiesOptions: close({})

#NoUndeclaredDependenciesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUndeclaredDependenciesOptions])

#NoUndeclaredDependenciesOptions: close({
	// If set to `false`, then the rule will show an error when `bundleDependencies`
	// are imported. Defaults to `true`.
	bundleDependencies?: matchN(>=1, [#DependencyAvailability, null])

	// If set to `false`, then the rule will show an error when `devDependencies`
	// are imported. Defaults to `true`.
	devDependencies?: matchN(>=1, [#DependencyAvailability, null])

	// If set to `false`, then the rule will show an error when
	// `optionalDependencies` are imported. Defaults to `true`.
	optionalDependencies?: matchN(>=1, [#DependencyAvailability, null])

	// If set to `false`, then the rule will show an error when `peerDependencies`
	// are imported. Defaults to `true`.
	peerDependencies?: matchN(>=1, [#DependencyAvailability, null])
})

#NoUndeclaredEnvVarsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUndeclaredEnvVarsOptions])

#NoUndeclaredEnvVarsOptions: close({
	// Environment variables that should always be allowed.
	// Use this to specify environment variables that are always available
	// in your environment, even when not declared in turbo.json.
	// Supports regular expressions, e.g. `["MY_ENV_.*"]`.
	allowedEnvVars?: null | [...#Regex]
})

#NoUndeclaredVariablesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUndeclaredVariablesOptions])

#NoUndeclaredVariablesOptions: close({
	// Check undeclared types.
	checkTypes?: null | bool
})

#NoUninvokedArrayCallbackConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUninvokedArrayCallbackOptions])

#NoUninvokedArrayCallbackOptions: close({})

#NoUnknownAtRulesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUnknownAtRulesOptions])

#NoUnknownAtRulesOptions: close({
	// A list of unknown at-rule names to ignore (case-insensitive).
	ignore?: [...string]
})

#NoUnknownAttributeConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUnknownAttributeOptions])

#NoUnknownAttributeOptions: close({ignore?: null | [...string]})

#NoUnknownFunctionConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUnknownFunctionOptions])

#NoUnknownFunctionOptions: close({
	// A list of unknown function names to ignore (case-insensitive).
	ignore?: [...string]
})

#NoUnknownMediaFeatureNameConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUnknownMediaFeatureNameOptions])

#NoUnknownMediaFeatureNameOptions: close({})

#NoUnknownPropertyConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUnknownPropertyOptions])

#NoUnknownPropertyOptions: close({
	// A list of unknown property names to ignore (case-insensitive).
	ignore?: [...string]
})

#NoUnknownPseudoClassConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUnknownPseudoClassOptions])

#NoUnknownPseudoClassOptions: close({
	// A list of unknown pseudo-class names to ignore (case-insensitive).
	ignore?: [...string]
})

#NoUnknownPseudoElementConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUnknownPseudoElementOptions])

#NoUnknownPseudoElementOptions: close({
	// A list of unknown pseudo-element names to ignore (case-insensitive).
	ignore?: [...string]
})

#NoUnknownTypeSelectorConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUnknownTypeSelectorOptions])

#NoUnknownTypeSelectorOptions: close({})

#NoUnknownUnitConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUnknownUnitOptions])

#NoUnknownUnitOptions: close({})

#NoUnmatchableAnbSelectorConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUnmatchableAnbSelectorOptions])

#NoUnmatchableAnbSelectorOptions: close({})

#NoUnmodifiedLoopConditionConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUnmodifiedLoopConditionOptions])

#NoUnmodifiedLoopConditionOptions: close({})

#NoUnnecessaryConditionsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUnnecessaryConditionsOptions])

#NoUnnecessaryConditionsOptions: close({})

#NoUnnecessaryStringTrimConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUnnecessaryStringTrimOptions])

#NoUnnecessaryStringTrimOptions: close({})

#NoUnnecessaryTemplateExpressionConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoUnnecessaryTemplateExpressionOptions,
])

#NoUnnecessaryTemplateExpressionOptions: close({})

#NoUnreachableConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUnreachableOptions])

#NoUnreachableOptions: close({})

#NoUnreachableSuperConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUnreachableSuperOptions])

#NoUnreachableSuperOptions: close({})

#NoUnreadableForOfExpressionConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoUnreadableForOfExpressionOptions,
])

#NoUnreadableForOfExpressionOptions: close({})

#NoUnreadableIifeConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUnreadableIifeOptions])

#NoUnreadableIifeOptions: close({})

#NoUnresolvedDefaultImportConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUnresolvedDefaultImportOptions])

#NoUnresolvedDefaultImportOptions: close({})

#NoUnresolvedImportsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUnresolvedImportsOptions])

#NoUnresolvedImportsOptions: close({})

#NoUnsafeDeclarationMergingConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoUnsafeDeclarationMergingOptions,
])

#NoUnsafeDeclarationMergingOptions: close({})

#NoUnsafeFinallyConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUnsafeFinallyOptions])

#NoUnsafeFinallyOptions: close({})

#NoUnsafeIframeSandboxConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUnsafeIframeSandboxOptions])

#NoUnsafeIframeSandboxOptions: close({})

#NoUnsafeNegationConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUnsafeNegationOptions])

#NoUnsafeNegationOptions: close({})

#NoUnsafeOptionalChainingConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUnsafeOptionalChainingOptions])

#NoUnsafeOptionalChainingOptions: close({})

#NoUnsafePlusOperandsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUnsafePlusOperandsOptions])

#NoUnsafePlusOperandsOptions: close({})

#NoUnsafeReturnConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUnsafeReturnOptions])

#NoUnsafeReturnOptions: close({})

#NoUnsafeTypeAssertionConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUnsafeTypeAssertionOptions])

#NoUnsafeTypeAssertionOptions: close({})

#NoUnsafeUnaryMinusConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUnsafeUnaryMinusOptions])

#NoUnsafeUnaryMinusOptions: close({})

#NoUntrustedLicensesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUntrustedLicensesOptions])

#NoUntrustedLicensesOptions: close({
	// Additional license identifiers to trust, beyond valid SPDX identifiers.
	//
	// Useful for custom or proprietary licenses that are not part of the SPDX
	// standard but are acceptable in your project.
	allow?: null | [...string]

	// License identifiers to explicitly deny, even if they are valid SPDX identifiers.
	//
	// Use this to block specific licenses that your project or organization can't use (e.g.,
	// copyleft licenses in a proprietary project).
	deny?: null | [...string]

	// When `true`, deprecated SPDX license identifiers are accepted.
	// When `false`, deprecated licenses are flagged as untrusted.
	// Defaults to `false`.
	ignoreDeprecated?: null | bool

	// When `true`, only licenses recognized as free/libre by the Free Software
	// Foundation (FSF) are trusted. Licenses in the `allow` list bypass this check.
	// Defaults to `false`.
	requireFsfLibre?: null | bool

	// When `true`, only licenses approved by the Open Source Initiative (OSI)
	// are trusted. Licenses in the `allow` list bypass this check.
	// Defaults to `false`.
	requireOsiApproved?: null | bool
})

#NoUnusedClassesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUnusedClassesOptions])

#NoUnusedClassesOptions: close({})

#NoUnusedExpressionsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUnusedExpressionsOptions])

#NoUnusedExpressionsOptions: close({})

#NoUnusedFunctionParametersConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoUnusedFunctionParametersOptions,
])

#NoUnusedFunctionParametersOptions: close({
	// Whether to ignore unused variables from an object destructuring with a spread.
	ignoreRestSiblings?: null | bool
})

#NoUnusedImportsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUnusedImportsOptions])

#NoUnusedImportsOptions: close({})

#NoUnusedInstantiationConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUnusedInstantiationOptions])

#NoUnusedInstantiationOptions: close({})

#NoUnusedLabelsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUnusedLabelsOptions])

#NoUnusedLabelsOptions: close({})

#NoUnusedPrivateClassMembersConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoUnusedPrivateClassMembersOptions,
])

#NoUnusedPrivateClassMembersOptions: close({})

#NoUnusedTemplateLiteralConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUnusedTemplateLiteralOptions])

#NoUnusedTemplateLiteralOptions: close({})

#NoUnusedVariablesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUnusedVariablesOptions])

#NoUnusedVariablesOptions: close({
	// An object defining ignored identifiers for different language constructs.
	ignore?: matchN(>=1, [#NoUnusedVariablesOptionsIgnore, null])

	// Whether to ignore unused variables from an object destructuring with a spread.
	ignoreRestSiblings?: null | bool

	// Whether to ignore unused variables declared with `using` or `await using`.
	ignoreUsingDeclarations?: null | bool
})

#NoUnusedVariablesOptionsIgnore: close({
	// An array of identifiers to ignore. Use "*" to ignore all identifiers.
	"*"?: null | [...string]

	// An array of class names to ignore. Use "*" to ignore all identifiers.
	class?: null | [...string]

	// An array of function names to ignore. Use "*" to ignore all identifiers.
	function?: null | [...string]

	// An array of interface names to ignore. Use "*" to ignore all identifiers.
	interface?: null | [...string]

	// An array of type aliases to ignore. Use "*" to ignore all identifiers.
	typeAlias?: null | [...string]

	// An array of type parameters to ignore. Use "*" to ignore all identifiers.
	typeParameter?: null | [...string]

	// An array of variable names to ignore. Use "*" to ignore all identifiers.
	variable?: null | [...string]
})

#NoUnwantedPolyfillioConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUnwantedPolyfillioOptions])

#NoUnwantedPolyfillioOptions: close({})

#NoUselessAssignmentConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUselessAssignmentOptions])

#NoUselessAssignmentOptions: close({})

#NoUselessAwaitConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUselessAwaitOptions])

#NoUselessAwaitOptions: close({})

#NoUselessCallConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUselessCallOptions])

#NoUselessCallOptions: close({})

#NoUselessCatchBindingConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUselessCatchBindingOptions])

// Options for the `noUselessCatchBinding` rule.
// Currently empty; reserved for future extensions (e.g. allowlist of names).
#NoUselessCatchBindingOptions: close({})

#NoUselessCatchConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUselessCatchOptions])

#NoUselessCatchOptions: close({})

#NoUselessConstructorConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUselessConstructorOptions])

#NoUselessConstructorOptions: close({})

#NoUselessContinueConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUselessContinueOptions])

#NoUselessContinueOptions: close({})

#NoUselessDateGetTimeConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUselessDateGetTimeOptions])

#NoUselessDateGetTimeOptions: close({})

#NoUselessElseConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUselessElseOptions])

#NoUselessElseOptions: close({})

#NoUselessEmptyExportConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUselessEmptyExportOptions])

#NoUselessEmptyExportOptions: close({})

#NoUselessEscapeInRegexConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUselessEscapeInRegexOptions])

#NoUselessEscapeInRegexOptions: close({})

#NoUselessEscapeInStringConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUselessEscapeInStringOptions])

#NoUselessEscapeInStringOptions: close({})

#NoUselessFallbackInSpreadConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUselessFallbackInSpreadOptions])

#NoUselessFallbackInSpreadOptions: close({})

#NoUselessFragmentsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUselessFragmentsOptions])

#NoUselessFragmentsOptions: close({})

#NoUselessLabelConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUselessLabelOptions])

#NoUselessLabelOptions: close({})

#NoUselessLengthCheckConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUselessLengthCheckOptions])

#NoUselessLengthCheckOptions: close({})

#NoUselessLoneBlockStatementsConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoUselessLoneBlockStatementsOptions,
])

#NoUselessLoneBlockStatementsOptions: close({})

#NoUselessParameterPropertyAssignmentConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoUselessParameterPropertyAssignmentOptions,
])

#NoUselessParameterPropertyAssignmentOptions: close({})

#NoUselessQualifierConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUselessQualifierOptions])

#NoUselessQualifierOptions: close({})

#NoUselessRecursionConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUselessRecursionOptions])

#NoUselessRecursionOptions: close({})

#NoUselessRegexBackrefsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUselessRegexBackrefsOptions])

#NoUselessRegexBackrefsOptions: close({})

#NoUselessRenameConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUselessRenameOptions])

#NoUselessRenameOptions: close({})

#NoUselessReturnConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUselessReturnOptions])

#NoUselessReturnOptions: close({})

#NoUselessSpliceConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUselessSpliceOptions])

#NoUselessSpliceOptions: close({})

#NoUselessSpreadConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUselessSpreadOptions])

#NoUselessSpreadOptions: close({})

#NoUselessStringConcatConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUselessStringConcatOptions])

#NoUselessStringConcatOptions: close({})

#NoUselessStringRawConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUselessStringRawOptions])

#NoUselessStringRawOptions: close({})

#NoUselessSwitchCaseConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUselessSwitchCaseOptions])

#NoUselessSwitchCaseOptions: close({})

#NoUselessTernaryConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUselessTernaryOptions])

#NoUselessTernaryOptions: close({})

#NoUselessThisAliasConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUselessThisAliasOptions])

#NoUselessThisAliasOptions: close({})

#NoUselessTypeAssertionConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUselessTypeAssertionOptions])

#NoUselessTypeAssertionOptions: close({})

#NoUselessTypeConstraintConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUselessTypeConstraintOptions])

#NoUselessTypeConstraintOptions: close({})

#NoUselessTypeConversionConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUselessTypeConversionOptions])

#NoUselessTypeConversionOptions: close({})

#NoUselessUndefinedConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoUselessUndefinedOptions])

#NoUselessUndefinedInitializationConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoUselessUndefinedInitializationOptions,
])

#NoUselessUndefinedInitializationOptions: close({})

#NoUselessUndefinedOptions: close({})

#NoValueAtRuleConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoValueAtRuleOptions])

#NoValueAtRuleOptions: close({})

#NoVarConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoVarOptions])

#NoVarOptions: close({})

#NoVoidConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoVoidOptions])

#NoVoidElementsWithChildrenConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoVoidElementsWithChildrenOptions,
])

#NoVoidElementsWithChildrenOptions: close({})

#NoVoidOptions: close({})

#NoVoidTypeReturnConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoVoidTypeReturnOptions])

#NoVoidTypeReturnOptions: close({})

#NoVueArrowFuncInWatchConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoVueArrowFuncInWatchOptions])

#NoVueArrowFuncInWatchOptions: close({})

#NoVueAsyncComputedConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoVueAsyncComputedOptions])

#NoVueAsyncComputedOptions: close({
	// Names of objects whose `then()`, `catch()`, and `finally()` methods aren't treated as
	// asynchronous, such as `z` from the Zod validation library.
	ignoreObjects?: null | [...string]
})

#NoVueBooleanDefaultConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoVueBooleanDefaultOptions])

#NoVueBooleanDefaultOptions: close({})

#NoVueChildContentConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoVueChildContentOptions])

#NoVueChildContentOptions: close({
	// Names of other directives that replace the content of their element, written without
	// the `v-` prefix. For example, `"t"` checks the `v-t` directive. `v-html` and `v-text`
	// are always checked. Defaults to an empty list.
	additionalDirectives?: null | [...string]
})

#NoVueComputedPropertiesInDataConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoVueComputedPropertiesInDataOptions,
])

#NoVueComputedPropertiesInDataOptions: close({})

#NoVueDataObjectDeclarationConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoVueDataObjectDeclarationOptions,
])

#NoVueDataObjectDeclarationOptions: close({})

#NoVueDefineModelDefaultConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoVueDefineModelDefaultOptions])

#NoVueDefineModelDefaultOptions: close({})

#NoVueDeprecatedConfigKeyCodesConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoVueDeprecatedConfigKeyCodesOptions,
])

#NoVueDeprecatedConfigKeyCodesOptions: close({})

#NoVueDeprecatedDeleteSetConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoVueDeprecatedDeleteSetOptions])

#NoVueDeprecatedDeleteSetOptions: close({})

#NoVueDeprecatedDestroyedLifecycleConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoVueDeprecatedDestroyedLifecycleOptions,
])

#NoVueDeprecatedDestroyedLifecycleOptions: close({})

#NoVueDeprecatedEventsApiConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoVueDeprecatedEventsApiOptions])

#NoVueDeprecatedEventsApiOptions: close({})

#NoVueDeprecatedFilterConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoVueDeprecatedFilterOptions])

#NoVueDeprecatedFilterOptions: close({})

#NoVueDeprecatedFunctionalTemplateConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoVueDeprecatedFunctionalTemplateOptions,
])

#NoVueDeprecatedFunctionalTemplateOptions: close({})

#NoVueDeprecatedHtmlElementIsConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoVueDeprecatedHtmlElementIsOptions,
])

#NoVueDeprecatedHtmlElementIsOptions: close({})

#NoVueDeprecatedInlineTemplateConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoVueDeprecatedInlineTemplateOptions,
])

#NoVueDeprecatedInlineTemplateOptions: close({})

#NoVueDeprecatedListenersConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoVueDeprecatedListenersOptions])

#NoVueDeprecatedListenersOptions: close({})

#NoVueDeprecatedModelDefinitionConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoVueDeprecatedModelDefinitionOptions,
])

#NoVueDeprecatedModelDefinitionOptions: close({})

#NoVueDeprecatedPropsDefaultThisConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoVueDeprecatedPropsDefaultThisOptions,
])

#NoVueDeprecatedPropsDefaultThisOptions: close({})

#NoVueDeprecatedRouterLinkTagPropConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoVueDeprecatedRouterLinkTagPropOptions,
])

#NoVueDeprecatedRouterLinkTagPropOptions: close({
	// Names of the link components to check for the `tag` prop.
	components?: null | [...string]
})

#NoVueDeprecatedScopeAttributeConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoVueDeprecatedScopeAttributeOptions,
])

#NoVueDeprecatedScopeAttributeOptions: close({})

#NoVueDeprecatedScopedSlotsConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoVueDeprecatedScopedSlotsOptions,
])

#NoVueDeprecatedScopedSlotsOptions: close({})

#NoVueDeprecatedSlotAttributeConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoVueDeprecatedSlotAttributeOptions,
])

#NoVueDeprecatedSlotAttributeOptions: close({
	// Names of elements that can use the `slot` attribute.
	//
	// Case and hyphens are ignored, so `my-component` also matches `MyComponent`.
	ignore?: null | [...string]

	// Names of elements whose direct children can use the `slot` attribute.
	//
	// Case and hyphens are ignored, so `my-web-component` also matches `MyWebComponent`.
	ignoreParents?: null | [...string]
})

#NoVueDeprecatedSlotScopeConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoVueDeprecatedSlotScopeOptions])

#NoVueDeprecatedSlotScopeOptions: close({})

#NoVueDeprecatedVBindSyncConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoVueDeprecatedVBindSyncOptions])

#NoVueDeprecatedVBindSyncOptions: close({})

#NoVueDeprecatedVIsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoVueDeprecatedVIsOptions])

#NoVueDeprecatedVIsOptions: close({})

#NoVueDeprecatedVOnNativeModifierConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoVueDeprecatedVOnNativeModifierOptions,
])

#NoVueDeprecatedVOnNativeModifierOptions: close({})

#NoVueDuplicateKeysConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoVueDuplicateKeysOptions])

#NoVueDuplicateKeysOptions: close({})

#NoVueExcessivePropsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoVueExcessivePropsOptions])

#NoVueExcessivePropsOptions: close({
	// The maximum number of props a component can declare.
	maxProps?: null | int & <=65535 & >=1
})

#NoVueExportInScriptSetupConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoVueExportInScriptSetupOptions])

#NoVueExportInScriptSetupOptions: close({})

#NoVueExposeAfterAwaitConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoVueExposeAfterAwaitOptions])

#NoVueExposeAfterAwaitOptions: close({})

#NoVueImportCompilerMacrosConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoVueImportCompilerMacrosOptions])

#NoVueImportCompilerMacrosOptions: close({})

#NoVueLifecycleAfterAwaitConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoVueLifecycleAfterAwaitOptions])

#NoVueLifecycleAfterAwaitOptions: close({})

#NoVueLoneTemplateConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoVueLoneTemplateOptions])

#NoVueLoneTemplateOptions: close({
	// Allows a `<template>` without a directive when it has an `id` or `ref`
	// attribute, written plainly or bound with `v-bind`. Disabled by default.
	ignoreAccessible?: null | bool
})

#NoVueMixinConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoVueMixinOptions])

#NoVueMixinOptions: close({})

#NoVueMultipleObjectsInClassConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoVueMultipleObjectsInClassOptions,
])

#NoVueMultipleObjectsInClassOptions: close({})

#NoVueMultipleSlotArgsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoVueMultipleSlotArgsOptions])

#NoVueMultipleSlotArgsOptions: close({})

#NoVueMutatingPropsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoVueMutatingPropsOptions])

#NoVueMutatingPropsOptions: close({})

#NoVueOptionsApiConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoVueOptionsApiOptions])

#NoVueOptionsApiOptions: close({})

#NoVueRefAsOperandConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoVueRefAsOperandOptions])

#NoVueRefAsOperandOptions: close({})

#NoVueRefObjectReactivityLossConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoVueRefObjectReactivityLossOptions,
])

#NoVueRefObjectReactivityLossOptions: close({})

#NoVueRequiredPropWithDefaultConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoVueRequiredPropWithDefaultOptions,
])

#NoVueRequiredPropWithDefaultOptions: close({})

#NoVueReservedKeysConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoVueReservedKeysOptions])

#NoVueReservedKeysOptions: close({})

#NoVueReservedPropsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoVueReservedPropsOptions])

#NoVueReservedPropsOptions: close({})

#NoVueRestrictedCallAfterAwaitConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoVueRestrictedCallAfterAwaitOptions,
])

#NoVueRestrictedCallAfterAwaitOptions: close({
	// Functions that must not be called after an `await` in `setup()`. Defaults to an empty list.
	functions?: null | [...#RestrictedFunction]
})

#NoVueRestrictedVOnConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoVueRestrictedVOnOptions])

#NoVueRestrictedVOnOptions: close({
	// Event listeners to restrict.
	//
	// A `v-on` directive is reported when it matches every condition of an entry.
	listeners?: null | [...#RestrictedVOnListener]
})

#NoVueRootVIfConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoVueRootVIfOptions])

#NoVueRootVIfOptions: close({})

#NoVueSetupPropsReactivityLossConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoVueSetupPropsReactivityLossOptions,
])

#NoVueSetupPropsReactivityLossOptions: close({})

#NoVueShadowNativeEventsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoVueShadowNativeEventsOptions])

#NoVueShadowNativeEventsOptions: close({})

#NoVueSideEffectsInComputedConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoVueSideEffectsInComputedOptions,
])

#NoVueSideEffectsInComputedOptions: close({})

#NoVueTemplateKeyConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoVueTemplateKeyOptions])

#NoVueTemplateKeyOptions: close({})

#NoVueTemplateShadowConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoVueTemplateShadowOptions])

#NoVueTemplateShadowOptions: close({
	// Names that template variables may reuse from an outer scope.
	allow?: null | [...string]
})

#NoVueTextareaMustacheConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoVueTextareaMustacheOptions])

#NoVueTextareaMustacheOptions: close({})

#NoVueThisInBeforeRouteEnterConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoVueThisInBeforeRouteEnterOptions,
])

#NoVueThisInBeforeRouteEnterOptions: close({})

#NoVueThisInTemplateConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoVueThisInTemplateOptions])

#NoVueThisInTemplateOptions: close({})

#NoVueUndeclaredDirectivesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoVueUndeclaredDirectivesOptions])

#NoVueUndeclaredDirectivesOptions: close({
	// Names of directives registered globally with `app.directive(...)`,
	// written in kebab-case without the `v-` prefix, such as
	// `click-outside` for `v-click-outside`.
	globals?: null | [...string]
})

#NoVueUndeclaredEmitsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoVueUndeclaredEmitsOptions])

#NoVueUndeclaredEmitsOptions: close({})

#NoVueUndeclaredPropertiesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoVueUndeclaredPropertiesOptions])

#NoVueUndeclaredPropertiesOptions: close({
	// Property names that are never reported, for example properties that a plugin adds to
	// every component.
	ignore?: null | [...string]
})

#NoVueUndeclaredSlotsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoVueUndeclaredSlotsOptions])

#NoVueUndeclaredSlotsOptions: close({})

#NoVueUnusedEmitDeclarationsConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoVueUnusedEmitDeclarationsOptions,
])

#NoVueUnusedEmitDeclarationsOptions: close({})

#NoVueUnusedRefsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoVueUnusedRefsOptions])

#NoVueUnusedRefsOptions: close({})

#NoVueUselessTemplateAttributesConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoVueUselessTemplateAttributesOptions,
])

#NoVueUselessTemplateAttributesOptions: close({})

#NoVueUselessVBindConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoVueUselessVBindOptions])

#NoVueUselessVBindOptions: close({
	// Doesn't report a `v-bind` directive whose value contains a comment, such
	// as `:id="'foo' /* note */"`. Disabled by default.
	ignoreComments?: null | bool

	// Doesn't report a `v-bind` directive whose string contains an escape
	// sequence for a special character, such as `:title="'Line 1\nLine 2'"`.
	// Disabled by default.
	ignoreStringEscapes?: null | bool
})

#NoVueVForTemplateKeyOnChildConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoVueVForTemplateKeyOnChildOptions,
])

#NoVueVForTemplateKeyOnChildOptions: close({})

#NoVueVHtmlConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoVueVHtmlOptions])

#NoVueVHtmlOptions: close({})

#NoVueVIfWithVForConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoVueVIfWithVForOptions])

#NoVueVIfWithVForOptions: close({})

#NoVueVOnNumberValuesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoVueVOnNumberValuesOptions])

#NoVueVOnNumberValuesOptions: close({})

#NoVueVTextConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoVueVTextOptions])

#NoVueVTextOptions: close({})

#NoVueVTextVHtmlOnComponentConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoVueVTextVHtmlOnComponentOptions,
])

#NoVueVTextVHtmlOnComponentOptions: close({})

#NoVueWatchAfterAwaitConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoVueWatchAfterAwaitOptions])

#NoVueWatchAfterAwaitOptions: close({})

#NoWithConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoWithOptions])

#NoWithOptions: close({})

#NoXorAsExponentiationConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoXorAsExponentiationOptions])

#NoXorAsExponentiationOptions: close({})

#NoYamlBooleanKeysConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoYamlBooleanKeysOptions])

#NoYamlBooleanKeysOptions: close({})

#NoYamlEmptyMapKeysConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoYamlEmptyMapKeysOptions])

#NoYamlEmptyMapKeysOptions: close({})

#NoYamlEmptyMapValuesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoYamlEmptyMapValuesOptions])

#NoYamlEmptyMapValuesOptions: close({})

#NoYamlEmptySequenceEntriesConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithNoYamlEmptySequenceEntriesOptions,
])

#NoYamlEmptySequenceEntriesOptions: close({})

#NoYodaExpressionConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoYodaExpressionOptions])

#NoYodaExpressionOptions: close({})

#NoZeroFractionsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoZeroFractionsOptions])

#NoZeroFractionsOptions: close({})

#NoZeroLengthUnitConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithNoZeroLengthUnitOptions])

#NoZeroLengthUnitOptions: close({})

#NormalizationForm: matchN(1, ["NFC", "NFD", "NFKC", "NFKD"])

// Matches case-sensitive paths with `/` separators. Supports `*` within a path segment,
// segment-only `**`, brace alternatives such as `{js,ts}`, backslash escaping, and leading `!` or
// `!!` negation. Does not support `?`, character classes, nested brace alternatives, partial
// globstars, or consecutive globstars. Leading `./` sequences are removed before parsing.
#NormalizedGlob: string

#NumericLiteralSeparatorOptions: close({
	// Number of digits between separators.
	groupLength?: null | int & <=255 & >=1

	// Minimum number of digits required before adding separators.
	minimumDigits?: null | int & <=255 & >=0
})

// Configures all rules in one lint group.
#Nursery: close({
	// Disallow bitwise operators where a logical operator was likely intended.
	// See https://biomejs.dev/linter/rules/no-accidental-bitwise-operators
	noAccidentalBitwiseOperators?: matchN(>=1, [#NoAccidentalBitwiseOperatorsConfiguration, null])

	// Disallow the use of arguments.caller and arguments.callee.
	// See https://biomejs.dev/linter/rules/no-arguments-caller-or-callee
	noArgumentsCallerOrCallee?: matchN(>=1, [#NoArgumentsCallerOrCalleeConfiguration, null])

	// Disallow the forEach() method in favor of for...of loops.
	// See https://biomejs.dev/linter/rules/no-array-for-each
	noArrayForEach?: matchN(>=1, [#NoArrayForEachConfiguration, null])

	// Disallow calling array methods on the arguments object.
	// See https://biomejs.dev/linter/rules/no-array-methods-on-arguments
	noArrayMethodsOnArguments?: matchN(>=1, [#NoArrayMethodsOnArgumentsConfiguration, null])

	// Disallow sorting an array only to read its smallest or largest value.
	// See https://biomejs.dev/linter/rules/no-array-sort-for-min-max
	noArraySortForMinMax?: matchN(>=1, [#NoArraySortForMinMaxConfiguration, null])

	// Disallow conflicting content sources on Astro elements.
	// See https://biomejs.dev/linter/rules/no-astro-conflicting-set-directives
	noAstroConflictingSetDirectives?: matchN(>=1, [#NoAstroConflictingSetDirectivesConfiguration, null])

	// Disallow the use of Astro's set:html directive.
	// See https://biomejs.dev/linter/rules/no-astro-set-html-directive
	noAstroSetHtmlDirective?: matchN(>=1, [#NoAstroSetHtmlDirectiveConfiguration, null])

	// Disallow async functions as .finally() callbacks.
	// See https://biomejs.dev/linter/rules/no-async-promise-finally
	noAsyncPromiseFinally?: matchN(>=1, [#NoAsyncPromiseFinallyConfiguration, null])

	// Disallow using await inside the array passed to Promise.all(),
	// Promise.allSettled(), Promise.any(), or Promise.race().
	// See https://biomejs.dev/linter/rules/no-await-in-promise-methods
	noAwaitInPromiseMethods?: matchN(>=1, [#NoAwaitInPromiseMethodsConfiguration, null])

	// Require stringification to avoid values that only use the default object representation.
	// See https://biomejs.dev/linter/rules/no-base-to-string
	noBaseToString?: matchN(>=1, [#NoBaseToStringConfiguration, null])

	// Disallow sort comparators that return a boolean.
	// See https://biomejs.dev/linter/rules/no-boolean-sort-comparator
	noBooleanSortComparator?: matchN(>=1, [#NoBooleanSortComparatorConfiguration, null])

	// Disallow the deprecated Buffer() constructor in Node.js.
	// See https://biomejs.dev/linter/rules/no-buffer-constructor
	noBufferConstructor?: matchN(>=1, [#NoBufferConstructorConfiguration, null])

	// Forbid the use of Bun builtin modules.
	// See https://biomejs.dev/linter/rules/no-bun-modules
	noBunModules?: matchN(>=1, [#NoBunModulesConfiguration, null])

	// Disallow chaining comparisons, as in a \< b \< c.
	// See https://biomejs.dev/linter/rules/no-chained-comparison
	noChainedComparison?: matchN(>=1, [#NoChainedComparisonConfiguration, null])

	// Disallow splice() and toSpliced() calls that are harder to read than the operation they perform.
	// See https://biomejs.dev/linter/rules/no-confusing-array-splice
	noConfusingArraySplice?: matchN(>=1, [#NoConfusingArraySpliceConfiguration, null])

	// Disallow leading and trailing spaces in console method arguments.
	// See https://biomejs.dev/linter/rules/no-console-spaces
	noConsoleSpaces?: matchN(>=1, [#NoConsoleSpacesConfiguration, null])

	// Disallow conditions that are always true, can never be true, or contain a check with no effect.
	// See https://biomejs.dev/linter/rules/no-constant-comparisons
	noConstantComparisons?: matchN(>=1, [#NoConstantComparisonsConfiguration, null])

	// Disallow names that start or end with an underscore.
	// See https://biomejs.dev/linter/rules/no-dangling-underscore
	noDanglingUnderscore?: matchN(>=1, [#NoDanglingUnderscoreConfiguration, null])

	// Discourages the disabled attribute on form controls and on elements that act as buttons.
	// See https://biomejs.dev/linter/rules/no-disabled-attribute
	noDisabledAttribute?: matchN(>=1, [#NoDisabledAttributeConfiguration, null])

	// Disallow two comparisons of the same values that can be combined into one.
	// See https://biomejs.dev/linter/rules/no-double-comparison
	noDoubleComparison?: matchN(>=1, [#NoDoubleComparisonConfiguration, null])

	// Disallow using a Drizzle ORM instance inside its own transaction callback.
	// See https://biomejs.dev/linter/rules/no-drizzle-db-object-inside-transaction
	noDrizzleDbObjectInsideTransaction?: matchN(>=1, [#NoDrizzleDbObjectInsideTransactionConfiguration, null])

	// Disallow two keys with the same name inside YAML maps.
	// See https://biomejs.dev/linter/rules/no-duplicate-map-keys
	noDuplicateMapKeys?: matchN(>=1, [#NoDuplicateMapKeysConfiguration, null])

	// Disallow duplicate types in union and intersection types.
	// See https://biomejs.dev/linter/rules/no-duplicate-type-constituents
	noDuplicateTypeConstituents?: matchN(>=1, [#NoDuplicateTypeConstituentsConfiguration, null])

	// Disallow using the delete operator with a property name that is computed at runtime.
	// See https://biomejs.dev/linter/rules/no-dynamic-delete
	noDynamicDelete?: matchN(>=1, [#NoDynamicDeleteConfiguration, null])

	// Disallow require() calls whose module name isn't a fixed string.
	// See https://biomejs.dev/linter/rules/no-dynamic-require
	noDynamicRequire?: matchN(>=1, [#NoDynamicRequireConfiguration, null])

	// Disallow .map() and .filter() calls in the header of for...of loops.
	// See https://biomejs.dev/linter/rules/no-eager-array-methods-in-loops
	noEagerArrayMethodsInLoops?: matchN(>=1, [#NoEagerArrayMethodsInLoopsConfiguration, null])

	// Disallow operations with zero that always result in zero.
	// See https://biomejs.dev/linter/rules/no-erasing-operation
	noErasingOperation?: matchN(>=1, [#NoErasingOperationConfiguration, null])

	// Enforce a maximum depth that blocks can be nested.
	// See https://biomejs.dev/linter/rules/no-excessive-nested-blocks
	noExcessiveNestedBlocks?: matchN(>=1, [#NoExcessiveNestedBlocksConfiguration, null])

	// Limit how complex selectors can be, and disallow chosen parts of selectors.
	// See https://biomejs.dev/linter/rules/no-excessive-selector-complexity
	noExcessiveSelectorComplexity?: matchN(>=1, [#NoExcessiveSelectorComplexityConfiguration, null])

	// Enforce a maximum number of statements allowed in a function.
	// See https://biomejs.dev/linter/rules/no-excessive-statements-per-function
	noExcessiveStatementsPerFunction?: matchN(>=1, [#NoExcessiveStatementsPerFunctionConfiguration, null])

	// Disallow extending the prototype of built-in objects.
	// See https://biomejs.dev/linter/rules/no-extend-native
	noExtendNative?: matchN(>=1, [#NoExtendNativeConfiguration, null])

	// Require Promise-like statements to be handled appropriately.
	// See https://biomejs.dev/linter/rules/no-floating-promises
	noFloatingPromises?: matchN(>=1, [#NoFloatingPromisesConfiguration, null])

	// Disallow the use of eval()-like methods.
	// See https://biomejs.dev/linter/rules/no-implied-eval
	noImpliedEval?: matchN(>=1, [#NoImpliedEvalConfiguration, null])

	// Disallow a request body in fetch() and new Request() when the method is GET or HEAD.
	// See https://biomejs.dev/linter/rules/no-invalid-fetch-options
	noInvalidFetchOptions?: matchN(>=1, [#NoInvalidFetchOptionsConfiguration, null])

	// Disallow invalid accept values on file inputs.
	// See https://biomejs.dev/linter/rules/no-invalid-file-input-accept
	noInvalidFileInputAccept?: matchN(>=1, [#NoInvalidFileInputAcceptConfiguration, null])

	// Checks that the initial-value of an @property rule follows the value format
	// declared by its syntax.
	// See https://biomejs.dev/linter/rules/no-invalid-property-init-value
	noInvalidPropertyInitValue?: matchN(>=1, [#NoInvalidPropertyInitValueConfiguration, null])

	// Disallow passing a newly created function to removeEventListener().
	// See https://biomejs.dev/linter/rules/no-invalid-remove-event-listener
	noInvalidRemoveEventListener?: matchN(>=1, [#NoInvalidRemoveEventListenerConfiguration, null])

	// Disallow this in places where it is undefined.
	// See https://biomejs.dev/linter/rules/no-invalid-this
	noInvalidThis?: matchN(>=1, [#NoInvalidThisConfiguration, null])

	// Disallow specific object properties.
	// See https://biomejs.dev/linter/rules/no-js-restricted-properties
	noJsRestrictedProperties?: matchN(>=1, [#NoJsRestrictedPropertiesConfiguration, null])

	// Disallow unsafe JSON values that may cause interoperability issues.
	// See https://biomejs.dev/linter/rules/no-json-unsafe-values
	noJsonUnsafeValues?: matchN(>=1, [#NoJsonUnsafeValuesConfiguration, null])

	// Disallow reading event.currentTarget after the browser has finished handling the event.
	// See https://biomejs.dev/linter/rules/no-late-current-target-access
	noLateCurrentTargetAccess?: matchN(>=1, [#NoLateCurrentTargetAccessConfiguration, null])

	// Disallow calling preventDefault(), stopPropagation(), or
	// stopImmediatePropagation() after the browser has finished handling the
	// event.
	// See https://biomejs.dev/linter/rules/no-late-event-control
	noLateEventControl?: matchN(>=1, [#NoLateEventControlConfiguration, null])

	// Disallow unexplained numbers as the depth argument of Array.prototype.flat().
	// See https://biomejs.dev/linter/rules/no-magic-array-flat-depth
	noMagicArrayFlatDepth?: matchN(>=1, [#NoMagicArrayFlatDepthConfiguration, null])

	// Disallow spreading objects or arrays in the values returned by map() and flatMap() callbacks.
	// See https://biomejs.dev/linter/rules/no-map-spread
	noMapSpread?: matchN(>=1, [#NoMapSpreadConfiguration, null])

	// Disallow void when it does not discard a call's return value or a thenable.
	// See https://biomejs.dev/linter/rules/no-meaningless-void-operator
	noMeaninglessVoidOperator?: matchN(>=1, [#NoMeaninglessVoidOperatorConfiguration, null])

	// Detect return type annotations that are misleadingly wider than what the
	// implementation actually returns.
	// See https://biomejs.dev/linter/rules/no-misleading-return-type
	noMisleadingReturnType?: matchN(>=1, [#NoMisleadingReturnTypeConfiguration, null])

	// Disallow checking a map for one key and then using a different key.
	// See https://biomejs.dev/linter/rules/no-mismatched-map-key
	noMismatchedMapKey?: matchN(>=1, [#NoMismatchedMapKeyConfiguration, null])

	// Require \<li> elements with an HTML element parent to be children of \<ul>, \<ol>, or \<menu>.
	// See https://biomejs.dev/linter/rules/no-misplaced-list-elements
	noMisplacedListElements?: matchN(>=1, [#NoMisplacedListElementsConfiguration, null])

	// Disallow Sass variables and function calls in custom property values without #{} interpolation.
	// See https://biomejs.dev/linter/rules/no-missing-scss-interpolation
	noMissingScssInterpolation?: matchN(>=1, [#NoMissingScssInterpolationConfiguration, null])

	// Disallow creating an error with new without throwing it.
	// See https://biomejs.dev/linter/rules/no-missing-throw
	noMissingThrow?: matchN(>=1, [#NoMissingThrowConfiguration, null])

	// Disallow Promises to be used in places where they are almost certainly a mistake.
	// See https://biomejs.dev/linter/rules/no-misused-promises
	noMisusedPromises?: matchN(>=1, [#NoMisusedPromisesConfiguration, null])

	// Disallow spreading values in ways that can cause unexpected results.
	// See https://biomejs.dev/linter/rules/no-misused-spread
	noMisusedSpread?: matchN(>=1, [#NoMisusedSpreadConfiguration, null])

	// Disallow negating the result of Array#some() or Array#every().
	// See https://biomejs.dev/linter/rules/no-negated-array-predicate
	noNegatedArrayPredicate?: matchN(>=1, [#NoNegatedArrayPredicateConfiguration, null])

	// Disallow negated expressions on the left side of an equality check.
	// See https://biomejs.dev/linter/rules/no-negation-in-equality-check
	noNegationInEqualityCheck?: matchN(>=1, [#NoNegationInEqualityCheckConfiguration, null])

	// Disallow switch statements inside other switch statements.
	// See https://biomejs.dev/linter/rules/no-nested-switch
	noNestedSwitch?: matchN(>=1, [#NoNestedSwitchConfiguration, null])

	// Disallow template literals inside other template literals.
	// See https://biomejs.dev/linter/rules/no-nested-template-literals
	noNestedTemplateLiterals?: matchN(>=1, [#NoNestedTemplateLiteralsConfiguration, null])

	// Disallow new Array() with a single argument.
	// See https://biomejs.dev/linter/rules/no-new-array
	noNewArray?: matchN(>=1, [#NoNewArrayConfiguration, null])

	// Disallow calling require with the new operator.
	// See https://biomejs.dev/linter/rules/no-new-require
	noNewRequire?: matchN(>=1, [#NoNewRequireConfiguration, null])

	// Disallow disabling zoom with user-scalable=no in the \<meta name="viewport"> element.
	// See https://biomejs.dev/linter/rules/no-non-scalable-viewport
	noNonScalableViewport?: matchN(>=1, [#NoNonScalableViewportConfiguration, null])

	// Disallow the use of the null literal.
	// See https://biomejs.dev/linter/rules/no-null
	noNull?: matchN(>=1, [#NoNullConfiguration, null])

	// Disallow number method arguments that are outside the range the method accepts.
	// See https://biomejs.dev/linter/rules/no-number-argument-out-of-range
	noNumberArgumentOutOfRange?: matchN(>=1, [#NoNumberArgumentOutOfRangeConfiguration, null])

	// Disallow calling Object without arguments to create an empty object.
	// See https://biomejs.dev/linter/rules/no-object-constructor
	noObjectConstructor?: matchN(>=1, [#NoObjectConstructorConfiguration, null])

	// Disallow comparing a value with an empty object {} or an empty array \[].
	// See https://biomejs.dev/linter/rules/no-object-literal-comparison
	noObjectLiteralComparison?: matchN(>=1, [#NoObjectLiteralComparisonConfiguration, null])

	// Disallow obsolete attributes on HTML elements.
	// See https://biomejs.dev/linter/rules/no-obsolete-attributes
	noObsoleteAttributes?: matchN(>=1, [#NoObsoleteAttributesConfiguration, null])

	// Disallow obsolete HTML elements.
	// See https://biomejs.dev/linter/rules/no-obsolete-tags
	noObsoleteTags?: matchN(>=1, [#NoObsoleteTagsConfiguration, null])

	// Disallow numbers written with an extra leading zero.
	// See https://biomejs.dev/linter/rules/no-octal
	noOctal?: matchN(>=1, [#NoOctalConfiguration, null])

	// Disallow building file paths and URLs by joining strings to __dirname,
	// __filename, or import.meta values.
	// See https://biomejs.dev/linter/rules/no-path-concat
	noPathConcat?: matchN(>=1, [#NoPathConcatConfiguration, null])

	// Disallow selecting Playwright elements by position with first(), last(), and nth().
	// See https://biomejs.dev/linter/rules/no-playwright-nth-methods
	noPlaywrightNthMethods?: matchN(>=1, [#NoPlaywrightNthMethodsConfiguration, null])

	// Disallow using variables from outside the function passed to page.evaluate()
	// and page.addInitScript().
	// See https://biomejs.dev/linter/rules/no-playwright-unsafe-references
	noPlaywrightUnsafeReferences?: matchN(>=1, [#NoPlaywrightUnsafeReferencesConfiguration, null])

	// Disallow the use of process.exit().
	// See https://biomejs.dev/linter/rules/no-process-exit
	noProcessExit?: matchN(>=1, [#NoProcessExitConfiguration, null])

	// Disallow returning values from the function passed to new Promise().
	// See https://biomejs.dev/linter/rules/no-promise-executor-return
	noPromiseExecutorReturn?: matchN(>=1, [#NoPromiseExecutorReturnConfiguration, null])

	// Disallow pseudo-elements inside :is(), :where(), :not() and :has().
	// See https://biomejs.dev/linter/rules/no-pseudo-element-in-functional-pseudo-class
	noPseudoElementInFunctionalPseudoClass?: matchN(>=1, [#NoPseudoElementInFunctionalPseudoClassConfiguration, null])

	// Disallow mutating this.state directly in React class components.
	// See https://biomejs.dev/linter/rules/no-react-direct-state-mutation
	noReactDirectStateMutation?: matchN(>=1, [#NoReactDirectStateMutationConfiguration, null])

	// Disallow array, object, and function values as default props in React components.
	// See https://biomejs.dev/linter/rules/no-react-object-type-as-default-prop
	noReactObjectTypeAsDefaultProp?: matchN(>=1, [#NoReactObjectTypeAsDefaultPropConfiguration, null])

	// Disallow members of union and intersection types that have no effect.
	// See https://biomejs.dev/linter/rules/no-redundant-type-constituents
	noRedundantTypeConstituents?: matchN(>=1, [#NoRedundantTypeConstituentsConfiguration, null])

	// Disallow dependencies that are known to have better alternatives.
	// See https://biomejs.dev/linter/rules/no-restricted-dependencies
	noRestrictedDependencies?: matchN(>=1, [#NoRestrictedDependenciesConfiguration, null])

	// Disallow using the return value of Array.prototype.push() and Array.prototype.unshift().
	// See https://biomejs.dev/linter/rules/no-return-array-push
	noReturnArrayPush?: matchN(>=1, [#NoReturnArrayPushConfiguration, null])

	// Disallow return statements in Promise.prototype.finally() callbacks.
	// See https://biomejs.dev/linter/rules/no-return-in-finally
	noReturnInFinally?: matchN(>=1, [#NoReturnInFinallyConfiguration, null])

	// Disallow comparing values to null in Sass @if conditions.
	// See https://biomejs.dev/linter/rules/no-scss-null-comparison
	noScssNullComparison?: matchN(>=1, [#NoScssNullComparisonConfiguration, null])

	// Forbid a module from importing itself.
	// See https://biomejs.dev/linter/rules/no-self-import
	noSelfImport?: matchN(>=1, [#NoSelfImportConfiguration, null])

	// Disallow nesting a cascade layer inside a layer with the same name.
	// See https://biomejs.dev/linter/rules/no-self-nested-layer
	noSelfNestedLayer?: matchN(>=1, [#NoSelfNestedLayerConfiguration, null])

	// Disallow the same code at the start or end of every branch of an if statement.
	// See https://biomejs.dev/linter/rules/no-shared-branch-code
	noSharedBranchCode?: matchN(>=1, [#NoSharedBranchCodeConfiguration, null])

	// Disallow animation and transition times that are shorter than a configured minimum.
	// See https://biomejs.dev/linter/rules/no-short-time-values
	noShortTimeValues?: matchN(>=1, [#NoShortTimeValuesConfiguration, null])

	// Disallow passing an array with a single element to Promise.all(),
	// Promise.any(), or Promise.race().
	// See https://biomejs.dev/linter/rules/no-single-promise-in-promise-methods
	noSinglePromiseInPromiseMethods?: matchN(>=1, [#NoSinglePromiseInPromiseMethodsConfiguration, null])

	// Disallow subtracting two values only to compare the result with 0.
	// See https://biomejs.dev/linter/rules/no-subtraction-comparison
	noSubtractionComparison?: matchN(>=1, [#NoSubtractionComparisonConfiguration, null])

	// Disallow addEventListener in Svelte files.
	// See https://biomejs.dev/linter/rules/no-svelte-add-event-listener
	noSvelteAddEventListener?: matchN(>=1, [#NoSvelteAddEventListenerConfiguration, null])

	// Disallow passing async functions to Svelte stores.
	// See https://biomejs.dev/linter/rules/no-svelte-async-store
	noSvelteAsyncStore?: matchN(>=1, [#NoSvelteAsyncStoreConfiguration, null])

	// Disallow the use of Svelte's {@debug} tag.
	// See https://biomejs.dev/linter/rules/no-svelte-at-debug-tags
	noSvelteAtDebugTags?: matchN(>=1, [#NoSvelteAtDebugTagsConfiguration, null])

	// Disallow the use of Svelte's {@html} tag.
	// See https://biomejs.dev/linter/rules/no-svelte-at-html-tags
	noSvelteAtHtmlTags?: matchN(>=1, [#NoSvelteAtHtmlTagsConfiguration, null])

	// Disallow bind:value on checkbox and radio inputs.
	// See https://biomejs.dev/linter/rules/no-svelte-bind-value-on-checkable-inputs
	noSvelteBindValueOnCheckableInputs?: matchN(>=1, [#NoSvelteBindValueOnCheckableInputsConfiguration, null])

	// Disallow Svelte's class: directive.
	// See https://biomejs.dev/linter/rules/no-svelte-class-directive
	noSvelteClassDirective?: matchN(>=1, [#NoSvelteClassDirectiveConfiguration, null])

	// Disallow declaring Svelte component props with export let.
	// See https://biomejs.dev/linter/rules/no-svelte-export-let
	noSvelteExportLet?: matchN(>=1, [#NoSvelteExportLetConfiguration, null])

	// Disallow ignoring the function returned by a store's subscribe() method.
	// See https://biomejs.dev/linter/rules/no-svelte-ignored-unsubscribe
	noSvelteIgnoredUnsubscribe?: matchN(>=1, [#NoSvelteIgnoredUnsubscribeConfiguration, null])

	// Disallow the use of the $inspect rune.
	// See https://biomejs.dev/linter/rules/no-svelte-inspect
	noSvelteInspect?: matchN(>=1, [#NoSvelteInspectConfiguration, null])

	// Disallow importing from svelte/internal.
	// See https://biomejs.dev/linter/rules/no-svelte-internal
	noSvelteInternal?: matchN(>=1, [#NoSvelteInternalConfiguration, null])

	// Disallow legacy Svelte {@const} tags.
	// See https://biomejs.dev/linter/rules/no-svelte-legacy-const
	noSvelteLegacyConst?: matchN(>=1, [#NoSvelteLegacyConstConfiguration, null])

	// Disallow objects, arrays, functions, and classes in Svelte text mustaches.
	// See https://biomejs.dev/linter/rules/no-svelte-object-in-text-mustaches
	noSvelteObjectInTextMustaches?: matchN(>=1, [#NoSvelteObjectInTextMustachesConfiguration, null])

	// Disallow unnecessary $state wrapping of reactive classes.
	// See https://biomejs.dev/linter/rules/no-svelte-unnecessary-state-wrap
	noSvelteUnnecessaryStateWrap?: matchN(>=1, [#NoSvelteUnnecessaryStateWrapConfiguration, null])

	// Disallow $derived.by() when $derived() is sufficient.
	// See https://biomejs.dev/linter/rules/no-svelte-useless-derived-by
	noSvelteUselessDerivedBy?: matchN(>=1, [#NoSvelteUselessDerivedByConfiguration, null])

	// Disallow calling synchronous methods, such as fs.readFileSync().
	// See https://biomejs.dev/linter/rules/no-sync-methods
	noSyncMethods?: matchN(>=1, [#NoSyncMethodsConfiguration, null])

	// Disallow arbitrary values in Tailwind CSS utility classes.
	// See https://biomejs.dev/linter/rules/no-tailwind-arbitrary-value
	noTailwindArbitraryValue?: matchN(>=1, [#NoTailwindArbitraryValueConfiguration, null])

	// Disallow Tailwind CSS utility classes that Tailwind CSS only keeps for backward compatibility.
	// See https://biomejs.dev/linter/rules/no-tailwind-legacy-utilities
	noTailwindLegacyUtilities?: matchN(>=1, [#NoTailwindLegacyUtilitiesConfiguration, null])

	// Disallow Tailwind CSS utility classes that use raw palette colors.
	// See https://biomejs.dev/linter/rules/no-tailwind-raw-colors
	noTailwindRawColors?: matchN(>=1, [#NoTailwindRawColorsConfiguration, null])

	// Disallow Tailwind CSS classes and variants that your project doesn't allow.
	// See https://biomejs.dev/linter/rules/no-tailwind-restricted-classes
	noTailwindRestrictedClasses?: matchN(>=1, [#NoTailwindRestrictedClassesConfiguration, null])

	// Disallow Tailwind utilities that override the appearance of components.
	// See https://biomejs.dev/linter/rules/no-tailwind-restyled-components
	noTailwindRestyledComponents?: matchN(>=1, [#NoTailwindRestyledComponentsConfiguration, null])

	// Disallow rest destructuring and object spread on TanStack Query results.
	// See https://biomejs.dev/linter/rules/no-tanstack-query-rest-destructuring
	noTanstackQueryRestDestructuring?: matchN(>=1, [#NoTanstackQueryRestDestructuringConfiguration, null])

	// Disallow TanStack Query functions that don't return any data.
	// See https://biomejs.dev/linter/rules/no-tanstack-query-void-query-fn
	noTanstackQueryVoidQueryFn?: matchN(>=1, [#NoTanstackQueryVoidQueryFnConfiguration, null])

	// Disallow this outside of classes.
	// See https://biomejs.dev/linter/rules/no-this-outside-of-class
	noThisOutsideOfClass?: matchN(>=1, [#NoThisOutsideOfClassConfiguration, null])

	// Disallow triple-slash reference comments that can be replaced by imports.
	// See https://biomejs.dev/linter/rules/no-triple-slash-reference
	noTripleSlashReference?: matchN(>=1, [#NoTripleSlashReferenceConfiguration, null])

	// Reports CSS class names in HTML class attributes that are not defined in any
	// \<style> block or linked stylesheet available to the file.
	// See https://biomejs.dev/linter/rules/no-undeclared-classes
	noUndeclaredClasses?: matchN(>=1, [#NoUndeclaredClassesConfiguration, null])

	// Disallow undeclared CSS custom properties in inline styles.
	// See https://biomejs.dev/linter/rules/no-undeclared-custom-properties
	noUndeclaredCustomProperties?: matchN(>=1, [#NoUndeclaredCustomPropertiesConfiguration, null])

	// Disallow array methods with callbacks on arrays that only have empty slots.
	// See https://biomejs.dev/linter/rules/no-uninvoked-array-callback
	noUninvokedArrayCallback?: matchN(>=1, [#NoUninvokedArrayCallbackConfiguration, null])

	// Disallow loop conditions whose variables are never modified in the loop.
	// See https://biomejs.dev/linter/rules/no-unmodified-loop-condition
	noUnmodifiedLoopCondition?: matchN(>=1, [#NoUnmodifiedLoopConditionConfiguration, null])

	// Disallow trim() before startsWith() or endsWith() when only one side of the string matters.
	// See https://biomejs.dev/linter/rules/no-unnecessary-string-trim
	noUnnecessaryStringTrim?: matchN(>=1, [#NoUnnecessaryStringTrimConfiguration, null])

	// Disallow complex expressions as the value that a for...of loop goes through.
	// See https://biomejs.dev/linter/rules/no-unreadable-for-of-expression
	noUnreadableForOfExpression?: matchN(>=1, [#NoUnreadableForOfExpressionConfiguration, null])

	// Disallow immediately called arrow functions whose body is wrapped in parentheses.
	// See https://biomejs.dev/linter/rules/no-unreadable-iife
	noUnreadableIife?: matchN(>=1, [#NoUnreadableIifeConfiguration, null])

	// Disallow default imports from modules that have no default export.
	// See https://biomejs.dev/linter/rules/no-unresolved-default-import
	noUnresolvedDefaultImport?: matchN(>=1, [#NoUnresolvedDefaultImportConfiguration, null])

	// Disallow allow-scripts together with allow-same-origin in an iframe sandbox.
	// See https://biomejs.dev/linter/rules/no-unsafe-iframe-sandbox
	noUnsafeIframeSandbox?: matchN(>=1, [#NoUnsafeIframeSandboxConfiguration, null])

	// Disallow + operations with operands that are known to be unsafe.
	// See https://biomejs.dev/linter/rules/no-unsafe-plus-operands
	noUnsafePlusOperands?: matchN(>=1, [#NoUnsafePlusOperandsConfiguration, null])

	// Disallow returning a value typed as any from a function.
	// See https://biomejs.dev/linter/rules/no-unsafe-return
	noUnsafeReturn?: matchN(>=1, [#NoUnsafeReturnConfiguration, null])

	// Disallow TypeScript type assertions other than const assertions.
	// See https://biomejs.dev/linter/rules/no-unsafe-type-assertion
	noUnsafeTypeAssertion?: matchN(>=1, [#NoUnsafeTypeAssertionConfiguration, null])

	// Require the operand of unary - to be a number or a bigint.
	// See https://biomejs.dev/linter/rules/no-unsafe-unary-minus
	noUnsafeUnaryMinus?: matchN(>=1, [#NoUnsafeUnaryMinusConfiguration, null])

	// Reports CSS class selectors that are never referenced in any JSX or HTML file.
	// See https://biomejs.dev/linter/rules/no-unused-classes
	noUnusedClasses?: matchN(>=1, [#NoUnusedClassesConfiguration, null])

	// Disallow assignments whose value is never read.
	// See https://biomejs.dev/linter/rules/no-useless-assignment
	noUselessAssignment?: matchN(>=1, [#NoUselessAssignmentConfiguration, null])

	// Disallow await on values that are never promises.
	// See https://biomejs.dev/linter/rules/no-useless-await
	noUselessAwait?: matchN(>=1, [#NoUselessAwaitConfiguration, null])

	// Disallow unnecessary .call() and .apply().
	// See https://biomejs.dev/linter/rules/no-useless-call
	noUselessCall?: matchN(>=1, [#NoUselessCallConfiguration, null])

	// Disallow calling .getTime() on a date before passing it to the Date constructor.
	// See https://biomejs.dev/linter/rules/no-useless-date-get-time
	noUselessDateGetTime?: matchN(>=1, [#NoUselessDateGetTimeConfiguration, null])

	// Disallow empty object fallbacks when spreading a value into an object.
	// See https://biomejs.dev/linter/rules/no-useless-fallback-in-spread
	noUselessFallbackInSpread?: matchN(>=1, [#NoUselessFallbackInSpreadConfiguration, null])

	// Disallow checking the length of an array when the result doesn't depend on it.
	// See https://biomejs.dev/linter/rules/no-useless-length-check
	noUselessLengthCheck?: matchN(>=1, [#NoUselessLengthCheckConfiguration, null])

	// Disallow assigning a parameter property to itself in the constructor.
	// See https://biomejs.dev/linter/rules/no-useless-parameter-property-assignment
	noUselessParameterPropertyAssignment?: matchN(>=1, [#NoUselessParameterPropertyAssignmentConfiguration, null])

	// Disallow unnecessary namespace and enum qualifiers.
	// See https://biomejs.dev/linter/rules/no-useless-qualifier
	noUselessQualifier?: matchN(>=1, [#NoUselessQualifierConfiguration, null])

	// Disallow functions that return a call to themselves when a loop can do the same work.
	// See https://biomejs.dev/linter/rules/no-useless-recursion
	noUselessRecursion?: matchN(>=1, [#NoUselessRecursionConfiguration, null])

	// Disallow splice() calls that have a simpler alternative.
	// See https://biomejs.dev/linter/rules/no-useless-splice
	noUselessSplice?: matchN(>=1, [#NoUselessSpliceConfiguration, null])

	// Disallow spread syntax that has no effect.
	// See https://biomejs.dev/linter/rules/no-useless-spread
	noUselessSpread?: matchN(>=1, [#NoUselessSpreadConfiguration, null])

	// Disallow type assertions that don't change the type of an expression.
	// See https://biomejs.dev/linter/rules/no-useless-type-assertion
	noUselessTypeAssertion?: matchN(>=1, [#NoUselessTypeAssertionConfiguration, null])

	// Disallow type conversions that do not change the type of an expression.
	// See https://biomejs.dev/linter/rules/no-useless-type-conversion
	noUselessTypeConversion?: matchN(>=1, [#NoUselessTypeConversionConfiguration, null])

	// Disallow asynchronous code in Vue computed properties.
	// See https://biomejs.dev/linter/rules/no-vue-async-computed
	noVueAsyncComputed?: matchN(>=1, [#NoVueAsyncComputedConfiguration, null])

	// Disallow default values for Boolean props in Vue components.
	// See https://biomejs.dev/linter/rules/no-vue-boolean-default
	noVueBooleanDefault?: matchN(>=1, [#NoVueBooleanDefaultConfiguration, null])

	// Disallow content inside elements whose content is replaced by v-html or v-text.
	// See https://biomejs.dev/linter/rules/no-vue-child-content
	noVueChildContent?: matchN(>=1, [#NoVueChildContentConfiguration, null])

	// Disallow using computed properties inside the data function of a Vue component.
	// See https://biomejs.dev/linter/rules/no-vue-computed-properties-in-data
	noVueComputedPropertiesInData?: matchN(>=1, [#NoVueComputedPropertiesInDataConfiguration, null])

	// Disallow default values in Vue's defineModel().
	// See https://biomejs.dev/linter/rules/no-vue-define-model-default
	noVueDefineModelDefault?: matchN(>=1, [#NoVueDefineModelDefaultConfiguration, null])

	// Disallow the deprecated Vue.config.keyCodes option.
	// See https://biomejs.dev/linter/rules/no-vue-deprecated-config-key-codes
	noVueDeprecatedConfigKeyCodes?: matchN(>=1, [#NoVueDeprecatedConfigKeyCodesConfiguration, null])

	// Disallow the $set and $delete functions that Vue 3 removed.
	// See https://biomejs.dev/linter/rules/no-vue-deprecated-delete-set
	noVueDeprecatedDeleteSet?: matchN(>=1, [#NoVueDeprecatedDeleteSetConfiguration, null])

	// Disallow the deprecated destroyed and beforeDestroy lifecycle hooks in Vue components.
	// See https://biomejs.dev/linter/rules/no-vue-deprecated-destroyed-lifecycle
	noVueDeprecatedDestroyedLifecycle?: matchN(>=1, [#NoVueDeprecatedDestroyedLifecycleConfiguration, null])

	// Disallow the Vue $on, $off, and $once instance methods.
	// See https://biomejs.dev/linter/rules/no-vue-deprecated-events-api
	noVueDeprecatedEventsApi?: matchN(>=1, [#NoVueDeprecatedEventsApiConfiguration, null])

	// Disallow the filter syntax that Vue 3 removed.
	// See https://biomejs.dev/linter/rules/no-vue-deprecated-filter
	noVueDeprecatedFilter?: matchN(>=1, [#NoVueDeprecatedFilterConfiguration, null])

	// Disallow the deprecated functional attribute on the \<template> of a Vue component.
	// See https://biomejs.dev/linter/rules/no-vue-deprecated-functional-template
	noVueDeprecatedFunctionalTemplate?: matchN(>=1, [#NoVueDeprecatedFunctionalTemplateConfiguration, null])

	// Disallow the is attribute on HTML elements in Vue templates.
	// See https://biomejs.dev/linter/rules/no-vue-deprecated-html-element-is
	noVueDeprecatedHtmlElementIs?: matchN(>=1, [#NoVueDeprecatedHtmlElementIsConfiguration, null])

	// Disallow the inline-template attribute on Vue components.
	// See https://biomejs.dev/linter/rules/no-vue-deprecated-inline-template
	noVueDeprecatedInlineTemplate?: matchN(>=1, [#NoVueDeprecatedInlineTemplateConfiguration, null])

	// Disallow the deprecated Vue $listeners API.
	// See https://biomejs.dev/linter/rules/no-vue-deprecated-listeners
	noVueDeprecatedListeners?: matchN(>=1, [#NoVueDeprecatedListenersConfiguration, null])

	// Disallow the deprecated model option in Vue components.
	// See https://biomejs.dev/linter/rules/no-vue-deprecated-model-definition
	noVueDeprecatedModelDefinition?: matchN(>=1, [#NoVueDeprecatedModelDefinitionConfiguration, null])

	// Disallow this in the default value function of a Vue prop.
	// See https://biomejs.dev/linter/rules/no-vue-deprecated-props-default-this
	noVueDeprecatedPropsDefaultThis?: matchN(>=1, [#NoVueDeprecatedPropsDefaultThisConfiguration, null])

	// Disallow the tag prop on RouterLink.
	// See https://biomejs.dev/linter/rules/no-vue-deprecated-router-link-tag-prop
	noVueDeprecatedRouterLinkTagProp?: matchN(>=1, [#NoVueDeprecatedRouterLinkTagPropConfiguration, null])

	// Disallow the scope attribute on \<template> elements in Vue templates.
	// See https://biomejs.dev/linter/rules/no-vue-deprecated-scope-attribute
	noVueDeprecatedScopeAttribute?: matchN(>=1, [#NoVueDeprecatedScopeAttributeConfiguration, null])

	// Disallow the deprecated Vue $scopedSlots API.
	// See https://biomejs.dev/linter/rules/no-vue-deprecated-scoped-slots
	noVueDeprecatedScopedSlots?: matchN(>=1, [#NoVueDeprecatedScopedSlotsConfiguration, null])

	// Disallow the deprecated slot attribute in Vue templates.
	// See https://biomejs.dev/linter/rules/no-vue-deprecated-slot-attribute
	noVueDeprecatedSlotAttribute?: matchN(>=1, [#NoVueDeprecatedSlotAttributeConfiguration, null])

	// Disallow the deprecated slot-scope attribute in Vue templates.
	// See https://biomejs.dev/linter/rules/no-vue-deprecated-slot-scope
	noVueDeprecatedSlotScope?: matchN(>=1, [#NoVueDeprecatedSlotScopeConfiguration, null])

	// Disallow the .sync modifier on Vue v-bind directives.
	// See https://biomejs.dev/linter/rules/no-vue-deprecated-v-bind-sync
	noVueDeprecatedVBindSync?: matchN(>=1, [#NoVueDeprecatedVBindSyncConfiguration, null])

	// Disallow the deprecated Vue v-is directive.
	// See https://biomejs.dev/linter/rules/no-vue-deprecated-v-is
	noVueDeprecatedVIs?: matchN(>=1, [#NoVueDeprecatedVIsConfiguration, null])

	// Disallow the .native modifier on Vue's v-on directive.
	// See https://biomejs.dev/linter/rules/no-vue-deprecated-v-on-native-modifier
	noVueDeprecatedVOnNativeModifier?: matchN(>=1, [#NoVueDeprecatedVOnNativeModifierConfiguration, null])

	// Limit the number of props a Vue component can declare.
	// See https://biomejs.dev/linter/rules/no-vue-excessive-props
	noVueExcessiveProps?: matchN(>=1, [#NoVueExcessivePropsConfiguration, null])

	// Disallow export in \<script setup>.
	// See https://biomejs.dev/linter/rules/no-vue-export-in-script-setup
	noVueExportInScriptSetup?: matchN(>=1, [#NoVueExportInScriptSetupConfiguration, null])

	// Disallow calling expose() or defineExpose() after an await in setup().
	// See https://biomejs.dev/linter/rules/no-vue-expose-after-await
	noVueExposeAfterAwait?: matchN(>=1, [#NoVueExposeAfterAwaitConfiguration, null])

	// Disallow registering Vue lifecycle hooks after an await in setup().
	// See https://biomejs.dev/linter/rules/no-vue-lifecycle-after-await
	noVueLifecycleAfterAwait?: matchN(>=1, [#NoVueLifecycleAfterAwaitConfiguration, null])

	// Disallow \<template> elements in a Vue template that don't use v-if,
	// v-else-if, v-else, v-for, or v-slot.
	// See https://biomejs.dev/linter/rules/no-vue-lone-template
	noVueLoneTemplate?: matchN(>=1, [#NoVueLoneTemplateConfiguration, null])

	// Disallow the mixins option in Vue components.
	// See https://biomejs.dev/linter/rules/no-vue-mixin
	noVueMixin?: matchN(>=1, [#NoVueMixinConfiguration, null])

	// Disallow more than one object in an array passed to :class.
	// See https://biomejs.dev/linter/rules/no-vue-multiple-objects-in-class
	noVueMultipleObjectsInClass?: matchN(>=1, [#NoVueMultipleObjectsInClassConfiguration, null])

	// Disallow passing more than one argument to a Vue slot.
	// See https://biomejs.dev/linter/rules/no-vue-multiple-slot-args
	noVueMultipleSlotArgs?: matchN(>=1, [#NoVueMultipleSlotArgsConfiguration, null])

	// Disallow changing the props of a Vue component.
	// See https://biomejs.dev/linter/rules/no-vue-mutating-props
	noVueMutatingProps?: matchN(>=1, [#NoVueMutatingPropsConfiguration, null])

	// Disallow reading the value of a Vue ref in a place where the read runs only once.
	// See https://biomejs.dev/linter/rules/no-vue-ref-object-reactivity-loss
	noVueRefObjectReactivityLoss?: matchN(>=1, [#NoVueRefObjectReactivityLossConfiguration, null])

	// Disallow props that are both required and have a default value.
	// See https://biomejs.dev/linter/rules/no-vue-required-prop-with-default
	noVueRequiredPropWithDefault?: matchN(>=1, [#NoVueRequiredPropWithDefaultConfiguration, null])

	// Disallow calling configured functions after an await in setup().
	// See https://biomejs.dev/linter/rules/no-vue-restricted-call-after-await
	noVueRestrictedCallAfterAwait?: matchN(>=1, [#NoVueRestrictedCallAfterAwaitConfiguration, null])

	// Disallow configured event listeners in v-on directives.
	// See https://biomejs.dev/linter/rules/no-vue-restricted-v-on
	noVueRestrictedVOn?: matchN(>=1, [#NoVueRestrictedVOnConfiguration, null])

	// Disallow v-if on the root element of a Vue component template.
	// See https://biomejs.dev/linter/rules/no-vue-root-v-if
	noVueRootVIf?: matchN(>=1, [#NoVueRootVIfConfiguration, null])

	// Disallow Vue component events named after built-in browser events.
	// See https://biomejs.dev/linter/rules/no-vue-shadow-native-events
	noVueShadowNativeEvents?: matchN(>=1, [#NoVueShadowNativeEventsConfiguration, null])

	// Disallow changing state inside Vue computed properties.
	// See https://biomejs.dev/linter/rules/no-vue-side-effects-in-computed
	noVueSideEffectsInComputed?: matchN(>=1, [#NoVueSideEffectsInComputedConfiguration, null])

	// Disallow the key attribute on \<template> elements in Vue.
	// See https://biomejs.dev/linter/rules/no-vue-template-key
	noVueTemplateKey?: matchN(>=1, [#NoVueTemplateKeyConfiguration, null])

	// Disallow template variables that reuse the name of a variable from an outer scope.
	// See https://biomejs.dev/linter/rules/no-vue-template-shadow
	noVueTemplateShadow?: matchN(>=1, [#NoVueTemplateShadowConfiguration, null])

	// Disallow {{ }} text interpolation inside a Vue \<textarea>.
	// See https://biomejs.dev/linter/rules/no-vue-textarea-mustache
	noVueTextareaMustache?: matchN(>=1, [#NoVueTextareaMustacheConfiguration, null])

	// Disallow this in the beforeRouteEnter navigation guard of a Vue component.
	// See https://biomejs.dev/linter/rules/no-vue-this-in-before-route-enter
	noVueThisInBeforeRouteEnter?: matchN(>=1, [#NoVueThisInBeforeRouteEnterConfiguration, null])

	// Disallow this in Vue templates.
	// See https://biomejs.dev/linter/rules/no-vue-this-in-template
	noVueThisInTemplate?: matchN(>=1, [#NoVueThisInTemplateConfiguration, null])

	// Disallow custom Vue directives that are not declared.
	// See https://biomejs.dev/linter/rules/no-vue-undeclared-directives
	noVueUndeclaredDirectives?: matchN(>=1, [#NoVueUndeclaredDirectivesConfiguration, null])

	// Require Vue components to declare the events they emit.
	// See https://biomejs.dev/linter/rules/no-vue-undeclared-emits
	noVueUndeclaredEmits?: matchN(>=1, [#NoVueUndeclaredEmitsConfiguration, null])

	// Disallow using properties that a Vue component doesn't declare.
	// See https://biomejs.dev/linter/rules/no-vue-undeclared-properties
	noVueUndeclaredProperties?: matchN(>=1, [#NoVueUndeclaredPropertiesConfiguration, null])

	// Disallow \<slot> elements whose slot isn't declared in the component's types.
	// See https://biomejs.dev/linter/rules/no-vue-undeclared-slots
	noVueUndeclaredSlots?: matchN(>=1, [#NoVueUndeclaredSlotsConfiguration, null])

	// Disallow declaring events that a Vue component never emits.
	// See https://biomejs.dev/linter/rules/no-vue-unused-emit-declarations
	noVueUnusedEmitDeclarations?: matchN(>=1, [#NoVueUnusedEmitDeclarationsConfiguration, null])

	// Disallow template refs that are never used.
	// See https://biomejs.dev/linter/rules/no-vue-unused-refs
	noVueUnusedRefs?: matchN(>=1, [#NoVueUnusedRefsConfiguration, null])

	// Disallow attributes and directives that have no effect on \<template> elements.
	// See https://biomejs.dev/linter/rules/no-vue-useless-template-attributes
	noVueUselessTemplateAttributes?: matchN(>=1, [#NoVueUselessTemplateAttributesConfiguration, null])

	// Disallow v-bind directives whose value is a fixed string.
	// See https://biomejs.dev/linter/rules/no-vue-useless-v-bind
	noVueUselessVBind?: matchN(>=1, [#NoVueUselessVBindConfiguration, null])

	// Disallow placing the key of a \<template v-for> on its child elements.
	// See https://biomejs.dev/linter/rules/no-vue-v-for-template-key-on-child
	noVueVForTemplateKeyOnChild?: matchN(>=1, [#NoVueVForTemplateKeyOnChildConfiguration, null])

	// Disallow the use of Vue's v-html directive.
	// See https://biomejs.dev/linter/rules/no-vue-v-html
	noVueVHtml?: matchN(>=1, [#NoVueVHtmlConfiguration, null])

	// Disallow the use of Vue's v-text directive.
	// See https://biomejs.dev/linter/rules/no-vue-v-text
	noVueVText?: matchN(>=1, [#NoVueVTextConfiguration, null])

	// Disallow v-text and v-html on components.
	// See https://biomejs.dev/linter/rules/no-vue-v-text-v-html-on-component
	noVueVTextVHtmlOnComponent?: matchN(>=1, [#NoVueVTextVHtmlOnComponentConfiguration, null])

	// Disallow creating Vue watchers after an await in setup().
	// See https://biomejs.dev/linter/rules/no-vue-watch-after-await
	noVueWatchAfterAwait?: matchN(>=1, [#NoVueWatchAfterAwaitConfiguration, null])

	// Disallow the bitwise XOR operator where exponentiation was likely intended.
	// See https://biomejs.dev/linter/rules/no-xor-as-exponentiation
	noXorAsExponentiation?: matchN(>=1, [#NoXorAsExponentiationConfiguration, null])

	// Disallow boolean values as keys in YAML.
	// See https://biomejs.dev/linter/rules/no-yaml-boolean-keys
	noYamlBooleanKeys?: matchN(>=1, [#NoYamlBooleanKeysConfiguration, null])

	// Disallow empty keys in YAML maps.
	// See https://biomejs.dev/linter/rules/no-yaml-empty-map-keys
	noYamlEmptyMapKeys?: matchN(>=1, [#NoYamlEmptyMapKeysConfiguration, null])

	// Disallow keys without a value in YAML maps.
	// See https://biomejs.dev/linter/rules/no-yaml-empty-map-values
	noYamlEmptyMapValues?: matchN(>=1, [#NoYamlEmptyMapValuesConfiguration, null])

	// Disallow empty items in YAML lists.
	// See https://biomejs.dev/linter/rules/no-yaml-empty-sequence-entries
	noYamlEmptySequenceEntries?: matchN(>=1, [#NoYamlEmptySequenceEntriesConfiguration, null])

	// Disallow number literals with zero fractions or dangling dots.
	// See https://biomejs.dev/linter/rules/no-zero-fractions
	noZeroFractions?: matchN(>=1, [#NoZeroFractionsConfiguration, null])

	// Disallow units on zero lengths.
	// See https://biomejs.dev/linter/rules/no-zero-length-unit
	noZeroLengthUnit?: matchN(>=1, [#NoZeroLengthUnitConfiguration, null])

	// Require a getter for every setter in objects and classes.
	// See https://biomejs.dev/linter/rules/use-accessor-pairs
	useAccessorPairs?: matchN(>=1, [#UseAccessorPairsConfiguration, null])

	// Require a value for Astro's client:only directive.
	// See https://biomejs.dev/linter/rules/use-astro-client-only-directive-value
	useAstroClientOnlyDirectiveValue?: matchN(>=1, [#UseAstroClientOnlyDirectiveValueConfiguration, null])

	// Disallow assignments that can be based on outdated values because of await or yield.
	// See https://biomejs.dev/linter/rules/use-atomic-updates
	useAtomicUpdates?: matchN(>=1, [#UseAtomicUpdatesConfiguration, null])

	// Enforce that await is only used on Promise values.
	// See https://biomejs.dev/linter/rules/use-await-thenable
	useAwaitThenable?: matchN(>=1, [#UseAwaitThenableConfiguration, null])

	// Prefer modern DOM traversal APIs over positional indexes and chained walks.
	// See https://biomejs.dev/linter/rules/use-better-dom-traversing
	useBetterDomTraversing?: matchN(>=1, [#UseBetterDomTraversingConfiguration, null])

	// Enforce the use of bigint literals over the BigInt() constructor.
	// See https://biomejs.dev/linter/rules/use-bigint-literals
	useBigintLiterals?: matchN(>=1, [#UseBigintLiteralsConfiguration, null])

	// Prefer block statements over functions that are called immediately only to create a scope.
	// See https://biomejs.dev/linter/rules/use-block-statement-over-iife
	useBlockStatementOverIife?: matchN(>=1, [#UseBlockStatementOverIifeConfiguration, null])

	// Enforce using toHaveBeenCalledWith() to check the arguments of a function call.
	// See https://biomejs.dev/linter/rules/use-called-with
	useCalledWith?: matchN(>=1, [#UseCalledWithConfiguration, null])

	// Require constructor names to begin with a capital letter.
	// See https://biomejs.dev/linter/rules/use-capitalized-constructors
	useCapitalizedConstructors?: matchN(>=1, [#UseCapitalizedConstructorsConfiguration, null])

	// Require a specific name for caught errors.
	// See https://biomejs.dev/linter/rules/use-catch-error-name
	useCatchErrorName?: matchN(>=1, [#UseCatchErrorNameConfiguration, null])

	// Enforce which languages the top-level blocks of Vue and Svelte components use.
	// See https://biomejs.dev/linter/rules/use-consistent-block-lang
	useConsistentBlockLang?: matchN(>=1, [#UseConsistentBlockLangConfiguration, null])

	// Require boolean names to start with a prefix such as is or has, and reserve
	// those prefixes for booleans.
	// See https://biomejs.dev/linter/rules/use-consistent-boolean-name
	useConsistentBooleanName?: matchN(>=1, [#UseConsistentBooleanNameConfiguration, null])

	// Enforce a consistent notation for font weights.
	// See https://biomejs.dev/linter/rules/use-consistent-font-weight-notation
	useConsistentFontWeightNotation?: matchN(>=1, [#UseConsistentFontWeightNotationConfiguration, null])

	// Enforce consistent use of function declarations or expressions assigned to variables.
	// See https://biomejs.dev/linter/rules/use-consistent-function-style
	useConsistentFunctionStyle?: matchN(>=1, [#UseConsistentFunctionStyleConfiguration, null])

	// Enforce that all heading levels are consistent and ordered.
	// See https://biomejs.dev/linter/rules/use-consistent-heading-level
	useConsistentHeadingLevel?: matchN(>=1, [#UseConsistentHeadingLevelConfiguration, null])

	// Enforce a consistent way of reading JSON files before passing them to JSON.parse().
	// See https://biomejs.dev/linter/rules/use-consistent-json-file-read
	useConsistentJsonFileRead?: matchN(>=1, [#UseConsistentJsonFileReadConfiguration, null])

	// Enforce a consistent notation for the lightness of colors.
	// See https://biomejs.dev/linter/rules/use-consistent-lightness-notation
	useConsistentLightnessNotation?: matchN(>=1, [#UseConsistentLightnessNotationConfiguration, null])

	// Enforce JSON keys with consistent Unicode representation.
	// See https://biomejs.dev/linter/rules/use-consistent-object-keys
	useConsistentObjectKeys?: matchN(>=1, [#UseConsistentObjectKeysConfiguration, null])

	// Require either all or none of the elements of a tuple type to have labels.
	// See https://biomejs.dev/linter/rules/use-consistent-tuple-labels
	useConsistentTupleLabels?: matchN(>=1, [#UseConsistentTupleLabelsConfiguration, null])

	// Require or disallow a Unicode byte order mark at the beginning of a file.
	// See https://biomejs.dev/linter/rules/use-consistent-unicode-bom
	useConsistentUnicodeBom?: matchN(>=1, [#UseConsistentUnicodeBomConfiguration, null])

	// Enforce that interactive control elements have an accessible label.
	// See https://biomejs.dev/linter/rules/use-control-label
	useControlLabel?: matchN(>=1, [#UseControlLabelConfiguration, null])

	// Detects a disposable object assigned to a variable without using or await using syntax.
	// See https://biomejs.dev/linter/rules/use-disposables
	useDisposables?: matchN(>=1, [#UseDisposablesConfiguration, null])

	// Require switch-case statements to be exhaustive.
	// See https://biomejs.dev/linter/rules/use-exhaustive-switch-cases
	useExhaustiveSwitchCases?: matchN(>=1, [#UseExhaustiveSwitchCasesConfiguration, null])

	// Enforce using toContain() to check whether an array or string contains a value.
	// See https://biomejs.dev/linter/rules/use-expect-to-contain
	useExpectToContain?: matchN(>=1, [#UseExpectToContainConfiguration, null])

	// Enforce using toHaveBeenCalled() to check whether a mock function was called.
	// See https://biomejs.dev/linter/rules/use-expect-to-have-been-called
	useExpectToHaveBeenCalled?: matchN(>=1, [#UseExpectToHaveBeenCalledConfiguration, null])

	// Enforce using toHaveBeenCalledTimes() to check how many times a mock function was called.
	// See https://biomejs.dev/linter/rules/use-expect-to-have-been-called-times
	useExpectToHaveBeenCalledTimes?: matchN(>=1, [#UseExpectToHaveBeenCalledTimesConfiguration, null])

	// Require explicit return types on functions and class methods.
	// See https://biomejs.dev/linter/rules/use-explicit-return-type
	useExplicitReturnType?: matchN(>=1, [#UseExplicitReturnTypeConfiguration, null])

	// Enforce types in functions, methods, variables, and parameters.
	// See https://biomejs.dev/linter/rules/use-explicit-type
	useExplicitType?: matchN(>=1, [#UseExplicitTypeConfiguration, null])

	// Enforce that fenced code blocks specify a code tag (language).
	// See https://biomejs.dev/linter/rules/use-fenced-code-language
	useFencedCodeLanguage?: matchN(>=1, [#UseFencedCodeLanguageConfiguration, null])

	// Prefer flat Math.min() and Math.max() calls over nested calls of the same method.
	// See https://biomejs.dev/linter/rules/use-flat-math-min-max
	useFlatMathMinMax?: matchN(>=1, [#UseFlatMathMinMaxConfiguration, null])

	// Require regular expressions passed to matchAll() to have the g flag.
	// See https://biomejs.dev/linter/rules/use-global-regex-in-match-all
	useGlobalRegexInMatchAll?: matchN(>=1, [#UseGlobalRegexInMatchAllConfiguration, null])

	// Require regular expressions passed to replaceAll() to use the global flag.
	// See https://biomejs.dev/linter/rules/use-global-regex-in-replace-all
	useGlobalRegexInReplaceAll?: matchN(>=1, [#UseGlobalRegexInReplaceAllConfiguration, null])

	// Prefer Array#includes() over Array#indexOf(), Array#lastIndexOf(), and
	// Array#some() when checking for existence or non-existence.
	// See https://biomejs.dev/linter/rules/use-includes
	useIncludes?: matchN(>=1, [#UseIncludesConfiguration, null])

	// Prefer Iterator.zip() over reading several arrays with the same index.
	// See https://biomejs.dev/linter/rules/use-iterator-zip
	useIteratorZip?: matchN(>=1, [#UseIteratorZipConfiguration, null])

	// Enforce style rules to be defined within a cascade layer.
	// See https://biomejs.dev/linter/rules/use-layered-styles
	useLayeredStyles?: matchN(>=1, [#UseLayeredStylesConfiguration, null])

	// Prefer logical CSS properties over physical properties.
	// See https://biomejs.dev/linter/rules/use-logical-properties
	useLogicalProperties?: matchN(>=1, [#UseLogicalPropertiesConfiguration, null])

	// Require test and test suite titles to start with a lowercase letter.
	// See https://biomejs.dev/linter/rules/use-lowercase-test-title
	useLowercaseTestTitle?: matchN(>=1, [#UseLowercaseTestTitleConfiguration, null])

	// Require function names to match the name of the variable or property they are assigned to.
	// See https://biomejs.dev/linter/rules/use-matching-function-name
	useMatchingFunctionName?: matchN(>=1, [#UseMatchingFunctionNameConfiguration, null])

	// Prefer Math.abs() over manual absolute value calculations and range checks.
	// See https://biomejs.dev/linter/rules/use-math-abs
	useMathAbs?: matchN(>=1, [#UseMathAbsConfiguration, null])

	// Require Math.trunc() instead of tricks that remove the decimal part of a number.
	// See https://biomejs.dev/linter/rules/use-math-trunc
	useMathTrunc?: matchN(>=1, [#UseMathTruncConfiguration, null])

	// Use modern Math APIs for common mathematical operations.
	// See https://biomejs.dev/linter/rules/use-modern-math-apis
	useModernMathApis?: matchN(>=1, [#UseModernMathApisConfiguration, null])

	// Require function expressions to have a name.
	// See https://biomejs.dev/linter/rules/use-named-function
	useNamedFunction?: matchN(>=1, [#UseNamedFunctionConfiguration, null])

	// Disallow anonymous cascade layers.
	// See https://biomejs.dev/linter/rules/use-named-layer
	useNamedLayer?: matchN(>=1, [#UseNamedLayerConfiguration, null])

	// Enforce the use of the @next/third-parties/google components to load Google
	// Analytics and Google Tag Manager.
	// See https://biomejs.dev/linter/rules/use-next-script-for-google-analytics
	useNextScriptForGoogleAnalytics?: matchN(>=1, [#UseNextScriptForGoogleAnalyticsConfiguration, null])

	// Enforce using the nullish coalescing operator (??) instead of logical or (||).
	// See https://biomejs.dev/linter/rules/use-nullish-coalescing
	useNullishCoalescing?: matchN(>=1, [#UseNullishCoalescingConfiguration, null])

	// Enforce using Object.fromEntries() to build an object from a list of key-value pairs.
	// See https://biomejs.dev/linter/rules/use-object-from-entries
	useObjectFromEntries?: matchN(>=1, [#UseObjectFromEntriesConfiguration, null])

	// Require the cpu field in package.json.
	// See https://biomejs.dev/linter/rules/use-package-json-cpu
	usePackageJsonCpu?: matchN(>=1, [#UsePackageJsonCpuConfiguration, null])

	// Require the engines field in package.json.
	// See https://biomejs.dev/linter/rules/use-package-json-engines
	usePackageJsonEngines?: matchN(>=1, [#UsePackageJsonEnginesConfiguration, null])

	// Require the cpu field in package.json to be a valid list of processor types.
	// See https://biomejs.dev/linter/rules/use-package-json-valid-cpu
	usePackageJsonValidCpu?: matchN(>=1, [#UsePackageJsonValidCpuConfiguration, null])

	// Enforce that the engines field in package.json is valid.
	// See https://biomejs.dev/linter/rules/use-package-json-valid-engines
	usePackageJsonValidEngines?: matchN(>=1, [#UsePackageJsonValidEnginesConfiguration, null])

	// Require the license field in package.json to be a valid license.
	// See https://biomejs.dev/linter/rules/use-package-json-valid-license
	usePackageJsonValidLicense?: matchN(>=1, [#UsePackageJsonValidLicenseConfiguration, null])

	// Require Error objects as Promise rejection reasons.
	// See https://biomejs.dev/linter/rules/use-promise-reject-errors
	usePromiseRejectErrors?: matchN(>=1, [#UsePromiseRejectErrorsConfiguration, null])

	// Validate files with React Compiler.
	// See https://biomejs.dev/linter/rules/use-react-compiler
	useReactCompiler?: matchN(>=1, [#UseReactCompilerConfiguration, null])

	// Enforce a specific function type for React function components.
	// See https://biomejs.dev/linter/rules/use-react-function-component-definition
	useReactFunctionComponentDefinition?: matchN(>=1, [#UseReactFunctionComponentDefinitionConfiguration, null])

	// Enforces naming conventions for React createContext, useId, and useRef.
	// See https://biomejs.dev/linter/rules/use-react-naming-convention
	useReactNamingConvention?: matchN(>=1, [#UseReactNamingConventionConfiguration, null])

	// Require PlatformColor() and DynamicColorIOS() calls to use values written directly in the call.
	// See https://biomejs.dev/linter/rules/use-react-native-valid-platform-colors
	useReactNativeValidPlatformColors?: matchN(>=1, [#UseReactNativeValidPlatformColorsConfiguration, null])

	// Enforce RegExp#exec over String#match if no global flag is provided.
	// See https://biomejs.dev/linter/rules/use-regexp-exec
	useRegexpExec?: matchN(>=1, [#UseRegexpExecConfiguration, null])

	// Prefer reading the size property of a Set over converting the Set to an array to read its length.
	// See https://biomejs.dev/linter/rules/use-set-size
	useSetSize?: matchN(>=1, [#UseSetSizeConfiguration, null])

	// Return conditions directly instead of using if statements that only return true or false.
	// See https://biomejs.dev/linter/rules/use-simplified-boolean-return
	useSimplifiedBooleanReturn?: matchN(>=1, [#UseSimplifiedBooleanReturnConfiguration, null])

	// Enforce that a Markdown document has a single top-level heading.
	// See https://biomejs.dev/linter/rules/use-single-top-level-heading
	useSingleTopLevelHeading?: matchN(>=1, [#UseSingleTopLevelHeadingConfiguration, null])

	// Enforce using jest.spyOn() or vi.spyOn() instead of overwriting a property with a mock function.
	// See https://biomejs.dev/linter/rules/use-spy-on
	useSpyOn?: matchN(>=1, [#UseSpyOnConfiguration, null])

	// Require unambiguous boolean expressions in conditions.
	// See https://biomejs.dev/linter/rules/use-strict-boolean-expressions
	useStrictBooleanExpressions?: matchN(>=1, [#UseStrictBooleanExpressionsConfiguration, null])

	// Prefer String#startsWith() and String#endsWith() over verbose prefix and suffix checks.
	// See https://biomejs.dev/linter/rules/use-string-starts-ends-with
	useStringStartsEndsWith?: matchN(>=1, [#UseStringStartsEndsWithConfiguration, null])

	// Require createEventDispatcher calls to declare the types of their events.
	// See https://biomejs.dev/linter/rules/use-svelte-event-dispatcher-types
	useSvelteEventDispatcherTypes?: matchN(>=1, [#UseSvelteEventDispatcherTypesConfiguration, null])

	// Require internal navigation in SvelteKit apps to use paths built with resolve().
	// See https://biomejs.dev/linter/rules/use-svelte-kit-resolve
	useSvelteKitResolve?: matchN(>=1, [#UseSvelteKitResolveConfiguration, null])

	// Require importing SvelteKit's app state from $app/state instead of $app/stores.
	// See https://biomejs.dev/linter/rules/use-svelte-kit-rune-imports
	useSvelteKitRuneImports?: matchN(>=1, [#UseSvelteKitRuneImportsConfiguration, null])

	// Require the reactive classes from svelte/reactivity instead of built-in
	// objects that are modified.
	// See https://biomejs.dev/linter/rules/use-svelte-reactive-classes
	useSvelteReactiveClasses?: matchN(>=1, [#UseSvelteReactiveClassesConfiguration, null])

	// Require keyed {#each} blocks in Svelte templates.
	// See https://biomejs.dev/linter/rules/use-svelte-require-each-key
	useSvelteRequireEachKey?: matchN(>=1, [#UseSvelteRequireEachKeyConfiguration, null])

	// Enforce the shorthand syntax for Svelte bind:, class:, and style: directives.
	// See https://biomejs.dev/linter/rules/use-svelte-shorthand-directive
	useSvelteShorthandDirective?: matchN(>=1, [#UseSvelteShorthandDirectiveConfiguration, null])

	// Require Svelte stores to be created with an initial value.
	// See https://biomejs.dev/linter/rules/use-svelte-store-initial-value
	useSvelteStoreInitialValue?: matchN(>=1, [#UseSvelteStoreInitialValueConfiguration, null])

	// Enforce using fewer Tailwind utilities instead of multiple utilities that are
	// functionally the same.
	// See https://biomejs.dev/linter/rules/use-tailwind-shorthand-classes
	useTailwindShorthandClasses?: matchN(>=1, [#UseTailwindShorthandClassesConfiguration, null])

	// Enforce the sorting of Tailwind CSS classes.
	// See https://biomejs.dev/linter/rules/use-tailwind-sorted-classes
	useTailwindSortedClasses?: matchN(>=1, [#UseTailwindSortedClassesConfiguration, null])

	// Require complete, statically written class names.
	// See https://biomejs.dev/linter/rules/use-tailwind-static-class-strings
	useTailwindStaticClassStrings?: matchN(>=1, [#UseTailwindStaticClassStringsConfiguration, null])

	// Enforce the shorthand syntax for CSS variables in Tailwind CSS classes.
	// See https://biomejs.dev/linter/rules/use-tailwind-variables-shorthand
	useTailwindVariablesShorthand?: matchN(>=1, [#UseTailwindVariablesShorthandConfiguration, null])

	// Enforce a consistent property order in the options of TanStack Query infinite query functions.
	// See https://biomejs.dev/linter/rules/use-tanstack-query-infinite-query-property-order
	useTanstackQueryInfiniteQueryPropertyOrder?: matchN(>=1, [
		#UseTanstackQueryInfiniteQueryPropertyOrderConfiguration,
		null,
	])

	// Require the TanStack Query QueryClient to be created once, not on every render.
	// See https://biomejs.dev/linter/rules/use-tanstack-query-stable-query-client
	useTanstackQueryStableQueryClient?: matchN(>=1, [#UseTanstackQueryStableQueryClientConfiguration, null])

	// Require Markdown documents to start with a top-level heading.
	// See https://biomejs.dev/linter/rules/use-top-level-heading
	useTopLevelHeading?: matchN(>=1, [#UseTopLevelHeadingConfiguration, null])

	// Require require() calls to be placed at the top level of the module.
	// See https://biomejs.dev/linter/rules/use-top-level-require
	useTopLevelRequire?: matchN(>=1, [#UseTopLevelRequireConfiguration, null])

	// Enforce the use of the unary minus operator over multiplying or dividing by -1.
	// See https://biomejs.dev/linter/rules/use-unary-minus
	useUnaryMinus?: matchN(>=1, [#UseUnaryMinusConfiguration, null])

	// Disallow comparing a single character with a string that has more than one character.
	// See https://biomejs.dev/linter/rules/use-valid-character-comparison
	useValidCharacterComparison?: matchN(>=1, [#UseValidCharacterComparisonConfiguration, null])

	// Require that names read from a namespace import are exported by the imported module.
	// See https://biomejs.dev/linter/rules/use-valid-namespace-imports
	useValidNamespaceImports?: matchN(>=1, [#UseValidNamespaceImportsConfiguration, null])

	// Enforce valid titles for unit test cases and test suites.
	// See https://biomejs.dev/linter/rules/use-valid-test-title
	useValidTestTitle?: matchN(>=1, [#UseValidTestTitleConfiguration, null])

	// Enforce importing Vue's public entry point instead of internal Vue packages.
	// See https://biomejs.dev/linter/rules/use-vue-base-import
	useVueBaseImport?: matchN(>=1, [#UseVueBaseImportConfiguration, null])

	// Enforce the order of the top-level blocks in Vue components.
	// See https://biomejs.dev/linter/rules/use-vue-block-order
	useVueBlockOrder?: matchN(>=1, [#UseVueBlockOrderConfiguration, null])

	// Require Boolean to be the first type of Vue props that accept several types.
	// See https://biomejs.dev/linter/rules/use-vue-boolean-prop-type-first
	useVueBooleanPropTypeFirst?: matchN(>=1, [#UseVueBooleanPropTypeFirstConfiguration, null])

	// Require \<component> elements to bind the is attribute.
	// See https://biomejs.dev/linter/rules/use-vue-component-is
	useVueComponentIs?: matchN(>=1, [#UseVueComponentIsConfiguration, null])

	// Require computed properties in Vue components to return a value.
	// See https://biomejs.dev/linter/rules/use-vue-computed-property-return
	useVueComputedPropertyReturn?: matchN(>=1, [#UseVueComputedPropertyReturnConfiguration, null])

	// Enforce a consistent style for component props set to true.
	// See https://biomejs.dev/linter/rules/use-vue-consistent-boolean-prop-style
	useVueConsistentBooleanPropStyle?: matchN(>=1, [#UseVueConsistentBooleanPropStyleConfiguration, null])

	// Enforce a consistent declaration style for Vue's defineEmits macro.
	// See https://biomejs.dev/linter/rules/use-vue-consistent-define-emits-declaration
	useVueConsistentDefineEmitsDeclaration?: matchN(>=1, [#UseVueConsistentDefineEmitsDeclarationConfiguration, null])

	// Enforce a consistent hyphenation style for event names in v-on directives on custom components.
	// See https://biomejs.dev/linter/rules/use-vue-consistent-event-hyphenation
	useVueConsistentEventHyphenation?: matchN(>=1, [#UseVueConsistentEventHyphenationConfiguration, null])

	// Enforce a consistent casing style for prop names in Vue components.
	// See https://biomejs.dev/linter/rules/use-vue-consistent-prop-name-casing
	useVueConsistentPropNameCasing?: matchN(>=1, [#UseVueConsistentPropNameCasingConfiguration, null])

	// Enforce a consistent delimiter between the item and the list in v-for directives.
	// See https://biomejs.dev/linter/rules/use-vue-consistent-v-for-delimiter
	useVueConsistentVForDelimiter?: matchN(>=1, [#UseVueConsistentVForDelimiterConfiguration, null])

	// Enforce a consistent style for event handlers in Vue v-on directives.
	// See https://biomejs.dev/linter/rules/use-vue-consistent-v-on-handler-style
	useVueConsistentVOnHandlerStyle?: matchN(>=1, [#UseVueConsistentVOnHandlerStyleConfiguration, null])

	// Enforce a consistent style for v-slot in Vue templates.
	// See https://biomejs.dev/linter/rules/use-vue-consistent-v-slot-style
	useVueConsistentVSlotStyle?: matchN(>=1, [#UseVueConsistentVSlotStyleConfiguration, null])

	// Require the \<script> block of a Vue component to have a default export.
	// See https://biomejs.dev/linter/rules/use-vue-default-export
	useVueDefaultExport?: matchN(>=1, [#UseVueDefaultExportConfiguration, null])

	// Require a default value for optional props in Vue components.
	// See https://biomejs.dev/linter/rules/use-vue-default-prop
	useVueDefaultProp?: matchN(>=1, [#UseVueDefaultPropConfiguration, null])

	// Enforce defineOptions() instead of a default export in components that use \<script setup>.
	// See https://biomejs.dev/linter/rules/use-vue-define-options
	useVueDefineOptions?: matchN(>=1, [#UseVueDefineOptionsConfiguration, null])

	// Require destructuring the props returned by Vue's defineProps macro.
	// See https://biomejs.dev/linter/rules/use-vue-define-props-destructuring
	useVueDefinePropsDestructuring?: matchN(>=1, [#UseVueDefinePropsDestructuringConfiguration, null])

	// Require a validator function for each event declared in the emits option or in defineEmits().
	// See https://biomejs.dev/linter/rules/use-vue-emit-validator
	useVueEmitValidator?: matchN(>=1, [#UseVueEmitValidatorConfiguration, null])

	// Require the validator function of a Vue event to return a true value when the event is valid.
	// See https://biomejs.dev/linter/rules/use-vue-emits-validator-return
	useVueEmitsValidatorReturn?: matchN(>=1, [#UseVueEmitsValidatorReturnConfiguration, null])

	// Require specific variable names for the results of defineProps(),
	// defineEmits(), defineSlots(), useSlots() and useAttrs().
	// See https://biomejs.dev/linter/rules/use-vue-macro-variable-name
	useVueMacroVariableName?: matchN(>=1, [#UseVueMacroVariableNameConfiguration, null])

	// Enforce that the name of a Vue component matches its file name.
	// See https://biomejs.dev/linter/rules/use-vue-matching-component-file-name
	useVueMatchingComponentFileName?: matchN(>=1, [#UseVueMatchingComponentFileNameConfiguration, null])

	// Enforce that each file defines at most one Vue component.
	// See https://biomejs.dev/linter/rules/use-vue-one-component-per-file
	useVueOneComponentPerFile?: matchN(>=1, [#UseVueOneComponentPerFileConfiguration, null])

	// Require the type of a Vue prop to be a constructor.
	// See https://biomejs.dev/linter/rules/use-vue-prop-type-constructor
	useVuePropTypeConstructor?: matchN(>=1, [#UseVuePropTypeConstructorConfiguration, null])

	// Enforce a consistent casing style for the names of components registered in
	// the components option of Vue components.
	// See https://biomejs.dev/linter/rules/use-vue-registered-component-name-casing
	useVueRegisteredComponentNameCasing?: matchN(>=1, [#UseVueRegisteredComponentNameCasingConfiguration, null])

	// Require the render function of a Vue component to return a value.
	// See https://biomejs.dev/linter/rules/use-vue-render-return
	useVueRenderReturn?: matchN(>=1, [#UseVueRenderReturnConfiguration, null])

	// Require static class names to be in a separate class attribute.
	// See https://biomejs.dev/linter/rules/use-vue-separate-static-class
	useVueSeparateStaticClass?: matchN(>=1, [#UseVueSeparateStaticClassConfiguration, null])

	// Require Vue component events to carry at most one value.
	// See https://biomejs.dev/linter/rules/use-vue-single-event-payload
	useVueSingleEventPayload?: matchN(>=1, [#UseVueSingleEventPayloadConfiguration, null])

	// Enforce a consistent casing for the names of Vue slots.
	// See https://biomejs.dev/linter/rules/use-vue-slot-name-casing
	useVueSlotNameCasing?: matchN(>=1, [#UseVueSlotNameCasingConfiguration, null])

	// Require the slots in this.$slots to be called as functions.
	// See https://biomejs.dev/linter/rules/use-vue-slots-as-functions
	useVueSlotsAsFunctions?: matchN(>=1, [#UseVueSlotsAsFunctionsConfiguration, null])

	// Require useTemplateRef() instead of ref() or shallowRef() to access elements of the template.
	// See https://biomejs.dev/linter/rules/use-vue-template-ref
	useVueTemplateRef?: matchN(>=1, [#UseVueTemplateRefConfiguration, null])

	// Require the element inside a Vue \<Transition> to be shown and hidden with v-if or v-show.
	// See https://biomejs.dev/linter/rules/use-vue-toggle-inside-transition
	useVueToggleInsideTransition?: matchN(>=1, [#UseVueToggleInsideTransitionConfiguration, null])

	// Require a TypeScript type for Vue props declared with Object or Array.
	// See https://biomejs.dev/linter/rules/use-vue-typed-object-props
	useVueTypedObjectProps?: matchN(>=1, [#UseVueTypedObjectPropsConfiguration, null])

	// Require a type for every prop of a Vue component.
	// See https://biomejs.dev/linter/rules/use-vue-typed-props
	useVueTypedProps?: matchN(>=1, [#UseVueTypedPropsConfiguration, null])

	// Require a type for refs created with ref() or shallowRef() in TypeScript.
	// See https://biomejs.dev/linter/rules/use-vue-typed-ref
	useVueTypedRef?: matchN(>=1, [#UseVueTypedRefConfiguration, null])

	// Enforce v-model instead of a prop binding paired with an update: listener
	// that writes the value back.
	// See https://biomejs.dev/linter/rules/use-vue-v-model
	useVueVModel?: matchN(>=1, [#UseVueVModelConfiguration, null])

	// Enforce the .exact modifier on v-on directives when another listener for the
	// same event needs more modifier keys.
	// See https://biomejs.dev/linter/rules/use-vue-v-on-exact
	useVueVOnExact?: matchN(>=1, [#UseVueVOnExactConfiguration, null])

	// Require valid attribute names in Vue templates.
	// See https://biomejs.dev/linter/rules/use-vue-valid-attribute-name
	useVueValidAttributeName?: matchN(>=1, [#UseVueValidAttributeNameConfiguration, null])

	// Require the default value of a Vue prop to match the type of the prop.
	// See https://biomejs.dev/linter/rules/use-vue-valid-default-prop
	useVueValidDefaultProp?: matchN(>=1, [#UseVueValidDefaultPropConfiguration, null])

	// Enforce valid usage of Vue's defineEmits macro.
	// See https://biomejs.dev/linter/rules/use-vue-valid-define-emits
	useVueValidDefineEmits?: matchN(>=1, [#UseVueValidDefineEmitsConfiguration, null])

	// Enforce valid usage of Vue's defineOptions() macro.
	// See https://biomejs.dev/linter/rules/use-vue-valid-define-options
	useVueValidDefineOptions?: matchN(>=1, [#UseVueValidDefineOptionsConfiguration, null])

	// Enforce valid defineProps() calls in Vue components.
	// See https://biomejs.dev/linter/rules/use-vue-valid-define-props
	useVueValidDefineProps?: matchN(>=1, [#UseVueValidDefinePropsConfiguration, null])

	// Enforce valid calls to Vue's nextTick function.
	// See https://biomejs.dev/linter/rules/use-vue-valid-next-tick
	useVueValidNextTick?: matchN(>=1, [#UseVueValidNextTickConfiguration, null])

	// Enforce valid v-is Vue directives.
	// See https://biomejs.dev/linter/rules/use-vue-valid-v-is
	useVueValidVIs?: matchN(>=1, [#UseVueValidVIsConfiguration, null])

	// Enforce valid v-memo Vue directives.
	// See https://biomejs.dev/linter/rules/use-vue-valid-v-memo
	useVueValidVMemo?: matchN(>=1, [#UseVueValidVMemoConfiguration, null])

	// Enforce valid v-model directives.
	// See https://biomejs.dev/linter/rules/use-vue-valid-v-model
	useVueValidVModel?: matchN(>=1, [#UseVueValidVModelConfiguration, null])

	// Enforce valid v-show directives.
	// See https://biomejs.dev/linter/rules/use-vue-valid-v-show
	useVueValidVShow?: matchN(>=1, [#UseVueValidVShowConfiguration, null])

	// Enforce valid v-slot directives in Vue templates.
	// See https://biomejs.dev/linter/rules/use-vue-valid-v-slot
	useVueValidVSlot?: matchN(>=1, [#UseVueValidVSlotConfiguration, null])

	// Require the condition that ends a loop to be written in the while statement.
	// See https://biomejs.dev/linter/rules/use-while-loop-condition
	useWhileLoopCondition?: matchN(>=1, [#UseWhileLoopConditionConfiguration, null])
})

#ObjectPropertySyntax: matchN(1, ["explicit", "shorthand"])

#OperatorLinebreak: matchN(1, ["after", "before"])

#OrganizeImportsConfiguration: matchN(1, [#RuleAssistPlainConfiguration, #RuleAssistWithOrganizeImportsOptions])

#OrganizeImportsOptions: close({
	// Groups to change how imports and exports are sorted.
	groups?: matchN(>=1, [#ImportGroups, null])

	// Order used for sorting identifiers within imports and exports.
	//
	// Default: `natural`.
	identifierOrder?: matchN(>=1, [#SortOrder, null])

	// If `true`, bare imports such as `import "module"` are sorted with other imports.
	sortBareImports?: null | bool
})

#OverrideAssistConfiguration: close({
	// The assist-action configuration for matched files.
	actions?: matchN(>=1, [#Actions, null])

	// Enables or disables assist actions for matched files.
	enabled?: matchN(>=1, [#Bool, null])
})

#OverrideFilesConfiguration: close({
	// The maximum source-file size in bytes for matched files.
	maxSize?: matchN(>=1, [#MaxSize, null])
})

#OverrideFormatterConfiguration: close({
	// The attribute position style in HTML-like languages.
	attributePosition?: matchN(>=1, [#AttributePosition, null])

	// Controls the placement of the closing bracket for multiline HTML and JSX opening tags. Biome
	// places the bracket at the end of the last attribute line when enabled and on its own line when
	// disabled. This also affects self-closing HTML elements, but self-closing JSX elements are
	// unaffected.
	bracketSameLine?: matchN(>=1, [#BracketSameLine, null])

	// Controls spaces inside braces in supported single-line structures. The affected structures
	// vary by language.
	bracketSpacing?: matchN(>=1, [#BracketSpacing, null])

	// Controls spaces immediately inside supported delimiters when their content fits on one line.
	// It doesn't add spaces before opening delimiters or inside empty delimiters.
	//
	// The affected delimiters vary by language. If unset, uses the configured formatter setting.
	delimiterSpacing?: matchN(>=1, [#DelimiterSpacing, null])

	// Enables or disables the formatter for matched files.
	enabled?: matchN(>=1, [#Bool, null])

	// Controls whether arrays and objects are formatted on one line or multiple lines.
	//
	// `auto` formats objects on multiple lines if the first property has a newline, and arrays on
	// one line if they fit.
	//
	// `always` formats arrays and objects on multiple lines.
	//
	// `never` formats arrays and objects on one line if they fit.
	//
	// If unset, uses the configured formatter setting.
	//
	// When formatting `package.json`, Biome uses `always` unless configured otherwise.
	expand?: matchN(>=1, [#Expand, null])

	// Allows formatting matched files that contain syntax errors.
	formatWithErrors?: matchN(>=1, [#Bool, null])

	// The indentation width. Deprecated, use `indentWidth` instead.
	indentSize?: matchN(>=1, [#IndentWidth, null])

	// Uses tabs or spaces for indentation.
	indentStyle?: matchN(>=1, [#IndentStyle, null])

	// Sets the indentation width. With space indentation, this is the number of spaces emitted per
	// indentation level. With tab indentation, Biome emits one tab per level and uses this value as
	// the tab's display width when calculating line length. Accepted values are `0` through `24`.
	indentWidth?: matchN(>=1, [#IndentWidth, null])

	// The line ending.
	lineEnding?: matchN(>=1, [#LineEnding, null])

	// Sets the preferred maximum line width used when deciding where to wrap code. Some content,
	// such as long unbreakable strings, may still exceed this width. Accepted values are `1` through
	// `320`.
	lineWidth?: matchN(>=1, [#LineWidth, null])

	// Prints trailing commas wherever possible in multiline comma-separated structures. This is a
	// legacy override option. Prefer `javascript.formatter.trailingCommas`.
	trailingCommas?: matchN(>=1, [#JsTrailingCommas, null])

	// Whether to add a trailing newline at the end of matched files. Disabling this option can
	// cause compatibility problems with other tools.
	trailingNewline?: matchN(>=1, [#TrailingNewline, null])
})

#OverrideGlobs: [...#Glob]

#OverrideLinterConfiguration: close({
	// The lint-domain configuration for matched files.
	domains?: matchN(>=1, [#RuleDomains, null])

	// Enables or disables the linter for matched files.
	enabled?: matchN(>=1, [#Bool, null])

	// The lint-rule configuration for matched files.
	rules?: matchN(>=1, [#Rules, null])
})

#OverridePattern: close({
	// Assist settings for matched files.
	assist?: matchN(>=1, [#OverrideAssistConfiguration, null])

	// CSS-specific settings for matched files.
	css?: matchN(>=1, [#CssConfiguration, null])

	// File-handling settings for matched files.
	files?: matchN(>=1, [#OverrideFilesConfiguration, null])

	// Formatter settings for matched files.
	formatter?: matchN(>=1, [#OverrideFormatterConfiguration, null])

	// GraphQL-specific settings for matched files.
	graphql?: matchN(>=1, [#GraphqlConfiguration, null])

	// GritQL-specific settings for matched files.
	grit?: matchN(>=1, [#GritConfiguration, null])

	// HTML-specific settings for matched files.
	html?: matchN(>=1, [#HtmlConfiguration, null])

	// A list of glob patterns selecting the files to which this override applies. If omitted, the
	// override applies to every file. An empty list applies to no files.
	includes?: matchN(>=1, [#OverrideGlobs, null])

	// JavaScript-specific settings for matched files.
	javascript?: matchN(>=1, [#JsConfiguration, null])

	// JSON-specific settings for matched files.
	json?: matchN(>=1, [#JsonConfiguration, null])

	// Linter settings for matched files.
	linter?: matchN(>=1, [#OverrideLinterConfiguration, null])

	// Specific configuration for the Markdown language
	markdown?: matchN(>=1, [#MarkdownConfiguration, null])

	// Additional plugins for matched files.
	plugins?: matchN(>=1, [#Plugins, null])

	// Specific configuration for the YAML language
	yaml?: matchN(>=1, [#YamlConfiguration, null])
})

// Configures settings for files selected by each override. When multiple overrides configure the
// same single-value setting, the last matching override takes precedence.
#Overrides: [...#OverridePattern]

#PathOptions: close({
	// Names of the exported members that allowed to be not be used.
	allowImportNames?: [...string]

	// Names of the exported members that should not be used.
	importNames?: [...string]

	// The message to display when this module is imported.
	message?: string
})

#Paths: matchN(>=1, [string, #PathOptions])

#PatternOptions: close({
	// An array of gitignore-style patterns.
	group?: matchN(>=1, [#SourcesMatcher, null])

	// A regex pattern for import names to forbid within the matched modules.
	importNamePattern?: matchN(>=1, [#Regex, null])

	// If true, the matched patterns in the importNamePattern will be allowed. Defaults to `false`.
	invertImportNamePattern?: bool

	// A custom message for diagnostics related to this pattern.
	message?: null | string
})

#Patterns: #PatternOptions

// Configures all rules in one lint group.
#Performance: close({
	// Disallow the use of spread (...) syntax on accumulators.
	// See https://biomejs.dev/linter/rules/no-accumulating-spread
	noAccumulatingSpread?: matchN(>=1, [#NoAccumulatingSpreadConfiguration, null])

	// Disallow await inside loops.
	// See https://biomejs.dev/linter/rules/no-await-in-loops
	noAwaitInLoops?: matchN(>=1, [#NoAwaitInLoopsConfiguration, null])

	// Disallow the use of barrel file.
	// See https://biomejs.dev/linter/rules/no-barrel-file
	noBarrelFile?: matchN(>=1, [#NoBarrelFileConfiguration, null])

	// Disallow the use of the delete operator.
	// See https://biomejs.dev/linter/rules/no-delete
	noDelete?: matchN(>=1, [#NoDeleteConfiguration, null])

	// Disallow accessing namespace imports dynamically.
	// See https://biomejs.dev/linter/rules/no-dynamic-namespace-import-access
	noDynamicNamespaceImportAccess?: matchN(>=1, [#NoDynamicNamespaceImportAccessConfiguration, null])

	// Prevent usage of \<img> element in a Next.js project.
	// See https://biomejs.dev/linter/rules/no-img-element
	noImgElement?: matchN(>=1, [#NoImgElementConfiguration, null])

	// Disallow .bind(), arrow functions, or function expressions in JSX props.
	// See https://biomejs.dev/linter/rules/no-jsx-props-bind
	noJsxPropsBind?: matchN(>=1, [#NoJsxPropsBindConfiguration, null])

	// Disallow the use of namespace imports.
	// See https://biomejs.dev/linter/rules/no-namespace-import
	noNamespaceImport?: matchN(>=1, [#NoNamespaceImportConfiguration, null])

	// Avoid re-export all.
	// See https://biomejs.dev/linter/rules/no-re-export-all
	noReExportAll?: matchN(>=1, [#NoReExportAllConfiguration, null])

	// Disallow external scripts that block HTML parsing.
	// See https://biomejs.dev/linter/rules/no-sync-scripts
	noSyncScripts?: matchN(>=1, [#NoSyncScriptsConfiguration, null])

	// Prevent duplicate polyfills from Polyfill.io.
	// See https://biomejs.dev/linter/rules/no-unwanted-polyfillio
	noUnwantedPolyfillio?: matchN(>=1, [#NoUnwantedPolyfillioConfiguration, null])

	// Selects the baseline set of lint rules for a non-nursery group. `recommended`
	// enables the group's recommended rules, `all` enables all rules in the group, and
	// `none` starts with no rules enabled in the group. Explicit rule settings override
	// this group preset, which overrides `linter.rules.preset` for the group.
	preset?: matchN(>=1, [#PresetConfig, null])

	// Enables or disables the recommended rules in a non-nursery group. The group's
	// `preset` setting takes precedence when both options are set.
	recommended?: null | bool

	// Prefer .textContent over .innerText for DOM node text.
	// See https://biomejs.dev/linter/rules/use-dom-node-text-content
	useDomNodeTextContent?: matchN(>=1, [#UseDomNodeTextContentConfiguration, null])

	// Ensure the preconnect attribute is used when using Google Fonts.
	// See https://biomejs.dev/linter/rules/use-google-font-preconnect
	useGoogleFontPreconnect?: matchN(>=1, [#UseGoogleFontPreconnectConfiguration, null])

	// Enforce using Solid's \<For /> component for mapping an array to JSX elements.
	// See https://biomejs.dev/linter/rules/use-solid-for-component
	useSolidForComponent?: matchN(>=1, [#UseSolidForComponentConfiguration, null])

	// Require regex literals to be declared at the top level.
	// See https://biomejs.dev/linter/rules/use-top-level-regex
	useTopLevelRegex?: matchN(>=1, [#UseTopLevelRegexConfiguration, null])

	// Enforce opting in to Vue Vapor mode in \<script setup> blocks.
	// See https://biomejs.dev/linter/rules/use-vue-vapor
	useVueVapor?: matchN(>=1, [#UseVueVaporConfiguration, null])
})

// Configuration for one GritQL plugin.
//
// Can be either a path or package name string, or an object with options:
//
// ```json
// {
// "plugins": [
// "simple-plugin.grit",
// "@scope/biome-plugin",
// { "path": "scoped-plugin.grit", "includes": ["src/**/*.ts"] },
// { "path": "./local-plugin.grit", "includes": ["src/**/*.ts"], "resolutionKind": "config" }
// ]
// }
// ```
#PluginConfiguration: matchN(>=1, [string, #PluginWithOptions])

#PluginResolvePath: matchN(1, ["project", "config"])

// Plugin reference with additional options.
#PluginWithOptions: close({
	// A list of glob patterns selecting files on which the plugin can run. Include a positive
	// pattern before exclusions such as `!**/*.test.ts`. If omitted, the plugin runs on every
	// supported file processed by the linter. An empty list matches no files.
	includes?: null | [...#NormalizedGlob]

	// The path or installed package name.
	path!: string

	// Controls how the plugin is resolved.
	//
	// This only affects plugin resolution. It does not change how `includes`
	// are interpreted.
	//
	// When omitted, relative paths and package names are resolved from the
	// consuming project.
	resolutionKind?: matchN(>=1, [#PluginResolvePath, null])
})

#Plugins: [...#PluginConfiguration]

// A preset configuration for enabling a set of rules.
#PresetConfig: "recommended" | "all" | "none"

#PropNameCasing: matchN(1, ["camelCase", "snake_case"])

// Specifies whether property assignments on function parameters are allowed or denied.
#PropertyAssignmentMode: matchN(1, ["allow", "deny"])

// Controls whether Biome keeps, adds, or removes line breaks in Markdown paragraphs.
//
// Manual line breaks are always kept. In Markdown, a manual line break is created by ending a
// line with two spaces or a backslash.
#ProseWrap: matchN(1, ["preserve", "always", "never"])

#QuoteProperties: matchN(1, ["asNeeded", "preserve"])

#QuoteStyle: "double" | "single"

#Regex: string

#RegisteredComponentNameCasing: matchN(1, ["PascalCase", "camelCase", "kebab-case"])

#RestrictedFunction: close({
	// The message to show in place of the default message.
	message?: null | string

	// The module that exports the function, written as it appears in the `import` statement.
	module!: string

	// The name the function is exported as, or a list of names that leads to the function
	// through the module's exports. Defaults to `"default"`, the module's default export.
	path?: #RestrictedFunctionPath
})

#RestrictedFunctionPath: matchN(>=1, [string, [...string]])

#RestrictedModifier: "abstract" | "private" | "protected" | "readonly" | "static"

#RestrictedPropertyEntry: close({
	// Objects that are allowed when `property` is restricted globally.
	//
	// Example:
	// `{ "property": "__defineGetter__", "allowObjects": ["Object"] }`
	allowObjects?: [...string]

	// Properties that are allowed when `object` is restricted globally.
	//
	// Example:
	// `{ "object": "arguments", "allowProperties": ["length"] }`
	allowProperties?: [...string]

	// Optional custom note appended to the diagnostic.
	message?: null | string

	// Object name to restrict.
	//
	// Example: `"require"` or `"Object"`.
	object?: null | string

	// Property name to restrict.
	//
	// Example: `"ensure"` or `"__defineGetter__"`.
	property?: null | string
})

#RestrictedVOnListener: close({
	// The element or component name the entry applies to, such as `"MyButton"`.
	// When omitted, the entry applies to all elements.
	element?: null | string

	// The event name to restrict, such as `"click"` for `@click` and `v-on:click`.
	//
	// When omitted, the entry restricts `v-on` used without an event name, such as
	// `v-on="handlers"`.
	event?: null | string

	// A custom message shown in the diagnostic.
	message?: null | string

	// Modifiers that must all be present for the entry to apply, such as `["prevent"]`
	// for `@click.prevent`.
	modifiers?: [...string]
})

#RuleAssistPlainConfiguration: matchN(1, ["off", "on"])

#RuleAssistWithNoDuplicateClassesOptions: close({
	level!:   #RuleAssistPlainConfiguration
	options!: #NoDuplicateClassesOptions
})

#RuleAssistWithOrganizeImportsOptions: close({
	level!:   #RuleAssistPlainConfiguration
	options!: #OrganizeImportsOptions
})

#RuleAssistWithUseGraphqlSortedArgumentsOptions: close({
	level!:   #RuleAssistPlainConfiguration
	options!: #UseGraphqlSortedArgumentsOptions
})

#RuleAssistWithUseGraphqlSortedDefinitionsOptions: close({
	level!:   #RuleAssistPlainConfiguration
	options!: #UseGraphqlSortedDefinitionsOptions
})

#RuleAssistWithUseGraphqlSortedVariablesOptions: close({
	level!:   #RuleAssistPlainConfiguration
	options!: #UseGraphqlSortedVariablesOptions
})

#RuleAssistWithUseSortedAttributesOptions: close({
	level!:   #RuleAssistPlainConfiguration
	options!: #UseSortedAttributesOptions
})

#RuleAssistWithUseSortedEnumMembersOptions: close({
	level!:   #RuleAssistPlainConfiguration
	options!: #UseSortedEnumMembersOptions
})

#RuleAssistWithUseSortedInterfaceMembersOptions: close({
	level!:   #RuleAssistPlainConfiguration
	options!: #UseSortedInterfaceMembersOptions
})

#RuleAssistWithUseSortedKeysOptions: close({
	level!:   #RuleAssistPlainConfiguration
	options!: #UseSortedKeysOptions
})

#RuleAssistWithUseSortedPackageJsonOptions: close({
	level!:   #RuleAssistPlainConfiguration
	options!: #UseSortedPackageJsonOptions
})

#RuleAssistWithUseSortedPropertiesOptions: close({
	level!:   #RuleAssistPlainConfiguration
	options!: #UseSortedPropertiesOptions
})

#RuleAssistWithUseSortedSelectionSetOptions: close({
	level!:   #RuleAssistPlainConfiguration
	options!: #UseSortedSelectionSetOptions
})

#RuleAssistWithUseSortedTypeFieldsOptions: close({
	level!:   #RuleAssistPlainConfiguration
	options!: #UseSortedTypeFieldsOptions
})

#RuleDomainValue: matchN(1, ["all", "none", "recommended"])

#RuleDomains: close({
	astro?:         #RuleDomainValue
	drizzle?:       #RuleDomainValue
	next?:          #RuleDomainValue
	playwright?:    #RuleDomainValue
	project?:       #RuleDomainValue
	qwik?:          #RuleDomainValue
	react?:         #RuleDomainValue
	reactNative?:   #RuleDomainValue
	solid?:         #RuleDomainValue
	svelte?:        #RuleDomainValue
	tailwind?:      #RuleDomainValue
	tanstackQuery?: #RuleDomainValue
	test?:          #RuleDomainValue
	turborepo?:     #RuleDomainValue
	types?:         #RuleDomainValue
	vue?:           #RuleDomainValue
})

#RulePlainConfiguration: matchN(1, ["off", "on", "info", "warn", "error"])

#RuleWithNoAccessKeyOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoAccessKeyOptions
})

#RuleWithNoAccidentalBitwiseOperatorsOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoAccidentalBitwiseOperatorsOptions
})

#RuleWithNoAccumulatingSpreadOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoAccumulatingSpreadOptions
})

#RuleWithNoAdjacentSpacesInRegexOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoAdjacentSpacesInRegexOptions
})

#RuleWithNoAlertOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoAlertOptions
})

#RuleWithNoAmbiguousAnchorTextOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoAmbiguousAnchorTextOptions
})

#RuleWithNoApproximativeNumericConstantOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoApproximativeNumericConstantOptions
})

#RuleWithNoArgumentsCallerOrCalleeOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoArgumentsCallerOrCalleeOptions
})

#RuleWithNoArgumentsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoArgumentsOptions
})

#RuleWithNoAriaHiddenOnFocusableOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoAriaHiddenOnFocusableOptions
})

#RuleWithNoAriaUnsupportedElementsOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoAriaUnsupportedElementsOptions
})

#RuleWithNoArrayForEachOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoArrayForEachOptions
})

#RuleWithNoArrayIndexKeyOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoArrayIndexKeyOptions
})

#RuleWithNoArrayMethodsOnArgumentsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoArrayMethodsOnArgumentsOptions
})

#RuleWithNoArraySortForMinMaxOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoArraySortForMinMaxOptions
})

#RuleWithNoAssignInExpressionsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoAssignInExpressionsOptions
})

#RuleWithNoAstroConflictingSetDirectivesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoAstroConflictingSetDirectivesOptions
})

#RuleWithNoAstroSetHtmlDirectiveOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoAstroSetHtmlDirectiveOptions
})

#RuleWithNoAsyncPromiseExecutorOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoAsyncPromiseExecutorOptions
})

#RuleWithNoAsyncPromiseFinallyOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoAsyncPromiseFinallyOptions
})

#RuleWithNoAutofocusOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoAutofocusOptions
})

#RuleWithNoAwaitInLoopsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoAwaitInLoopsOptions
})

#RuleWithNoAwaitInPromiseMethodsOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoAwaitInPromiseMethodsOptions
})

#RuleWithNoBannedTypesOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoBannedTypesOptions
})

#RuleWithNoBarrelFileOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoBarrelFileOptions
})

#RuleWithNoBaseToStringOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoBaseToStringOptions
})

#RuleWithNoBeforeInteractiveScriptOutsideDocumentOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoBeforeInteractiveScriptOutsideDocumentOptions
})

#RuleWithNoBiomeFirstExceptionOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoBiomeFirstExceptionOptions
})

#RuleWithNoBitwiseOperatorsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoBitwiseOperatorsOptions
})

#RuleWithNoBlankTargetOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoBlankTargetOptions
})

#RuleWithNoBooleanSortComparatorOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoBooleanSortComparatorOptions
})

#RuleWithNoBufferConstructorOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoBufferConstructorOptions
})

#RuleWithNoBunModulesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoBunModulesOptions
})

#RuleWithNoCatchAssignOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoCatchAssignOptions
})

#RuleWithNoChainedComparisonOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoChainedComparisonOptions
})

#RuleWithNoChildrenPropOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoChildrenPropOptions
})

#RuleWithNoClassAssignOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoClassAssignOptions
})

#RuleWithNoCommaOperatorOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoCommaOperatorOptions
})

#RuleWithNoCommentTextOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoCommentTextOptions
})

#RuleWithNoCommonJsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoCommonJsOptions
})

#RuleWithNoCompareNegZeroOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoCompareNegZeroOptions
})

#RuleWithNoComponentHookFactoriesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoComponentHookFactoriesOptions
})

#RuleWithNoConditionalExpectOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoConditionalExpectOptions
})

#RuleWithNoConfusingArraySpliceOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoConfusingArraySpliceOptions
})

#RuleWithNoConfusingLabelsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoConfusingLabelsOptions
})

#RuleWithNoConfusingVoidTypeOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoConfusingVoidTypeOptions
})

#RuleWithNoConsoleOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoConsoleOptions
})

#RuleWithNoConsoleSpacesOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoConsoleSpacesOptions
})

#RuleWithNoConstAssignOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoConstAssignOptions
})

#RuleWithNoConstEnumOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoConstEnumOptions
})

#RuleWithNoConstantBinaryExpressionsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoConstantBinaryExpressionsOptions
})

#RuleWithNoConstantComparisonsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoConstantComparisonsOptions
})

#RuleWithNoConstantConditionOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoConstantConditionOptions
})

#RuleWithNoConstantMathMinMaxClampOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoConstantMathMinMaxClampOptions
})

#RuleWithNoConstructorReturnOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoConstructorReturnOptions
})

#RuleWithNoContinueOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoContinueOptions
})

#RuleWithNoControlCharactersInRegexOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoControlCharactersInRegexOptions
})

#RuleWithNoDangerouslySetInnerHtmlOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoDangerouslySetInnerHtmlOptions
})

#RuleWithNoDangerouslySetInnerHtmlWithChildrenOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoDangerouslySetInnerHtmlWithChildrenOptions
})

#RuleWithNoDanglingUnderscoreOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoDanglingUnderscoreOptions
})

#RuleWithNoDebuggerOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoDebuggerOptions
})

#RuleWithNoDefaultExportOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoDefaultExportOptions
})

#RuleWithNoDeleteOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoDeleteOptions
})

#RuleWithNoDeprecatedImportsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoDeprecatedImportsOptions
})

#RuleWithNoDeprecatedMediaTypeOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoDeprecatedMediaTypeOptions
})

#RuleWithNoDescendingSpecificityOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoDescendingSpecificityOptions
})

#RuleWithNoDisabledAttributeOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoDisabledAttributeOptions
})

#RuleWithNoDistractingElementsOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoDistractingElementsOptions
})

#RuleWithNoDivRegexOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoDivRegexOptions
})

#RuleWithNoDocumentCookieOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoDocumentCookieOptions
})

#RuleWithNoDocumentImportInPageOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoDocumentImportInPageOptions
})

#RuleWithNoDoneCallbackOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoDoneCallbackOptions
})

#RuleWithNoDoubleComparisonOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoDoubleComparisonOptions
})

#RuleWithNoDoubleEqualsOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoDoubleEqualsOptions
})

#RuleWithNoDrizzleDbObjectInsideTransactionOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoDrizzleDbObjectInsideTransactionOptions
})

#RuleWithNoDrizzleDeleteWithoutWhereOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoDrizzleDeleteWithoutWhereOptions
})

#RuleWithNoDrizzleUpdateWithoutWhereOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoDrizzleUpdateWithoutWhereOptions
})

#RuleWithNoDuplicateArgumentNamesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoDuplicateArgumentNamesOptions
})

#RuleWithNoDuplicateAtImportRulesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoDuplicateAtImportRulesOptions
})

#RuleWithNoDuplicateAttributesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoDuplicateAttributesOptions
})

#RuleWithNoDuplicateCaseOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoDuplicateCaseOptions
})

#RuleWithNoDuplicateClassMembersOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoDuplicateClassMembersOptions
})

#RuleWithNoDuplicateCustomPropertiesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoDuplicateCustomPropertiesOptions
})

#RuleWithNoDuplicateDependenciesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoDuplicateDependenciesOptions
})

#RuleWithNoDuplicateElseIfOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoDuplicateElseIfOptions
})

#RuleWithNoDuplicateEnumValueNamesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoDuplicateEnumValueNamesOptions
})

#RuleWithNoDuplicateEnumValuesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoDuplicateEnumValuesOptions
})

#RuleWithNoDuplicateFieldDefinitionNamesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoDuplicateFieldDefinitionNamesOptions
})

#RuleWithNoDuplicateFieldsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoDuplicateFieldsOptions
})

#RuleWithNoDuplicateFontNamesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoDuplicateFontNamesOptions
})

#RuleWithNoDuplicateGraphqlOperationNameOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoDuplicateGraphqlOperationNameOptions
})

#RuleWithNoDuplicateInputFieldNamesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoDuplicateInputFieldNamesOptions
})

#RuleWithNoDuplicateJsxPropsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoDuplicateJsxPropsOptions
})

#RuleWithNoDuplicateMapKeysOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoDuplicateMapKeysOptions
})

#RuleWithNoDuplicateObjectKeysOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoDuplicateObjectKeysOptions
})

#RuleWithNoDuplicateParametersOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoDuplicateParametersOptions
})

#RuleWithNoDuplicatePropertiesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoDuplicatePropertiesOptions
})

#RuleWithNoDuplicateSelectorsKeyframeBlockOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoDuplicateSelectorsKeyframeBlockOptions
})

#RuleWithNoDuplicateSelectorsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoDuplicateSelectorsOptions
})

#RuleWithNoDuplicateTestHooksOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoDuplicateTestHooksOptions
})

#RuleWithNoDuplicateTypeConstituentsOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoDuplicateTypeConstituentsOptions
})

#RuleWithNoDuplicateVariableNamesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoDuplicateVariableNamesOptions
})

#RuleWithNoDuplicatedSpreadPropsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoDuplicatedSpreadPropsOptions
})

#RuleWithNoDynamicDeleteOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoDynamicDeleteOptions
})

#RuleWithNoDynamicNamespaceImportAccessOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoDynamicNamespaceImportAccessOptions
})

#RuleWithNoDynamicRequireOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoDynamicRequireOptions
})

#RuleWithNoEagerArrayMethodsInLoopsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoEagerArrayMethodsInLoopsOptions
})

#RuleWithNoEmptyBlockOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoEmptyBlockOptions
})

#RuleWithNoEmptyBlockStatementsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoEmptyBlockStatementsOptions
})

#RuleWithNoEmptyCharacterClassInRegexOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoEmptyCharacterClassInRegexOptions
})

#RuleWithNoEmptyInterfaceOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoEmptyInterfaceOptions
})

#RuleWithNoEmptyObjectKeysOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoEmptyObjectKeysOptions
})

#RuleWithNoEmptyPatternOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoEmptyPatternOptions
})

#RuleWithNoEmptySourceOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoEmptySourceOptions
})

#RuleWithNoEmptyTypeParametersOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoEmptyTypeParametersOptions
})

#RuleWithNoEnumOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoEnumOptions
})

#RuleWithNoEqualsToNullOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoEqualsToNullOptions
})

#RuleWithNoErasingOperationOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoErasingOperationOptions
})

#RuleWithNoEvolvingTypesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoEvolvingTypesOptions
})

#RuleWithNoExcessiveClassesPerFileOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoExcessiveClassesPerFileOptions
})

#RuleWithNoExcessiveCognitiveComplexityOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoExcessiveCognitiveComplexityOptions
})

#RuleWithNoExcessiveLinesPerFileOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoExcessiveLinesPerFileOptions
})

#RuleWithNoExcessiveLinesPerFunctionOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoExcessiveLinesPerFunctionOptions
})

#RuleWithNoExcessiveNestedBlocksOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoExcessiveNestedBlocksOptions
})

#RuleWithNoExcessiveNestedCallbacksOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoExcessiveNestedCallbacksOptions
})

#RuleWithNoExcessiveNestedTestSuitesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoExcessiveNestedTestSuitesOptions
})

#RuleWithNoExcessiveSelectorClassesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoExcessiveSelectorClassesOptions
})

#RuleWithNoExcessiveSelectorComplexityOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoExcessiveSelectorComplexityOptions
})

#RuleWithNoExcessiveStatementsPerFunctionOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoExcessiveStatementsPerFunctionOptions
})

#RuleWithNoExplicitAnyOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoExplicitAnyOptions
})

#RuleWithNoExportedImportsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoExportedImportsOptions
})

#RuleWithNoExportsInTestOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoExportsInTestOptions
})

#RuleWithNoExtendNativeOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoExtendNativeOptions
})

#RuleWithNoExtraBooleanCastOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoExtraBooleanCastOptions
})

#RuleWithNoExtraNonNullAssertionOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoExtraNonNullAssertionOptions
})

#RuleWithNoFallthroughSwitchClauseOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoFallthroughSwitchClauseOptions
})

#RuleWithNoFlatMapIdentityOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoFlatMapIdentityOptions
})

#RuleWithNoFloatingPromisesOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoFloatingPromisesOptions
})

#RuleWithNoFocusedTestsOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoFocusedTestsOptions
})

#RuleWithNoForEachOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoForEachOptions
})

#RuleWithNoForInOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoForInOptions
})

#RuleWithNoFunctionAssignOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoFunctionAssignOptions
})

#RuleWithNoGlobalAssignOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoGlobalAssignOptions
})

#RuleWithNoGlobalDirnameFilenameOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoGlobalDirnameFilenameOptions
})

#RuleWithNoGlobalEvalOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoGlobalEvalOptions
})

#RuleWithNoGlobalIsFiniteOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoGlobalIsFiniteOptions
})

#RuleWithNoGlobalIsNanOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoGlobalIsNanOptions
})

#RuleWithNoGlobalObjectCallsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoGlobalObjectCallsOptions
})

#RuleWithNoHeadElementOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoHeadElementOptions
})

#RuleWithNoHeadImportInDocumentOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoHeadImportInDocumentOptions
})

#RuleWithNoHeaderScopeOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoHeaderScopeOptions
})

#RuleWithNoHexColorsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoHexColorsOptions
})

#RuleWithNoIdenticalTestTitleOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoIdenticalTestTitleOptions
})

#RuleWithNoImgElementOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoImgElementOptions
})

#RuleWithNoImplicitAnyLetOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoImplicitAnyLetOptions
})

#RuleWithNoImplicitBooleanOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoImplicitBooleanOptions
})

#RuleWithNoImplicitCoercionsOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoImplicitCoercionsOptions
})

#RuleWithNoImpliedEvalOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoImpliedEvalOptions
})

#RuleWithNoImportAssignOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoImportAssignOptions
})

#RuleWithNoImportCyclesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoImportCyclesOptions
})

#RuleWithNoImportantInKeyframeOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoImportantInKeyframeOptions
})

#RuleWithNoImportantStylesOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoImportantStylesOptions
})

#RuleWithNoIncrementDecrementOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoIncrementDecrementOptions
})

#RuleWithNoInferrableTypesOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoInferrableTypesOptions
})

#RuleWithNoInlineStylesOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoInlineStylesOptions
})

#RuleWithNoInnerDeclarationsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoInnerDeclarationsOptions
})

#RuleWithNoInteractiveElementToNoninteractiveRoleOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoInteractiveElementToNoninteractiveRoleOptions
})

#RuleWithNoInvalidBuiltinInstantiationOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoInvalidBuiltinInstantiationOptions
})

#RuleWithNoInvalidConstructorSuperOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoInvalidConstructorSuperOptions
})

#RuleWithNoInvalidDirectionInLinearGradientOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoInvalidDirectionInLinearGradientOptions
})

#RuleWithNoInvalidFetchOptionsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoInvalidFetchOptionsOptions
})

#RuleWithNoInvalidFileInputAcceptOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoInvalidFileInputAcceptOptions
})

#RuleWithNoInvalidGridAreasOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoInvalidGridAreasOptions
})

#RuleWithNoInvalidPositionAtImportRuleOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoInvalidPositionAtImportRuleOptions
})

#RuleWithNoInvalidPropertyInitValueOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoInvalidPropertyInitValueOptions
})

#RuleWithNoInvalidRemoveEventListenerOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoInvalidRemoveEventListenerOptions
})

#RuleWithNoInvalidThisOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoInvalidThisOptions
})

#RuleWithNoInvalidUseBeforeDeclarationOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoInvalidUseBeforeDeclarationOptions
})

#RuleWithNoIrregularWhitespaceOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoIrregularWhitespaceOptions
})

#RuleWithNoJsRestrictedPropertiesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoJsRestrictedPropertiesOptions
})

#RuleWithNoJsonUnsafeValuesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoJsonUnsafeValuesOptions
})

#RuleWithNoJsxLeakedDollarOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoJsxLeakedDollarOptions
})

#RuleWithNoJsxLiteralsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoJsxLiteralsOptions
})

#RuleWithNoJsxNamespaceOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoJsxNamespaceOptions
})

#RuleWithNoJsxPropsBindOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoJsxPropsBindOptions
})

#RuleWithNoLabelVarOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoLabelVarOptions
})

#RuleWithNoLabelWithoutControlOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoLabelWithoutControlOptions
})

#RuleWithNoLateCurrentTargetAccessOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoLateCurrentTargetAccessOptions
})

#RuleWithNoLateEventControlOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoLateEventControlOptions
})

#RuleWithNoLeakedRenderOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoLeakedRenderOptions
})

#RuleWithNoLoopFuncOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoLoopFuncOptions
})

#RuleWithNoMagicArrayFlatDepthOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoMagicArrayFlatDepthOptions
})

#RuleWithNoMagicNumbersOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoMagicNumbersOptions
})

#RuleWithNoMapSpreadOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoMapSpreadOptions
})

#RuleWithNoMeaninglessVoidOperatorOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoMeaninglessVoidOperatorOptions
})

#RuleWithNoMisleadingCharacterClassOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoMisleadingCharacterClassOptions
})

#RuleWithNoMisleadingInstantiatorOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoMisleadingInstantiatorOptions
})

#RuleWithNoMisleadingReturnTypeOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoMisleadingReturnTypeOptions
})

#RuleWithNoMismatchedMapKeyOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoMismatchedMapKeyOptions
})

#RuleWithNoMisplacedAssertionOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoMisplacedAssertionOptions
})

#RuleWithNoMisplacedListElementsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoMisplacedListElementsOptions
})

#RuleWithNoMisrefactoredShorthandAssignOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoMisrefactoredShorthandAssignOptions
})

#RuleWithNoMissingScssInterpolationOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoMissingScssInterpolationOptions
})

#RuleWithNoMissingThrowOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoMissingThrowOptions
})

#RuleWithNoMissingVarFunctionOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoMissingVarFunctionOptions
})

#RuleWithNoMisusedPromisesOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoMisusedPromisesOptions
})

#RuleWithNoMisusedSpreadOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoMisusedSpreadOptions
})

#RuleWithNoMultiAssignOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoMultiAssignOptions
})

#RuleWithNoMultilineStringOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoMultilineStringOptions
})

#RuleWithNoNamespaceImportOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoNamespaceImportOptions
})

#RuleWithNoNamespaceOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoNamespaceOptions
})

#RuleWithNoNegatedArrayPredicateOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoNegatedArrayPredicateOptions
})

#RuleWithNoNegationElseOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoNegationElseOptions
})

#RuleWithNoNegationInEqualityCheckOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoNegationInEqualityCheckOptions
})

#RuleWithNoNestedComponentDefinitionsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoNestedComponentDefinitionsOptions
})

#RuleWithNoNestedPromisesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoNestedPromisesOptions
})

#RuleWithNoNestedSwitchOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoNestedSwitchOptions
})

#RuleWithNoNestedTemplateLiteralsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoNestedTemplateLiteralsOptions
})

#RuleWithNoNestedTernaryOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoNestedTernaryOptions
})

#RuleWithNoNewArrayOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoNewArrayOptions
})

#RuleWithNoNewRequireOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoNewRequireOptions
})

#RuleWithNoNextAsyncClientComponentOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoNextAsyncClientComponentOptions
})

#RuleWithNoNodejsModulesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoNodejsModulesOptions
})

#RuleWithNoNonNullAssertedOptionalChainOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoNonNullAssertedOptionalChainOptions
})

#RuleWithNoNonNullAssertionOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoNonNullAssertionOptions
})

#RuleWithNoNonScalableViewportOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoNonScalableViewportOptions
})

#RuleWithNoNoninteractiveElementInteractionsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoNoninteractiveElementInteractionsOptions
})

#RuleWithNoNoninteractiveElementToInteractiveRoleOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoNoninteractiveElementToInteractiveRoleOptions
})

#RuleWithNoNoninteractiveTabindexOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoNoninteractiveTabindexOptions
})

#RuleWithNoNonoctalDecimalEscapeOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoNonoctalDecimalEscapeOptions
})

#RuleWithNoNullOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoNullOptions
})

#RuleWithNoNumberArgumentOutOfRangeOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoNumberArgumentOutOfRangeOptions
})

#RuleWithNoObjectConstructorOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoObjectConstructorOptions
})

#RuleWithNoObjectLiteralComparisonOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoObjectLiteralComparisonOptions
})

#RuleWithNoObsoleteAttributesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoObsoleteAttributesOptions
})

#RuleWithNoObsoleteTagsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoObsoleteTagsOptions
})

#RuleWithNoOctalEscapeOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoOctalEscapeOptions
})

#RuleWithNoOctalOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoOctalOptions
})

#RuleWithNoParameterAssignOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoParameterAssignOptions
})

#RuleWithNoParameterPropertiesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoParameterPropertiesOptions
})

#RuleWithNoParametersOnlyUsedInRecursionOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoParametersOnlyUsedInRecursionOptions
})

#RuleWithNoPathConcatOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoPathConcatOptions
})

#RuleWithNoPlaywrightElementHandleOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoPlaywrightElementHandleOptions
})

#RuleWithNoPlaywrightEvalOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoPlaywrightEvalOptions
})

#RuleWithNoPlaywrightForceOptionOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoPlaywrightForceOptionOptions
})

#RuleWithNoPlaywrightMissingAwaitOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoPlaywrightMissingAwaitOptions
})

#RuleWithNoPlaywrightNetworkidleOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoPlaywrightNetworkidleOptions
})

#RuleWithNoPlaywrightNthMethodsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoPlaywrightNthMethodsOptions
})

#RuleWithNoPlaywrightPagePauseOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoPlaywrightPagePauseOptions
})

#RuleWithNoPlaywrightUnsafeReferencesOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoPlaywrightUnsafeReferencesOptions
})

#RuleWithNoPlaywrightUselessAwaitOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoPlaywrightUselessAwaitOptions
})

#RuleWithNoPlaywrightWaitForNavigationOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoPlaywrightWaitForNavigationOptions
})

#RuleWithNoPlaywrightWaitForSelectorOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoPlaywrightWaitForSelectorOptions
})

#RuleWithNoPlaywrightWaitForTimeoutOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoPlaywrightWaitForTimeoutOptions
})

#RuleWithNoPositiveTabindexOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoPositiveTabindexOptions
})

#RuleWithNoPrecisionLossOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoPrecisionLossOptions
})

#RuleWithNoPrivateImportsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoPrivateImportsOptions
})

#RuleWithNoProcessEnvOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoProcessEnvOptions
})

#RuleWithNoProcessExitOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoProcessExitOptions
})

#RuleWithNoProcessGlobalOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoProcessGlobalOptions
})

#RuleWithNoPromiseExecutorReturnOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoPromiseExecutorReturnOptions
})

#RuleWithNoProtoOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoProtoOptions
})

#RuleWithNoPrototypeBuiltinsOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoPrototypeBuiltinsOptions
})

#RuleWithNoPseudoElementInFunctionalPseudoClassOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoPseudoElementInFunctionalPseudoClassOptions
})

#RuleWithNoQuickfixBiomeOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoQuickfixBiomeOptions
})

#RuleWithNoQwikUseVisibleTaskOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoQwikUseVisibleTaskOptions
})

#RuleWithNoReExportAllOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoReExportAllOptions
})

#RuleWithNoReactDirectStateMutationOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoReactDirectStateMutationOptions
})

#RuleWithNoReactForwardRefOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoReactForwardRefOptions
})

#RuleWithNoReactNativeDeepImportsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoReactNativeDeepImportsOptions
})

#RuleWithNoReactNativeLiteralColorsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoReactNativeLiteralColorsOptions
})

#RuleWithNoReactNativeRawTextOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoReactNativeRawTextOptions
})

#RuleWithNoReactObjectTypeAsDefaultPropOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoReactObjectTypeAsDefaultPropOptions
})

#RuleWithNoReactPropAssignmentsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoReactPropAssignmentsOptions
})

#RuleWithNoReactSpecificPropsOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoReactSpecificPropsOptions
})

#RuleWithNoReactStringRefsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoReactStringRefsOptions
})

#RuleWithNoRedeclareOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoRedeclareOptions
})

#RuleWithNoRedundantAltOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoRedundantAltOptions
})

#RuleWithNoRedundantDefaultExportOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoRedundantDefaultExportOptions
})

#RuleWithNoRedundantRolesOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoRedundantRolesOptions
})

#RuleWithNoRedundantTypeConstituentsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoRedundantTypeConstituentsOptions
})

#RuleWithNoRedundantUseStrictOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoRedundantUseStrictOptions
})

#RuleWithNoRenderReturnValueOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoRenderReturnValueOptions
})

#RuleWithNoRestrictedDependenciesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoRestrictedDependenciesOptions
})

#RuleWithNoRestrictedElementsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoRestrictedElementsOptions
})

#RuleWithNoRestrictedGlobalsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoRestrictedGlobalsOptions
})

#RuleWithNoRestrictedImportsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoRestrictedImportsOptions
})

#RuleWithNoRestrictedTypesOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoRestrictedTypesOptions
})

#RuleWithNoReturnArrayPushOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoReturnArrayPushOptions
})

#RuleWithNoReturnAssignOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoReturnAssignOptions
})

#RuleWithNoReturnInFinallyOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoReturnInFinallyOptions
})

#RuleWithNoRootTypeOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoRootTypeOptions
})

#RuleWithNoScriptUrlOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoScriptUrlOptions
})

#RuleWithNoScssNullComparisonOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoScssNullComparisonOptions
})

#RuleWithNoSecretsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoSecretsOptions
})

#RuleWithNoSelfAssignOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoSelfAssignOptions
})

#RuleWithNoSelfCompareOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoSelfCompareOptions
})

#RuleWithNoSelfImportOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoSelfImportOptions
})

#RuleWithNoSelfNestedLayerOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoSelfNestedLayerOptions
})

#RuleWithNoSetterReturnOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoSetterReturnOptions
})

#RuleWithNoShadowOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoShadowOptions
})

#RuleWithNoShadowRestrictedNamesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoShadowRestrictedNamesOptions
})

#RuleWithNoSharedBranchCodeOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoSharedBranchCodeOptions
})

#RuleWithNoShortTimeValuesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoShortTimeValuesOptions
})

#RuleWithNoShorthandPropertyOverridesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoShorthandPropertyOverridesOptions
})

#RuleWithNoShoutyConstantsOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoShoutyConstantsOptions
})

#RuleWithNoSinglePromiseInPromiseMethodsOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoSinglePromiseInPromiseMethodsOptions
})

#RuleWithNoSkippedTestsOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoSkippedTestsOptions
})

#RuleWithNoSolidDestructuredPropsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoSolidDestructuredPropsOptions
})

#RuleWithNoSparseArrayOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoSparseArrayOptions
})

#RuleWithNoStaticElementInteractionsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoStaticElementInteractionsOptions
})

#RuleWithNoStaticOnlyClassOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoStaticOnlyClassOptions
})

#RuleWithNoStringCaseMismatchOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoStringCaseMismatchOptions
})

#RuleWithNoSubstrOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoSubstrOptions
})

#RuleWithNoSubtractionComparisonOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoSubtractionComparisonOptions
})

#RuleWithNoSuspiciousSemicolonInJsxOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoSuspiciousSemicolonInJsxOptions
})

#RuleWithNoSvelteAddEventListenerOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoSvelteAddEventListenerOptions
})

#RuleWithNoSvelteAsyncStoreOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoSvelteAsyncStoreOptions
})

#RuleWithNoSvelteAtDebugTagsOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoSvelteAtDebugTagsOptions
})

#RuleWithNoSvelteAtHtmlTagsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoSvelteAtHtmlTagsOptions
})

#RuleWithNoSvelteBindValueOnCheckableInputsOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoSvelteBindValueOnCheckableInputsOptions
})

#RuleWithNoSvelteClassDirectiveOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoSvelteClassDirectiveOptions
})

#RuleWithNoSvelteExportLetOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoSvelteExportLetOptions
})

#RuleWithNoSvelteIgnoredUnsubscribeOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoSvelteIgnoredUnsubscribeOptions
})

#RuleWithNoSvelteInspectOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoSvelteInspectOptions
})

#RuleWithNoSvelteInternalOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoSvelteInternalOptions
})

#RuleWithNoSvelteLegacyConstOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoSvelteLegacyConstOptions
})

#RuleWithNoSvelteObjectInTextMustachesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoSvelteObjectInTextMustachesOptions
})

#RuleWithNoSvelteUnnecessaryStateWrapOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoSvelteUnnecessaryStateWrapOptions
})

#RuleWithNoSvelteUselessDerivedByOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoSvelteUselessDerivedByOptions
})

#RuleWithNoSvgWithoutTitleOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoSvgWithoutTitleOptions
})

#RuleWithNoSwitchDeclarationsOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoSwitchDeclarationsOptions
})

#RuleWithNoSyncMethodsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoSyncMethodsOptions
})

#RuleWithNoSyncScriptsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoSyncScriptsOptions
})

#RuleWithNoTailwindArbitraryValueOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoTailwindArbitraryValueOptions
})

#RuleWithNoTailwindLegacyUtilitiesOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoTailwindLegacyUtilitiesOptions
})

#RuleWithNoTailwindRawColorsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoTailwindRawColorsOptions
})

#RuleWithNoTailwindRestrictedClassesOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoTailwindRestrictedClassesOptions
})

#RuleWithNoTailwindRestyledComponentsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoTailwindRestyledComponentsOptions
})

#RuleWithNoTanstackQueryRestDestructuringOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoTanstackQueryRestDestructuringOptions
})

#RuleWithNoTanstackQueryVoidQueryFnOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoTanstackQueryVoidQueryFnOptions
})

#RuleWithNoTemplateCurlyInStringOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoTemplateCurlyInStringOptions
})

#RuleWithNoTernaryOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoTernaryOptions
})

#RuleWithNoThenPropertyOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoThenPropertyOptions
})

#RuleWithNoThisInStaticOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoThisInStaticOptions
})

#RuleWithNoThisOutsideOfClassOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoThisOutsideOfClassOptions
})

#RuleWithNoTopLevelLiteralsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoTopLevelLiteralsOptions
})

#RuleWithNoTripleSlashReferenceOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoTripleSlashReferenceOptions
})

#RuleWithNoTsIgnoreOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoTsIgnoreOptions
})

#RuleWithNoUnassignedVariablesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoUnassignedVariablesOptions
})

#RuleWithNoUndeclaredClassesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoUndeclaredClassesOptions
})

#RuleWithNoUndeclaredCustomPropertiesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoUndeclaredCustomPropertiesOptions
})

#RuleWithNoUndeclaredDependenciesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoUndeclaredDependenciesOptions
})

#RuleWithNoUndeclaredEnvVarsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoUndeclaredEnvVarsOptions
})

#RuleWithNoUndeclaredVariablesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoUndeclaredVariablesOptions
})

#RuleWithNoUninvokedArrayCallbackOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoUninvokedArrayCallbackOptions
})

#RuleWithNoUnknownAtRulesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoUnknownAtRulesOptions
})

#RuleWithNoUnknownAttributeOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoUnknownAttributeOptions
})

#RuleWithNoUnknownFunctionOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoUnknownFunctionOptions
})

#RuleWithNoUnknownMediaFeatureNameOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoUnknownMediaFeatureNameOptions
})

#RuleWithNoUnknownPropertyOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoUnknownPropertyOptions
})

#RuleWithNoUnknownPseudoClassOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoUnknownPseudoClassOptions
})

#RuleWithNoUnknownPseudoElementOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoUnknownPseudoElementOptions
})

#RuleWithNoUnknownTypeSelectorOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoUnknownTypeSelectorOptions
})

#RuleWithNoUnknownUnitOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoUnknownUnitOptions
})

#RuleWithNoUnmatchableAnbSelectorOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoUnmatchableAnbSelectorOptions
})

#RuleWithNoUnmodifiedLoopConditionOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoUnmodifiedLoopConditionOptions
})

#RuleWithNoUnnecessaryConditionsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoUnnecessaryConditionsOptions
})

#RuleWithNoUnnecessaryStringTrimOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoUnnecessaryStringTrimOptions
})

#RuleWithNoUnnecessaryTemplateExpressionOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoUnnecessaryTemplateExpressionOptions
})

#RuleWithNoUnreachableOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoUnreachableOptions
})

#RuleWithNoUnreachableSuperOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoUnreachableSuperOptions
})

#RuleWithNoUnreadableForOfExpressionOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoUnreadableForOfExpressionOptions
})

#RuleWithNoUnreadableIifeOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoUnreadableIifeOptions
})

#RuleWithNoUnresolvedDefaultImportOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoUnresolvedDefaultImportOptions
})

#RuleWithNoUnresolvedImportsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoUnresolvedImportsOptions
})

#RuleWithNoUnsafeDeclarationMergingOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoUnsafeDeclarationMergingOptions
})

#RuleWithNoUnsafeFinallyOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoUnsafeFinallyOptions
})

#RuleWithNoUnsafeIframeSandboxOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoUnsafeIframeSandboxOptions
})

#RuleWithNoUnsafeNegationOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoUnsafeNegationOptions
})

#RuleWithNoUnsafeOptionalChainingOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoUnsafeOptionalChainingOptions
})

#RuleWithNoUnsafePlusOperandsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoUnsafePlusOperandsOptions
})

#RuleWithNoUnsafeReturnOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoUnsafeReturnOptions
})

#RuleWithNoUnsafeTypeAssertionOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoUnsafeTypeAssertionOptions
})

#RuleWithNoUnsafeUnaryMinusOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoUnsafeUnaryMinusOptions
})

#RuleWithNoUntrustedLicensesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoUntrustedLicensesOptions
})

#RuleWithNoUnusedClassesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoUnusedClassesOptions
})

#RuleWithNoUnusedExpressionsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoUnusedExpressionsOptions
})

#RuleWithNoUnusedFunctionParametersOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoUnusedFunctionParametersOptions
})

#RuleWithNoUnusedImportsOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoUnusedImportsOptions
})

#RuleWithNoUnusedInstantiationOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoUnusedInstantiationOptions
})

#RuleWithNoUnusedLabelsOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoUnusedLabelsOptions
})

#RuleWithNoUnusedPrivateClassMembersOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoUnusedPrivateClassMembersOptions
})

#RuleWithNoUnusedTemplateLiteralOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoUnusedTemplateLiteralOptions
})

#RuleWithNoUnusedVariablesOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoUnusedVariablesOptions
})

#RuleWithNoUnwantedPolyfillioOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoUnwantedPolyfillioOptions
})

#RuleWithNoUselessAssignmentOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoUselessAssignmentOptions
})

#RuleWithNoUselessAwaitOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoUselessAwaitOptions
})

#RuleWithNoUselessCallOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoUselessCallOptions
})

#RuleWithNoUselessCatchBindingOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoUselessCatchBindingOptions
})

#RuleWithNoUselessCatchOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoUselessCatchOptions
})

#RuleWithNoUselessConstructorOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoUselessConstructorOptions
})

#RuleWithNoUselessContinueOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoUselessContinueOptions
})

#RuleWithNoUselessDateGetTimeOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoUselessDateGetTimeOptions
})

#RuleWithNoUselessElseOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoUselessElseOptions
})

#RuleWithNoUselessEmptyExportOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoUselessEmptyExportOptions
})

#RuleWithNoUselessEscapeInRegexOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoUselessEscapeInRegexOptions
})

#RuleWithNoUselessEscapeInStringOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoUselessEscapeInStringOptions
})

#RuleWithNoUselessFallbackInSpreadOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoUselessFallbackInSpreadOptions
})

#RuleWithNoUselessFragmentsOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoUselessFragmentsOptions
})

#RuleWithNoUselessLabelOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoUselessLabelOptions
})

#RuleWithNoUselessLengthCheckOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoUselessLengthCheckOptions
})

#RuleWithNoUselessLoneBlockStatementsOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoUselessLoneBlockStatementsOptions
})

#RuleWithNoUselessParameterPropertyAssignmentOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoUselessParameterPropertyAssignmentOptions
})

#RuleWithNoUselessQualifierOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoUselessQualifierOptions
})

#RuleWithNoUselessRecursionOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoUselessRecursionOptions
})

#RuleWithNoUselessRegexBackrefsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoUselessRegexBackrefsOptions
})

#RuleWithNoUselessRenameOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoUselessRenameOptions
})

#RuleWithNoUselessReturnOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoUselessReturnOptions
})

#RuleWithNoUselessSpliceOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoUselessSpliceOptions
})

#RuleWithNoUselessSpreadOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoUselessSpreadOptions
})

#RuleWithNoUselessStringConcatOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoUselessStringConcatOptions
})

#RuleWithNoUselessStringRawOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoUselessStringRawOptions
})

#RuleWithNoUselessSwitchCaseOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoUselessSwitchCaseOptions
})

#RuleWithNoUselessTernaryOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoUselessTernaryOptions
})

#RuleWithNoUselessThisAliasOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoUselessThisAliasOptions
})

#RuleWithNoUselessTypeAssertionOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoUselessTypeAssertionOptions
})

#RuleWithNoUselessTypeConstraintOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoUselessTypeConstraintOptions
})

#RuleWithNoUselessTypeConversionOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoUselessTypeConversionOptions
})

#RuleWithNoUselessUndefinedInitializationOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoUselessUndefinedInitializationOptions
})

#RuleWithNoUselessUndefinedOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoUselessUndefinedOptions
})

#RuleWithNoValueAtRuleOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoValueAtRuleOptions
})

#RuleWithNoVarOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoVarOptions
})

#RuleWithNoVoidElementsWithChildrenOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoVoidElementsWithChildrenOptions
})

#RuleWithNoVoidOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVoidOptions
})

#RuleWithNoVoidTypeReturnOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVoidTypeReturnOptions
})

#RuleWithNoVueArrowFuncInWatchOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoVueArrowFuncInWatchOptions
})

#RuleWithNoVueAsyncComputedOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueAsyncComputedOptions
})

#RuleWithNoVueBooleanDefaultOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueBooleanDefaultOptions
})

#RuleWithNoVueChildContentOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoVueChildContentOptions
})

#RuleWithNoVueComputedPropertiesInDataOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueComputedPropertiesInDataOptions
})

#RuleWithNoVueDataObjectDeclarationOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoVueDataObjectDeclarationOptions
})

#RuleWithNoVueDefineModelDefaultOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueDefineModelDefaultOptions
})

#RuleWithNoVueDeprecatedConfigKeyCodesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueDeprecatedConfigKeyCodesOptions
})

#RuleWithNoVueDeprecatedDeleteSetOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueDeprecatedDeleteSetOptions
})

#RuleWithNoVueDeprecatedDestroyedLifecycleOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoVueDeprecatedDestroyedLifecycleOptions
})

#RuleWithNoVueDeprecatedEventsApiOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueDeprecatedEventsApiOptions
})

#RuleWithNoVueDeprecatedFilterOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueDeprecatedFilterOptions
})

#RuleWithNoVueDeprecatedFunctionalTemplateOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueDeprecatedFunctionalTemplateOptions
})

#RuleWithNoVueDeprecatedHtmlElementIsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueDeprecatedHtmlElementIsOptions
})

#RuleWithNoVueDeprecatedInlineTemplateOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueDeprecatedInlineTemplateOptions
})

#RuleWithNoVueDeprecatedListenersOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueDeprecatedListenersOptions
})

#RuleWithNoVueDeprecatedModelDefinitionOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueDeprecatedModelDefinitionOptions
})

#RuleWithNoVueDeprecatedPropsDefaultThisOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueDeprecatedPropsDefaultThisOptions
})

#RuleWithNoVueDeprecatedRouterLinkTagPropOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueDeprecatedRouterLinkTagPropOptions
})

#RuleWithNoVueDeprecatedScopeAttributeOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueDeprecatedScopeAttributeOptions
})

#RuleWithNoVueDeprecatedScopedSlotsOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoVueDeprecatedScopedSlotsOptions
})

#RuleWithNoVueDeprecatedSlotAttributeOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueDeprecatedSlotAttributeOptions
})

#RuleWithNoVueDeprecatedSlotScopeOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoVueDeprecatedSlotScopeOptions
})

#RuleWithNoVueDeprecatedVBindSyncOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoVueDeprecatedVBindSyncOptions
})

#RuleWithNoVueDeprecatedVIsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueDeprecatedVIsOptions
})

#RuleWithNoVueDeprecatedVOnNativeModifierOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueDeprecatedVOnNativeModifierOptions
})

#RuleWithNoVueDuplicateKeysOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueDuplicateKeysOptions
})

#RuleWithNoVueExcessivePropsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueExcessivePropsOptions
})

#RuleWithNoVueExportInScriptSetupOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueExportInScriptSetupOptions
})

#RuleWithNoVueExposeAfterAwaitOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueExposeAfterAwaitOptions
})

#RuleWithNoVueImportCompilerMacrosOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueImportCompilerMacrosOptions
})

#RuleWithNoVueLifecycleAfterAwaitOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueLifecycleAfterAwaitOptions
})

#RuleWithNoVueLoneTemplateOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueLoneTemplateOptions
})

#RuleWithNoVueMixinOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueMixinOptions
})

#RuleWithNoVueMultipleObjectsInClassOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueMultipleObjectsInClassOptions
})

#RuleWithNoVueMultipleSlotArgsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueMultipleSlotArgsOptions
})

#RuleWithNoVueMutatingPropsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueMutatingPropsOptions
})

#RuleWithNoVueOptionsApiOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueOptionsApiOptions
})

#RuleWithNoVueRefAsOperandOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueRefAsOperandOptions
})

#RuleWithNoVueRefObjectReactivityLossOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueRefObjectReactivityLossOptions
})

#RuleWithNoVueRequiredPropWithDefaultOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoVueRequiredPropWithDefaultOptions
})

#RuleWithNoVueReservedKeysOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueReservedKeysOptions
})

#RuleWithNoVueReservedPropsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueReservedPropsOptions
})

#RuleWithNoVueRestrictedCallAfterAwaitOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueRestrictedCallAfterAwaitOptions
})

#RuleWithNoVueRestrictedVOnOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueRestrictedVOnOptions
})

#RuleWithNoVueRootVIfOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueRootVIfOptions
})

#RuleWithNoVueSetupPropsReactivityLossOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueSetupPropsReactivityLossOptions
})

#RuleWithNoVueShadowNativeEventsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueShadowNativeEventsOptions
})

#RuleWithNoVueSideEffectsInComputedOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueSideEffectsInComputedOptions
})

#RuleWithNoVueTemplateKeyOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueTemplateKeyOptions
})

#RuleWithNoVueTemplateShadowOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueTemplateShadowOptions
})

#RuleWithNoVueTextareaMustacheOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueTextareaMustacheOptions
})

#RuleWithNoVueThisInBeforeRouteEnterOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueThisInBeforeRouteEnterOptions
})

#RuleWithNoVueThisInTemplateOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoVueThisInTemplateOptions
})

#RuleWithNoVueUndeclaredDirectivesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueUndeclaredDirectivesOptions
})

#RuleWithNoVueUndeclaredEmitsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueUndeclaredEmitsOptions
})

#RuleWithNoVueUndeclaredPropertiesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueUndeclaredPropertiesOptions
})

#RuleWithNoVueUndeclaredSlotsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueUndeclaredSlotsOptions
})

#RuleWithNoVueUnusedEmitDeclarationsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueUnusedEmitDeclarationsOptions
})

#RuleWithNoVueUnusedRefsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueUnusedRefsOptions
})

#RuleWithNoVueUselessTemplateAttributesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueUselessTemplateAttributesOptions
})

#RuleWithNoVueUselessVBindOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoVueUselessVBindOptions
})

#RuleWithNoVueVForTemplateKeyOnChildOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueVForTemplateKeyOnChildOptions
})

#RuleWithNoVueVHtmlOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueVHtmlOptions
})

#RuleWithNoVueVIfWithVForOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueVIfWithVForOptions
})

#RuleWithNoVueVOnNumberValuesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueVOnNumberValuesOptions
})

#RuleWithNoVueVTextOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueVTextOptions
})

#RuleWithNoVueVTextVHtmlOnComponentOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueVTextVHtmlOnComponentOptions
})

#RuleWithNoVueWatchAfterAwaitOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoVueWatchAfterAwaitOptions
})

#RuleWithNoWithOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoWithOptions
})

#RuleWithNoXorAsExponentiationOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoXorAsExponentiationOptions
})

#RuleWithNoYamlBooleanKeysOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoYamlBooleanKeysOptions
})

#RuleWithNoYamlEmptyMapKeysOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoYamlEmptyMapKeysOptions
})

#RuleWithNoYamlEmptyMapValuesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoYamlEmptyMapValuesOptions
})

#RuleWithNoYamlEmptySequenceEntriesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #NoYamlEmptySequenceEntriesOptions
})

#RuleWithNoYodaExpressionOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoYodaExpressionOptions
})

#RuleWithNoZeroFractionsOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoZeroFractionsOptions
})

#RuleWithNoZeroLengthUnitOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #NoZeroLengthUnitOptions
})

#RuleWithUseAccessorPairsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseAccessorPairsOptions
})

#RuleWithUseAdjacentOverloadSignaturesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseAdjacentOverloadSignaturesOptions
})

#RuleWithUseAltTextOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseAltTextOptions
})

#RuleWithUseAnchorContentOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseAnchorContentOptions
})

#RuleWithUseAriaActivedescendantWithTabindexOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseAriaActivedescendantWithTabindexOptions
})

#RuleWithUseAriaPropsForRoleOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseAriaPropsForRoleOptions
})

#RuleWithUseAriaPropsSupportedByRoleOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseAriaPropsSupportedByRoleOptions
})

#RuleWithUseArrayFindOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseArrayFindOptions
})

#RuleWithUseArrayLiteralsOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseArrayLiteralsOptions
})

#RuleWithUseArraySomeOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseArraySomeOptions
})

#RuleWithUseArraySortCompareOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseArraySortCompareOptions
})

#RuleWithUseArrowFunctionOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseArrowFunctionOptions
})

#RuleWithUseAsConstAssertionOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseAsConstAssertionOptions
})

#RuleWithUseAstroClientOnlyDirectiveValueOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseAstroClientOnlyDirectiveValueOptions
})

#RuleWithUseAtIndexOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseAtIndexOptions
})

#RuleWithUseAtomicUpdatesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseAtomicUpdatesOptions
})

#RuleWithUseAwaitOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseAwaitOptions
})

#RuleWithUseAwaitThenableOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseAwaitThenableOptions
})

#RuleWithUseBaselineOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseBaselineOptions
})

#RuleWithUseBetterDomTraversingOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseBetterDomTraversingOptions
})

#RuleWithUseBigintLiteralsOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseBigintLiteralsOptions
})

#RuleWithUseBiomeIgnoreFolderOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseBiomeIgnoreFolderOptions
})

#RuleWithUseBlockStatementOverIifeOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseBlockStatementOverIifeOptions
})

#RuleWithUseBlockStatementsOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseBlockStatementsOptions
})

#RuleWithUseButtonTypeOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseButtonTypeOptions
})

#RuleWithUseCalledWithOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseCalledWithOptions
})

#RuleWithUseCapitalizedConstructorsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseCapitalizedConstructorsOptions
})

#RuleWithUseCatchErrorNameOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseCatchErrorNameOptions
})

#RuleWithUseCollapsedElseIfOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseCollapsedElseIfOptions
})

#RuleWithUseCollapsedIfOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseCollapsedIfOptions
})

#RuleWithUseComponentExportOnlyModulesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseComponentExportOnlyModulesOptions
})

#RuleWithUseConsistentArrayTypeOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseConsistentArrayTypeOptions
})

#RuleWithUseConsistentArrowReturnOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseConsistentArrowReturnOptions
})

#RuleWithUseConsistentBlockLangOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseConsistentBlockLangOptions
})

#RuleWithUseConsistentBooleanNameOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseConsistentBooleanNameOptions
})

#RuleWithUseConsistentBuiltinInstantiationOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseConsistentBuiltinInstantiationOptions
})

#RuleWithUseConsistentCurlyBracesOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseConsistentCurlyBracesOptions
})

#RuleWithUseConsistentEnumValueTypeOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseConsistentEnumValueTypeOptions
})

#RuleWithUseConsistentFontWeightNotationOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseConsistentFontWeightNotationOptions
})

#RuleWithUseConsistentFunctionStyleOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseConsistentFunctionStyleOptions
})

#RuleWithUseConsistentGraphqlDescriptionsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseConsistentGraphqlDescriptionsOptions
})

#RuleWithUseConsistentHeadingLevelOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseConsistentHeadingLevelOptions
})

#RuleWithUseConsistentJsonFileReadOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseConsistentJsonFileReadOptions
})

#RuleWithUseConsistentLightnessNotationOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseConsistentLightnessNotationOptions
})

#RuleWithUseConsistentMemberAccessibilityOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseConsistentMemberAccessibilityOptions
})

#RuleWithUseConsistentMethodSignaturesOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseConsistentMethodSignaturesOptions
})

#RuleWithUseConsistentObjectDefinitionsOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseConsistentObjectDefinitionsOptions
})

#RuleWithUseConsistentObjectKeysOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseConsistentObjectKeysOptions
})

#RuleWithUseConsistentTestItOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseConsistentTestItOptions
})

#RuleWithUseConsistentTupleLabelsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseConsistentTupleLabelsOptions
})

#RuleWithUseConsistentTypeDefinitionsOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseConsistentTypeDefinitionsOptions
})

#RuleWithUseConsistentUnicodeBomOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseConsistentUnicodeBomOptions
})

#RuleWithUseConstOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseConstOptions
})

#RuleWithUseControlLabelOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseControlLabelOptions
})

#RuleWithUseDateNowOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseDateNowOptions
})

#RuleWithUseDefaultParameterLastOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseDefaultParameterLastOptions
})

#RuleWithUseDefaultSwitchClauseLastOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseDefaultSwitchClauseLastOptions
})

#RuleWithUseDefaultSwitchClauseOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseDefaultSwitchClauseOptions
})

#RuleWithUseDeprecatedDateOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseDeprecatedDateOptions
})

#RuleWithUseDeprecatedReasonOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseDeprecatedReasonOptions
})

#RuleWithUseDestructuringOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseDestructuringOptions
})

#RuleWithUseDisposablesOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseDisposablesOptions
})

#RuleWithUseDomNodeTextContentOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseDomNodeTextContentOptions
})

#RuleWithUseDomQuerySelectorOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseDomQuerySelectorOptions
})

#RuleWithUseEnumInitializersOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseEnumInitializersOptions
})

#RuleWithUseErrorCauseOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseErrorCauseOptions
})

#RuleWithUseErrorMessageOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseErrorMessageOptions
})

#RuleWithUseExhaustiveDependenciesOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseExhaustiveDependenciesOptions
})

#RuleWithUseExhaustiveSwitchCasesOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseExhaustiveSwitchCasesOptions
})

#RuleWithUseExpectOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseExpectOptions
})

#RuleWithUseExpectToContainOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseExpectToContainOptions
})

#RuleWithUseExpectToHaveBeenCalledOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseExpectToHaveBeenCalledOptions
})

#RuleWithUseExpectToHaveBeenCalledTimesOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseExpectToHaveBeenCalledTimesOptions
})

#RuleWithUseExplicitLengthCheckOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseExplicitLengthCheckOptions
})

#RuleWithUseExplicitReturnTypeOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseExplicitReturnTypeOptions
})

#RuleWithUseExplicitTypeOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseExplicitTypeOptions
})

#RuleWithUseExponentiationOperatorOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseExponentiationOperatorOptions
})

#RuleWithUseExportTypeOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseExportTypeOptions
})

#RuleWithUseExportsLastOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseExportsLastOptions
})

#RuleWithUseFencedCodeLanguageOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseFencedCodeLanguageOptions
})

#RuleWithUseFilenamingConventionOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseFilenamingConventionOptions
})

#RuleWithUseFlatMapOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseFlatMapOptions
})

#RuleWithUseFlatMathMinMaxOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseFlatMathMinMaxOptions
})

#RuleWithUseFocusableInteractiveOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseFocusableInteractiveOptions
})

#RuleWithUseForOfOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseForOfOptions
})

#RuleWithUseFragmentSyntaxOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseFragmentSyntaxOptions
})

#RuleWithUseGenericFontNamesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseGenericFontNamesOptions
})

#RuleWithUseGetterReturnOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseGetterReturnOptions
})

#RuleWithUseGlobalRegexInMatchAllOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseGlobalRegexInMatchAllOptions
})

#RuleWithUseGlobalRegexInReplaceAllOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseGlobalRegexInReplaceAllOptions
})

#RuleWithUseGlobalThisOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseGlobalThisOptions
})

#RuleWithUseGoogleFontDisplayOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseGoogleFontDisplayOptions
})

#RuleWithUseGoogleFontPreconnectOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseGoogleFontPreconnectOptions
})

#RuleWithUseGraphqlNamedOperationsOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseGraphqlNamedOperationsOptions
})

#RuleWithUseGraphqlNamingConventionOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseGraphqlNamingConventionOptions
})

#RuleWithUseGroupedAccessorPairsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseGroupedAccessorPairsOptions
})

#RuleWithUseGuardForInOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseGuardForInOptions
})

#RuleWithUseHeadingContentOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseHeadingContentOptions
})

#RuleWithUseHookAtTopLevelOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseHookAtTopLevelOptions
})

#RuleWithUseHtmlLangOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseHtmlLangOptions
})

#RuleWithUseIframeSandboxOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseIframeSandboxOptions
})

#RuleWithUseIframeTitleOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseIframeTitleOptions
})

#RuleWithUseImageSizeOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseImageSizeOptions
})

#RuleWithUseImportExtensionsOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseImportExtensionsOptions
})

#RuleWithUseImportTypeOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseImportTypeOptions
})

#RuleWithUseImportsFirstOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseImportsFirstOptions
})

#RuleWithUseIncludesOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseIncludesOptions
})

#RuleWithUseIndexOfOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseIndexOfOptions
})

#RuleWithUseInlineScriptIdOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseInlineScriptIdOptions
})

#RuleWithUseInputNameOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseInputNameOptions
})

#RuleWithUseIsArrayOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseIsArrayOptions
})

#RuleWithUseIsNanOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseIsNanOptions
})

#RuleWithUseIterableCallbackReturnOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseIterableCallbackReturnOptions
})

#RuleWithUseIteratorZipOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseIteratorZipOptions
})

#RuleWithUseJsonImportAttributesOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseJsonImportAttributesOptions
})

#RuleWithUseJsxKeyInIterableOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseJsxKeyInIterableOptions
})

#RuleWithUseKeyWithClickEventsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseKeyWithClickEventsOptions
})

#RuleWithUseKeyWithMouseEventsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseKeyWithMouseEventsOptions
})

#RuleWithUseLayeredStylesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseLayeredStylesOptions
})

#RuleWithUseLiteralEnumMembersOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseLiteralEnumMembersOptions
})

#RuleWithUseLiteralKeysOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseLiteralKeysOptions
})

#RuleWithUseLogicalPropertiesOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseLogicalPropertiesOptions
})

#RuleWithUseLoneAnonymousOperationOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseLoneAnonymousOperationOptions
})

#RuleWithUseLoneExecutableDefinitionOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseLoneExecutableDefinitionOptions
})

#RuleWithUseLowercaseTestTitleOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseLowercaseTestTitleOptions
})

#RuleWithUseMatchingFunctionNameOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseMatchingFunctionNameOptions
})

#RuleWithUseMathAbsOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseMathAbsOptions
})

#RuleWithUseMathMinMaxOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseMathMinMaxOptions
})

#RuleWithUseMathTruncOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseMathTruncOptions
})

#RuleWithUseMaxParamsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseMaxParamsOptions
})

#RuleWithUseMediaCaptionOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseMediaCaptionOptions
})

#RuleWithUseModernMathApisOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseModernMathApisOptions
})

#RuleWithUseNamedCaptureGroupOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseNamedCaptureGroupOptions
})

#RuleWithUseNamedFunctionOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseNamedFunctionOptions
})

#RuleWithUseNamedLayerOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseNamedLayerOptions
})

#RuleWithUseNamespaceKeywordOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseNamespaceKeywordOptions
})

#RuleWithUseNamingConventionOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseNamingConventionOptions
})

#RuleWithUseNextScriptForGoogleAnalyticsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseNextScriptForGoogleAnalyticsOptions
})

#RuleWithUseNodeAssertStrictOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseNodeAssertStrictOptions
})

#RuleWithUseNodejsImportProtocolOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseNodejsImportProtocolOptions
})

#RuleWithUseNullishCoalescingOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseNullishCoalescingOptions
})

#RuleWithUseNumberNamespaceOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseNumberNamespaceOptions
})

#RuleWithUseNumberToFixedDigitsArgumentOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseNumberToFixedDigitsArgumentOptions
})

#RuleWithUseNumericLiteralsOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseNumericLiteralsOptions
})

#RuleWithUseNumericSeparatorsOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseNumericSeparatorsOptions
})

#RuleWithUseObjectFromEntriesOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseObjectFromEntriesOptions
})

#RuleWithUseObjectSpreadOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseObjectSpreadOptions
})

#RuleWithUseOptionalChainOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseOptionalChainOptions
})

#RuleWithUsePackageJsonCpuOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UsePackageJsonCpuOptions
})

#RuleWithUsePackageJsonEnginesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UsePackageJsonEnginesOptions
})

#RuleWithUsePackageJsonValidCpuOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UsePackageJsonValidCpuOptions
})

#RuleWithUsePackageJsonValidEnginesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UsePackageJsonValidEnginesOptions
})

#RuleWithUsePackageJsonValidLicenseOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UsePackageJsonValidLicenseOptions
})

#RuleWithUseParseIntRadixOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseParseIntRadixOptions
})

#RuleWithUsePlaywrightValidDescribeCallbackOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UsePlaywrightValidDescribeCallbackOptions
})

#RuleWithUsePromiseRejectErrorsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UsePromiseRejectErrorsOptions
})

#RuleWithUseQwikClasslistOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseQwikClasslistOptions
})

#RuleWithUseQwikLoaderLocationOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseQwikLoaderLocationOptions
})

#RuleWithUseQwikMethodUsageOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseQwikMethodUsageOptions
})

#RuleWithUseQwikValidLexicalScopeOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseQwikValidLexicalScopeOptions
})

#RuleWithUseReactAsyncServerFunctionOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseReactAsyncServerFunctionOptions
})

#RuleWithUseReactCompilerOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseReactCompilerOptions
})

#RuleWithUseReactFunctionComponentDefinitionOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseReactFunctionComponentDefinitionOptions
})

#RuleWithUseReactFunctionComponentsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseReactFunctionComponentsOptions
})

#RuleWithUseReactNamingConventionOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseReactNamingConventionOptions
})

#RuleWithUseReactNativePlatformComponentsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseReactNativePlatformComponentsOptions
})

#RuleWithUseReactNativeValidPlatformColorsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseReactNativeValidPlatformColorsOptions
})

#RuleWithUseReadonlyClassPropertiesOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseReadonlyClassPropertiesOptions
})

#RuleWithUseReduceTypeParameterOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseReduceTypeParameterOptions
})

#RuleWithUseRegexLiteralsOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseRegexLiteralsOptions
})

#RuleWithUseRegexpExecOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseRegexpExecOptions
})

#RuleWithUseRegexpTestOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseRegexpTestOptions
})

#RuleWithUseRequiredScriptsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseRequiredScriptsOptions
})

#RuleWithUseScopedStylesOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseScopedStylesOptions
})

#RuleWithUseSelfClosingElementsOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseSelfClosingElementsOptions
})

#RuleWithUseSemanticElementsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseSemanticElementsOptions
})

#RuleWithUseSetSizeOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseSetSizeOptions
})

#RuleWithUseShorthandAssignOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseShorthandAssignOptions
})

#RuleWithUseShorthandFunctionTypeOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseShorthandFunctionTypeOptions
})

#RuleWithUseSimpleNumberKeysOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseSimpleNumberKeysOptions
})

#RuleWithUseSimplifiedBooleanReturnOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseSimplifiedBooleanReturnOptions
})

#RuleWithUseSimplifiedLogicExpressionOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseSimplifiedLogicExpressionOptions
})

#RuleWithUseSingleJsDocAsteriskOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseSingleJsDocAsteriskOptions
})

#RuleWithUseSingleTopLevelHeadingOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseSingleTopLevelHeadingOptions
})

#RuleWithUseSingleVarDeclaratorOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseSingleVarDeclaratorOptions
})

#RuleWithUseSolidForComponentOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseSolidForComponentOptions
})

#RuleWithUseSpreadOverApplyOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseSpreadOverApplyOptions
})

#RuleWithUseSpyOnOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseSpyOnOptions
})

#RuleWithUseStaticResponseMethodsOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseStaticResponseMethodsOptions
})

#RuleWithUseStrictBooleanExpressionsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseStrictBooleanExpressionsOptions
})

#RuleWithUseStrictModeOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseStrictModeOptions
})

#RuleWithUseStringStartsEndsWithOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseStringStartsEndsWithOptions
})

#RuleWithUseSvelteEventDispatcherTypesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseSvelteEventDispatcherTypesOptions
})

#RuleWithUseSvelteKitResolveOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseSvelteKitResolveOptions
})

#RuleWithUseSvelteKitRuneImportsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseSvelteKitRuneImportsOptions
})

#RuleWithUseSvelteReactiveClassesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseSvelteReactiveClassesOptions
})

#RuleWithUseSvelteRequireEachKeyOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseSvelteRequireEachKeyOptions
})

#RuleWithUseSvelteShorthandDirectiveOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseSvelteShorthandDirectiveOptions
})

#RuleWithUseSvelteStoreInitialValueOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseSvelteStoreInitialValueOptions
})

#RuleWithUseSymbolDescriptionOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseSymbolDescriptionOptions
})

#RuleWithUseTailwindShorthandClassesOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseTailwindShorthandClassesOptions
})

#RuleWithUseTailwindSortedClassesOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseTailwindSortedClassesOptions
})

#RuleWithUseTailwindStaticClassStringsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseTailwindStaticClassStringsOptions
})

#RuleWithUseTailwindVariablesShorthandOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseTailwindVariablesShorthandOptions
})

#RuleWithUseTanstackQueryInfiniteQueryPropertyOrderOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseTanstackQueryInfiniteQueryPropertyOrderOptions
})

#RuleWithUseTanstackQueryStableQueryClientOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseTanstackQueryStableQueryClientOptions
})

#RuleWithUseTemplateOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseTemplateOptions
})

#RuleWithUseTestHooksInOrderOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseTestHooksInOrderOptions
})

#RuleWithUseTestHooksOnTopOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseTestHooksOnTopOptions
})

#RuleWithUseThisInClassMethodsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseThisInClassMethodsOptions
})

#RuleWithUseThrowNewErrorOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseThrowNewErrorOptions
})

#RuleWithUseThrowOnlyErrorOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseThrowOnlyErrorOptions
})

#RuleWithUseTopLevelHeadingOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseTopLevelHeadingOptions
})

#RuleWithUseTopLevelRegexOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseTopLevelRegexOptions
})

#RuleWithUseTopLevelRequireOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseTopLevelRequireOptions
})

#RuleWithUseTrimStartEndOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseTrimStartEndOptions
})

#RuleWithUseUnaryMinusOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseUnaryMinusOptions
})

#RuleWithUseUnicodeRegexOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseUnicodeRegexOptions
})

#RuleWithUseUnifiedTypeSignaturesOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseUnifiedTypeSignaturesOptions
})

#RuleWithUseUniqueElementIdsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseUniqueElementIdsOptions
})

#RuleWithUseValidAnchorOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseValidAnchorOptions
})

#RuleWithUseValidAriaPropsOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseValidAriaPropsOptions
})

#RuleWithUseValidAriaRoleOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseValidAriaRoleOptions
})

#RuleWithUseValidAriaValuesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseValidAriaValuesOptions
})

#RuleWithUseValidAutocompleteOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseValidAutocompleteOptions
})

#RuleWithUseValidCharacterComparisonOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseValidCharacterComparisonOptions
})

#RuleWithUseValidForDirectionOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseValidForDirectionOptions
})

#RuleWithUseValidLangOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseValidLangOptions
})

#RuleWithUseValidNamespaceImportsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseValidNamespaceImportsOptions
})

#RuleWithUseValidTestTitleOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseValidTestTitleOptions
})

#RuleWithUseValidTypeofOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseValidTypeofOptions
})

#RuleWithUseVarsOnTopOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseVarsOnTopOptions
})

#RuleWithUseVueBaseImportOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseVueBaseImportOptions
})

#RuleWithUseVueBlockOrderOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseVueBlockOrderOptions
})

#RuleWithUseVueBooleanPropTypeFirstOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseVueBooleanPropTypeFirstOptions
})

#RuleWithUseVueComponentIsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseVueComponentIsOptions
})

#RuleWithUseVueComputedPropertyReturnOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseVueComputedPropertyReturnOptions
})

#RuleWithUseVueConsistentBooleanPropStyleOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseVueConsistentBooleanPropStyleOptions
})

#RuleWithUseVueConsistentDefineEmitsDeclarationOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseVueConsistentDefineEmitsDeclarationOptions
})

#RuleWithUseVueConsistentDefinePropsDeclarationOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseVueConsistentDefinePropsDeclarationOptions
})

#RuleWithUseVueConsistentEventHyphenationOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseVueConsistentEventHyphenationOptions
})

#RuleWithUseVueConsistentPropNameCasingOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseVueConsistentPropNameCasingOptions
})

#RuleWithUseVueConsistentVBindStyleOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseVueConsistentVBindStyleOptions
})

#RuleWithUseVueConsistentVForDelimiterOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseVueConsistentVForDelimiterOptions
})

#RuleWithUseVueConsistentVOnHandlerStyleOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseVueConsistentVOnHandlerStyleOptions
})

#RuleWithUseVueConsistentVOnStyleOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseVueConsistentVOnStyleOptions
})

#RuleWithUseVueConsistentVSlotStyleOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseVueConsistentVSlotStyleOptions
})

#RuleWithUseVueDefaultExportOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseVueDefaultExportOptions
})

#RuleWithUseVueDefaultPropOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseVueDefaultPropOptions
})

#RuleWithUseVueDefineMacrosOrderOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseVueDefineMacrosOrderOptions
})

#RuleWithUseVueDefineOptionsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseVueDefineOptionsOptions
})

#RuleWithUseVueDefinePropsDestructuringOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseVueDefinePropsDestructuringOptions
})

#RuleWithUseVueEmitValidatorOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseVueEmitValidatorOptions
})

#RuleWithUseVueEmitsValidatorReturnOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseVueEmitsValidatorReturnOptions
})

#RuleWithUseVueHyphenatedAttributesOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseVueHyphenatedAttributesOptions
})

#RuleWithUseVueMacroVariableNameOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseVueMacroVariableNameOptions
})

#RuleWithUseVueMatchingComponentFileNameOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseVueMatchingComponentFileNameOptions
})

#RuleWithUseVueMultiWordComponentNamesOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseVueMultiWordComponentNamesOptions
})

#RuleWithUseVueNextTickPromiseOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseVueNextTickPromiseOptions
})

#RuleWithUseVueOneComponentPerFileOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseVueOneComponentPerFileOptions
})

#RuleWithUseVuePropTypeConstructorOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseVuePropTypeConstructorOptions
})

#RuleWithUseVueRegisteredComponentNameCasingOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseVueRegisteredComponentNameCasingOptions
})

#RuleWithUseVueRenderReturnOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseVueRenderReturnOptions
})

#RuleWithUseVueSeparateStaticClassOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseVueSeparateStaticClassOptions
})

#RuleWithUseVueSingleEventPayloadOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseVueSingleEventPayloadOptions
})

#RuleWithUseVueSlotNameCasingOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseVueSlotNameCasingOptions
})

#RuleWithUseVueSlotsAsFunctionsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseVueSlotsAsFunctionsOptions
})

#RuleWithUseVueTemplateRefOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseVueTemplateRefOptions
})

#RuleWithUseVueToggleInsideTransitionOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseVueToggleInsideTransitionOptions
})

#RuleWithUseVueTypedObjectPropsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseVueTypedObjectPropsOptions
})

#RuleWithUseVueTypedPropsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseVueTypedPropsOptions
})

#RuleWithUseVueTypedRefOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseVueTypedRefOptions
})

#RuleWithUseVueVForKeyOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseVueVForKeyOptions
})

#RuleWithUseVueVModelOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseVueVModelOptions
})

#RuleWithUseVueVOnExactOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseVueVOnExactOptions
})

#RuleWithUseVueValidAttributeNameOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseVueValidAttributeNameOptions
})

#RuleWithUseVueValidDefaultPropOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseVueValidDefaultPropOptions
})

#RuleWithUseVueValidDefineEmitsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseVueValidDefineEmitsOptions
})

#RuleWithUseVueValidDefineOptionsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseVueValidDefineOptionsOptions
})

#RuleWithUseVueValidDefinePropsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseVueValidDefinePropsOptions
})

#RuleWithUseVueValidNextTickOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseVueValidNextTickOptions
})

#RuleWithUseVueValidTemplateRootOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseVueValidTemplateRootOptions
})

#RuleWithUseVueValidVBindOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseVueValidVBindOptions
})

#RuleWithUseVueValidVCloakOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseVueValidVCloakOptions
})

#RuleWithUseVueValidVElseIfOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseVueValidVElseIfOptions
})

#RuleWithUseVueValidVElseOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseVueValidVElseOptions
})

#RuleWithUseVueValidVForOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseVueValidVForOptions
})

#RuleWithUseVueValidVHtmlOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseVueValidVHtmlOptions
})

#RuleWithUseVueValidVIfOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseVueValidVIfOptions
})

#RuleWithUseVueValidVIsOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseVueValidVIsOptions
})

#RuleWithUseVueValidVMemoOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseVueValidVMemoOptions
})

#RuleWithUseVueValidVModelOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseVueValidVModelOptions
})

#RuleWithUseVueValidVOnOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseVueValidVOnOptions
})

#RuleWithUseVueValidVOnceOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseVueValidVOnceOptions
})

#RuleWithUseVueValidVPreOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseVueValidVPreOptions
})

#RuleWithUseVueValidVShowOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseVueValidVShowOptions
})

#RuleWithUseVueValidVSlotOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseVueValidVSlotOptions
})

#RuleWithUseVueValidVTextOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseVueValidVTextOptions
})

#RuleWithUseVueVaporOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseVueVaporOptions
})

#RuleWithUseWhileLoopConditionOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseWhileLoopConditionOptions
})

#RuleWithUseWhileOptions: close({
	// Controls the applicability of the rule's fix. `none` suppresses the fix,
	// while `safe` and `unsafe` reclassify its applicability. This setting does
	// not change the fix itself.
	fix?:     matchN(>=1, [#FixKind, null])
	level!:   #RulePlainConfiguration
	options?: #UseWhileOptions
})

#RuleWithUseYieldOptions: close({
	level!:   #RulePlainConfiguration
	options?: #UseYieldOptions
})

#Rules: close({
	a11y?:        matchN(>=1, [#SeverityOrA11y, null])
	complexity?:  matchN(>=1, [#SeverityOrComplexity, null])
	correctness?: matchN(>=1, [#SeverityOrCorrectness, null])
	nursery?:     matchN(>=1, [#SeverityOrNursery, null])
	performance?: matchN(>=1, [#SeverityOrPerformance, null])

	// Selects the baseline set of lint rules. `recommended` enables Biome's recommended
	// non-nursery rules, `all` enables all non-nursery rules, and `none` starts with no
	// rules enabled. Group-level settings and explicit rule settings override this
	// preset. Defaults to `recommended`.
	preset?: matchN(>=1, [#PresetConfig, null])

	// Enables or disables Biome's recommended non-nursery rules. Defaults to `true`.
	//
	// **Deprecated:** This option will be removed in the next major version. Use
	// `linter.rules.preset` instead, or run `biome migrate` to update the configuration.
	recommended?: null | bool
	security?:    matchN(>=1, [#SeverityOrSecurity, null])
	style?:       matchN(>=1, [#SeverityOrStyle, null])
	suspicious?:  matchN(>=1, [#SeverityOrSuspicious, null])
})

#Schema: string

#Scope: "any" | "global"

// Configures all rules in one lint group.
#Security: close({
	// Disallow target="_blank" attribute without rel="noopener".
	// See https://biomejs.dev/linter/rules/no-blank-target
	noBlankTarget?: matchN(>=1, [#NoBlankTargetConfiguration, null])

	// Disallow React's dangerouslySetInnerHTML property.
	// See https://biomejs.dev/linter/rules/no-dangerously-set-inner-html
	noDangerouslySetInnerHtml?: matchN(>=1, [#NoDangerouslySetInnerHtmlConfiguration, null])

	// Report when a DOM element or a component uses both children and dangerouslySetInnerHTML prop.
	// See https://biomejs.dev/linter/rules/no-dangerously-set-inner-html-with-children
	noDangerouslySetInnerHtmlWithChildren?: matchN(>=1, [#NoDangerouslySetInnerHtmlWithChildrenConfiguration, null])

	// Disallow the use of global eval().
	// See https://biomejs.dev/linter/rules/no-global-eval
	noGlobalEval?: matchN(>=1, [#NoGlobalEvalConfiguration, null])

	// Disallow javascript: URLs in HTML.
	// See https://biomejs.dev/linter/rules/no-script-url
	noScriptUrl?: matchN(>=1, [#NoScriptUrlConfiguration, null])

	// Disallow usage of sensitive data such as API keys and tokens.
	// See https://biomejs.dev/linter/rules/no-secrets
	noSecrets?: matchN(>=1, [#NoSecretsConfiguration, null])

	// Selects the baseline set of lint rules for a non-nursery group. `recommended`
	// enables the group's recommended rules, `all` enables all rules in the group, and
	// `none` starts with no rules enabled in the group. Explicit rule settings override
	// this group preset, which overrides `linter.rules.preset` for the group.
	preset?: matchN(>=1, [#PresetConfig, null])

	// Enables or disables the recommended rules in a non-nursery group. The group's
	// `preset` setting takes precedence when both options are set.
	recommended?: null | bool

	// Require the sandbox attribute on \<iframe> elements.
	// See https://biomejs.dev/linter/rules/use-iframe-sandbox
	useIframeSandbox?: matchN(>=1, [#UseIframeSandboxConfiguration, null])
})

#Selector: close({
	// Declaration kind
	kind?: #Kind

	// Modifiers used on the declaration
	modifiers?: #Modifiers

	// Scope of the declaration
	scope?: #Scope
})

// A symbol that joins two compound selectors.
#SelectorCombinator: matchN(1, [" ", ">", "+", "~", "||"])

// Controls whether HTML void elements such as `<img>` and `<input>` include a slash before `>`.
#SelfCloseVoidElements: matchN(1, ["never", "always"])

#Semicolons: "always" | "asNeeded"

#SeverityOrA11y: matchN(>=1, [#GroupPlainConfiguration, #A11y])

#SeverityOrComplexity: matchN(>=1, [#GroupPlainConfiguration, #Complexity])

#SeverityOrCorrectness: matchN(>=1, [#GroupPlainConfiguration, #Correctness])

#SeverityOrNursery: matchN(>=1, [#GroupPlainConfiguration, #Nursery])

#SeverityOrPerformance: matchN(>=1, [#GroupPlainConfiguration, #Performance])

#SeverityOrSecurity: matchN(>=1, [#GroupPlainConfiguration, #Security])

#SeverityOrStyle: matchN(>=1, [#GroupPlainConfiguration, #Style])

#SeverityOrSuspicious: matchN(>=1, [#GroupPlainConfiguration, #Suspicious])

#SlotNameCasing: matchN(1, ["camelCase", "kebab-case", "singleword"])

#SortOrder: "natural" | "lexicographic"

// Configures one group of assist actions.
#Source: close({
	// Remove repeated CSS class names from HTML class attributes.
	// See https://biomejs.dev/assist/actions/no-duplicate-classes
	noDuplicateClasses?: matchN(>=1, [#NoDuplicateClassesConfiguration, null])

	// Organize imports and exports in JavaScript and TypeScript files.
	// See https://biomejs.dev/assist/actions/organize-imports
	organizeImports?: matchN(>=1, [#OrganizeImportsConfiguration, null])

	// Selects the baseline set of assist actions for this group. `recommended` enables
	// the group's recommended actions, `all` enables all actions in the group, and
	// `none` starts with no actions enabled in the group. Explicit action settings
	// override this group preset, which overrides `assist.actions.preset` for the group.
	preset?: matchN(>=1, [#PresetConfig, null])

	// Enables or disables the recommended actions in this group. The group's `preset`
	// setting takes precedence when both options are set.
	recommended?: null | bool

	// Sort the arguments of GraphQL fields and directives in natural order.
	// See https://biomejs.dev/assist/actions/use-graphql-sorted-arguments
	useGraphqlSortedArguments?: matchN(>=1, [#UseGraphqlSortedArgumentsConfiguration, null])

	// Sort the named definitions in a GraphQL document.
	// See https://biomejs.dev/assist/actions/use-graphql-sorted-definitions
	useGraphqlSortedDefinitions?: matchN(>=1, [#UseGraphqlSortedDefinitionsConfiguration, null])

	// Sort the variable definitions of GraphQL operations in natural order.
	// See https://biomejs.dev/assist/actions/use-graphql-sorted-variables
	useGraphqlSortedVariables?: matchN(>=1, [#UseGraphqlSortedVariablesConfiguration, null])

	// Sort HTML attributes and framework directives into a consistent order.
	// See https://biomejs.dev/assist/actions/use-sorted-attributes
	useSortedAttributes?: matchN(>=1, [#UseSortedAttributesConfiguration, null])

	// Sort GraphQL enum values in natural order.
	// See https://biomejs.dev/assist/actions/use-sorted-enum-members
	useSortedEnumMembers?: matchN(>=1, [#UseSortedEnumMembersConfiguration, null])

	// Sort named members of a TypeScript interface.
	// See https://biomejs.dev/assist/actions/use-sorted-interface-members
	useSortedInterfaceMembers?: matchN(>=1, [#UseSortedInterfaceMembersConfiguration, null])

	// Sort keys in a JSON object.
	// See https://biomejs.dev/assist/actions/use-sorted-keys
	useSortedKeys?: matchN(>=1, [#UseSortedKeysConfiguration, null])

	// Organize package.json fields according to established conventions.
	// See https://biomejs.dev/assist/actions/use-sorted-package-json
	useSortedPackageJson?: matchN(>=1, [#UseSortedPackageJsonConfiguration, null])

	// Sort CSS properties into a consistent order.
	// See https://biomejs.dev/assist/actions/use-sorted-properties
	useSortedProperties?: matchN(>=1, [#UseSortedPropertiesConfiguration, null])

	// Sort selections inside GraphQL operations and fragments.
	// See https://biomejs.dev/assist/actions/use-sorted-selection-set
	useSortedSelectionSet?: matchN(>=1, [#UseSortedSelectionSetConfiguration, null])

	// Sort fields in GraphQL type definitions by name.
	// See https://biomejs.dev/assist/actions/use-sorted-type-fields
	useSortedTypeFields?: matchN(>=1, [#UseSortedTypeFieldsConfiguration, null])
})

#SourceMatcher: matchN(>=1, [#NegatablePredefinedSourceMatcher, #ImportSourceGlob])

#SourcesMatcher: matchN(>=1, [#SourceMatcher, [...#SourceMatcher]])

#StableHookResult: matchN(1, [bool, list.MinItems(1) & [...int & <=255 & >=0], list.MinItems(1) & [...string]])

// Configures all rules in one lint group.
#Style: close({
	// Disallow use of CommonJs module system in favor of ESM style imports.
	// See https://biomejs.dev/linter/rules/no-common-js
	noCommonJs?: matchN(>=1, [#NoCommonJsConfiguration, null])

	// Disallow continue statements.
	// See https://biomejs.dev/linter/rules/no-continue
	noContinue?: matchN(>=1, [#NoContinueConfiguration, null])

	// Disallow default exports.
	// See https://biomejs.dev/linter/rules/no-default-export
	noDefaultExport?: matchN(>=1, [#NoDefaultExportConfiguration, null])

	// Disallow lower-specificity selectors after higher-specificity selectors.
	// See https://biomejs.dev/linter/rules/no-descending-specificity
	noDescendingSpecificity?: matchN(>=1, [#NoDescendingSpecificityConfiguration, null])

	// Disallow using a callback in asynchronous tests and hooks.
	// See https://biomejs.dev/linter/rules/no-done-callback
	noDoneCallback?: matchN(>=1, [#NoDoneCallbackConfiguration, null])

	// Disallow TypeScript enum.
	// See https://biomejs.dev/linter/rules/no-enum
	noEnum?: matchN(>=1, [#NoEnumConfiguration, null])

	// Enforce a maximum number of classes per file.
	// See https://biomejs.dev/linter/rules/no-excessive-classes-per-file
	noExcessiveClassesPerFile?: matchN(>=1, [#NoExcessiveClassesPerFileConfiguration, null])

	// Restrict the number of lines in a file.
	// See https://biomejs.dev/linter/rules/no-excessive-lines-per-file
	noExcessiveLinesPerFile?: matchN(>=1, [#NoExcessiveLinesPerFileConfiguration, null])

	// Disallow exporting an imported variable.
	// See https://biomejs.dev/linter/rules/no-exported-imports
	noExportedImports?: matchN(>=1, [#NoExportedImportsConfiguration, null])

	// Prevent usage of \<head> element in a Next.js project.
	// See https://biomejs.dev/linter/rules/no-head-element
	noHeadElement?: matchN(>=1, [#NoHeadElementConfiguration, null])

	// Disallow hex colors.
	// See https://biomejs.dev/linter/rules/no-hex-colors
	noHexColors?: matchN(>=1, [#NoHexColorsConfiguration, null])

	// Disallow implicit true values on JSX boolean attributes.
	// See https://biomejs.dev/linter/rules/no-implicit-boolean
	noImplicitBoolean?: matchN(>=1, [#NoImplicitBooleanConfiguration, null])

	// Disallows the usage of the unary operators ++ and --.
	// See https://biomejs.dev/linter/rules/no-increment-decrement
	noIncrementDecrement?: matchN(>=1, [#NoIncrementDecrementConfiguration, null])

	// Disallow type annotations for variables, parameters, and class properties
	// initialized with a literal expression.
	// See https://biomejs.dev/linter/rules/no-inferrable-types
	noInferrableTypes?: matchN(>=1, [#NoInferrableTypesConfiguration, null])

	// Disallow the use of inline styles.
	// See https://biomejs.dev/linter/rules/no-inline-styles
	noInlineStyles?: matchN(>=1, [#NoInlineStylesConfiguration, null])

	// Disallow string literals inside JSX elements.
	// See https://biomejs.dev/linter/rules/no-jsx-literals
	noJsxLiterals?: matchN(>=1, [#NoJsxLiteralsConfiguration, null])

	// Reports usage of "magic numbers" — numbers used directly instead of being
	// assigned to named constants.
	// See https://biomejs.dev/linter/rules/no-magic-numbers
	noMagicNumbers?: matchN(>=1, [#NoMagicNumbersConfiguration, null])

	// Disallow use of chained assignment expressions.
	// See https://biomejs.dev/linter/rules/no-multi-assign
	noMultiAssign?: matchN(>=1, [#NoMultiAssignConfiguration, null])

	// Disallow creating multiline strings by escaping newlines.
	// See https://biomejs.dev/linter/rules/no-multiline-string
	noMultilineString?: matchN(>=1, [#NoMultilineStringConfiguration, null])

	// Disallow the use of TypeScript's namespaces.
	// See https://biomejs.dev/linter/rules/no-namespace
	noNamespace?: matchN(>=1, [#NoNamespaceConfiguration, null])

	// Disallow negation in the condition of an if statement if it has an else clause.
	// See https://biomejs.dev/linter/rules/no-negation-else
	noNegationElse?: matchN(>=1, [#NoNegationElseConfiguration, null])

	// Disallow nested ternary expressions.
	// See https://biomejs.dev/linter/rules/no-nested-ternary
	noNestedTernary?: matchN(>=1, [#NoNestedTernaryConfiguration, null])

	// Disallow non-null assertions using the ! postfix operator.
	// See https://biomejs.dev/linter/rules/no-non-null-assertion
	noNonNullAssertion?: matchN(>=1, [#NoNonNullAssertionConfiguration, null])

	// Disallow reassigning function parameters.
	// See https://biomejs.dev/linter/rules/no-parameter-assign
	noParameterAssign?: matchN(>=1, [#NoParameterAssignConfiguration, null])

	// Disallow the use of parameter properties in class constructors.
	// See https://biomejs.dev/linter/rules/no-parameter-properties
	noParameterProperties?: matchN(>=1, [#NoParameterPropertiesConfiguration, null])

	// Disallow usage of element handles (page.$() and page.$$()).
	// See https://biomejs.dev/linter/rules/no-playwright-element-handle
	noPlaywrightElementHandle?: matchN(>=1, [#NoPlaywrightElementHandleConfiguration, null])

	// Disallow usage of page.$eval() and page.$$eval().
	// See https://biomejs.dev/linter/rules/no-playwright-eval
	noPlaywrightEval?: matchN(>=1, [#NoPlaywrightEvalConfiguration, null])

	// Disallow using page.waitForSelector().
	// See https://biomejs.dev/linter/rules/no-playwright-wait-for-selector
	noPlaywrightWaitForSelector?: matchN(>=1, [#NoPlaywrightWaitForSelectorConfiguration, null])

	// Disallow the use of process.env.
	// See https://biomejs.dev/linter/rules/no-process-env
	noProcessEnv?: matchN(>=1, [#NoProcessEnvConfiguration, null])

	// Disallow color literals in React Native styles.
	// See https://biomejs.dev/linter/rules/no-react-native-literal-colors
	noReactNativeLiteralColors?: matchN(>=1, [#NoReactNativeLiteralColorsConfiguration, null])

	// This rule allows you to specify global variable names that you don’t want to
	// use in your application.
	// See https://biomejs.dev/linter/rules/no-restricted-globals
	noRestrictedGlobals?: matchN(>=1, [#NoRestrictedGlobalsConfiguration, null])

	// Disallow specified modules when loaded by import or require.
	// See https://biomejs.dev/linter/rules/no-restricted-imports
	noRestrictedImports?: matchN(>=1, [#NoRestrictedImportsConfiguration, null])

	// Disallow user defined types.
	// See https://biomejs.dev/linter/rules/no-restricted-types
	noRestrictedTypes?: matchN(>=1, [#NoRestrictedTypesConfiguration, null])

	// Disallow configured GraphQL root operation types.
	// See https://biomejs.dev/linter/rules/no-root-type
	noRootType?: matchN(>=1, [#NoRootTypeConfiguration, null])

	// Disallow constants whose string value is the same as their uppercase name.
	// See https://biomejs.dev/linter/rules/no-shouty-constants
	noShoutyConstants?: matchN(>=1, [#NoShoutyConstantsConfiguration, null])

	// Enforce the use of String.slice() over String.substr() and String.substring().
	// See https://biomejs.dev/linter/rules/no-substr
	noSubstr?: matchN(>=1, [#NoSubstrConfiguration, null])

	// Disallow ternary operators.
	// See https://biomejs.dev/linter/rules/no-ternary
	noTernary?: matchN(>=1, [#NoTernaryConfiguration, null])

	// Require the JSON top-level value to be an array or object.
	// See https://biomejs.dev/linter/rules/no-top-level-literals
	noTopLevelLiterals?: matchN(>=1, [#NoTopLevelLiteralsConfiguration, null])

	// Disallow template literals if interpolation and special-character handling are not needed.
	// See https://biomejs.dev/linter/rules/no-unused-template-literal
	noUnusedTemplateLiteral?: matchN(>=1, [#NoUnusedTemplateLiteralConfiguration, null])

	// Disallow else block when the if block breaks early.
	// See https://biomejs.dev/linter/rules/no-useless-else
	noUselessElse?: matchN(>=1, [#NoUselessElseConfiguration, null])

	// Disallow the @value rule in CSS Modules.
	// See https://biomejs.dev/linter/rules/no-value-at-rule
	noValueAtRule?: matchN(>=1, [#NoValueAtRuleConfiguration, null])

	// Disallow the use of Vue Options API.
	// See https://biomejs.dev/linter/rules/no-vue-options-api
	noVueOptionsApi?: matchN(>=1, [#NoVueOptionsApiConfiguration, null])

	// Disallow the use of yoda expressions.
	// See https://biomejs.dev/linter/rules/no-yoda-expression
	noYodaExpression?: matchN(>=1, [#NoYodaExpressionConfiguration, null])

	// Selects the baseline set of lint rules for a non-nursery group. `recommended`
	// enables the group's recommended rules, `all` enables all rules in the group, and
	// `none` starts with no rules enabled in the group. Explicit rule settings override
	// this group preset, which overrides `linter.rules.preset` for the group.
	preset?: matchN(>=1, [#PresetConfig, null])

	// Enables or disables the recommended rules in a non-nursery group. The group's
	// `preset` setting takes precedence when both options are set.
	recommended?: null | bool

	// Disallow Array constructors.
	// See https://biomejs.dev/linter/rules/use-array-literals
	useArrayLiterals?: matchN(>=1, [#UseArrayLiteralsConfiguration, null])

	// Enforce the use of as const over literal type and type annotation.
	// See https://biomejs.dev/linter/rules/use-as-const-assertion
	useAsConstAssertion?: matchN(>=1, [#UseAsConstAssertionConfiguration, null])

	// Use at() instead of integer index access.
	// See https://biomejs.dev/linter/rules/use-at-index
	useAtIndex?: matchN(>=1, [#UseAtIndexConfiguration, null])

	// Requires following curly brace conventions.
	// See https://biomejs.dev/linter/rules/use-block-statements
	useBlockStatements?: matchN(>=1, [#UseBlockStatementsConfiguration, null])

	// Enforce using else if instead of nested if in else clauses.
	// See https://biomejs.dev/linter/rules/use-collapsed-else-if
	useCollapsedElseIf?: matchN(>=1, [#UseCollapsedElseIfConfiguration, null])

	// Enforce using single if instead of nested if clauses.
	// See https://biomejs.dev/linter/rules/use-collapsed-if
	useCollapsedIf?: matchN(>=1, [#UseCollapsedIfConfiguration, null])

	// Enforce declaring components only within modules that export React Components exclusively.
	// See https://biomejs.dev/linter/rules/use-component-export-only-modules
	useComponentExportOnlyModules?: matchN(>=1, [#UseComponentExportOnlyModulesConfiguration, null])

	// Require consistently using either T\[] or Array\<T>.
	// See https://biomejs.dev/linter/rules/use-consistent-array-type
	useConsistentArrayType?: matchN(>=1, [#UseConsistentArrayTypeConfiguration, null])

	// Enforce consistent arrow function bodies.
	// See https://biomejs.dev/linter/rules/use-consistent-arrow-return
	useConsistentArrowReturn?: matchN(>=1, [#UseConsistentArrowReturnConfiguration, null])

	// Enforce the use of new for all builtins, except String, Number and Boolean.
	// See https://biomejs.dev/linter/rules/use-consistent-builtin-instantiation
	useConsistentBuiltinInstantiation?: matchN(>=1, [#UseConsistentBuiltinInstantiationConfiguration, null])

	// This rule enforces consistent use of curly braces inside JSX attributes and JSX children.
	// See https://biomejs.dev/linter/rules/use-consistent-curly-braces
	useConsistentCurlyBraces?: matchN(>=1, [#UseConsistentCurlyBracesConfiguration, null])

	// Disallow enums from having both number and string members.
	// See https://biomejs.dev/linter/rules/use-consistent-enum-value-type
	useConsistentEnumValueType?: matchN(>=1, [#UseConsistentEnumValueTypeConfiguration, null])

	// Require one description style throughout a GraphQL schema.
	// See https://biomejs.dev/linter/rules/use-consistent-graphql-descriptions
	useConsistentGraphqlDescriptions?: matchN(>=1, [#UseConsistentGraphqlDescriptionsConfiguration, null])

	// Require consistent accessibility modifiers on class properties and methods.
	// See https://biomejs.dev/linter/rules/use-consistent-member-accessibility
	useConsistentMemberAccessibility?: matchN(>=1, [#UseConsistentMemberAccessibilityConfiguration, null])

	// Enforce one syntax for functions declared in interfaces and type aliases.
	// See https://biomejs.dev/linter/rules/use-consistent-method-signatures
	useConsistentMethodSignatures?: matchN(>=1, [#UseConsistentMethodSignaturesConfiguration, null])

	// Require the consistent declaration of object literals.
	// See https://biomejs.dev/linter/rules/use-consistent-object-definitions
	useConsistentObjectDefinitions?: matchN(>=1, [#UseConsistentObjectDefinitionsConfiguration, null])

	// Enforce consistent use of it or test for test functions.
	// See https://biomejs.dev/linter/rules/use-consistent-test-it
	useConsistentTestIt?: matchN(>=1, [#UseConsistentTestItConfiguration, null])

	// Enforce type definitions to consistently use either interface or type.
	// See https://biomejs.dev/linter/rules/use-consistent-type-definitions
	useConsistentTypeDefinitions?: matchN(>=1, [#UseConsistentTypeDefinitionsConfiguration, null])

	// Require const declarations for variables that are only assigned once.
	// See https://biomejs.dev/linter/rules/use-const
	useConst?: matchN(>=1, [#UseConstConfiguration, null])

	// Enforce default function parameters and optional function parameters to be last.
	// See https://biomejs.dev/linter/rules/use-default-parameter-last
	useDefaultParameterLast?: matchN(>=1, [#UseDefaultParameterLastConfiguration, null])

	// Require the default clause in switch statements.
	// See https://biomejs.dev/linter/rules/use-default-switch-clause
	useDefaultSwitchClause?: matchN(>=1, [#UseDefaultSwitchClauseConfiguration, null])

	// Require a reason when using the @deprecated directive.
	// See https://biomejs.dev/linter/rules/use-deprecated-reason
	useDeprecatedReason?: matchN(>=1, [#UseDeprecatedReasonConfiguration, null])

	// Require destructuring from arrays and/or objects.
	// See https://biomejs.dev/linter/rules/use-destructuring
	useDestructuring?: matchN(>=1, [#UseDestructuringConfiguration, null])

	// Prefer querySelector() and querySelectorAll() over older DOM query APIs.
	// See https://biomejs.dev/linter/rules/use-dom-query-selector
	useDomQuerySelector?: matchN(>=1, [#UseDomQuerySelectorConfiguration, null])

	// Require that each enum member value be explicitly initialized.
	// See https://biomejs.dev/linter/rules/use-enum-initializers
	useEnumInitializers?: matchN(>=1, [#UseEnumInitializersConfiguration, null])

	// Enforce that new Error() is thrown with the original error as cause.
	// See https://biomejs.dev/linter/rules/use-error-cause
	useErrorCause?: matchN(>=1, [#UseErrorCauseConfiguration, null])

	// Enforce explicitly comparing the length, size, byteLength or byteOffset property of a value.
	// See https://biomejs.dev/linter/rules/use-explicit-length-check
	useExplicitLengthCheck?: matchN(>=1, [#UseExplicitLengthCheckConfiguration, null])

	// Disallow the use of Math.pow in favor of the ** operator.
	// See https://biomejs.dev/linter/rules/use-exponentiation-operator
	useExponentiationOperator?: matchN(>=1, [#UseExponentiationOperatorConfiguration, null])

	// Promotes the use of export type for types.
	// See https://biomejs.dev/linter/rules/use-export-type
	useExportType?: matchN(>=1, [#UseExportTypeConfiguration, null])

	// Require that all exports are declared after all non-export statements.
	// See https://biomejs.dev/linter/rules/use-exports-last
	useExportsLast?: matchN(>=1, [#UseExportsLastConfiguration, null])

	// Enforce naming conventions for JavaScript and TypeScript filenames.
	// See https://biomejs.dev/linter/rules/use-filenaming-convention
	useFilenamingConvention?: matchN(>=1, [#UseFilenamingConventionConfiguration, null])

	// Prefer using for...of loops over standard for loops where possible.
	// See https://biomejs.dev/linter/rules/use-for-of
	useForOf?: matchN(>=1, [#UseForOfConfiguration, null])

	// This rule enforces the use of \<>...\</> over \<Fragment>...\</Fragment>.
	// See https://biomejs.dev/linter/rules/use-fragment-syntax
	useFragmentSyntax?: matchN(>=1, [#UseFragmentSyntaxConfiguration, null])

	// Enforce the use of globalThis over window, self, and global.
	// See https://biomejs.dev/linter/rules/use-global-this
	useGlobalThis?: matchN(>=1, [#UseGlobalThisConfiguration, null])

	// Require uppercase names for GraphQL enum values.
	// See https://biomejs.dev/linter/rules/use-graphql-naming-convention
	useGraphqlNamingConvention?: matchN(>=1, [#UseGraphqlNamingConventionConfiguration, null])

	// Enforce that getters and setters for the same property are adjacent in class
	// and object definitions.
	// See https://biomejs.dev/linter/rules/use-grouped-accessor-pairs
	useGroupedAccessorPairs?: matchN(>=1, [#UseGroupedAccessorPairsConfiguration, null])

	// Promotes the use of import type for types.
	// See https://biomejs.dev/linter/rules/use-import-type
	useImportType?: matchN(>=1, [#UseImportTypeConfiguration, null])

	// Enforce that all imports appear at the top of the module.
	// See https://biomejs.dev/linter/rules/use-imports-first
	useImportsFirst?: matchN(>=1, [#UseImportsFirstConfiguration, null])

	// Require mutation arguments to be named input.
	// See https://biomejs.dev/linter/rules/use-input-name
	useInputName?: matchN(>=1, [#UseInputNameConfiguration, null])

	// Require all enum members to be literal values.
	// See https://biomejs.dev/linter/rules/use-literal-enum-members
	useLiteralEnumMembers?: matchN(>=1, [#UseLiteralEnumMembersConfiguration, null])

	// Require one executable GraphQL definition per file.
	// See https://biomejs.dev/linter/rules/use-lone-executable-definition
	useLoneExecutableDefinition?: matchN(>=1, [#UseLoneExecutableDefinitionConfiguration, null])

	// Enforce using named capture groups in regular expression.
	// See https://biomejs.dev/linter/rules/use-named-capture-group
	useNamedCaptureGroup?: matchN(>=1, [#UseNamedCaptureGroupConfiguration, null])

	// Enforce naming conventions for everything across a codebase.
	// See https://biomejs.dev/linter/rules/use-naming-convention
	useNamingConvention?: matchN(>=1, [#UseNamingConventionConfiguration, null])

	// Prefer node:assert/strict over node:assert.
	// See https://biomejs.dev/linter/rules/use-node-assert-strict
	useNodeAssertStrict?: matchN(>=1, [#UseNodeAssertStrictConfiguration, null])

	// Enforces using the node: protocol for Node.js builtin modules.
	// See https://biomejs.dev/linter/rules/use-nodejs-import-protocol
	useNodejsImportProtocol?: matchN(>=1, [#UseNodejsImportProtocolConfiguration, null])

	// Use the Number properties instead of global ones.
	// See https://biomejs.dev/linter/rules/use-number-namespace
	useNumberNamespace?: matchN(>=1, [#UseNumberNamespaceConfiguration, null])

	// Enforce the use of numeric separators in numeric literals.
	// See https://biomejs.dev/linter/rules/use-numeric-separators
	useNumericSeparators?: matchN(>=1, [#UseNumericSeparatorsConfiguration, null])

	// Prefer object spread over Object.assign() when constructing new objects.
	// See https://biomejs.dev/linter/rules/use-object-spread
	useObjectSpread?: matchN(>=1, [#UseObjectSpreadConfiguration, null])

	// Enforce that components are defined as functions and never as classes.
	// See https://biomejs.dev/linter/rules/use-react-function-components
	useReactFunctionComponents?: matchN(>=1, [#UseReactFunctionComponentsConfiguration, null])

	// Enforce marking instance properties as readonly if they are never modified
	// outside the constructor, and static properties as readonly if they are never
	// reassigned.
	// See https://biomejs.dev/linter/rules/use-readonly-class-properties
	useReadonlyClassProperties?: matchN(>=1, [#UseReadonlyClassPropertiesConfiguration, null])

	// Enforce using a type parameter on Array#reduce instead of casting the initial value.
	// See https://biomejs.dev/linter/rules/use-reduce-type-parameter
	useReduceTypeParameter?: matchN(>=1, [#UseReduceTypeParameterConfiguration, null])

	// Prevent extra closing tags for components without children.
	// See https://biomejs.dev/linter/rules/use-self-closing-elements
	useSelfClosingElements?: matchN(>=1, [#UseSelfClosingElementsConfiguration, null])

	// Require assignment operator shorthand where possible.
	// See https://biomejs.dev/linter/rules/use-shorthand-assign
	useShorthandAssign?: matchN(>=1, [#UseShorthandAssignConfiguration, null])

	// Enforce using function types instead of object type with call signatures.
	// See https://biomejs.dev/linter/rules/use-shorthand-function-type
	useShorthandFunctionType?: matchN(>=1, [#UseShorthandFunctionTypeConfiguration, null])

	// Disallow multiple variable declarations in the same variable statement.
	// See https://biomejs.dev/linter/rules/use-single-var-declarator
	useSingleVarDeclarator?: matchN(>=1, [#UseSingleVarDeclaratorConfiguration, null])

	// Enforce the use of the spread operator over .apply().
	// See https://biomejs.dev/linter/rules/use-spread-over-apply
	useSpreadOverApply?: matchN(>=1, [#UseSpreadOverApplyConfiguration, null])

	// Require a description parameter for the Symbol().
	// See https://biomejs.dev/linter/rules/use-symbol-description
	useSymbolDescription?: matchN(>=1, [#UseSymbolDescriptionConfiguration, null])

	// Prefer template literals over string concatenation.
	// See https://biomejs.dev/linter/rules/use-template
	useTemplate?: matchN(>=1, [#UseTemplateConfiguration, null])

	// Enforce that test lifecycle hooks are declared in the order they execute.
	// See https://biomejs.dev/linter/rules/use-test-hooks-in-order
	useTestHooksInOrder?: matchN(>=1, [#UseTestHooksInOrderConfiguration, null])

	// Enforce that lifecycle hooks appear before any test cases in the same block.
	// See https://biomejs.dev/linter/rules/use-test-hooks-on-top
	useTestHooksOnTop?: matchN(>=1, [#UseTestHooksOnTopConfiguration, null])

	// Enforce that class methods utilize this.
	// See https://biomejs.dev/linter/rules/use-this-in-class-methods
	useThisInClassMethods?: matchN(>=1, [#UseThisInClassMethodsConfiguration, null])

	// Require new when throwing an error.
	// See https://biomejs.dev/linter/rules/use-throw-new-error
	useThrowNewError?: matchN(>=1, [#UseThrowNewErrorConfiguration, null])

	// Disallow throwing non-Error values.
	// See https://biomejs.dev/linter/rules/use-throw-only-error
	useThrowOnlyError?: matchN(>=1, [#UseThrowOnlyErrorConfiguration, null])

	// Enforce the use of String.trimStart() and String.trimEnd() over
	// String.trimLeft() and String.trimRight().
	// See https://biomejs.dev/linter/rules/use-trim-start-end
	useTrimStartEnd?: matchN(>=1, [#UseTrimStartEndConfiguration, null])

	// Enforce the use of the u or v flag for regular expressions.
	// See https://biomejs.dev/linter/rules/use-unicode-regex
	useUnicodeRegex?: matchN(>=1, [#UseUnicodeRegexConfiguration, null])

	// Disallow overload signatures that can be unified into a single signature.
	// See https://biomejs.dev/linter/rules/use-unified-type-signatures
	useUnifiedTypeSignatures?: matchN(>=1, [#UseUnifiedTypeSignaturesConfiguration, null])

	// Require var declarations to appear at the top of their containing scope.
	// See https://biomejs.dev/linter/rules/use-vars-on-top
	useVarsOnTop?: matchN(>=1, [#UseVarsOnTopConfiguration, null])

	// Enforce a consistent declaration style for Vue's defineProps macro.
	// See https://biomejs.dev/linter/rules/use-vue-consistent-define-props-declaration
	useVueConsistentDefinePropsDeclaration?: matchN(>=1, [#UseVueConsistentDefinePropsDeclarationConfiguration, null])

	// Enforce a consistent style for v-bind in Vue templates.
	// See https://biomejs.dev/linter/rules/use-vue-consistent-v-bind-style
	useVueConsistentVBindStyle?: matchN(>=1, [#UseVueConsistentVBindStyleConfiguration, null])

	// Enforce a consistent style for v-on in Vue templates.
	// See https://biomejs.dev/linter/rules/use-vue-consistent-v-on-style
	useVueConsistentVOnStyle?: matchN(>=1, [#UseVueConsistentVOnStyleConfiguration, null])

	// Enforce specific order of Vue compiler macros.
	// See https://biomejs.dev/linter/rules/use-vue-define-macros-order
	useVueDefineMacrosOrder?: matchN(>=1, [#UseVueDefineMacrosOrderConfiguration, null])

	// Disallow uppercase letters in Vue template attribute names.
	// See https://biomejs.dev/linter/rules/use-vue-hyphenated-attributes
	useVueHyphenatedAttributes?: matchN(>=1, [#UseVueHyphenatedAttributesConfiguration, null])

	// Enforce multi-word component names in Vue components.
	// See https://biomejs.dev/linter/rules/use-vue-multi-word-component-names
	useVueMultiWordComponentNames?: matchN(>=1, [#UseVueMultiWordComponentNamesConfiguration, null])

	// Enforces Promise syntax when using Vue nextTick.
	// See https://biomejs.dev/linter/rules/use-vue-next-tick-promise
	useVueNextTickPromise?: matchN(>=1, [#UseVueNextTickPromiseConfiguration, null])
})

// Configures all rules in one lint group.
#Suspicious: close({
	// Disallow the use of alert, confirm, and prompt.
	// See https://biomejs.dev/linter/rules/no-alert
	noAlert?: matchN(>=1, [#NoAlertConfiguration, null])

	// Use standard constants instead of approximated literals.
	// See https://biomejs.dev/linter/rules/no-approximative-numeric-constant
	noApproximativeNumericConstant?: matchN(>=1, [#NoApproximativeNumericConstantConfiguration, null])

	// Discourage the usage of Array index in keys.
	// See https://biomejs.dev/linter/rules/no-array-index-key
	noArrayIndexKey?: matchN(>=1, [#NoArrayIndexKeyConfiguration, null])

	// Disallow assignments in expressions.
	// See https://biomejs.dev/linter/rules/no-assign-in-expressions
	noAssignInExpressions?: matchN(>=1, [#NoAssignInExpressionsConfiguration, null])

	// Disallows using an async function as a Promise executor.
	// See https://biomejs.dev/linter/rules/no-async-promise-executor
	noAsyncPromiseExecutor?: matchN(>=1, [#NoAsyncPromiseExecutorConfiguration, null])

	// Disallow ineffective ordering in files.includes patterns.
	// See https://biomejs.dev/linter/rules/no-biome-first-exception
	noBiomeFirstException?: matchN(>=1, [#NoBiomeFirstExceptionConfiguration, null])

	// Disallow bitwise operators.
	// See https://biomejs.dev/linter/rules/no-bitwise-operators
	noBitwiseOperators?: matchN(>=1, [#NoBitwiseOperatorsConfiguration, null])

	// Disallow reassigning exceptions in catch clauses.
	// See https://biomejs.dev/linter/rules/no-catch-assign
	noCatchAssign?: matchN(>=1, [#NoCatchAssignConfiguration, null])

	// Disallow reassigning class members.
	// See https://biomejs.dev/linter/rules/no-class-assign
	noClassAssign?: matchN(>=1, [#NoClassAssignConfiguration, null])

	// Prevent comments from being inserted as text nodes.
	// See https://biomejs.dev/linter/rules/no-comment-text
	noCommentText?: matchN(>=1, [#NoCommentTextConfiguration, null])

	// Disallow comparing against -0.
	// See https://biomejs.dev/linter/rules/no-compare-neg-zero
	noCompareNegZero?: matchN(>=1, [#NoCompareNegZeroConfiguration, null])

	// Disallow conditional expect() calls inside tests.
	// See https://biomejs.dev/linter/rules/no-conditional-expect
	noConditionalExpect?: matchN(>=1, [#NoConditionalExpectConfiguration, null])

	// Disallow labeled statements that are not loops.
	// See https://biomejs.dev/linter/rules/no-confusing-labels
	noConfusingLabels?: matchN(>=1, [#NoConfusingLabelsConfiguration, null])

	// Disallow void type outside of generic or return types.
	// See https://biomejs.dev/linter/rules/no-confusing-void-type
	noConfusingVoidType?: matchN(>=1, [#NoConfusingVoidTypeConfiguration, null])

	// Disallow the use of console.
	// See https://biomejs.dev/linter/rules/no-console
	noConsole?: matchN(>=1, [#NoConsoleConfiguration, null])

	// Disallow TypeScript const enum.
	// See https://biomejs.dev/linter/rules/no-const-enum
	noConstEnum?: matchN(>=1, [#NoConstEnumConfiguration, null])

	// Disallow expressions where the operation doesn't affect the value.
	// See https://biomejs.dev/linter/rules/no-constant-binary-expressions
	noConstantBinaryExpressions?: matchN(>=1, [#NoConstantBinaryExpressionsConfiguration, null])

	// Prevents from having control characters and some escape sequences that match
	// control characters in regular expression literals.
	// See https://biomejs.dev/linter/rules/no-control-characters-in-regex
	noControlCharactersInRegex?: matchN(>=1, [#NoControlCharactersInRegexConfiguration, null])

	// Disallow the use of debugger.
	// See https://biomejs.dev/linter/rules/no-debugger
	noDebugger?: matchN(>=1, [#NoDebuggerConfiguration, null])

	// Restrict imports of deprecated exports.
	// See https://biomejs.dev/linter/rules/no-deprecated-imports
	noDeprecatedImports?: matchN(>=1, [#NoDeprecatedImportsConfiguration, null])

	// Disallow deprecated media types.
	// See https://biomejs.dev/linter/rules/no-deprecated-media-type
	noDeprecatedMediaType?: matchN(>=1, [#NoDeprecatedMediaTypeConfiguration, null])

	// Disallow direct assignments to document.cookie.
	// See https://biomejs.dev/linter/rules/no-document-cookie
	noDocumentCookie?: matchN(>=1, [#NoDocumentCookieConfiguration, null])

	// Prevents importing next/document outside of pages/_document.jsx in Next.js projects.
	// See https://biomejs.dev/linter/rules/no-document-import-in-page
	noDocumentImportInPage?: matchN(>=1, [#NoDocumentImportInPageConfiguration, null])

	// Require the use of === and !==.
	// See https://biomejs.dev/linter/rules/no-double-equals
	noDoubleEquals?: matchN(>=1, [#NoDoubleEqualsConfiguration, null])

	// Require .where() to be called when using .delete() with Drizzle ORM.
	// See https://biomejs.dev/linter/rules/no-drizzle-delete-without-where
	noDrizzleDeleteWithoutWhere?: matchN(>=1, [#NoDrizzleDeleteWithoutWhereConfiguration, null])

	// Require .where() to be called when using .update() with Drizzle ORM.
	// See https://biomejs.dev/linter/rules/no-drizzle-update-without-where
	noDrizzleUpdateWithoutWhere?: matchN(>=1, [#NoDrizzleUpdateWithoutWhereConfiguration, null])

	// Disallow duplicate @import rules.
	// See https://biomejs.dev/linter/rules/no-duplicate-at-import-rules
	noDuplicateAtImportRules?: matchN(>=1, [#NoDuplicateAtImportRulesConfiguration, null])

	// Disallow duplicate case labels.
	// See https://biomejs.dev/linter/rules/no-duplicate-case
	noDuplicateCase?: matchN(>=1, [#NoDuplicateCaseConfiguration, null])

	// Disallow duplicate class members.
	// See https://biomejs.dev/linter/rules/no-duplicate-class-members
	noDuplicateClassMembers?: matchN(>=1, [#NoDuplicateClassMembersConfiguration, null])

	// Disallow duplicate custom properties within declaration blocks.
	// See https://biomejs.dev/linter/rules/no-duplicate-custom-properties
	noDuplicateCustomProperties?: matchN(>=1, [#NoDuplicateCustomPropertiesConfiguration, null])

	// Disallow duplicate dependencies in package.json.
	// See https://biomejs.dev/linter/rules/no-duplicate-dependencies
	noDuplicateDependencies?: matchN(>=1, [#NoDuplicateDependenciesConfiguration, null])

	// Disallow duplicate conditions in if-else-if chains.
	// See https://biomejs.dev/linter/rules/no-duplicate-else-if
	noDuplicateElseIf?: matchN(>=1, [#NoDuplicateElseIfConfiguration, null])

	// Disallow duplicate enum member values.
	// See https://biomejs.dev/linter/rules/no-duplicate-enum-values
	noDuplicateEnumValues?: matchN(>=1, [#NoDuplicateEnumValuesConfiguration, null])

	// Disallow duplicate names inside GraphQL operations.
	// See https://biomejs.dev/linter/rules/no-duplicate-fields
	noDuplicateFields?: matchN(>=1, [#NoDuplicateFieldsConfiguration, null])

	// Disallow duplicate names in font-family lists.
	// See https://biomejs.dev/linter/rules/no-duplicate-font-names
	noDuplicateFontNames?: matchN(>=1, [#NoDuplicateFontNamesConfiguration, null])

	// Require unique operation names within a GraphQL document.
	// See https://biomejs.dev/linter/rules/no-duplicate-graphql-operation-name
	noDuplicateGraphqlOperationName?: matchN(>=1, [#NoDuplicateGraphqlOperationNameConfiguration, null])

	// Disallow duplicate JSX properties.
	// See https://biomejs.dev/linter/rules/no-duplicate-jsx-props
	noDuplicateJsxProps?: matchN(>=1, [#NoDuplicateJsxPropsConfiguration, null])

	// Disallow duplicate keys in JSON objects.
	// See https://biomejs.dev/linter/rules/no-duplicate-object-keys
	noDuplicateObjectKeys?: matchN(>=1, [#NoDuplicateObjectKeysConfiguration, null])

	// Disallow duplicate function parameter name.
	// See https://biomejs.dev/linter/rules/no-duplicate-parameters
	noDuplicateParameters?: matchN(>=1, [#NoDuplicateParametersConfiguration, null])

	// Disallow duplicate properties within declaration blocks.
	// See https://biomejs.dev/linter/rules/no-duplicate-properties
	noDuplicateProperties?: matchN(>=1, [#NoDuplicatePropertiesConfiguration, null])

	// Disallow duplicate selectors.
	// See https://biomejs.dev/linter/rules/no-duplicate-selectors
	noDuplicateSelectors?: matchN(>=1, [#NoDuplicateSelectorsConfiguration, null])

	// Disallow duplicate selectors within keyframe blocks.
	// See https://biomejs.dev/linter/rules/no-duplicate-selectors-keyframe-block
	noDuplicateSelectorsKeyframeBlock?: matchN(>=1, [#NoDuplicateSelectorsKeyframeBlockConfiguration, null])

	// A describe block should not contain duplicate hooks.
	// See https://biomejs.dev/linter/rules/no-duplicate-test-hooks
	noDuplicateTestHooks?: matchN(>=1, [#NoDuplicateTestHooksConfiguration, null])

	// Disallow JSX prop spreading the same identifier multiple times.
	// See https://biomejs.dev/linter/rules/no-duplicated-spread-props
	noDuplicatedSpreadProps?: matchN(>=1, [#NoDuplicatedSpreadPropsConfiguration, null])

	// Disallow empty CSS blocks.
	// See https://biomejs.dev/linter/rules/no-empty-block
	noEmptyBlock?: matchN(>=1, [#NoEmptyBlockConfiguration, null])

	// Disallow empty block statements and static blocks.
	// See https://biomejs.dev/linter/rules/no-empty-block-statements
	noEmptyBlockStatements?: matchN(>=1, [#NoEmptyBlockStatementsConfiguration, null])

	// Disallow the declaration of empty interfaces.
	// See https://biomejs.dev/linter/rules/no-empty-interface
	noEmptyInterface?: matchN(>=1, [#NoEmptyInterfaceConfiguration, null])

	// Disallow empty keys in JSON objects.
	// See https://biomejs.dev/linter/rules/no-empty-object-keys
	noEmptyObjectKeys?: matchN(>=1, [#NoEmptyObjectKeysConfiguration, null])

	// Disallow empty sources.
	// See https://biomejs.dev/linter/rules/no-empty-source
	noEmptySource?: matchN(>=1, [#NoEmptySourceConfiguration, null])

	// Require the use of === or !== for comparison with null.
	// See https://biomejs.dev/linter/rules/no-equals-to-null
	noEqualsToNull?: matchN(>=1, [#NoEqualsToNullConfiguration, null])

	// Disallow variables from evolving into any type through reassignments.
	// See https://biomejs.dev/linter/rules/no-evolving-types
	noEvolvingTypes?: matchN(>=1, [#NoEvolvingTypesConfiguration, null])

	// Disallow the any type usage.
	// See https://biomejs.dev/linter/rules/no-explicit-any
	noExplicitAny?: matchN(>=1, [#NoExplicitAnyConfiguration, null])

	// Disallow using export or module.exports in files containing tests.
	// See https://biomejs.dev/linter/rules/no-exports-in-test
	noExportsInTest?: matchN(>=1, [#NoExportsInTestConfiguration, null])

	// Prevents the wrong usage of the non-null assertion operator (!) in TypeScript files.
	// See https://biomejs.dev/linter/rules/no-extra-non-null-assertion
	noExtraNonNullAssertion?: matchN(>=1, [#NoExtraNonNullAssertionConfiguration, null])

	// Disallow fallthrough of switch clauses.
	// See https://biomejs.dev/linter/rules/no-fallthrough-switch-clause
	noFallthroughSwitchClause?: matchN(>=1, [#NoFallthroughSwitchClauseConfiguration, null])

	// Disallow focused tests.
	// See https://biomejs.dev/linter/rules/no-focused-tests
	noFocusedTests?: matchN(>=1, [#NoFocusedTestsConfiguration, null])

	// Disallow iterating using a for-in loop.
	// See https://biomejs.dev/linter/rules/no-for-in
	noForIn?: matchN(>=1, [#NoForInConfiguration, null])

	// Disallow reassigning function declarations.
	// See https://biomejs.dev/linter/rules/no-function-assign
	noFunctionAssign?: matchN(>=1, [#NoFunctionAssignConfiguration, null])

	// Disallow assignments to native objects and read-only global variables.
	// See https://biomejs.dev/linter/rules/no-global-assign
	noGlobalAssign?: matchN(>=1, [#NoGlobalAssignConfiguration, null])

	// Use Number.isFinite instead of global isFinite.
	// See https://biomejs.dev/linter/rules/no-global-is-finite
	noGlobalIsFinite?: matchN(>=1, [#NoGlobalIsFiniteConfiguration, null])

	// Use Number.isNaN instead of global isNaN.
	// See https://biomejs.dev/linter/rules/no-global-is-nan
	noGlobalIsNan?: matchN(>=1, [#NoGlobalIsNanConfiguration, null])

	// Prevent using the next/head module in pages/_document.js on Next.js projects.
	// See https://biomejs.dev/linter/rules/no-head-import-in-document
	noHeadImportInDocument?: matchN(>=1, [#NoHeadImportInDocumentConfiguration, null])

	// Disallow identical titles in test suites and test cases.
	// See https://biomejs.dev/linter/rules/no-identical-test-title
	noIdenticalTestTitle?: matchN(>=1, [#NoIdenticalTestTitleConfiguration, null])

	// Disallow use of implicit any type on variable declarations.
	// See https://biomejs.dev/linter/rules/no-implicit-any-let
	noImplicitAnyLet?: matchN(>=1, [#NoImplicitAnyLetConfiguration, null])

	// Disallow assigning a new value to an imported variable.
	// See https://biomejs.dev/linter/rules/no-import-assign
	noImportAssign?: matchN(>=1, [#NoImportAssignConfiguration, null])

	// Prevent import cycles.
	// See https://biomejs.dev/linter/rules/no-import-cycles
	noImportCycles?: matchN(>=1, [#NoImportCyclesConfiguration, null])

	// Disallow !important in @keyframes declarations.
	// See https://biomejs.dev/linter/rules/no-important-in-keyframe
	noImportantInKeyframe?: matchN(>=1, [#NoImportantInKeyframeConfiguration, null])

	// Disallow whitespace characters that CSS does not treat as normal spaces.
	// See https://biomejs.dev/linter/rules/no-irregular-whitespace
	noIrregularWhitespace?: matchN(>=1, [#NoIrregularWhitespaceConfiguration, null])

	// Flags text nodes with a trailing $ before a JSX expression.
	// See https://biomejs.dev/linter/rules/no-jsx-leaked-dollar
	noJsxLeakedDollar?: matchN(>=1, [#NoJsxLeakedDollarConfiguration, null])

	// Disallow labels that share a name with a variable.
	// See https://biomejs.dev/linter/rules/no-label-var
	noLabelVar?: matchN(>=1, [#NoLabelVarConfiguration, null])

	// Prevent problematic leaked values from being rendered.
	// See https://biomejs.dev/linter/rules/no-leaked-render
	noLeakedRender?: matchN(>=1, [#NoLeakedRenderConfiguration, null])

	// Disallow functions created inside loops when they use variables that can change.
	// See https://biomejs.dev/linter/rules/no-loop-func
	noLoopFunc?: matchN(>=1, [#NoLoopFuncConfiguration, null])

	// Disallow characters made with multiple code points in character class syntax.
	// See https://biomejs.dev/linter/rules/no-misleading-character-class
	noMisleadingCharacterClass?: matchN(>=1, [#NoMisleadingCharacterClassConfiguration, null])

	// Enforce proper usage of new and constructor.
	// See https://biomejs.dev/linter/rules/no-misleading-instantiator
	noMisleadingInstantiator?: matchN(>=1, [#NoMisleadingInstantiatorConfiguration, null])

	// Checks that the assertion function, for example expect, is placed inside an it() function call.
	// See https://biomejs.dev/linter/rules/no-misplaced-assertion
	noMisplacedAssertion?: matchN(>=1, [#NoMisplacedAssertionConfiguration, null])

	// Disallow shorthand assign when variable appears on both sides.
	// See https://biomejs.dev/linter/rules/no-misrefactored-shorthand-assign
	noMisrefactoredShorthandAssign?: matchN(>=1, [#NoMisrefactoredShorthandAssignConfiguration, null])

	// Disallow nested .then() or .catch() promise calls.
	// See https://biomejs.dev/linter/rules/no-nested-promises
	noNestedPromises?: matchN(>=1, [#NoNestedPromisesConfiguration, null])

	// Disallow non-null assertions after optional chaining expressions.
	// See https://biomejs.dev/linter/rules/no-non-null-asserted-optional-chain
	noNonNullAssertedOptionalChain?: matchN(>=1, [#NoNonNullAssertedOptionalChainConfiguration, null])

	// Disallow octal escape sequences in string literals.
	// See https://biomejs.dev/linter/rules/no-octal-escape
	noOctalEscape?: matchN(>=1, [#NoOctalEscapeConfiguration, null])

	// Disallow function parameters that are only used in recursive calls.
	// See https://biomejs.dev/linter/rules/no-parameters-only-used-in-recursion
	noParametersOnlyUsedInRecursion?: matchN(>=1, [#NoParametersOnlyUsedInRecursionConfiguration, null])

	// Disallow usage of the { force: true } option.
	// See https://biomejs.dev/linter/rules/no-playwright-force-option
	noPlaywrightForceOption?: matchN(>=1, [#NoPlaywrightForceOptionConfiguration, null])

	// Disallow usage of the networkidle option.
	// See https://biomejs.dev/linter/rules/no-playwright-networkidle
	noPlaywrightNetworkidle?: matchN(>=1, [#NoPlaywrightNetworkidleConfiguration, null])

	// Disallow using page.pause().
	// See https://biomejs.dev/linter/rules/no-playwright-page-pause
	noPlaywrightPagePause?: matchN(>=1, [#NoPlaywrightPagePauseConfiguration, null])

	// Disallow using page.waitForNavigation().
	// See https://biomejs.dev/linter/rules/no-playwright-wait-for-navigation
	noPlaywrightWaitForNavigation?: matchN(>=1, [#NoPlaywrightWaitForNavigationConfiguration, null])

	// Disallow using page.waitForTimeout().
	// See https://biomejs.dev/linter/rules/no-playwright-wait-for-timeout
	noPlaywrightWaitForTimeout?: matchN(>=1, [#NoPlaywrightWaitForTimeoutConfiguration, null])

	// Disallow the use of the deprecated __proto__ object property.
	// See https://biomejs.dev/linter/rules/no-proto
	noProto?: matchN(>=1, [#NoProtoConfiguration, null])

	// Disallow direct use of Object.prototype builtins.
	// See https://biomejs.dev/linter/rules/no-prototype-builtins
	noPrototypeBuiltins?: matchN(>=1, [#NoPrototypeBuiltinsConfiguration, null])

	// Disallow quickfix.biome in supported editor settings.
	// See https://biomejs.dev/linter/rules/no-quickfix-biome
	noQuickfixBiome?: matchN(>=1, [#NoQuickfixBiomeConfiguration, null])

	// Replaces usages of forwardRef with passing ref as a prop.
	// See https://biomejs.dev/linter/rules/no-react-forward-ref
	noReactForwardRef?: matchN(>=1, [#NoReactForwardRefConfiguration, null])

	// Disallow deep imports from the react-native package.
	// See https://biomejs.dev/linter/rules/no-react-native-deep-imports
	noReactNativeDeepImports?: matchN(>=1, [#NoReactNativeDeepImportsConfiguration, null])

	// Prevents React-specific JSX properties from being used.
	// See https://biomejs.dev/linter/rules/no-react-specific-props
	noReactSpecificProps?: matchN(>=1, [#NoReactSpecificPropsConfiguration, null])

	// Disallow string refs in React components.
	// See https://biomejs.dev/linter/rules/no-react-string-refs
	noReactStringRefs?: matchN(>=1, [#NoReactStringRefsConfiguration, null])

	// Disallow variable, function, class, and type redeclarations in the same scope.
	// See https://biomejs.dev/linter/rules/no-redeclare
	noRedeclare?: matchN(>=1, [#NoRedeclareConfiguration, null])

	// Prevents from having redundant "use strict".
	// See https://biomejs.dev/linter/rules/no-redundant-use-strict
	noRedundantUseStrict?: matchN(>=1, [#NoRedundantUseStrictConfiguration, null])

	// Disallow assignments in return statements.
	// See https://biomejs.dev/linter/rules/no-return-assign
	noReturnAssign?: matchN(>=1, [#NoReturnAssignConfiguration, null])

	// Disallow comparisons where both sides are exactly the same.
	// See https://biomejs.dev/linter/rules/no-self-compare
	noSelfCompare?: matchN(>=1, [#NoSelfCompareConfiguration, null])

	// Disallow variable declarations from shadowing variables declared in the outer scope.
	// See https://biomejs.dev/linter/rules/no-shadow
	noShadow?: matchN(>=1, [#NoShadowConfiguration, null])

	// Disallow identifiers from shadowing restricted names.
	// See https://biomejs.dev/linter/rules/no-shadow-restricted-names
	noShadowRestrictedNames?: matchN(>=1, [#NoShadowRestrictedNamesConfiguration, null])

	// Disallow shorthand properties that override earlier, more specific properties.
	// See https://biomejs.dev/linter/rules/no-shorthand-property-overrides
	noShorthandPropertyOverrides?: matchN(>=1, [#NoShorthandPropertyOverridesConfiguration, null])

	// Disallow disabled tests.
	// See https://biomejs.dev/linter/rules/no-skipped-tests
	noSkippedTests?: matchN(>=1, [#NoSkippedTestsConfiguration, null])

	// Prevents the use of sparse arrays (arrays with holes).
	// See https://biomejs.dev/linter/rules/no-sparse-array
	noSparseArray?: matchN(>=1, [#NoSparseArrayConfiguration, null])

	// It detects possible "wrong" semicolons inside JSX elements.
	// See https://biomejs.dev/linter/rules/no-suspicious-semicolon-in-jsx
	noSuspiciousSemicolonInJsx?: matchN(>=1, [#NoSuspiciousSemicolonInJsxConfiguration, null])

	// Disallow template literal placeholder syntax in regular strings.
	// See https://biomejs.dev/linter/rules/no-template-curly-in-string
	noTemplateCurlyInString?: matchN(>=1, [#NoTemplateCurlyInStringConfiguration, null])

	// Disallow then property.
	// See https://biomejs.dev/linter/rules/no-then-property
	noThenProperty?: matchN(>=1, [#NoThenPropertyConfiguration, null])

	// Prevents the use of the TypeScript directive @ts-ignore.
	// See https://biomejs.dev/linter/rules/no-ts-ignore
	noTsIgnore?: matchN(>=1, [#NoTsIgnoreConfiguration, null])

	// Disallow let or var variables that are read but never assigned.
	// See https://biomejs.dev/linter/rules/no-unassigned-variables
	noUnassignedVariables?: matchN(>=1, [#NoUnassignedVariablesConfiguration, null])

	// Disallow the use of undeclared environment variables.
	// See https://biomejs.dev/linter/rules/no-undeclared-env-vars
	noUndeclaredEnvVars?: matchN(>=1, [#NoUndeclaredEnvVarsConfiguration, null])

	// Disallow unrecognized CSS at-rules.
	// See https://biomejs.dev/linter/rules/no-unknown-at-rules
	noUnknownAtRules?: matchN(>=1, [#NoUnknownAtRulesConfiguration, null])

	// Disallow unknown DOM properties.
	// See https://biomejs.dev/linter/rules/no-unknown-attribute
	noUnknownAttribute?: matchN(>=1, [#NoUnknownAttributeConfiguration, null])

	// Disallow conditions that always evaluate to the same value.
	// See https://biomejs.dev/linter/rules/no-unnecessary-conditions
	noUnnecessaryConditions?: matchN(>=1, [#NoUnnecessaryConditionsConfiguration, null])

	// Disallow unsafe declaration merging between interfaces and classes.
	// See https://biomejs.dev/linter/rules/no-unsafe-declaration-merging
	noUnsafeDeclarationMerging?: matchN(>=1, [#NoUnsafeDeclarationMergingConfiguration, null])

	// Disallow using unsafe negation.
	// See https://biomejs.dev/linter/rules/no-unsafe-negation
	noUnsafeNegation?: matchN(>=1, [#NoUnsafeNegationConfiguration, null])

	// Disallow dependencies with untrusted licenses.
	// See https://biomejs.dev/linter/rules/no-untrusted-licenses
	noUntrustedLicenses?: matchN(>=1, [#NoUntrustedLicensesConfiguration, null])

	// Disallow expression statements that are neither a function call nor an assignment.
	// See https://biomejs.dev/linter/rules/no-unused-expressions
	noUnusedExpressions?: matchN(>=1, [#NoUnusedExpressionsConfiguration, null])

	// Disallow unnecessary escapes in string literals.
	// See https://biomejs.dev/linter/rules/no-useless-escape-in-string
	noUselessEscapeInString?: matchN(>=1, [#NoUselessEscapeInStringConfiguration, null])

	// Disallow useless backreferences in regular expression literals that always match an empty string.
	// See https://biomejs.dev/linter/rules/no-useless-regex-backrefs
	noUselessRegexBackrefs?: matchN(>=1, [#NoUselessRegexBackrefsConfiguration, null])

	// Disallow the use of var.
	// See https://biomejs.dev/linter/rules/no-var
	noVar?: matchN(>=1, [#NoVarConfiguration, null])

	// Disallows using arrow functions when defining a watcher.
	// See https://biomejs.dev/linter/rules/no-vue-arrow-func-in-watch
	noVueArrowFuncInWatch?: matchN(>=1, [#NoVueArrowFuncInWatchConfiguration, null])

	// Disallow with statements in non-strict contexts.
	// See https://biomejs.dev/linter/rules/no-with
	noWith?: matchN(>=1, [#NoWithConfiguration, null])

	// Selects the baseline set of lint rules for a non-nursery group. `recommended`
	// enables the group's recommended rules, `all` enables all rules in the group, and
	// `none` starts with no rules enabled in the group. Explicit rule settings override
	// this group preset, which overrides `linter.rules.preset` for the group.
	preset?: matchN(>=1, [#PresetConfig, null])

	// Enables or disables the recommended rules in a non-nursery group. The group's
	// `preset` setting takes precedence when both options are set.
	recommended?: null | bool

	// Disallow the use of overload signatures that are not next to each other.
	// See https://biomejs.dev/linter/rules/use-adjacent-overload-signatures
	useAdjacentOverloadSignatures?: matchN(>=1, [#UseAdjacentOverloadSignaturesConfiguration, null])

	// Require Array#sort and Array#toSorted calls to always provide a compareFunction.
	// See https://biomejs.dev/linter/rules/use-array-sort-compare
	useArraySortCompare?: matchN(>=1, [#UseArraySortCompareConfiguration, null])

	// Ensure async functions utilize await.
	// See https://biomejs.dev/linter/rules/use-await
	useAwait?: matchN(>=1, [#UseAwaitConfiguration, null])

	// Disallow CSS properties, values, at-rules, functions, and selectors that are
	// not part of the configured Baseline.
	// See https://biomejs.dev/linter/rules/use-baseline
	useBaseline?: matchN(>=1, [#UseBaselineConfiguration, null])

	// Prefer folder exclusions that prevent Biome from scanning the folder.
	// See https://biomejs.dev/linter/rules/use-biome-ignore-folder
	useBiomeIgnoreFolder?: matchN(>=1, [#UseBiomeIgnoreFolderConfiguration, null])

	// Enforce default clauses in switch statements to be last.
	// See https://biomejs.dev/linter/rules/use-default-switch-clause-last
	useDefaultSwitchClauseLast?: matchN(>=1, [#UseDefaultSwitchClauseLastConfiguration, null])

	// Require a valid deletion date on the @deprecated directive.
	// See https://biomejs.dev/linter/rules/use-deprecated-date
	useDeprecatedDate?: matchN(>=1, [#UseDeprecatedDateConfiguration, null])

	// Enforce passing a message value when creating a built-in error.
	// See https://biomejs.dev/linter/rules/use-error-message
	useErrorMessage?: matchN(>=1, [#UseErrorMessageConfiguration, null])

	// Ensure that test functions contain at least one expect() or similar assertion.
	// See https://biomejs.dev/linter/rules/use-expect
	useExpect?: matchN(>=1, [#UseExpectConfiguration, null])

	// Enforce get methods to always return a value.
	// See https://biomejs.dev/linter/rules/use-getter-return
	useGetterReturn?: matchN(>=1, [#UseGetterReturnConfiguration, null])

	// Enforces the use of a recommended display strategy with Google Fonts.
	// See https://biomejs.dev/linter/rules/use-google-font-display
	useGoogleFontDisplay?: matchN(>=1, [#UseGoogleFontDisplayConfiguration, null])

	// Require for-in loops to include an if statement.
	// See https://biomejs.dev/linter/rules/use-guard-for-in
	useGuardForIn?: matchN(>=1, [#UseGuardForInConfiguration, null])

	// Use Array.isArray() instead of instanceof Array.
	// See https://biomejs.dev/linter/rules/use-is-array
	useIsArray?: matchN(>=1, [#UseIsArrayConfiguration, null])

	// Enforce consistent return values in iterable callbacks.
	// See https://biomejs.dev/linter/rules/use-iterable-callback-return
	useIterableCallbackReturn?: matchN(>=1, [#UseIterableCallbackReturnConfiguration, null])

	// Require using the namespace keyword over the module keyword to declare TypeScript namespaces.
	// See https://biomejs.dev/linter/rules/use-namespace-keyword
	useNamespaceKeyword?: matchN(>=1, [#UseNamespaceKeywordConfiguration, null])

	// Enforce using the digits argument with Number#toFixed().
	// See https://biomejs.dev/linter/rules/use-number-to-fixed-digits-argument
	useNumberToFixedDigitsArgument?: matchN(>=1, [#UseNumberToFixedDigitsArgumentConfiguration, null])

	// Require configured scripts in package.json.
	// See https://biomejs.dev/linter/rules/use-required-scripts
	useRequiredScripts?: matchN(>=1, [#UseRequiredScriptsConfiguration, null])

	// Keep component styles scoped in Vue and Astro files.
	// See https://biomejs.dev/linter/rules/use-scoped-styles
	useScopedStyles?: matchN(>=1, [#UseScopedStylesConfiguration, null])

	// Use static Response methods instead of new Response() constructor when possible.
	// See https://biomejs.dev/linter/rules/use-static-response-methods
	useStaticResponseMethods?: matchN(>=1, [#UseStaticResponseMethodsConfiguration, null])

	// Enforce the use of the directive "use strict" in script files.
	// See https://biomejs.dev/linter/rules/use-strict-mode
	useStrictMode?: matchN(>=1, [#UseStrictModeConfiguration, null])
})

#TailwindAllowedComponents: matchN(>=1, [string, [...string]])

#TailwindComponentAllowance: close({
	// Instructions on how to fix the problem, shown in diagnostics for the matching
	// components in place of the default advice.
	advice?: null | string

	// Categories allowed on the matching components. Defaults to an empty list.
	categories?: [...#TailwindUtilityCategory]

	// Exact classes, including variants and modifiers. Defaults to an empty list.
	classes?: [...string]

	// An exact component name, an array of names, or `"*"` for all components.
	components!: #TailwindAllowedComponents
})

// Tells Biome where your code lists Tailwind CSS classes, so the Tailwind
// lint rules know which strings to check.
#TailwindConfiguration: close({
	// Attributes whose values are Tailwind classes, such as `class` in
	// `<div class="px-2 py-2">`.
	//
	// Defaults to `class` and `className`. In HTML, they are case-insensitive.
	attributes?: null | [...string]

	// Functions that combine Tailwind classes, such as `clsx` and `cn`.
	//
	// Biome checks every string passed to these functions, like both strings
	// in `cn("px-2", "py-2")`. When an object is passed, Biome checks its
	// keys: in `cn({ "px-2": isActive })`, it checks `"px-2"`.
	//
	// Properties of these functions are checked too, so listing `tw` also
	// covers `` tw.div`px-2` `` and `tw.div("px-2")`.
	//
	// Defaults to `clsx`, `tw`, `twMerge`, `twJoin`, `cn`, `cc`, `cnb`, and
	// `ctl`.
	mergeFunctions?: null | [...string]

	// The CSS file that holds your Tailwind CSS configuration, such as
	// `"./src/app.css"`. A relative path starts from the folder of the Biome
	// configuration file.
	//
	// Biome reads the `@theme`, `@utility`, and `@custom-variant` rules in
	// this file and in the files it imports with `@import`, so that the
	// Tailwind rules know your theme values, utilities, and variants.
	//
	// To read the file, Biome scans your project when a Tailwind rule is
	// enabled. Setting this option also turns on `css.parser.tailwindDirectives`,
	// unless you set that option yourself.
	stylesheet?: null | string

	// Functions that describe a component's styles with an object, such as
	// `cva` and `tv`.
	//
	// Biome checks every string passed directly to these functions. In an
	// object passed to them, Biome checks the classes under these properties:
	//
	// - `base`, `class`, and `className`: classes that always apply.
	// - `variants`: classes for each version of the component, such as each
	// button size.
	// - `slots`: classes for each part of the component, such as its icon.
	// - `compoundVariants` and `compoundSlots`: only the `class` and
	// `className` of each entry.
	//
	// Other properties, such as `defaultVariants`, hold names rather than
	// classes, so Biome skips them. For example, Biome checks `"rounded"`,
	// `"px-2"`, and `"px-4"` here, but not `"small"`:
	//
	// ```js
	// cva("rounded", {
	// variants: {
	// size: { small: "px-2", large: "px-4" },
	// },
	// defaultVariants: { size: "small" },
	// });
	// ```
	//
	// Defaults to `cva` and `tv`.
	variantFunctions?: null | [...string]
})

// The message and replacement of a restricted class or variant.
#TailwindRestriction: matchN(>=1, [string, #TailwindRestrictionOptions])

#TailwindRestrictionOptions: close({
	// The message to show.
	message?: null | string

	// The class or variant to use instead. Biome suggests a fix that uses it
	// when the key has no `*`.
	use?: null | string
})

#TailwindUtilityCategory: matchN(1, ["color" | "typography" | "spacing" | "shape" | "effects" | "motion", "layout"])

// The function to use for tests
#TestFunctionKind: matchN(1, ["it", "test"])

#TrailingNewline: bool

#TripleSlashReferenceUsage: matchN(1, ["always", "never"])

#TripleSlashTypesReferenceUsage: matchN(1, ["always", "never", "preferImport"])

#UnicodeBom: matchN(1, ["always", "never"])

#UseAccessorPairsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseAccessorPairsOptions])

#UseAccessorPairsOptions: close({})

#UseAdjacentOverloadSignaturesConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseAdjacentOverloadSignaturesOptions,
])

#UseAdjacentOverloadSignaturesOptions: close({})

#UseAltTextConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseAltTextOptions])

#UseAltTextOptions: close({})

#UseAnchorContentConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseAnchorContentOptions])

#UseAnchorContentOptions: close({})

#UseAriaActivedescendantWithTabindexConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseAriaActivedescendantWithTabindexOptions,
])

#UseAriaActivedescendantWithTabindexOptions: close({})

#UseAriaPropsForRoleConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseAriaPropsForRoleOptions])

#UseAriaPropsForRoleOptions: close({})

#UseAriaPropsSupportedByRoleConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseAriaPropsSupportedByRoleOptions,
])

#UseAriaPropsSupportedByRoleOptions: close({})

#UseArrayFindConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseArrayFindOptions])

#UseArrayFindOptions: close({})

#UseArrayLiteralsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseArrayLiteralsOptions])

#UseArrayLiteralsOptions: close({})

#UseArraySomeConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseArraySomeOptions])

#UseArraySomeOptions: close({})

#UseArraySortCompareConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseArraySortCompareOptions])

#UseArraySortCompareOptions: close({})

#UseArrowFunctionConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseArrowFunctionOptions])

#UseArrowFunctionOptions: close({})

#UseAsConstAssertionConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseAsConstAssertionOptions])

#UseAsConstAssertionOptions: close({})

#UseAstroClientOnlyDirectiveValueConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseAstroClientOnlyDirectiveValueOptions,
])

#UseAstroClientOnlyDirectiveValueOptions: close({})

#UseAtIndexConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseAtIndexOptions])

#UseAtIndexOptions: close({})

#UseAtomicUpdatesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseAtomicUpdatesOptions])

#UseAtomicUpdatesOptions: close({})

#UseAwaitConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseAwaitOptions])

#UseAwaitOptions: close({})

#UseAwaitThenableConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseAwaitThenableOptions])

#UseAwaitThenableOptions: close({})

#UseBaselineConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseBaselineOptions])

// Options for the `useBaseline` rule.
#UseBaselineOptions: close({
	// CSS at-rules to exclude from checking (without `@`, case-insensitive).
	allowAtRules?: [...string]

	// CSS value functions to exclude from checking (case-insensitive).
	allowFunctions?: [...string]

	// CSS media conditions to exclude from checking (case-insensitive).
	allowMediaConditions?: [...string]

	// CSS properties to exclude from checking (case-insensitive).
	allowProperties?: [...string]

	// CSS property values to exclude from checking (maps property name to allowed
	// values, case-insensitive).
	allowPropertyValues?: [string]: [...string]

	// CSS pseudo-selectors to exclude from checking (without `:` or `::`, case-insensitive).
	allowSelectors?: [...string]

	// The availability level to target. Defaults to `"widely"`.
	available?: #AvailabilityTarget
})

#UseBetterDomTraversingConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseBetterDomTraversingOptions])

#UseBetterDomTraversingOptions: close({})

#UseBigintLiteralsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseBigintLiteralsOptions])

#UseBigintLiteralsOptions: close({})

#UseBiomeIgnoreFolderConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseBiomeIgnoreFolderOptions])

#UseBiomeIgnoreFolderOptions: close({})

#UseBlockStatementOverIifeConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseBlockStatementOverIifeOptions])

#UseBlockStatementOverIifeOptions: close({})

#UseBlockStatementsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseBlockStatementsOptions])

#UseBlockStatementsOptions: close({})

#UseButtonTypeConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseButtonTypeOptions])

#UseButtonTypeOptions: close({})

#UseCalledWithConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseCalledWithOptions])

#UseCalledWithOptions: close({})

#UseCapitalizedConstructorsConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseCapitalizedConstructorsOptions,
])

#UseCapitalizedConstructorsOptions: close({})

#UseCatchErrorNameConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseCatchErrorNameOptions])

#UseCatchErrorNameOptions: close({
	// Names that are always allowed.
	ignore?: null | [...string]

	// The required name of caught errors.
	// Defaults to `error`.
	name?: null | string
})

#UseCollapsedElseIfConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseCollapsedElseIfOptions])

#UseCollapsedElseIfOptions: close({})

#UseCollapsedIfConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseCollapsedIfOptions])

#UseCollapsedIfOptions: close({})

#UseComponentExportOnlyModulesConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseComponentExportOnlyModulesOptions,
])

#UseComponentExportOnlyModulesOptions: close({
	// Allows the export of constants. This option is for environments that support
	// it, such as [Vite](https://vitejs.dev/)
	allowConstantExport?: null | bool

	// A list of names that can be additionally exported from the module This option
	// is for exports that do not hinder [React Fast
	// Refresh](https://github.com/facebook/react/tree/main/packages/react-refresh),
	// such as [`meta` in Remix](https://remix.run/docs/en/main/route/meta)
	allowExportNames?: null | [...string]
})

#UseConsistentArrayTypeConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseConsistentArrayTypeOptions])

#UseConsistentArrayTypeOptions: close({syntax?: matchN(>=1, [#ConsistentArrayType, null])})

#UseConsistentArrowReturnConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseConsistentArrowReturnOptions])

// Options for the `useConsistentArrowReturn` rule.
#UseConsistentArrowReturnOptions: close({
	// Determines whether the rule enforces a consistent style when the return value
	// is an object literal.
	//
	// This option is only applicable when used in conjunction with the `asNeeded` option.
	requireForObjectLiteral?: null | bool

	// The style to enforce for arrow function return statements.
	style?: matchN(>=1, [#UseConsistentArrowReturnStyle, null])
})

#UseConsistentArrowReturnStyle: matchN(1, ["asNeeded", "always", "never"])

#UseConsistentBlockLangConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseConsistentBlockLangOptions])

#UseConsistentBlockLangOptions: close({
	// The top-level blocks to check in Vue and Svelte components.
	//
	// Each key is the tag name of a block, without angle brackets, such as
	// `script`, `style`, or a Vue custom block like `i18n`. Blocks that aren't
	// listed aren't checked. When this option is omitted, the rule doesn't
	// check anything.
	blocks?: null | {[string]: #BlockLangOptions}
})

#UseConsistentBooleanNameConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseConsistentBooleanNameOptions])

// Options for the `useConsistentBooleanName` rule.
#UseConsistentBooleanNameOptions: close({
	// Names that the rule doesn't check.
	ignore?: null | [...string]

	// Prefixes to enable or disable, merged with the default prefixes.
	//
	// A prefix set to `true` is accepted on boolean names, and names that
	// start with it must be booleans. A prefix set to `false` is disabled.
	prefixes?: null | {[string]: bool}
})

#UseConsistentBuiltinInstantiationConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseConsistentBuiltinInstantiationOptions,
])

#UseConsistentBuiltinInstantiationOptions: close({})

#UseConsistentCurlyBracesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseConsistentCurlyBracesOptions])

#UseConsistentCurlyBracesOptions: close({})

#UseConsistentEnumValueTypeConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseConsistentEnumValueTypeOptions,
])

#UseConsistentEnumValueTypeOptions: close({})

#UseConsistentFontWeightNotationConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseConsistentFontWeightNotationOptions,
])

#UseConsistentFontWeightNotationOptions: close({
	// Whether to allow the relative keywords `bolder` and `lighter` when `notation` is `"numeric"`.
	//
	// Default: `false`
	ignoreRelative?: null | bool

	// Whether font weights should be written as numbers, or as keywords where a keyword exists.
	//
	// Default: `"numeric"`
	notation?: matchN(>=1, [#FontWeightNotation, null])
})

#UseConsistentFunctionStyleConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseConsistentFunctionStyleOptions,
])

// Configures the required function style and whether declaration mode permits arrow functions.
#UseConsistentFunctionStyleOptions: close({
	// Allow arrow functions when declarations are required. Default: `false`.
	allowArrowFunctions?: null | bool

	// The function style to enforce. Default: `"expression"`.
	style?: matchN(>=1, [#FunctionStyle, null])
})

#UseConsistentGraphqlDescriptionsConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseConsistentGraphqlDescriptionsOptions,
])

#UseConsistentGraphqlDescriptionsOptions: close({
	// The description style to enforce. Defaults to "block"
	style?: matchN(>=1, [#UseConsistentGraphqlDescriptionsStyle, null])
})

// The GraphQL description style to enforce.
#UseConsistentGraphqlDescriptionsStyle: "block" | "inline"

#UseConsistentHeadingLevelConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseConsistentHeadingLevelOptions])

#UseConsistentHeadingLevelOptions: close({})

#UseConsistentJsonFileReadConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseConsistentJsonFileReadOptions])

#UseConsistentJsonFileReadOptions: close({
	// Whether JSON files should be read as strings or as `Buffer`s before they are
	// passed to `JSON.parse()`.
	//
	// Default: `"string"`
	readAs?: matchN(>=1, [#JsonFileReadAs, null])
})

#UseConsistentLightnessNotationConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseConsistentLightnessNotationOptions,
])

#UseConsistentLightnessNotationOptions: close({
	// Whether the lightness of `lab()`, `lch()`, `oklab()`, and `oklch()` colors
	// should be written as a percentage or as a number.
	//
	// Default: `"percentage"`
	notation?: matchN(>=1, [#LightnessNotation, null])
})

#UseConsistentMemberAccessibilityConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseConsistentMemberAccessibilityOptions,
])

#UseConsistentMemberAccessibilityOptions: close({
	// The kind of accessibility you want to enforce. Default to "noPublic"
	accessibility?: matchN(>=1, [#Accessibility, null])
})

#UseConsistentMethodSignaturesConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseConsistentMethodSignaturesOptions,
])

// Options type for `useConsistentMethodSignatures`.
#UseConsistentMethodSignaturesOptions: close({
	// The style of method signatures whose usage will be enforced.
	//
	// Default: "property"
	style?: matchN(>=1, [#MethodSignatureStyle, null])
})

#UseConsistentObjectDefinitionsConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseConsistentObjectDefinitionsOptions,
])

#UseConsistentObjectDefinitionsOptions: close({
	// The preferred syntax to enforce.
	syntax?: matchN(>=1, [#ObjectPropertySyntax, null])
})

#UseConsistentObjectKeysConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseConsistentObjectKeysOptions])

#UseConsistentObjectKeysOptions: close({
	// The Unicode normalization form that every object key must use so equivalent
	// characters share one encoding. Defaults to `NFC`.
	form?: matchN(>=1, [#NormalizationForm, null])
})

#UseConsistentTestItConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseConsistentTestItOptions])

// Options for the `useConsistentTestIt` rule
#UseConsistentTestItOptions: close({
	// The function to use for top-level tests (outside describe blocks).
	// Default: `"it"`
	function?: matchN(>=1, [#TestFunctionKind, null])

	// The function to use for tests inside describe blocks.
	// Default: `"it"`
	withinDescribe?: matchN(>=1, [#TestFunctionKind, null])
})

#UseConsistentTupleLabelsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseConsistentTupleLabelsOptions])

#UseConsistentTupleLabelsOptions: close({})

#UseConsistentTypeDefinitionsConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseConsistentTypeDefinitionsOptions,
])

#UseConsistentTypeDefinitionsOptions: close({style?: matchN(>=1, [#ConsistentTypeDefinition, null])})

#UseConsistentUnicodeBomConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseConsistentUnicodeBomOptions])

#UseConsistentUnicodeBomOptions: close({
	// Whether files must start with a Unicode byte order mark. Defaults to `"never"`.
	bom?: matchN(>=1, [#UnicodeBom, null])
})

#UseConstConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseConstOptions])

#UseConstOptions: close({})

#UseControlLabelConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseControlLabelOptions])

// Configuration for the `useControlLabel` lint rule.
#UseControlLabelOptions: close({})

#UseDateNowConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseDateNowOptions])

#UseDateNowOptions: close({})

#UseDefaultParameterLastConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseDefaultParameterLastOptions])

#UseDefaultParameterLastOptions: close({})

#UseDefaultSwitchClauseConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseDefaultSwitchClauseOptions])

#UseDefaultSwitchClauseLastConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseDefaultSwitchClauseLastOptions,
])

#UseDefaultSwitchClauseLastOptions: close({})

#UseDefaultSwitchClauseOptions: close({})

#UseDeprecatedDateConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseDeprecatedDateOptions])

#UseDeprecatedDateOptions: close({argumentName?: null | string})

#UseDeprecatedReasonConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseDeprecatedReasonOptions])

#UseDeprecatedReasonOptions: close({})

#UseDestructuringConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseDestructuringOptions])

#UseDestructuringOptions: close({
	assignmentExpression?: matchN(>=1, [#DestructuringConfig, null])
	variableDeclarator?:   matchN(>=1, [#DestructuringConfig, null])
})

#UseDisposablesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseDisposablesOptions])

#UseDisposablesOptions: close({})

#UseDomNodeTextContentConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseDomNodeTextContentOptions])

#UseDomNodeTextContentOptions: close({})

#UseDomQuerySelectorConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseDomQuerySelectorOptions])

#UseDomQuerySelectorOptions: close({
	// A list of receiver identifiers to ignore.
	//
	// In the expression `document.querySelector('div')`, the receiver is `document`.
	ignore?: null | [...string]
})

#UseEnumInitializersConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseEnumInitializersOptions])

#UseEnumInitializersOptions: close({})

#UseErrorCauseConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseErrorCauseOptions])

// Options for the `useErrorCause` rule.
#UseErrorCauseOptions: close({
	// When set to `true`, the rule requires that `catch` clauses have a parameter.
	requireCatchParameter?: bool
})

#UseErrorMessageConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseErrorMessageOptions])

#UseErrorMessageOptions: close({})

#UseExhaustiveDependenciesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseExhaustiveDependenciesOptions])

#UseExhaustiveDependenciesOptions: close({
	// List of hooks of which the dependencies should be validated.
	hooks?: null | [...#Hook]

	// Whether to report an error when a hook has no dependencies array.
	reportMissingDependenciesArray?: null | bool

	// Whether to report an error when a dependency is listed in the dependencies
	// array but isn't used. Defaults to true.
	reportUnnecessaryDependencies?: null | bool
})

#UseExhaustiveSwitchCasesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseExhaustiveSwitchCasesOptions])

#UseExhaustiveSwitchCasesOptions: close({
	// Require a `case` for each value in the union, even when the switch has a `default` clause.
	// Default: `false`.
	requireExplicitCase?: null | bool
})

#UseExpectConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseExpectOptions])

#UseExpectOptions: close({})

#UseExpectToContainConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseExpectToContainOptions])

#UseExpectToContainOptions: close({})

#UseExpectToHaveBeenCalledConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseExpectToHaveBeenCalledOptions])

#UseExpectToHaveBeenCalledOptions: close({})

#UseExpectToHaveBeenCalledTimesConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseExpectToHaveBeenCalledTimesOptions,
])

#UseExpectToHaveBeenCalledTimesOptions: close({})

#UseExplicitLengthCheckConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseExplicitLengthCheckOptions])

#UseExplicitLengthCheckOptions: close({})

#UseExplicitReturnTypeConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseExplicitReturnTypeOptions])

// Options for the `useExplicitReturnType` rule.
#UseExplicitReturnTypeOptions: close({
	// Whether to ignore function expressions (functions that are not part of a declaration).
	// When `true`, only declarations (function statements and class methods) are checked.
	allowExpressions?: null | bool

	// Whether to allow IIFEs (Immediately Invoked Function Expressions) without explicit return types.
	allowIifes?: null | bool

	// A list of function names that are allowed to not have explicit return types.
	allowedNames?: null | [...string]
})

#UseExplicitTypeConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseExplicitTypeOptions])

#UseExplicitTypeOptions: close({})

#UseExponentiationOperatorConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseExponentiationOperatorOptions])

#UseExponentiationOperatorOptions: close({})

#UseExportTypeConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseExportTypeOptions])

#UseExportTypeOptions: close({
	// The style to apply when exporting types. Default to "auto".
	style?: matchN(>=1, [#UseExportTypeStyle, null])
})

// The style to apply when exporting types.
#UseExportTypeStyle: "auto" | "inlineType" | "separatedType"

#UseExportsLastConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseExportsLastOptions])

#UseExportsLastOptions: close({})

#UseFencedCodeLanguageConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseFencedCodeLanguageOptions])

// Configures the language tags and info-string content accepted by fenced code blocks.
#UseFencedCodeLanguageOptions: close({
	// The language tags a fenced code block is allowed to declare.
	// An empty list accepts every language tag.
	allowedLanguages?: null | [...string]

	// Requires the info string to contain only a language tag, without metadata or other
	// non-whitespace content.
	languageOnly?: null | bool
})

#UseFilenamingConventionConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseFilenamingConventionOptions])

#UseFilenamingConventionOptions: close({
	// Allowed cases for file names.
	filenameCases?: matchN(>=1, [#FilenameCases, null])

	// Regular expression to enforce
	match?: matchN(>=1, [#Regex, null])

	// If `false`, then non-ASCII characters are allowed.
	requireAscii?: null | bool

	// If `false`, then consecutive uppercase are allowed in _camel_ and _pascal_ cases.
	// This does not affect other [Case].
	strictCase?: null | bool
})

#UseFlatMapConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseFlatMapOptions])

#UseFlatMapOptions: close({})

#UseFlatMathMinMaxConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseFlatMathMinMaxOptions])

#UseFlatMathMinMaxOptions: close({})

#UseFocusableInteractiveConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseFocusableInteractiveOptions])

#UseFocusableInteractiveOptions: close({})

#UseForOfConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseForOfOptions])

#UseForOfOptions: close({})

#UseFragmentSyntaxConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseFragmentSyntaxOptions])

#UseFragmentSyntaxOptions: close({})

#UseGenericFontNamesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseGenericFontNamesOptions])

#UseGenericFontNamesOptions: close({})

#UseGetterReturnConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseGetterReturnOptions])

#UseGetterReturnOptions: close({})

#UseGlobalRegexInMatchAllConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseGlobalRegexInMatchAllOptions])

#UseGlobalRegexInMatchAllOptions: close({})

#UseGlobalRegexInReplaceAllConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseGlobalRegexInReplaceAllOptions,
])

#UseGlobalRegexInReplaceAllOptions: close({})

#UseGlobalThisConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseGlobalThisOptions])

#UseGlobalThisOptions: close({})

#UseGoogleFontDisplayConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseGoogleFontDisplayOptions])

#UseGoogleFontDisplayOptions: close({})

#UseGoogleFontPreconnectConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseGoogleFontPreconnectOptions])

#UseGoogleFontPreconnectOptions: close({})

#UseGraphqlNamedOperationsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseGraphqlNamedOperationsOptions])

#UseGraphqlNamedOperationsOptions: close({})

#UseGraphqlNamingConventionConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseGraphqlNamingConventionOptions,
])

#UseGraphqlNamingConventionOptions: close({})

#UseGraphqlSortedArgumentsConfiguration: matchN(1, [
	#RuleAssistPlainConfiguration,
	#RuleAssistWithUseGraphqlSortedArgumentsOptions,
])

#UseGraphqlSortedArgumentsOptions: close({})

#UseGraphqlSortedDefinitionsConfiguration: matchN(1, [
	#RuleAssistPlainConfiguration,
	#RuleAssistWithUseGraphqlSortedDefinitionsOptions,
])

#UseGraphqlSortedDefinitionsOptions: close({})

#UseGraphqlSortedVariablesConfiguration: matchN(1, [
	#RuleAssistPlainConfiguration,
	#RuleAssistWithUseGraphqlSortedVariablesOptions,
])

#UseGraphqlSortedVariablesOptions: close({})

#UseGroupedAccessorPairsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseGroupedAccessorPairsOptions])

#UseGroupedAccessorPairsOptions: close({})

#UseGuardForInConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseGuardForInOptions])

#UseGuardForInOptions: close({})

#UseHeadingContentConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseHeadingContentOptions])

#UseHeadingContentOptions: close({})

#UseHookAtTopLevelConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseHookAtTopLevelOptions])

#UseHookAtTopLevelOptions: close({
	// List of function names that should not be treated as hooks.
	// Functions in this list will be ignored by the rule even if they follow the
	// `use*` naming convention.
	ignore?: null | list.UniqueItems() & [...string]
})

#UseHtmlLangConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseHtmlLangOptions])

#UseHtmlLangOptions: close({})

#UseIframeSandboxConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseIframeSandboxOptions])

#UseIframeSandboxOptions: close({})

#UseIframeTitleConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseIframeTitleOptions])

#UseIframeTitleOptions: close({})

#UseImageSizeConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseImageSizeOptions])

#UseImageSizeOptions: null

#UseImportExtensionsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseImportExtensionsOptions])

#UseImportExtensionsOptions: close({
	// A map of file extensions to their suggested replacements.
	// For example, `{"ts": "js"}` would suggest `.js` extensions for TypeScript imports.
	extensionMappings?: null | {[string]: string}

	// If `true`, the suggested extension is always `.js` regardless of what
	// extension the source file has in your project.
	forceJsExtensions?: null | bool
})

#UseImportTypeConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseImportTypeOptions])

#UseImportTypeOptions: close({
	// The style to apply when importing types. Default to "auto".
	style?: matchN(>=1, [#UseImportTypeStyle, null])
})

// The style to apply when importing types.
#UseImportTypeStyle: "auto" | "inlineType" | "separatedType"

#UseImportsFirstConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseImportsFirstOptions])

#UseImportsFirstOptions: close({})

#UseIncludesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseIncludesOptions])

// Options for the `useIncludes` rule.
#UseIncludesOptions: close({})

#UseIndexOfConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseIndexOfOptions])

#UseIndexOfOptions: close({})

#UseInlineScriptIdConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseInlineScriptIdOptions])

#UseInlineScriptIdOptions: close({})

#UseInputNameConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseInputNameOptions])

#UseInputNameOptions: close({
	// Check that the input type name follows the convention <mutationName>Input
	checkInputType?: matchN(>=1, [#CheckInputType, null])
})

#UseIsArrayConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseIsArrayOptions])

#UseIsArrayOptions: close({})

#UseIsNanConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseIsNanOptions])

#UseIsNanOptions: close({})

#UseIterableCallbackReturnConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseIterableCallbackReturnOptions])

#UseIterableCallbackReturnOptions: close({
	// When `true`, allows callbacks in methods that require a return value
	// (e.g. `map`, `filter`) to implicitly return `undefined` via `return;`.
	allowImplicit?: null | bool

	// When `true`, the rule reports `forEach` callbacks that return a value (default behaviour).
	// When `false` or unset, such callbacks are ignored.
	checkForEach?: null | bool
})

#UseIteratorZipConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseIteratorZipOptions])

#UseIteratorZipOptions: close({})

#UseJsonImportAttributesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseJsonImportAttributesOptions])

#UseJsonImportAttributesOptions: close({})

#UseJsxKeyInIterableConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseJsxKeyInIterableOptions])

#UseJsxKeyInIterableOptions: close({
	// Set to `true` to check shorthand fragments (`<></>`)
	checkShorthandFragments?: null | bool
})

#UseKeyWithClickEventsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseKeyWithClickEventsOptions])

#UseKeyWithClickEventsOptions: close({})

#UseKeyWithMouseEventsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseKeyWithMouseEventsOptions])

#UseKeyWithMouseEventsOptions: close({})

#UseLayeredStylesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseLayeredStylesOptions])

#UseLayeredStylesOptions: close({
	// Require `@import` rules to have a cascade layer. Defaults to `true`.
	requireImportLayers?: null | bool
})

#UseLiteralEnumMembersConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseLiteralEnumMembersOptions])

#UseLiteralEnumMembersOptions: close({})

#UseLiteralKeysConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseLiteralKeysOptions])

#UseLiteralKeysOptions: close({})

#UseLogicalPropertiesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseLogicalPropertiesOptions])

#UseLogicalPropertiesDirection: "ltr" | "rtl"

#UseLogicalPropertiesOptions: close({
	// The text direction used to map physical inline properties. Defaults to `"ltr"`.
	direction?: matchN(>=1, [#UseLogicalPropertiesDirection, null])
})

#UseLoneAnonymousOperationConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseLoneAnonymousOperationOptions])

#UseLoneAnonymousOperationOptions: close({})

#UseLoneExecutableDefinitionConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseLoneExecutableDefinitionOptions,
])

#UseLoneExecutableDefinitionOptions: close({})

#UseLowercaseTestTitleConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseLowercaseTestTitleOptions])

#UseLowercaseTestTitleOptions: close({
	// A list of prefixes. Titles that start with one of these prefixes are not checked.
	allowedPrefixes?: null | [...string]
})

#UseMatchingFunctionNameConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseMatchingFunctionNameOptions])

#UseMatchingFunctionNameOptions: close({})

#UseMathAbsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseMathAbsOptions])

#UseMathAbsOptions: close({})

#UseMathMinMaxConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseMathMinMaxOptions])

#UseMathMinMaxOptions: close({})

#UseMathTruncConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseMathTruncOptions])

#UseMathTruncOptions: close({})

#UseMaxParamsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseMaxParamsOptions])

#UseMaxParamsOptions: close({
	// Maximum number of parameters allowed (default: 4)
	max?: null | int & <=255 & >=0
})

#UseMediaCaptionConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseMediaCaptionOptions])

#UseMediaCaptionOptions: close({})

#UseModernMathApisConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseModernMathApisOptions])

#UseModernMathApisOptions: close({})

#UseNamedCaptureGroupConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseNamedCaptureGroupOptions])

#UseNamedCaptureGroupOptions: close({})

#UseNamedFunctionConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseNamedFunctionOptions])

#UseNamedFunctionOptions: close({})

#UseNamedLayerConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseNamedLayerOptions])

#UseNamedLayerOptions: close({})

#UseNamespaceKeywordConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseNamespaceKeywordOptions])

#UseNamespaceKeywordOptions: close({})

#UseNamingConventionConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseNamingConventionOptions])

// Rule's options.
#UseNamingConventionOptions: close({
	// Custom conventions.
	conventions?: null | [...#Convention]

	// If `false`, then non-ASCII characters are allowed.
	requireAscii?: null | bool

	// If `false`, then consecutive uppercase are allowed in _camel_ and _pascal_ cases.
	// This does not affect other [Case].
	strictCase?: null | bool
})

#UseNextScriptForGoogleAnalyticsConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseNextScriptForGoogleAnalyticsOptions,
])

#UseNextScriptForGoogleAnalyticsOptions: close({})

#UseNodeAssertStrictConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseNodeAssertStrictOptions])

#UseNodeAssertStrictOptions: close({})

#UseNodejsImportProtocolConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseNodejsImportProtocolOptions])

#UseNodejsImportProtocolOptions: close({})

#UseNullishCoalescingConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseNullishCoalescingOptions])

// Options for the `useNullishCoalescing` rule.
#UseNullishCoalescingOptions: close({
	// Whether to ignore `||` and `||=` binary operations used inside a `Boolean()`
	// call (default: `false`).
	ignoreBooleanCoercion?: null | bool

	// Ignore `||` expressions in conditional test positions (default: `true`).
	ignoreConditionalTests?: null | bool

	// Whether to ignore `if` statements that only assign to a nullish variable and
	// could be rewritten as `??=` (default: `false`).
	ignoreIfStatements?: null | bool

	// Whether to ignore `||` and `||=` binary operations that are part of a mixed
	// logical expression with `&&` (default: `false`).
	ignoreMixedLogicalExpressions?: null | bool

	// Whether to ignore `||` and `||=` operations whose non-nullish operand types
	// are all primitives of the configured kinds. Accepts `true` for every
	// primitive, or an object selecting `string`, `number`, `boolean`, `bigint`
	// (default: none).
	ignorePrimitives?: matchN(>=1, [#IgnorePrimitives, null])

	// Ignore ternary expressions that check for `null` or `undefined` (default: `false`).
	ignoreTernaryTests?: null | bool
})

#UseNumberNamespaceConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseNumberNamespaceOptions])

#UseNumberNamespaceOptions: close({})

#UseNumberToFixedDigitsArgumentConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseNumberToFixedDigitsArgumentOptions,
])

#UseNumberToFixedDigitsArgumentOptions: close({})

#UseNumericLiteralsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseNumericLiteralsOptions])

#UseNumericLiteralsOptions: close({})

#UseNumericSeparatorsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseNumericSeparatorsOptions])

#UseNumericSeparatorsOptions: close({
	// Options for binary literals (e.g., `0b1010_0001`).
	binary?: matchN(>=1, [#NumericLiteralSeparatorOptions, null])

	// Options for decimal literals (e.g., `1_234_567`).
	decimal?: matchN(>=1, [#NumericLiteralSeparatorOptions, null])

	// Options for hexadecimal literals (e.g., `0xAB_CD`).
	hexadecimal?: matchN(>=1, [#NumericLiteralSeparatorOptions, null])

	// Options for octal literals (e.g., `0o1234_5670`).
	octal?: matchN(>=1, [#NumericLiteralSeparatorOptions, null])
})

#UseObjectFromEntriesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseObjectFromEntriesOptions])

#UseObjectFromEntriesOptions: close({
	// Extra functions that build an object from key-value pairs, such as `utils.fromPairs`.
	// A name can contain dots to match a function accessed through an object.
	functions?: null | [...string]
})

#UseObjectSpreadConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseObjectSpreadOptions])

#UseObjectSpreadOptions: close({})

#UseOptionalChainConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseOptionalChainOptions])

#UseOptionalChainOptions: close({})

#UsePackageJsonCpuConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUsePackageJsonCpuOptions])

#UsePackageJsonCpuOptions: close({})

#UsePackageJsonEnginesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUsePackageJsonEnginesOptions])

#UsePackageJsonEnginesOptions: close({})

#UsePackageJsonValidCpuConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUsePackageJsonValidCpuOptions])

#UsePackageJsonValidCpuOptions: close({})

#UsePackageJsonValidEnginesConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUsePackageJsonValidEnginesOptions,
])

#UsePackageJsonValidEnginesOptions: close({})

#UsePackageJsonValidLicenseConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUsePackageJsonValidLicenseOptions,
])

#UsePackageJsonValidLicenseOptions: close({})

#UseParseIntRadixConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseParseIntRadixOptions])

#UseParseIntRadixOptions: close({})

#UsePlaywrightValidDescribeCallbackConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUsePlaywrightValidDescribeCallbackOptions,
])

#UsePlaywrightValidDescribeCallbackOptions: close({})

#UsePromiseRejectErrorsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUsePromiseRejectErrorsOptions])

#UsePromiseRejectErrorsOptions: close({})

#UseQwikClasslistConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseQwikClasslistOptions])

#UseQwikClasslistOptions: close({})

#UseQwikLoaderLocationConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseQwikLoaderLocationOptions])

#UseQwikLoaderLocationOptions: close({})

#UseQwikMethodUsageConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseQwikMethodUsageOptions])

#UseQwikMethodUsageOptions: close({})

#UseQwikValidLexicalScopeConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseQwikValidLexicalScopeOptions])

#UseQwikValidLexicalScopeOptions: close({})

#UseReactAsyncServerFunctionConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseReactAsyncServerFunctionOptions,
])

#UseReactAsyncServerFunctionOptions: close({})

#UseReactCompilerConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseReactCompilerOptions])

#UseReactCompilerOptions: close({
	// Which functions React Compiler analyzes. Defaults to `infer`.
	compilationMode?: matchN(>=1, [#CompilationMode, null])
})

#UseReactFunctionComponentDefinitionConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseReactFunctionComponentDefinitionOptions,
])

#UseReactFunctionComponentDefinitionOptions: close({
	// The function style to enforce for named React components.
	namedComponents?: matchN(>=1, [#ComponentDefinitionStyle, null])
})

#UseReactFunctionComponentsConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseReactFunctionComponentsOptions,
])

#UseReactFunctionComponentsOptions: close({})

#UseReactNamingConventionConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseReactNamingConventionOptions])

#UseReactNamingConventionOptions: close({})

#UseReactNativePlatformComponentsConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseReactNativePlatformComponentsOptions,
])

#UseReactNativePlatformComponentsOptions: close({
	// A list of glob patterns to identify Android-specific files.
	// Defaults to `["**/*.android.{js,jsx,ts,tsx}"]`.
	androidPathPatterns?: null | [...#NormalizedGlob]

	// A list of glob patterns to identify iOS-specific files.
	// Defaults to `["**/*.ios.{js,jsx,ts,tsx}"]`.
	iosPathPatterns?: null | [...#NormalizedGlob]
})

#UseReactNativeValidPlatformColorsConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseReactNativeValidPlatformColorsOptions,
])

#UseReactNativeValidPlatformColorsOptions: close({})

#UseReadonlyClassPropertiesConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseReadonlyClassPropertiesOptions,
])

#UseReadonlyClassPropertiesOptions: close({
	// When `true`, the keywords `public`, `protected`, and `private` are analyzed by the rule.
	checkAllProperties?: null | bool
})

#UseReduceTypeParameterConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseReduceTypeParameterOptions])

#UseReduceTypeParameterOptions: close({})

#UseRegexLiteralsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseRegexLiteralsOptions])

#UseRegexLiteralsOptions: close({})

#UseRegexpExecConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseRegexpExecOptions])

#UseRegexpExecOptions: close({})

#UseRegexpTestConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseRegexpTestOptions])

#UseRegexpTestOptions: close({})

#UseRequiredScriptsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseRequiredScriptsOptions])

#UseRequiredScriptsOptions: close({
	// List of script names that must be present in package.json
	requiredScripts?: [...string]
})

#UseScopedStylesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseScopedStylesOptions])

#UseScopedStylesOptions: close({})

#UseSelfClosingElementsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseSelfClosingElementsOptions])

#UseSelfClosingElementsOptions: close({ignoreHtmlElements?: null | bool})

#UseSemanticElementsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseSemanticElementsOptions])

#UseSemanticElementsOptions: close({})

#UseSetSizeConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseSetSizeOptions])

#UseSetSizeOptions: close({})

#UseShorthandAssignConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseShorthandAssignOptions])

#UseShorthandAssignOptions: close({})

#UseShorthandFunctionTypeConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseShorthandFunctionTypeOptions])

#UseShorthandFunctionTypeOptions: close({})

#UseSimpleNumberKeysConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseSimpleNumberKeysOptions])

#UseSimpleNumberKeysOptions: close({})

#UseSimplifiedBooleanReturnConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseSimplifiedBooleanReturnOptions,
])

#UseSimplifiedBooleanReturnOptions: close({})

#UseSimplifiedLogicExpressionConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseSimplifiedLogicExpressionOptions,
])

#UseSimplifiedLogicExpressionOptions: close({})

#UseSingleJsDocAsteriskConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseSingleJsDocAsteriskOptions])

#UseSingleJsDocAsteriskOptions: close({})

#UseSingleTopLevelHeadingConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseSingleTopLevelHeadingOptions])

#UseSingleTopLevelHeadingOptions: close({
	// The heading level that is treated as the document's top-level heading.
	level?: null | int & <=255 & >=1
})

#UseSingleVarDeclaratorConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseSingleVarDeclaratorOptions])

#UseSingleVarDeclaratorOptions: close({})

#UseSolidForComponentConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseSolidForComponentOptions])

#UseSolidForComponentOptions: close({})

#UseSortedAttributesConfiguration: matchN(1, [#RuleAssistPlainConfiguration, #RuleAssistWithUseSortedAttributesOptions])

#UseSortedAttributesOptions: close({
	// A list of attribute names that should be sorted before all other
	// attributes, in the order they appear in this list. The remaining
	// attributes are sorted after the listed ones.
	//
	// This is useful to keep attributes such as `key` first.
	sortFirst?: null | [...string]
	sortOrder?: matchN(>=1, [#SortOrder, null])
})

#UseSortedEnumMembersConfiguration: matchN(1, [
	#RuleAssistPlainConfiguration,
	#RuleAssistWithUseSortedEnumMembersOptions,
])

#UseSortedEnumMembersOptions: close({})

#UseSortedInterfaceMembersConfiguration: matchN(1, [
	#RuleAssistPlainConfiguration,
	#RuleAssistWithUseSortedInterfaceMembersOptions,
])

#UseSortedInterfaceMembersOptions: close({
	// When enabled, members separated by a blank line are kept in their own
	// section and sorted only within that section. This preserves logical
	// groupings the author intentionally introduced with empty lines.
	partitionByNewLine?: null | bool
})

#UseSortedKeysConfiguration: matchN(1, [#RuleAssistPlainConfiguration, #RuleAssistWithUseSortedKeysOptions])

#UseSortedKeysOptions: close({
	// When enabled, groups object keys by their value's nesting depth before sorting.
	// Simple values (primitives, single-line arrays, single-line objects) are sorted first,
	// followed by nested values (multi-line objects, multi-line arrays).
	groupByNesting?: null | bool
	sortOrder?:      matchN(>=1, [#SortOrder, null])
})

#UseSortedPackageJsonConfiguration: matchN(1, [
	#RuleAssistPlainConfiguration,
	#RuleAssistWithUseSortedPackageJsonOptions,
])

#UseSortedPackageJsonOptions: close({})

#UseSortedPropertiesConfiguration: matchN(1, [#RuleAssistPlainConfiguration, #RuleAssistWithUseSortedPropertiesOptions])

#UseSortedPropertiesOptions: close({})

#UseSortedSelectionSetConfiguration: matchN(1, [
	#RuleAssistPlainConfiguration,
	#RuleAssistWithUseSortedSelectionSetOptions,
])

#UseSortedSelectionSetOptions: close({})

#UseSortedTypeFieldsConfiguration: matchN(1, [#RuleAssistPlainConfiguration, #RuleAssistWithUseSortedTypeFieldsOptions])

#UseSortedTypeFieldsOptions: close({})

#UseSpreadOverApplyConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseSpreadOverApplyOptions])

#UseSpreadOverApplyOptions: close({})

#UseSpyOnConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseSpyOnOptions])

#UseSpyOnOptions: close({})

#UseStaticResponseMethodsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseStaticResponseMethodsOptions])

#UseStaticResponseMethodsOptions: close({})

#UseStrictBooleanExpressionsConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseStrictBooleanExpressionsOptions,
])

#UseStrictBooleanExpressionsOptions: close({})

#UseStrictModeConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseStrictModeOptions])

#UseStrictModeOptions: close({})

#UseStringStartsEndsWithConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseStringStartsEndsWithOptions])

#UseStringStartsEndsWithOptions: close({})

#UseSvelteEventDispatcherTypesConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseSvelteEventDispatcherTypesOptions,
])

#UseSvelteEventDispatcherTypesOptions: close({})

#UseSvelteKitResolveConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseSvelteKitResolveOptions])

#UseSvelteKitResolveOptions: close({
	// Whether to ignore all `goto()` calls. Default: `false`.
	ignoreGoto?: null | bool

	// Whether to ignore all `<a>` elements. Default: `false`.
	ignoreLinks?: null | bool

	// Whether to ignore all `pushState()` calls. Default: `false`.
	ignorePushState?: null | bool

	// Whether to ignore all `replaceState()` calls. Default: `false`.
	ignoreReplaceState?: null | bool
})

#UseSvelteKitRuneImportsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseSvelteKitRuneImportsOptions])

#UseSvelteKitRuneImportsOptions: close({})

#UseSvelteReactiveClassesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseSvelteReactiveClassesOptions])

#UseSvelteReactiveClassesOptions: close({})

#UseSvelteRequireEachKeyConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseSvelteRequireEachKeyOptions])

#UseSvelteRequireEachKeyOptions: close({})

#UseSvelteShorthandDirectiveConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseSvelteShorthandDirectiveOptions,
])

#UseSvelteShorthandDirectiveOptions: close({})

#UseSvelteStoreInitialValueConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseSvelteStoreInitialValueOptions,
])

#UseSvelteStoreInitialValueOptions: close({})

#UseSymbolDescriptionConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseSymbolDescriptionOptions])

#UseSymbolDescriptionOptions: close({})

#UseTailwindShorthandClassesConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseTailwindShorthandClassesOptions,
])

#UseTailwindShorthandClassesOptions: close({})

#UseTailwindSortedClassesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseTailwindSortedClassesOptions])

#UseTailwindSortedClassesOptions: close({})

#UseTailwindStaticClassStringsConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseTailwindStaticClassStringsOptions,
])

#UseTailwindStaticClassStringsOptions: close({})

#UseTailwindVariablesShorthandConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseTailwindVariablesShorthandOptions,
])

#UseTailwindVariablesShorthandOptions: close({})

#UseTanstackQueryInfiniteQueryPropertyOrderConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseTanstackQueryInfiniteQueryPropertyOrderOptions,
])

#UseTanstackQueryInfiniteQueryPropertyOrderOptions: close({})

#UseTanstackQueryStableQueryClientConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseTanstackQueryStableQueryClientOptions,
])

#UseTanstackQueryStableQueryClientOptions: close({})

#UseTemplateConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseTemplateOptions])

#UseTemplateOptions: close({})

#UseTestHooksInOrderConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseTestHooksInOrderOptions])

#UseTestHooksInOrderOptions: close({})

#UseTestHooksOnTopConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseTestHooksOnTopOptions])

#UseTestHooksOnTopOptions: close({})

#UseThisInClassMethodsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseThisInClassMethodsOptions])

// Options for the `useThisInClassMethods` rule.
#UseThisInClassMethodsOptions: close({
	// Whether members of classes with an `implements` clause should be ignored.
	//
	// Defaults to `"none"`, which means implemented classes are checked like any other class.
	// Use `"all"` to ignore every eligible member in such classes, or `"public-fields"`
	// to ignore only public members in them.
	ignoreClassesWithImplements?: matchN(>=1, [#IgnoreClassesWithImplements, null])

	// Method names that should be ignored by the rule.
	//
	// Defaults to `[]`.
	ignoreMethods?: null | [...string]

	// Whether methods marked with `override` should be ignored.
	//
	// Defaults to `false`.
	ignoreOverrideMethods?: null | bool
})

#UseThrowNewErrorConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseThrowNewErrorOptions])

#UseThrowNewErrorOptions: close({})

#UseThrowOnlyErrorConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseThrowOnlyErrorOptions])

#UseThrowOnlyErrorOptions: close({})

#UseTopLevelHeadingConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseTopLevelHeadingOptions])

#UseTopLevelHeadingOptions: close({})

#UseTopLevelRegexConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseTopLevelRegexOptions])

#UseTopLevelRegexOptions: close({})

#UseTopLevelRequireConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseTopLevelRequireOptions])

#UseTopLevelRequireOptions: close({})

#UseTrimStartEndConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseTrimStartEndOptions])

#UseTrimStartEndOptions: close({})

#UseUnaryMinusConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseUnaryMinusOptions])

#UseUnaryMinusOptions: close({})

#UseUnicodeRegexConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseUnicodeRegexOptions])

#UseUnicodeRegexOptions: close({})

#UseUnifiedTypeSignaturesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseUnifiedTypeSignaturesOptions])

#UseUnifiedTypeSignaturesOptions: close({
	// Whether to ignore overloads with different JSDoc comments.
	ignoreDifferentJsDoc?: null | bool

	// Whether to ignore overloads with differently named parameters.
	ignoreDifferentlyNamedParameters?: null | bool
})

#UseUniqueElementIdsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseUniqueElementIdsOptions])

#UseUniqueElementIdsOptions: close({
	// Component names that accept an `id` prop that does not translate
	// to a DOM element id.
	excludedComponents?: null | list.UniqueItems() & [...string]
})

#UseValidAnchorConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseValidAnchorOptions])

#UseValidAnchorOptions: close({})

#UseValidAriaPropsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseValidAriaPropsOptions])

#UseValidAriaPropsOptions: close({})

#UseValidAriaRoleConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseValidAriaRoleOptions])

#UseValidAriaRoleOptions: close({
	// It allows specifying a list of roles that might be invalid otherwise
	allowInvalidRoles?: null | [...string]

	// Use this option to ignore non-DOM elements, such as custom components
	ignoreNonDom?: null | bool
})

#UseValidAriaValuesConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseValidAriaValuesOptions])

#UseValidAriaValuesOptions: close({})

#UseValidAutocompleteConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseValidAutocompleteOptions])

#UseValidAutocompleteOptions: close({
	// `input` like custom components that should be checked.
	inputComponents?: null | [...string]
})

#UseValidCharacterComparisonConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseValidCharacterComparisonOptions,
])

#UseValidCharacterComparisonOptions: close({})

#UseValidForDirectionConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseValidForDirectionOptions])

#UseValidForDirectionOptions: close({})

#UseValidLangConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseValidLangOptions])

#UseValidLangOptions: close({})

#UseValidNamespaceImportsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseValidNamespaceImportsOptions])

#UseValidNamespaceImportsOptions: close({})

#UseValidTestTitleConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseValidTestTitleOptions])

#UseValidTestTitleOptions: close({
	// A list of words that are disallowed in test titles.
	disallowedWords?: null | [...string]
})

#UseValidTypeofConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseValidTypeofOptions])

#UseValidTypeofOptions: close({})

#UseVarsOnTopConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseVarsOnTopOptions])

#UseVarsOnTopOptions: close({})

#UseVueBaseImportConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseVueBaseImportOptions])

#UseVueBaseImportOptions: close({})

#UseVueBlockOrderConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseVueBlockOrderOptions])

#UseVueBlockOrderOptions: close({
	// The order of the top-level blocks of a Vue component.
	//
	// Each entry is either the tag name of a block, such as `"style"`, or a
	// list of tag names whose blocks may appear in any order relative to each
	// other. Blocks whose tag name isn't listed can appear anywhere.
	//
	// Defaults to `[["script", "template"], "style"]`.
	order?: null | [...#BlockOrderEntry]
})

#UseVueBooleanPropTypeFirstConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseVueBooleanPropTypeFirstOptions,
])

#UseVueBooleanPropTypeFirstOptions: close({})

#UseVueComponentIsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseVueComponentIsOptions])

#UseVueComponentIsOptions: close({})

#UseVueComputedPropertyReturnConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseVueComputedPropertyReturnOptions,
])

#UseVueComputedPropertyReturnOptions: close({})

#UseVueConsistentBooleanPropStyleConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseVueConsistentBooleanPropStyleOptions,
])

#UseVueConsistentBooleanPropStyleOptions: close({
	// A list of prop names that must use the opposite of `style`.
	// Names must match exactly, as written in the template.
	except?: null | [...string]

	// How a component prop set to `true` should be written: `"shorthand"` writes only the
	// prop name, and `"longhand"` writes the value `true` explicitly.
	// Default: `"shorthand"`.
	style?: matchN(>=1, [#BooleanPropStyle, null])
})

#UseVueConsistentDefineEmitsDeclarationConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseVueConsistentDefineEmitsDeclarationOptions,
])

#UseVueConsistentDefineEmitsDeclarationOptions: close({
	// The style that `defineEmits` calls must use to declare events.
	// Defaults to `type`.
	style?: matchN(>=1, [#DefineEmitsDeclarationStyle, null])
})

#UseVueConsistentDefinePropsDeclarationConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseVueConsistentDefinePropsDeclarationOptions,
])

#UseVueConsistentDefinePropsDeclarationOptions: close({style?: matchN(>=1, [#DeclarationStyle, null])})

#UseVueConsistentEventHyphenationConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseVueConsistentEventHyphenationOptions,
])

#UseVueConsistentEventHyphenationOptions: close({
	// Whether event names in `v-on` directives must be hyphenated (`"always"`) or must not
	// contain hyphens (`"never"`). If omitted, hyphenated names are required.
	hyphenation?: matchN(>=1, [#EventHyphenation, null])

	// List of event names to exempt from the check.
	ignore?: null | [...string]

	// List of tag names whose events should not be checked.
	ignoreTags?: null | [...string]
})

#UseVueConsistentPropNameCasingConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseVueConsistentPropNameCasingOptions,
])

#UseVueConsistentPropNameCasingOptions: close({
	// The casing that prop names must follow. If omitted, prop names must be in camelCase.
	casing?: matchN(>=1, [#PropNameCasing, null])

	// List of prop names to exempt from the check.
	ignore?: null | [...string]
})

#UseVueConsistentVBindStyleConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseVueConsistentVBindStyleOptions,
])

#UseVueConsistentVBindStyleOptions: close({
	// Preferred style for `v-bind` usage: "shorthand" or "longhand".
	// If omitted, shorthand is preferred.
	style?: matchN(>=1, [#VueDirectiveStyle, null])
})

#UseVueConsistentVForDelimiterConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseVueConsistentVForDelimiterOptions,
])

#UseVueConsistentVForDelimiterOptions: close({
	// The word to use between the item and the list in `v-for` directives:
	// `"in"` or `"of"`. Defaults to `"in"`.
	delimiter?: matchN(>=1, [#VueVForDelimiter, null])
})

#UseVueConsistentVOnHandlerStyleConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseVueConsistentVOnHandlerStyleOptions,
])

#UseVueConsistentVOnHandlerStyleOptions: close({
	// The handler style to enforce in `v-on` directives.
	// If omitted, `"methodOrInlineFunction"` is used.
	style?: matchN(>=1, [#VueVOnHandlerStyle, null])
})

#UseVueConsistentVOnStyleConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseVueConsistentVOnStyleOptions])

#UseVueConsistentVOnStyleOptions: close({
	// Preferred style for `v-on` usage: "shorthand" or "longhand".
	// If omitted, shorthand is preferred.
	style?: matchN(>=1, [#VueDirectiveStyle2, null])
})

#UseVueConsistentVSlotStyleConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseVueConsistentVSlotStyleOptions,
])

#UseVueConsistentVSlotStyleOptions: close({
	// Preferred style for the default slot when `v-slot` is placed directly on a component,
	// as in `<MyComponent v-slot="props">`.
	// If omitted, `"v-slot"` is preferred.
	atComponent?: matchN(>=1, [#VueSlotStyle, null])

	// Preferred style for the default slot on a `<template>` element,
	// as in `<template #default>`.
	// If omitted, `"shorthand"` is preferred.
	default?: matchN(>=1, [#VueSlotStyle, null])

	// Preferred style for named slots, as in `<template #header>`.
	// If omitted, `"shorthand"` is preferred.
	named?: matchN(>=1, [#VueNamedSlotStyle, null])
})

#UseVueDefaultExportConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseVueDefaultExportOptions])

#UseVueDefaultExportOptions: close({})

#UseVueDefaultPropConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseVueDefaultPropOptions])

#UseVueDefaultPropOptions: close({})

#UseVueDefineMacrosOrderConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseVueDefineMacrosOrderOptions])

#UseVueDefineMacrosOrderOptions: close({
	// The order of the Vue define macros.
	order?: null | [...string]
})

#UseVueDefineOptionsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseVueDefineOptionsOptions])

#UseVueDefineOptionsOptions: close({})

#UseVueDefinePropsDestructuringConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseVueDefinePropsDestructuringOptions,
])

#UseVueDefinePropsDestructuringOptions: close({})

#UseVueEmitValidatorConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseVueEmitValidatorOptions])

#UseVueEmitValidatorOptions: close({})

#UseVueEmitsValidatorReturnConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseVueEmitsValidatorReturnOptions,
])

#UseVueEmitsValidatorReturnOptions: close({})

#UseVueHyphenatedAttributesConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseVueHyphenatedAttributesOptions,
])

#UseVueHyphenatedAttributesOptions: close({
	// List of attribute names to ignore when checking for uppercase letters.
	ignore?: null | list.UniqueItems() & [...string]

	// List of HTML tags whose attributes should not be checked for uppercase letters.
	ignoreTags?: null | list.UniqueItems() & [...string]
})

#UseVueMacroVariableNameConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseVueMacroVariableNameOptions])

#UseVueMacroVariableNameOptions: close({
	// The required name of the variable that stores the result of `defineEmits()`.
	// Defaults to `emit`.
	defineEmits?: null | string

	// The required name of the variable that stores the result of `defineProps()`.
	// Defaults to `props`.
	defineProps?: null | string

	// The required name of the variable that stores the result of `defineSlots()`.
	// Defaults to `slots`.
	defineSlots?: null | string

	// The required name of the variable that stores the result of `useAttrs()`.
	// Defaults to `attrs`.
	useAttrs?: null | string

	// The required name of the variable that stores the result of `useSlots()`.
	// Defaults to `slots`.
	useSlots?: null | string
})

#UseVueMatchingComponentFileNameConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseVueMatchingComponentFileNameOptions,
])

#UseVueMatchingComponentFileNameOptions: close({})

#UseVueMultiWordComponentNamesConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseVueMultiWordComponentNamesOptions,
])

#UseVueMultiWordComponentNamesOptions: close({
	// Component names to ignore (allowed to be single-word).
	ignores?: [...string]
})

#UseVueNextTickPromiseConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseVueNextTickPromiseOptions])

#UseVueNextTickPromiseOptions: close({})

#UseVueOneComponentPerFileConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseVueOneComponentPerFileOptions])

#UseVueOneComponentPerFileOptions: close({})

#UseVuePropTypeConstructorConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseVuePropTypeConstructorOptions])

#UseVuePropTypeConstructorOptions: close({})

#UseVueRegisteredComponentNameCasingConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseVueRegisteredComponentNameCasingOptions,
])

#UseVueRegisteredComponentNameCasingOptions: close({
	// The casing that the names of components registered in the `components` option must
	// follow. If omitted, names must be in PascalCase.
	casing?: matchN(>=1, [#RegisteredComponentNameCasing, null])
})

#UseVueRenderReturnConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseVueRenderReturnOptions])

#UseVueRenderReturnOptions: close({})

#UseVueSeparateStaticClassConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseVueSeparateStaticClassOptions])

#UseVueSeparateStaticClassOptions: close({})

#UseVueSingleEventPayloadConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseVueSingleEventPayloadOptions])

#UseVueSingleEventPayloadOptions: close({})

#UseVueSlotNameCasingConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseVueSlotNameCasingOptions])

#UseVueSlotNameCasingOptions: close({
	// The casing that slot names must follow. If omitted, slot names must be in camelCase.
	casing?: matchN(>=1, [#SlotNameCasing, null])
})

#UseVueSlotsAsFunctionsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseVueSlotsAsFunctionsOptions])

#UseVueSlotsAsFunctionsOptions: close({})

#UseVueTemplateRefConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseVueTemplateRefOptions])

#UseVueTemplateRefOptions: close({})

#UseVueToggleInsideTransitionConfiguration: matchN(1, [
	#RulePlainConfiguration,
	#RuleWithUseVueToggleInsideTransitionOptions,
])

#UseVueToggleInsideTransitionOptions: close({})

#UseVueTypedObjectPropsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseVueTypedObjectPropsOptions])

#UseVueTypedObjectPropsOptions: close({})

#UseVueTypedPropsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseVueTypedPropsOptions])

#UseVueTypedPropsOptions: close({})

#UseVueTypedRefConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseVueTypedRefOptions])

#UseVueTypedRefOptions: close({})

#UseVueVForKeyConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseVueVForKeyOptions])

#UseVueVForKeyOptions: close({})

#UseVueVModelConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseVueVModelOptions])

#UseVueVModelOptions: close({})

#UseVueVOnExactConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseVueVOnExactOptions])

#UseVueVOnExactOptions: close({})

#UseVueValidAttributeNameConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseVueValidAttributeNameOptions])

#UseVueValidAttributeNameOptions: close({})

#UseVueValidDefaultPropConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseVueValidDefaultPropOptions])

#UseVueValidDefaultPropOptions: close({})

#UseVueValidDefineEmitsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseVueValidDefineEmitsOptions])

#UseVueValidDefineEmitsOptions: close({})

#UseVueValidDefineOptionsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseVueValidDefineOptionsOptions])

#UseVueValidDefineOptionsOptions: close({})

#UseVueValidDefinePropsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseVueValidDefinePropsOptions])

#UseVueValidDefinePropsOptions: close({})

#UseVueValidNextTickConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseVueValidNextTickOptions])

#UseVueValidNextTickOptions: close({})

#UseVueValidTemplateRootConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseVueValidTemplateRootOptions])

#UseVueValidTemplateRootOptions: close({})

#UseVueValidVBindConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseVueValidVBindOptions])

#UseVueValidVBindOptions: close({})

#UseVueValidVCloakConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseVueValidVCloakOptions])

#UseVueValidVCloakOptions: close({})

#UseVueValidVElseConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseVueValidVElseOptions])

#UseVueValidVElseIfConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseVueValidVElseIfOptions])

#UseVueValidVElseIfOptions: close({})

#UseVueValidVElseOptions: close({})

#UseVueValidVForConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseVueValidVForOptions])

#UseVueValidVForOptions: close({})

#UseVueValidVHtmlConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseVueValidVHtmlOptions])

#UseVueValidVHtmlOptions: close({})

#UseVueValidVIfConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseVueValidVIfOptions])

#UseVueValidVIfOptions: close({})

#UseVueValidVIsConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseVueValidVIsOptions])

#UseVueValidVIsOptions: close({})

#UseVueValidVMemoConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseVueValidVMemoOptions])

#UseVueValidVMemoOptions: close({})

#UseVueValidVModelConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseVueValidVModelOptions])

#UseVueValidVModelOptions: close({})

#UseVueValidVOnConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseVueValidVOnOptions])

#UseVueValidVOnOptions: close({
	// Additional modifiers that should be considered valid
	modifiers?: null | [...string]
})

#UseVueValidVOnceConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseVueValidVOnceOptions])

#UseVueValidVOnceOptions: close({})

#UseVueValidVPreConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseVueValidVPreOptions])

#UseVueValidVPreOptions: close({})

#UseVueValidVShowConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseVueValidVShowOptions])

#UseVueValidVShowOptions: close({})

#UseVueValidVSlotConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseVueValidVSlotOptions])

#UseVueValidVSlotOptions: close({})

#UseVueValidVTextConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseVueValidVTextOptions])

#UseVueValidVTextOptions: close({})

#UseVueVaporConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseVueVaporOptions])

#UseVueVaporOptions: close({})

#UseWhileConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseWhileOptions])

#UseWhileLoopConditionConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseWhileLoopConditionOptions])

#UseWhileLoopConditionOptions: close({})

#UseWhileOptions: close({})

#UseYieldConfiguration: matchN(1, [#RulePlainConfiguration, #RuleWithUseYieldOptions])

#UseYieldOptions: close({})

#VcsClientKind: "git"

// Configures how Biome integrates with a version control system.
#VcsConfiguration: close({
	// Selects the version-control client. Currently, only `git` is supported.
	clientKind?: matchN(>=1, [#VcsClientKind, null])

	// Sets the base branch used by `--changed` when `--since` is not provided. If neither this option
	// nor `--since` is set, commands using `--changed` fail because Biome cannot determine the
	// comparison base.
	defaultBranch?: null | string

	// Enables or disables version-control integration. Defaults to `false`. Enabling integration
	// requires `vcs.clientKind` to be set.
	enabled?: matchN(>=1, [#Bool, null])

	// Sets the directory where Biome looks for version-control files. A relative value is resolved
	// from the directory containing the current configuration file, while an absolute path is used
	// directly.
	//
	// Defaults to the directory containing `biome.json` or `biome.jsonc`. If no configuration is
	// found, Biome uses the current working directory.
	//
	// If neither directory is available, Biome disables version control integration and emits a
	// diagnostic.
	root?: null | string

	// Controls whether Biome applies patterns from `.gitignore`, Git's local `.git/info/exclude`,
	// and supported `.ignore` files, including nested ignore files. Patterns in the root ignore file
	// are resolved from `vcs.root`. Patterns in nested ignore files are resolved from the directory
	// containing that file. Defaults to `false`.
	useIgnoreFile?: matchN(>=1, [#Bool, null])
})

#Visibility: "public" | "package" | "private"

#VueDirectiveStyle: "shorthand" | "longhand"

#VueDirectiveStyle2: "shorthand" | "longhand"

// How a named slot is written.
#VueNamedSlotStyle: matchN(1, ["shorthand", "longhand"])

// How a default slot is written.
#VueSlotStyle: matchN(1, ["shorthand", "longhand", "v-slot"])

#VueVForDelimiter: "in" | "of"

// A style of event handler in a `v-on` directive.
#VueVOnHandlerStyle: matchN(1, ["methodOrInlineFunction", "methodOrInline", "inlineFunction", "inline"])

// Controls how the formatter treats whitespace around text and child elements in HTML, Vue,
// Svelte, and Astro markup.
//
// The following two cases won't produce the same output:
//
// | | html | output |
// | -------------- | :------------: | :----------: |
// | with spaces | `1<b> 2 </b>3` | 1<b> 2 </b>3 |
// | without spaces | `1<b>2</b>3` | 1<b>2</b>3 |
//
// This happens because whitespace is significant in inline elements.
//
// As a consequence of this, the formatter must format blocks that look like
// this (assume a small line width, <20):
// ```html
// <span>really long content</span>
// ```
// as this, where the content hugs the tags:
// ```html
// <span
// >really long content</span
// >
// ```
//
// Note that this is only necessary for inline elements. Block elements do not
// have this restriction.
#WhitespaceSensitivity: matchN(1, ["css", "strict", "ignore"])

// Options applied to Yaml files
#YamlConfiguration: close({
	// Formatter options
	formatter?: matchN(>=1, [#YamlFormatterConfiguration, null])
	linter?:    matchN(>=1, [#YamlLinterConfiguration, null])
})

// Options that change how the Yaml formatter behaves
#YamlFormatterConfiguration: close({
	// Whether to insert spaces inside non-empty flow mappings (`{ key: value }`)
	// and sequences (`[ item ]`) that fit on one line. If unset, inherits the
	// global bracket spacing setting. When neither is set, mappings have spaces
	// and sequences do not.
	bracketSpacing?: matchN(>=1, [#BracketSpacing, null])

	// Control the formatter for Yaml (and its super languages) files.
	enabled?: matchN(>=1, [#Bool, null])

	// The size of the indentation applied to Yaml files. Defaults to 2.
	indentWidth?: matchN(>=1, [#IndentWidth, null])

	// The type of line ending applied to Yaml (and its super languages) files.
	// `auto` uses CRLF on Windows and LF on other platforms.
	lineEnding?: matchN(>=1, [#LineEnding, null])

	// What's the max width of a line applied to Yaml files. Defaults to 80.
	lineWidth?: matchN(>=1, [#LineWidth, null])

	// The type of quotes used in YAML code. Defaults to `double`.
	quoteStyle?: matchN(>=1, [#QuoteStyle, null])

	// Whether to add a trailing newline at the end of the file.
	//
	// Setting this option to `false` is **highly discouraged** because it could
	// cause many problems with other tools:
	// - https://thoughtbot.com/blog/no-newline-at-end-of-file
	// -
	// https://callmeryan.medium.com/no-newline-at-end-of-file-navigating-gits-warning-for-android-developers-af14e73dd804
	// -
	// https://unix.stackexchange.com/questions/345548/how-to-cat-files-together-adding-missing-newlines-at-end-of-some-files
	//
	// Disable the option at your own risk.
	//
	// Defaults to true.
	trailingNewline?: matchN(>=1, [#TrailingNewline, null])
})

// Options that change how the Yaml linter behaves
#YamlLinterConfiguration: close({
	// Control the linter for Yaml files.
	enabled?: matchN(>=1, [#Bool, null])
})
