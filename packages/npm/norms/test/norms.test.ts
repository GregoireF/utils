import { expect, test } from "bun:test";
import norms from "../index.js";
import data from "../norms.json" with { type: "json" };

test("exports norms.json as it is", () => {
  expect(norms).toEqual(data);
});

test("the header pattern accepts a conventional commit and refuses a bad one", () => {
  const header = new RegExp(norms.commits.headerPattern, "u");
  expect(header.test("✨ feat(cli): accept --yes")).toBe(true);
  expect(header.test("Feat: an upper-case type")).toBe(false);
});

test("every commit type's label is a label of the fleet", () => {
  const labels = new Set(norms.labels.map((l) => l.name));
  for (const t of norms.commits.types) {
    if (t.label !== undefined) {
      expect(labels.has(`kind/${t.label}`)).toBe(true);
    }
  }
});
