# Change a norm

1. Find the norm in `norms/`. Each file covers one subject: `commits.cue`,
   `labels.cue`, `security.cue`, `linters.cue`, one file per language.
   The [reference pages](../index.md#look-something-up) name their source.
2. Change the value. If the change is a decision, write an ADR, or update one,
   in `docs/adr/` with the reason and what you measured.
3. Run `mise run gen`, then review the diff of the generated files: it is
   the change every consumer will see.
4. Run `mise run test`. If the change is a new rule, add a case to
   `tests/must-fail/` that the rule rejects, so the rule cannot vanish
   unnoticed.
5. If the change touches a configuration file, run `mise run readback`, or
   `mise run readback:lang` for a language setting: the real tool must
   accept the new file.
6. Run `mise run lint` and `mise run docs`.

## If a field is removed or changes meaning

Consumers read `packages/json/norms.json` by its `schemaVersion`. Raise it in
`norms/contract.cue` when a field goes away or means something else, and
tell each consumer (see [Who owns what](../explanation/ownership.md)).
Adding a field does not change it.
