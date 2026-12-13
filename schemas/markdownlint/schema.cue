// markdownlint configuration schema
package markdownlint

@jsonschema(schema="http://json-schema.org/draft-07/schema#")
@jsonschema(id="https://raw.githubusercontent.com/DavidAnson/markdownlint/v0.42.2/schema/markdownlint-config-schema.json")

// JSON Schema URI (expected by some editors)
$schema?: string

// Default state for all rules
default?: matchN(1, [bool, "error" | "warning"])

// Path to configuration file to extend
extends?: null | string

// MD001/heading-increment : Heading levels should only increment by one level
// at a time :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md001.md
MD001?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// RegExp for matching title in front matter
		front_matter_title?: string
	})
])

// MD001/heading-increment : Heading levels should only increment by one level
// at a time :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md001.md
"heading-increment"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// RegExp for matching title in front matter
		front_matter_title?: string
	})
])

// MD003/heading-style : Heading style :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md003.md
MD003?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Heading style
		style?: "consistent" | "atx" | "atx_closed" | "setext" | "setext_with_atx" | "setext_with_atx_closed"
	})
])

// MD003/heading-style : Heading style :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md003.md
"heading-style"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Heading style
		style?: "consistent" | "atx" | "atx_closed" | "setext" | "setext_with_atx" | "setext_with_atx_closed"
	})
])

// MD004/ul-style : Unordered list style :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md004.md
MD004?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// List style
		style?: "consistent" | "asterisk" | "plus" | "dash" | "sublist"
	})
])

// MD004/ul-style : Unordered list style :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md004.md
"ul-style"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// List style
		style?: "consistent" | "asterisk" | "plus" | "dash" | "sublist"
	})
])

// MD005/list-indent : Inconsistent indentation for list items at the same level
// : https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md005.md
MD005?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"
	})
])

// MD005/list-indent : Inconsistent indentation for list items at the same level
// : https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md005.md
"list-indent"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"
	})
])

// MD007/ul-indent : Unordered list indentation :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md007.md
MD007?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Spaces for indent
		indent?: int & >=1

		// Whether to indent the first level of the list
		start_indented?: bool

		// Spaces for first level indent (when start_indented is set)
		start_indent?: int & >=1
	})
])

// MD007/ul-indent : Unordered list indentation :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md007.md
"ul-indent"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Spaces for indent
		indent?: int & >=1

		// Whether to indent the first level of the list
		start_indented?: bool

		// Spaces for first level indent (when start_indented is set)
		start_indent?: int & >=1
	})
])

// MD009/no-trailing-spaces : Trailing spaces :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md009.md
MD009?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Spaces for line break
		br_spaces?: int & >=0

		// Include code blocks
		code_blocks?: bool

		// Allow spaces for empty lines in list items
		list_item_empty_lines?: bool

		// Include unnecessary breaks
		strict?: bool
	})
])

// MD009/no-trailing-spaces : Trailing spaces :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md009.md
"no-trailing-spaces"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Spaces for line break
		br_spaces?: int & >=0

		// Include code blocks
		code_blocks?: bool

		// Allow spaces for empty lines in list items
		list_item_empty_lines?: bool

		// Include unnecessary breaks
		strict?: bool
	})
])

// MD010/no-hard-tabs : Hard tabs :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md010.md
MD010?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Include code blocks
		code_blocks?: bool

		// Fenced code languages to ignore
		ignore_code_languages?: [...string]

		// Number of spaces for each hard tab
		spaces_per_tab?: int & >=0
	})
])

// MD010/no-hard-tabs : Hard tabs :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md010.md
"no-hard-tabs"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Include code blocks
		code_blocks?: bool

		// Fenced code languages to ignore
		ignore_code_languages?: [...string]

		// Number of spaces for each hard tab
		spaces_per_tab?: int & >=0
	})
])

// MD011/no-reversed-links : Reversed link syntax :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md011.md
MD011?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"
	})
])

// MD011/no-reversed-links : Reversed link syntax :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md011.md
"no-reversed-links"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"
	})
])

// MD012/no-multiple-blanks : Multiple consecutive blank lines :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md012.md
MD012?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Consecutive blank lines
		maximum?: int & >=1
	})
])

// MD012/no-multiple-blanks : Multiple consecutive blank lines :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md012.md
"no-multiple-blanks"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Consecutive blank lines
		maximum?: int & >=1
	})
])

