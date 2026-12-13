# Add a tool schema

Use this when a tool publishes a JSON Schema for its configuration, so utils can
check the configuration it generates.

1. Find the official schema: the tool's own repository or website first,
   then [SchemaStore](https://www.schemastore.org). Prefer a URL pinned to
   a release tag over one that follows the main branch.

2. Add it to `schemas/sources.json`, by package name:

   ```json
   "mytool": "https://example.org/mytool/v1.2.3/schema.json"
   ```

3. Import it:

   ```sh
   mise exec -- python -I tools/schemas.py mytool
   ```

   The script stores the schema in `schemas/mytool/`, imports it as a CUE
   package and records the SHA-256 and the date in
   `schemas/sources.lock.json`.

4. In `generate/files.cue`, import the package and unify the norm with it
   in `_checked`, then write the file from `_checked`.

5. Prove the schema bites: add a case to `tests/must-fail/` with a value
   the tool rejects. If CUE accepts the case, the schema is too loose;
   add a read-back check in `tools/readback.py` that runs the tool itself.

6. Run `mise run test` and `mise run readback`.

`mise run test` runs `tools/schemas.py --check`, which fails when a
stored schema no longer matches its lock entry.
