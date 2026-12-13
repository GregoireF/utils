// GitHub issue template chooser config file schema
package issueconfig

import (
	"list"
	"strings"
)

@jsonschema(schema="http://json-schema.org/draft-07/schema#")
@jsonschema(id="https://json.schemastore.org/github-issue-config.json")
close({
	// Specify whether allow blank issue creation
	// https://docs.github.com/en/communities/using-templates-to-encourage-useful-issues-and-pull-requests/configuring-issue-templates-for-your-repository#configuring-the-template-chooser
	blank_issues_enabled?: bool

	// contact links
	//
	// Contact links
	// https://docs.github.com/en/communities/using-templates-to-encourage-useful-issues-and-pull-requests/configuring-issue-templates-for-your-repository#configuring-the-template-chooser
	contact_links?: list.MinItems(1) & [...close({
		// A link title
		// https://docs.github.com/en/communities/using-templates-to-encourage-useful-issues-and-pull-requests/configuring-issue-templates-for-your-repository#configuring-the-template-chooser
		name!: strings.MinRunes(1)

		// A link URL
		// https://docs.github.com/en/communities/using-templates-to-encourage-useful-issues-and-pull-requests/configuring-issue-templates-for-your-repository#configuring-the-template-chooser
		url!: =~"^https?://"

		// A link description
		// https://docs.github.com/en/communities/using-templates-to-encourage-useful-issues-and-pull-requests/configuring-issue-templates-for-your-repository#configuring-the-template-chooser
		about!: strings.MinRunes(1)
	})]
})