// MD013/line-length : Line length :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md013.md
MD013?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Number of characters
		line_length?: int & >=1

		// Number of characters for headings
		heading_line_length?: int & >=1

		// Number of characters for code blocks
		code_block_line_length?: int & >=1

		// Include code blocks
		code_blocks?: bool

		// Include tables
		tables?: bool

		// Include headings
		headings?: bool

		// Strict length checking
		strict?: bool

		// Stern length checking
		stern?: bool
	})
])

// MD013/line-length : Line length :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md013.md
"line-length"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Number of characters
		line_length?: int & >=1

		// Number of characters for headings
		heading_line_length?: int & >=1

		// Number of characters for code blocks
		code_block_line_length?: int & >=1

		// Include code blocks
		code_blocks?: bool

		// Include tables
		tables?: bool

		// Include headings
		headings?: bool

		// Strict length checking
		strict?: bool

		// Stern length checking
		stern?: bool
	})
])

// MD014/commands-show-output : Dollar signs used before commands without
// showing output :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md014.md
MD014?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"
	})
])

// MD014/commands-show-output : Dollar signs used before commands without
// showing output :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md014.md
"commands-show-output"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"
	})
])

// MD018/no-missing-space-atx : No space after hash on atx style heading :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md018.md
MD018?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"
	})
])

// MD018/no-missing-space-atx : No space after hash on atx style heading :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md018.md
"no-missing-space-atx"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"
	})
])

// MD019/no-multiple-space-atx : Multiple spaces after hash on atx style heading
// : https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md019.md
MD019?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"
	})
])

// MD019/no-multiple-space-atx : Multiple spaces after hash on atx style heading
// : https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md019.md
"no-multiple-space-atx"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"
	})
])

// MD020/no-missing-space-closed-atx : No space inside hashes on closed atx
// style heading :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md020.md
MD020?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"
	})
])

// MD020/no-missing-space-closed-atx : No space inside hashes on closed atx
// style heading :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md020.md
"no-missing-space-closed-atx"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"
	})
])

// MD021/no-multiple-space-closed-atx : Multiple spaces inside hashes on closed
// atx style heading :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md021.md
MD021?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"
	})
])

// MD021/no-multiple-space-closed-atx : Multiple spaces inside hashes on closed
// atx style heading :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md021.md
"no-multiple-space-closed-atx"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"
	})
])

// MD022/blanks-around-headings : Headings should be surrounded by blank lines :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md022.md
MD022?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Include front matter content
		include_front_matter?: bool

		// Blank lines above heading
		lines_above?: int & >=-1 | [...int]

		// Blank lines below heading
		lines_below?: int & >=-1 | [...int]
	})
])

// MD022/blanks-around-headings : Headings should be surrounded by blank lines :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md022.md
"blanks-around-headings"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Include front matter content
		include_front_matter?: bool

		// Blank lines above heading
		lines_above?: int & >=-1 | [...int]

		// Blank lines below heading
		lines_below?: int & >=-1 | [...int]
	})
])

// MD023/heading-start-left : Headings must start at the beginning of the line :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md023.md
MD023?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"
	})
])

// MD023/heading-start-left : Headings must start at the beginning of the line :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md023.md
"heading-start-left"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"
	})
])

// MD024/no-duplicate-heading : Multiple headings with the same content :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md024.md
MD024?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Only check sibling headings
		siblings_only?: bool
	})
])

// MD024/no-duplicate-heading : Multiple headings with the same content :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md024.md
"no-duplicate-heading"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Only check sibling headings
		siblings_only?: bool
	})
])

// MD025/single-title/single-h1 : Multiple top-level headings in the same
// document :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md025.md
MD025?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// RegExp for matching title in front matter
		front_matter_title?: string

		// Heading level
		level?: int & >=1 & <=6
	})
])

// MD025/single-title/single-h1 : Multiple top-level headings in the same
// document :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md025.md
"single-title"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// RegExp for matching title in front matter
		front_matter_title?: string

		// Heading level
		level?: int & >=1 & <=6
	})
])

// MD025/single-title/single-h1 : Multiple top-level headings in the same
// document :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md025.md
"single-h1"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// RegExp for matching title in front matter
		front_matter_title?: string

		// Heading level
		level?: int & >=1 & <=6
	})
])

// MD026/no-trailing-punctuation : Trailing punctuation in heading :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md026.md
MD026?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Punctuation characters
		punctuation?: string
	})
])

