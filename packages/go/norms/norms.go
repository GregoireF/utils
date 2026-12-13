// Package norms gives Go programs the GregoireF norms: commit types, labels,
// branch rules and Dependabot policy, as utils exports them.
//
// The data (norms.json) and the types (norms_types_gen.go) are generated
// from utils' CUE sources; this file only loads them. A program that needs a
// norm reads it here instead of keeping its own copy.
package norms

import (
	"bytes"
	_ "embed"
	"encoding/json"
	"fmt"
	"regexp"
	"sync"
)

//go:embed norms.json
var raw []byte

var load = sync.OnceValues(func() (Norms, error) { return decode(raw) })

func decode(data []byte) (Norms, error) {
	var n Norms
	dec := json.NewDecoder(bytes.NewReader(data))
	// A field the types do not know means norms.json and the generated
	// types come from different versions of utils.
	dec.DisallowUnknownFields()
	if err := dec.Decode(&n); err != nil {
		return Norms{}, fmt.Errorf("norms: decoding norms.json: %w", err)
	}
	return n, nil
}

// Get returns the norms. It panics only if this package was built from
// mismatched generated files, which its own tests rule out.
func Get() Norms { return mustGet(load()) }

func mustGet(n Norms, err error) Norms {
	if err != nil {
		panic(err)
	}
	return n
}

// HeaderRegexp returns the compiled pattern every commit header matches.
func HeaderRegexp() *regexp.Regexp {
	return regexp.MustCompile(Get().Commits.HeaderPattern)
}

// CommitTypeByName returns the commit type called name.
func CommitTypeByName(name string) (CommitType, bool) {
	for _, t := range Get().Commits.Types {
		if t.Name == name {
			return t, true
		}
	}
	return CommitType{}, false
}
