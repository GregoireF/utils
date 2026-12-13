package main

import (
	"bytes"
	"os"
	"path/filepath"
	"runtime/debug"
	"strings"
	"testing"

	"github.com/GregoireF/utils/packages/go/norms"
)

func TestRunWritesTheFiles(t *testing.T) {
	dir := t.TempDir()
	var stderr bytes.Buffer
	if code := run([]string{"-dir", dir, "-pkg", "conv"}, &stderr); code != 0 {
		t.Fatalf("exit %d: %s", code, stderr.String())
	}
	got, err := os.ReadFile(filepath.Join(dir, "norms.go"))
	if err != nil {
		t.Fatal(err)
	}
	if !strings.Contains(string(got), "\npackage conv\n") {
		t.Error("norms.go is not in package conv")
	}
}

func TestRunRefusesAnUnknownFlag(t *testing.T) {
	var stderr bytes.Buffer
	if code := run([]string{"-nope"}, &stderr); code != 2 {
		t.Fatalf("exit %d, want 2", code)
	}
}

func TestRunReportsAFailedWrite(t *testing.T) {
	var stderr bytes.Buffer
	missing := filepath.Join(t.TempDir(), "does", "not", "exist")
	if code := run([]string{"-dir", missing}, &stderr); code != 1 || !strings.Contains(stderr.String(), "vendornorms:") {
		t.Fatalf("exit %d: %q", code, stderr.String())
	}
}

func TestVersionFrom(t *testing.T) {
	for _, tc := range []struct {
		name string
		bi   *debug.BuildInfo
		ok   bool
		want string
	}{
		{"no build info", nil, false, "(unknown)"},
		{"built as the main module", &debug.BuildInfo{Main: debug.Module{Path: norms.Module, Version: "v1.0.0"}}, true, "v1.0.0"},
		{"built as a dependency", &debug.BuildInfo{Main: debug.Module{Path: "example.test/x"}, Deps: []*debug.Module{{Path: "other"}, {Path: norms.Module, Version: "v1.1.0"}}}, true, "v1.1.0"},
		{"not built from utils", &debug.BuildInfo{Main: debug.Module{Path: "example.test/x"}}, true, "(unknown)"},
	} {
		if got := versionFrom(tc.bi, tc.ok); got != tc.want {
			t.Errorf("%s: %q, want %q", tc.name, got, tc.want)
		}
	}
	if version() == "" {
		t.Error("version() is empty")
	}
}