// MD026/no-trailing-punctuation : Trailing punctuation in heading :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md026.md
"no-trailing-punctuation"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Punctuation characters
		punctuation?: string
	})
])

// MD027/no-multiple-space-blockquote : Multiple spaces after blockquote symbol
// : https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md027.md
MD027?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Include list items
		list_items?: bool
	})
])

// MD027/no-multiple-space-blockquote : Multiple spaces after blockquote symbol
// : https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md027.md
"no-multiple-space-blockquote"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Include list items
		list_items?: bool
	})
])

// MD028/no-blanks-blockquote : Blank line inside blockquote :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md028.md
MD028?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"
	})
])

// MD028/no-blanks-blockquote : Blank line inside blockquote :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md028.md
"no-blanks-blockquote"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"
	})
])

// MD029/ol-prefix : Ordered list item prefix :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md029.md
MD029?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// List style
		style?: "one" | "ordered" | "one_or_ordered" | "zero"
	})
])

// MD029/ol-prefix : Ordered list item prefix :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md029.md
"ol-prefix"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// List style
		style?: "one" | "ordered" | "one_or_ordered" | "zero"
	})
])

// MD030/list-marker-space : Spaces after list markers :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md030.md
MD030?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Spaces for single-line unordered list items
		ul_single?: int & >=1

		// Spaces for single-line ordered list items
		ol_single?: int & >=1

		// Spaces for multi-line unordered list items
		ul_multi?: int & >=1

		// Spaces for multi-line ordered list items
		ol_multi?: int & >=1
	})
])

// MD030/list-marker-space : Spaces after list markers :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md030.md
"list-marker-space"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Spaces for single-line unordered list items
		ul_single?: int & >=1

		// Spaces for single-line ordered list items
		ol_single?: int & >=1

		// Spaces for multi-line unordered list items
		ul_multi?: int & >=1

		// Spaces for multi-line ordered list items
		ol_multi?: int & >=1
	})
])

// MD031/blanks-around-fences : Fenced code blocks should be surrounded by blank
// lines : https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md031.md
MD031?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Include list items
		list_items?: bool
	})
])

// MD031/blanks-around-fences : Fenced code blocks should be surrounded by blank
// lines : https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md031.md
"blanks-around-fences"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Include list items
		list_items?: bool
	})
])

// MD032/blanks-around-lists : Lists should be surrounded by blank lines :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md032.md
MD032?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"
	})
])

// MD032/blanks-around-lists : Lists should be surrounded by blank lines :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md032.md
"blanks-around-lists"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"
	})
])

// MD033/no-inline-html : Inline HTML :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md033.md
MD033?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Allowed elements
		allowed_elements?: [...string]

		// Allowed elements in tables
		table_allowed_elements?: [...string]
	})
])

// MD033/no-inline-html : Inline HTML :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md033.md
"no-inline-html"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Allowed elements
		allowed_elements?: [...string]

		// Allowed elements in tables
		table_allowed_elements?: [...string]
	})
])

// MD034/no-bare-urls : Bare URL used :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md034.md
MD034?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"
	})
])

// MD034/no-bare-urls : Bare URL used :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md034.md
"no-bare-urls"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"
	})
])

// MD035/hr-style : Horizontal rule style :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md035.md
MD035?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Horizontal rule style
		style?: string
	})
])

// MD035/hr-style : Horizontal rule style :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md035.md
"hr-style"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Horizontal rule style
		style?: string
	})
])

// MD036/no-emphasis-as-heading : Emphasis used instead of a heading :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md036.md
MD036?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Punctuation characters
		punctuation?: string
	})
])

// MD036/no-emphasis-as-heading : Emphasis used instead of a heading :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md036.md
"no-emphasis-as-heading"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Punctuation characters
		punctuation?: string
	})
])

// MD037/no-space-in-emphasis : Spaces inside emphasis markers :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md037.md
MD037?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"
	})
])

// MD037/no-space-in-emphasis : Spaces inside emphasis markers :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md037.md
"no-space-in-emphasis"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"
	})
])

// MD038/no-space-in-code : Spaces inside code span elements :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md038.md
MD038?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"
	})
])

// MD038/no-space-in-code : Spaces inside code span elements :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md038.md
"no-space-in-code"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"
	})
])

// MD039/no-space-in-links : Spaces inside link text :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md039.md
MD039?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"
	})
])

