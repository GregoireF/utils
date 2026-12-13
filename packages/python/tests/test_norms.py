import json
import re
import unittest
from importlib.resources import files

import gregoiref_norms as gn


class NormsTest(unittest.TestCase):
    def test_round_trip_keeps_every_value(self):
        data = json.loads(
            files("gregoiref_norms").joinpath("norms.json").read_text(encoding="utf-8")
        )
        self.assertEqual(gn._types.norms_to_dict(gn.get()), data)

    def test_refuses_a_field_the_types_do_not_know(self):
        data = gn._types.norms_to_dict(gn.get())
        data["surprise"] = True
        with self.assertRaises(ValueError):
            gn._decode(data)

    def test_refuses_a_value_of_the_wrong_type(self):
        data = gn._types.norms_to_dict(gn.get())
        data["commits"]["subjectMaxLength"] = "fifty"
        with self.assertRaises(AssertionError):
            gn._decode(data)

    def test_header_pattern(self):
        header = re.compile(gn.get().commits.header_pattern)
        self.assertTrue(header.match("✨ feat(cli): accept --yes"))
        self.assertFalse(header.match("Feat: an upper-case type"))

    def test_commit_type(self):
        feat = gn.commit_type("feat")
        self.assertIsNotNone(feat)
        self.assertEqual(feat.release.value, "minor")
        self.assertIsNone(gn.commit_type("nope"))

    def test_every_label_of_a_commit_type_exists(self):
        labels = {label.name for label in gn.get().labels}
        for t in gn.get().commits.types:
            if t.label is not None:
                self.assertIn(f"kind/{t.label}", labels)


if __name__ == "__main__":
    unittest.main()
