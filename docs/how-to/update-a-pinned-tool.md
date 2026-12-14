# Update a pinned tool

1. Pick the version. It must have been released at least seven days ago,
   the cooldown in `norms/tools.cue`, so a bad release has time to be
   found and withdrawn. Read its changelog for breaking changes.

2. Change the version in `norms/tools.cue`. If the tool publishes a schema
   pinned to its version (Biome, golangci-lint, hadolint, typos), change
   the URL in `schemas/sources.json` too and import it again:

   ```sh
   mise exec -- python -I tools/schemas.py <name>
   ```

3. Run `mise run gen`. `mise.toml` now pins the new version.

4. Run `mise lock`. `mise.lock` records the new version's URL and SHA-256
   for Linux, macOS, and Windows, and the provenance its publisher offers
   (GitHub attestations, cosign). Review the diff: a tool that had
   provenance and lost it deserves a look before you go on.
   For a Python or npm tool, mise also writes the lock of its dependencies
   under `.mise/locks/`, holding back any release younger than the
   cooldown. If the npm resolver stops on a trust downgrade, review the
   package it names (publisher, release commit, sibling packages) before
   adding that one version to the tool's `trust_policy_excludes` in
   `norms/tools.cue`, with the review in a comment
   ([ADR 0022](../adr/0022-renovate-preset.md)).

5. Run `mise install`. mise installs only what `mise.lock` lists, checks
   the digest, and verifies the provenance again
   ([ADR 0020](../adr/0020-integrity-and-provenance.md)).

6. Run `mise run test`, `mise run readback` and `mise run lint`. A new
   version can reject or deprecate a setting the old one accepted:
   Biome 2.6 deprecated `recommended` in favor of `preset`.

The [pinned tools](../reference/tools.md) page shows every version and the
ADR that chose the tool.