// MD039/no-space-in-links : Spaces inside link text :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md039.md
"no-space-in-links"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"
	})
])

// MD040/fenced-code-language : Fenced code blocks should have a language
// specified :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md040.md
MD040?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// List of languages
		allowed_languages?: [...string]

		// Require language only
		language_only?: bool
	})
])

// MD040/fenced-code-language : Fenced code blocks should have a language
// specified :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md040.md
"fenced-code-language"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// List of languages
		allowed_languages?: [...string]

		// Require language only
		language_only?: bool
	})
])

// MD041/first-line-heading/first-line-h1 : First line in a file should be a
// top-level heading :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md041.md
MD041?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Allow content before first heading
		allow_preamble?: bool

		// RegExp for matching title in front matter
		front_matter_title?: string

		// Heading level
		level?: int & >=1 & <=6
	})
])

// MD041/first-line-heading/first-line-h1 : First line in a file should be a
// top-level heading :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md041.md
"first-line-heading"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Allow content before first heading
		allow_preamble?: bool

		// RegExp for matching title in front matter
		front_matter_title?: string

		// Heading level
		level?: int & >=1 & <=6
	})
])

// MD041/first-line-heading/first-line-h1 : First line in a file should be a
// top-level heading :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md041.md
"first-line-h1"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Allow content before first heading
		allow_preamble?: bool

		// RegExp for matching title in front matter
		front_matter_title?: string

		// Heading level
		level?: int & >=1 & <=6
	})
])

// MD042/no-empty-links : No empty links :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md042.md
MD042?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"
	})
])

// MD042/no-empty-links : No empty links :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md042.md
"no-empty-links"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"
	})
])

// MD043/required-headings : Required heading structure :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md043.md
MD043?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// List of headings
		headings?: null | [...=~"^(?:[*+?]|\\^+|[#%]{1,6}\\s+\\S.*)$"]

		// Match case of headings
		match_case?: bool
	})
])

// MD043/required-headings : Required heading structure :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md043.md
"required-headings"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// List of headings
		headings?: null | [...=~"^(?:[*+?]|\\^+|[#%]{1,6}\\s+\\S.*)$"]

		// Match case of headings
		match_case?: bool
	})
])

// MD044/proper-names : Proper names should have the correct capitalization :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md044.md
MD044?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// List of proper names
		names?: [...string]

		// Include code blocks
		code_blocks?: bool

		// Include HTML elements
		html_elements?: bool
	})
])

// MD044/proper-names : Proper names should have the correct capitalization :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md044.md
"proper-names"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// List of proper names
		names?: [...string]

		// Include code blocks
		code_blocks?: bool

		// Include HTML elements
		html_elements?: bool
	})
])

// MD045/no-alt-text : Images should have alternate text (alt text) :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md045.md
MD045?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"
	})
])

// MD045/no-alt-text : Images should have alternate text (alt text) :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md045.md
"no-alt-text"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"
	})
])

// MD046/code-block-style : Code block style :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md046.md
MD046?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Block style
		style?: "consistent" | "fenced" | "indented"
	})
])

// MD046/code-block-style : Code block style :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md046.md
"code-block-style"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Block style
		style?: "consistent" | "fenced" | "indented"
	})
])

// MD047/single-trailing-newline : Files should end with a single newline
// character :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md047.md
MD047?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"
	})
])

// MD047/single-trailing-newline : Files should end with a single newline
// character :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md047.md
"single-trailing-newline"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"
	})
])

// MD048/code-fence-style : Code fence style :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md048.md
MD048?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Code fence style
		style?: "consistent" | "backtick" | "tilde"
	})
])

// MD048/code-fence-style : Code fence style :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md048.md
"code-fence-style"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Code fence style
		style?: "consistent" | "backtick" | "tilde"
	})
])

// MD049/emphasis-style : Emphasis style :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md049.md
MD049?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Emphasis style
		style?: "consistent" | "asterisk" | "underscore"
	})
])

// MD049/emphasis-style : Emphasis style :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md049.md
"emphasis-style"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Emphasis style
		style?: "consistent" | "asterisk" | "underscore"
	})
])

// MD050/strong-style : Strong style :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md050.md
MD050?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Strong style
		style?: "consistent" | "asterisk" | "underscore"
	})
])

// MD050/strong-style : Strong style :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md050.md
"strong-style"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Strong style
		style?: "consistent" | "asterisk" | "underscore"
	})
])

