// Command vendornorms writes the norms package into a program's own tree,
// for programs whose core may not import a third-party module. Programs that
// have their own generator call norms.Vendor from it instead (ship-it does,
// from tools/gen).
//
// Usage:
//
//	go tool vendornorms -dir internal/core/norms -pkg norms
package main

import (
	"flag"
	"fmt"
	"io"
	"os"
	"path/filepath"
	"runtime/debug"

	"github.com/GregoireF/utils/packages/go/norms"
)

func main() { os.Exit(run(os.Args[1:], os.Stderr)) }

// run writes the files and returns the exit code: 2 for bad arguments, 1
// for a failed write.
func run(args []string, stderr io.Writer) int {
	flags := flag.NewFlagSet("vendornorms", flag.ContinueOnError)
	flags.SetOutput(stderr)
	dir := flags.String("dir", ".", "directory to write into")
	pkg := flags.String("pkg", "norms", "package name of the written Go files")
	if err := flags.Parse(args); err != nil {
		return 2
	}
	if err := write(*dir, *pkg, version()); err != nil {
		fmt.Fprintln(stderr, "vendornorms:", err)
		return 1
	}
	return 0
}

func write(dir, pkg, ver string) error {
	files, err := norms.Vendor(pkg, ver)
	if err != nil {
		return err // unreachable from this module: its own tests vet the sources
	}
	for name, data := range files {
		if err := os.WriteFile(filepath.Join(dir, name), data, 0o644); err != nil {
			return err
		}
	}
	return nil
}

// version is the utils module version this binary was built from.
func version() string {
	bi, ok := debug.ReadBuildInfo()
	return versionFrom(bi, ok)
}

func versionFrom(bi *debug.BuildInfo, ok bool) string {
	if ok {
		if bi.Main.Path == norms.Module && bi.Main.Version != "" {
			return bi.Main.Version
		}
		for _, d := range bi.Deps {
			if d.Path == norms.Module {
				return d.Version
			}
		}
	}
	return "(unknown)"
}
