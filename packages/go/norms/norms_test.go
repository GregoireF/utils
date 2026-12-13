package norms

import (
	"strings"
	"testing"
)

func TestLoads(t *testing.T) {
	if _, err := load(); err != nil {
		t.Fatal(err)
	}
}

func TestEveryLabelOfACommitTypeExists(t *testing.T) {
	labels := map[string]bool{}
	for _, l := range Get().Labels {
		labels[l.Name] = true
	}
	for _, ct := range Get().Commits.Types {
		if ct.Label != "" && !labels["kind/"+string(ct.Label)] {
			t.Errorf("commit type %s: kind/%s is not a label", ct.Name, ct.Label)
		}
	}
}

func TestHeaderPattern(t *testing.T) {
	re := HeaderRegexp() // Go's regexp is RE2, as GitHub rulesets and ship-it use.
	for _, h := range []string{
		"📝 docs(readme): the tap's badges and catalog page (#182)",
		"✨ feat(cli)!: accept --yes on every writing command",
		"security: rotate the signing key",
		"fix: x",
		// A whole message, as GitHub rulesets see it: body and DCO trailer.
		"🐛 fix(config): read the user layer last\n\nThe repository layer won.\n\nSigned-off-by: A <a@example.invalid>\n",
	} {
		if !re.MatchString(h) {
			t.Errorf("rejected a valid header: %q", h)
		}
	}
	for _, h := range []string{
		"🧪 testing: an unknown type",
		"feat(): an empty scope",
		"Feat: an upper-case type",
		"feat:no space",
		// The type must be on the first line, not later in the message.
		"Update things\n\nfeat: hidden in the body",
	} {
		if re.MatchString(h) {
			t.Errorf("accepted an invalid header: %q", h)
		}
	}
}

func TestEveryCommitTypeIsInThePattern(t *testing.T) {
	re := HeaderRegexp()
	for _, ct := range Get().Commits.Types {
		if h := ct.Gitmoji + " " + ct.Name + ": subject"; !re.MatchString(h) {
			t.Errorf("type %s missing from the header pattern", ct.Name)
		}
	}
}

func TestCommitTypeByName(t *testing.T) {
	ct, ok := CommitTypeByName("feat")
	if !ok || ct.Release != "minor" || !strings.HasPrefix(string(ct.BranchPrefix), "feat") {
		t.Fatalf("feat = %+v, %v", ct, ok)
	}
	if _, ok := CommitTypeByName("nope"); ok {
		t.Fatal("found a type that does not exist")
	}
}