// MD051/link-fragments : Link fragments should be valid :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md051.md
MD051?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Ignore case of fragments
		ignore_case?: bool

		// Pattern for ignoring additional fragments
		ignored_pattern?: string
	})
])

// MD051/link-fragments : Link fragments should be valid :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md051.md
"link-fragments"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Ignore case of fragments
		ignore_case?: bool

		// Pattern for ignoring additional fragments
		ignored_pattern?: string
	})
])

// MD052/reference-links-images : Reference links and images should use a label
// that is defined :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md052.md
MD052?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Ignored link labels
		ignored_labels?: [...string]

		// Include shortcut syntax
		shortcut_syntax?: bool
	})
])

// MD052/reference-links-images : Reference links and images should use a label
// that is defined :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md052.md
"reference-links-images"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Ignored link labels
		ignored_labels?: [...string]

		// Include shortcut syntax
		shortcut_syntax?: bool
	})
])

// MD053/link-image-reference-definitions : Link and image reference definitions
// should be needed :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md053.md
MD053?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Ignored definitions
		ignored_definitions?: [...string]
	})
])

// MD053/link-image-reference-definitions : Link and image reference definitions
// should be needed :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md053.md
"link-image-reference-definitions"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Ignored definitions
		ignored_definitions?: [...string]
	})
])

// MD054/link-image-style : Link and image style :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md054.md
MD054?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Allow autolinks
		autolink?: bool

		// Allow inline links and images
		inline?: bool

		// Allow full reference links and images
		full?: bool

		// Allow collapsed reference links and images
		collapsed?: bool

		// Allow shortcut reference links and images
		shortcut?: bool

		// Allow URLs as inline links
		url_inline?: bool
	})
])

// MD054/link-image-style : Link and image style :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md054.md
"link-image-style"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Allow autolinks
		autolink?: bool

		// Allow inline links and images
		inline?: bool

		// Allow full reference links and images
		full?: bool

		// Allow collapsed reference links and images
		collapsed?: bool

		// Allow shortcut reference links and images
		shortcut?: bool

		// Allow URLs as inline links
		url_inline?: bool
	})
])

// MD055/table-pipe-style : Table pipe style :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md055.md
MD055?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Table pipe style
		style?: "consistent" |
			"leading_only" |
			"trailing_only" |
			"leading_and_trailing" |
			"no_leading_or_trailing" |
			"per_table"
	})
])

// MD055/table-pipe-style : Table pipe style :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md055.md
"table-pipe-style"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Table pipe style
		style?: "consistent" |
			"leading_only" |
			"trailing_only" |
			"leading_and_trailing" |
			"no_leading_or_trailing" |
			"per_table"
	})
])

// MD056/table-column-count : Table column count :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md056.md
MD056?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"
	})
])

// MD056/table-column-count : Table column count :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md056.md
"table-column-count"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"
	})
])

// MD058/blanks-around-tables : Tables should be surrounded by blank lines :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md058.md
MD058?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"
	})
])

// MD058/blanks-around-tables : Tables should be surrounded by blank lines :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md058.md
"blanks-around-tables"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"
	})
])

// MD059/descriptive-link-text : Link text should be descriptive :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md059.md
MD059?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Prohibited link texts
		prohibited_texts?: [...string]
	})
])

// MD059/descriptive-link-text : Link text should be descriptive :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md059.md
"descriptive-link-text"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Prohibited link texts
		prohibited_texts?: [...string]
	})
])

// MD060/table-column-style : Table column style :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md060.md
MD060?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Table column style
		style?: "any" | "aligned" | "compact" | "tight"

		// Aligned delimiter columns
		aligned_delimiter?: bool
	})
])

// MD060/table-column-style : Table column style :
// https://github.com/DavidAnson/markdownlint/blob/v0.42.2/doc/md060.md
"table-column-style"?: matchN(1, [
	bool,
	"error" | "warning",
	close({
		// Whether to enable the rule
		enabled?: bool

		// Rule severity
		severity?: "error" | "warning"

		// Table column style
		style?: "any" | "aligned" | "compact" | "tight"

		// Aligned delimiter columns
		aligned_delimiter?: bool
	})
])

// headings : MD001, MD003, MD018, MD019, MD020, MD021, MD022, MD023, MD024,
// MD025, MD026, MD036, MD041, MD043
headings?: matchN(1, [bool, "error" | "warning"])

