package norms

// TypeScript (ADR 0012). The base every project extends: strict, unused
// code reported, and indexed access typed as possibly undefined (decided on
// 2026-12-11: 20 errors in 8 files on GregoireF, the only project that had
// it off).
tsconfigBase: compilerOptions: {
	strict:                   true
	noUncheckedIndexedAccess: true
	noUnusedLocals:           true
	noUnusedParameters:       true
	skipLibCheck:             true
}

// For Bun, the default TypeScript runtime (#Repository.runtime):
// GregoireF's settings, Bun runs the sources and type-checking emits nothing.
tsconfigBun: {
	extends: "./tsconfig.base.json"
	compilerOptions: {
		target:               "ESNext"
		module:               "Preserve"
		moduleResolution:     "bundler"
		lib:                  ["ESNext"]
		types:                ["bun"]
		noEmit:               true
		verbatimModuleSyntax: true
	}
}
