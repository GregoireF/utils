// OpenVEX
//
// OpenVEX is an implementation of the Vulnerability Exploitability Exchange
// (VEX for short) that is designed to be minimal, compliant, interoperable,
// and embeddable.
package openvex

import (
	"net"
	"time"
	"list"
)

@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
@jsonschema(id="https://github.com/openvex/spec/openvex_json_schema_0.2.0.json")
close({
	// The URL linking to the OpenVEX context definition.
	"@context"!: net.AbsURL

	// The IRI identifying the VEX document.
	"@id"!: net.AbsURL

	// Author is the identifier for the author of the VEX statement.
	author!: string

	// Role describes the role of the document author.
	role?: string

	// Timestamp defines the time at which the document was issued.
	timestamp!: time.Time

	// Date of last modification to the document.
	last_updated?: time.Time

	// Version is the document version.
	version!: int & >=1

	// Tooling expresses how the VEX document and contained VEX statements were generated.
	tooling?: string

	// A statement is an assertion made by the document's author about the impact a
	// vulnerability has on one or more software 'products'.
	statements!: list.UniqueItems() & list.MinItems(1) & [...matchN(2, [
		matchIf({
			status?: "not_affected"
			...
		}, matchN(>=1, [{
			justification!: _
			...
		}, {
			impact_statement!: _
			...
		}]), _) & {...},
		matchIf({
			status?: "affected"
			...
		}, {
			action_statement!: _
			...
		}, _) & {...}
	]) & close({
		// Optional IRI identifying the statement to make it externally referenceable.
		"@id"?: net.AbsURL

		// Optional integer representing the statement's version number.
		version?: int & >=1

		// A struct identifying the vulnerability.
		vulnerability!: #vulnerability

		// Timestamp is the time at which the information expressed in the statement was known to be true.
		timestamp?: time.Time

		// Timestamp when the statement was last updated.
		last_updated?: time.Time

		// List of product structs that the statement applies to.
		products?: list.UniqueItems() & [...#component]

		// A VEX statement MUST provide the status of the vulnerabilities with respect
		// to the products and components listed in the statement.
		status!: "not_affected" | "affected" | "fixed" | "under_investigation"

		// Supplier of the product or subcomponent.
		supplier?: string

		// A statement MAY convey information about how status was determined and MAY
		// reference other VEX information.
		status_notes?: string

		// For statements conveying a not_affected status, a VEX statement MUST include
		// either a status justification or an impact_statement informing why the
		// product is not affected by the vulnerability.
		justification?: "component_not_present" |
			"vulnerable_code_not_present" |
			"vulnerable_code_not_in_execute_path" |
			"vulnerable_code_cannot_be_controlled_by_adversary" |
			"inline_mitigations_already_exist"

		// For statements conveying a not_affected status, a VEX statement MUST include
		// either a status justification or an impact_statement informing why the
		// product is not affected by the vulnerability.
		impact_statement?: string

		// For a statement with affected status, a VEX statement MUST include a
		// statement that SHOULD describe actions to remediate or mitigate the
		// vulnerability.
		action_statement?: string

		// The timestamp when the action statement was issued.
		action_statement_timestamp?: time.Time
	})]
})

#component: matchN(>=1, [{
	"@id"!: _
	...
}, {
	identifiers!: _
	...
}]) & close({
	// Optional IRI identifying the component to make it externally referenceable.
	"@id"?: net.AbsURL

	// A map of software identifiers where the key is the type and the value the identifier.
	identifiers?: #identifiers

	// Map of cryptographic hashes of the component.
	hashes?: #hashes

	// List of subcomponent structs describing the subcomponents subject of the VEX statement.
	subcomponents?: list.UniqueItems() & [...#subcomponent]
})

#hashes: close({
	md5?:           string
	sha1?:          string
	"sha-256"?:     string
	"sha-384"?:     string
	"sha-512"?:     string
	"sha3-224"?:    string
	"sha3-256"?:    string
	"sha3-384"?:    string
	"sha3-512"?:    string
	"blake2s-256"?: string
	"blake2b-256"?: string
	"blake2b-512"?: string
})

#identifiers: matchN(>=1, [{
	purl!: _
	...
}, {
	cpe22!: _
	...
}, {
	cpe23!: _
	...
}]) & close({
	// Package URL
	purl?: string

	// Common Platform Enumeration v2.2
	cpe22?: string

	// Common Platform Enumeration v2.3
	cpe23?: string
})

#subcomponent: matchN(>=1, [{
	"@id"!: _
	...
}, {
	identifiers!: _
	...
}]) & close({
	// Optional IRI identifying the component to make it externally referenceable.
	"@id"?: net.AbsURL

	// Optional IRI identifying the component to make it externally referenceable.
	identifiers?: #identifiers

	// Map of cryptographic hashes of the component.
	hashes?: #hashes
})

#vulnerability: close({
	// An Internationalized Resource Identifier (IRI) identifying the struct.
	"@id"?: net.AbsURL

	// A string with the main identifier used to name the vulnerability.
	name!: string

	// Optional free form text describing the vulnerability.
	description?: string

	// A list of strings enumerating other names under which the vulnerability may be known.
	aliases?: list.UniqueItems() & [...string]
})