// bullet : MD004, MD005, MD007, MD032
bullet?: matchN(1, [bool, "error" | "warning"])

// ul : MD004, MD005, MD007, MD030, MD032
ul?: matchN(1, [bool, "error" | "warning"])

// indentation : MD005, MD007, MD027
indentation?: matchN(1, [bool, "error" | "warning"])

// whitespace : MD009, MD010, MD012, MD027, MD028, MD030, MD037, MD038, MD039
whitespace?: matchN(1, [bool, "error" | "warning"])

// hard_tab : MD010
hard_tab?: matchN(1, [bool, "error" | "warning"])

// links : MD011, MD034, MD039, MD042, MD051, MD052, MD053, MD054, MD059
links?: matchN(1, [bool, "error" | "warning"])

// blank_lines : MD012, MD022, MD031, MD032, MD047
blank_lines?: matchN(1, [bool, "error" | "warning"])

// line_length : MD013
line_length?: matchN(1, [bool, "error" | "warning"])

// code : MD014, MD031, MD038, MD040, MD046, MD048
code?: matchN(1, [bool, "error" | "warning"])

// atx : MD018, MD019
atx?: matchN(1, [bool, "error" | "warning"])

// spaces : MD018, MD019, MD020, MD021, MD023
spaces?: matchN(1, [bool, "error" | "warning"])

// atx_closed : MD020, MD021
atx_closed?: matchN(1, [bool, "error" | "warning"])

// blockquote : MD027, MD028
blockquote?: matchN(1, [bool, "error" | "warning"])

// ol : MD029, MD030, MD032
ol?: matchN(1, [bool, "error" | "warning"])

// html : MD033
html?: matchN(1, [bool, "error" | "warning"])

// url : MD034
url?: matchN(1, [bool, "error" | "warning"])

// hr : MD035
hr?: matchN(1, [bool, "error" | "warning"])

// emphasis : MD036, MD037, MD049, MD050
emphasis?: matchN(1, [bool, "error" | "warning"])

// language : MD040
language?: matchN(1, [bool, "error" | "warning"])

// spelling : MD044
spelling?: matchN(1, [bool, "error" | "warning"])

// accessibility : MD045, MD059
accessibility?: matchN(1, [bool, "error" | "warning"])

// images : MD045, MD052, MD053, MD054
images?: matchN(1, [bool, "error" | "warning"])

// table : MD055, MD056, MD058, MD060
table?: matchN(1, [bool, "error" | "warning"])
{[!~"^(\\$schema|default|extends|MD001|heading-increment|MD003|heading-style|MD004|ul-style|MD005|list-indent|MD007|ul-indent|MD009|no-trailing-spaces|MD010|no-hard-tabs|MD011|no-reversed-links|MD012|no-multiple-blanks|MD013|line-length|MD014|commands-show-output|MD018|no-missing-space-atx|MD019|no-multiple-space-atx|MD020|no-missing-space-closed-atx|MD021|no-multiple-space-closed-atx|MD022|blanks-around-headings|MD023|heading-start-left|MD024|no-duplicate-heading|MD025|single-title|single-h1|MD026|no-trailing-punctuation|MD027|no-multiple-space-blockquote|MD028|no-blanks-blockquote|MD029|ol-prefix|MD030|list-marker-space|MD031|blanks-around-fences|MD032|blanks-around-lists|MD033|no-inline-html|MD034|no-bare-urls|MD035|hr-style|MD036|no-emphasis-as-heading|MD037|no-space-in-emphasis|MD038|no-space-in-code|MD039|no-space-in-links|MD040|fenced-code-language|MD041|first-line-heading|first-line-h1|MD042|no-empty-links|MD043|required-headings|MD044|proper-names|MD045|no-alt-text|MD046|code-block-style|MD047|single-trailing-newline|MD048|code-fence-style|MD049|emphasis-style|MD050|strong-style|MD051|link-fragments|MD052|reference-links-images|MD053|link-image-reference-definitions|MD054|link-image-style|MD055|table-pipe-style|MD056|table-column-count|MD058|blanks-around-tables|MD059|descriptive-link-text|MD060|table-column-style|headings|bullet|ul|indentation|whitespace|hard_tab|links|blank_lines|line_length|code|atx|spaces|atx_closed|blockquote|ol|html|url|hr|emphasis|language|spelling|accessibility|images|table)$"]: bool | {...}}
