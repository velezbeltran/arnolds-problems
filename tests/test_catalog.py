"""Synthetic fixtures only. Nothing here represents a problem in the book."""

import csv
import io
import json
import tempfile
import unittest
from pathlib import Path

from tools import catalog


class CatalogTests(unittest.TestCase):
    def setUp(self):
        folder = tempfile.TemporaryDirectory()
        self.addCleanup(folder.cleanup)
        self.folder = Path(folder.name)
        self.path = catalog.new_record(self.folder, "1999-2", 1, "Synthetic | fixture")
        self.record = json.loads(self.path.read_text(encoding="utf-8"))
        self.record["statement"] = "Placeholder for an original summary."

    def reviewed(self, status):
        self.record["review"].update(
            resolution_evidence="published" if status in catalog.RESOLVED else None,
            status=status, as_of="2024-01-01", finding="Synthetic result.",
            sources=[{"citation": "Test reference", "url": "https://example.org/test",
                      "locator": "Theorem 1"}],
        )
        return self.record["review"]

    def test_unchecked_is_not_open(self):
        catalog.validate(self.record)
        self.assertEqual(catalog.after_publication(self.record), "—")
        self.assertIn("| 1 | 0 | 0 |", catalog.render([self.record]))

    def test_scaffold_needs_a_statement_and_never_overwrites(self):
        with self.assertRaisesRegex(ValueError, "statement"):
            catalog.read_records(self.folder)
        with self.assertRaises(FileExistsError):
            catalog.new_record(self.folder, "1999-2", 2, "Replacement")
        self.assertIn("Synthetic", self.path.read_text(encoding="utf-8"))

    def test_file_identity(self):
        for bad_id in ("../1999-2", "1999-02", "1999-0", "2004-1"):
            with self.subTest(bad_id), self.assertRaises(ValueError):
                catalog.record_path(bad_id)
        self.record["id"] = "1999-3"
        self.path.write_text(json.dumps(self.record), encoding="utf-8")
        with self.assertRaisesRegex(ValueError, "expected path"):
            catalog.read_records(self.folder)

    def test_sources_required_for_substantive_claims(self):
        for status in ("open", "partial", "solved", "disproved"):
            self.reviewed(status)["sources"] = []
            with self.subTest(status), self.assertRaisesRegex(ValueError, "source"):
                catalog.validate(self.record)
        self.reviewed("unclear")["sources"] = []
        catalog.validate(self.record)

    def test_book_and_priority_need_reasons(self):
        self.record["book"]["status"] = "partial"
        with self.assertRaisesRegex(ValueError, "book.note"):
            catalog.validate(self.record)
        self.record["book"]["note"] = "Synthetic commentary."
        self.record["priority"] = "high"
        with self.assertRaisesRegex(ValueError, "interest"):
            catalog.validate(self.record)

    def test_resolution_chronology(self):
        for status in ("solved", "disproved"):
            review = self.reviewed(status)
            for year, expected in [(None, "Unclear"), (2003, "No"),
                                   (2004, "Unclear"), (2005, "Yes")]:
                with self.subTest(status=status, year=year):
                    review["first_resolution_year"] = year
                    catalog.validate(self.record)
                    self.assertEqual(catalog.after_publication(self.record), expected)
            self.assertIn("| 1 | 1 | 1 |", catalog.render([self.record]))

    def test_partial_result_is_not_a_resolution(self):
        review = self.reviewed("partial")
        self.assertIn("| 1 | 1 | 0 |", catalog.render([self.record]))
        review["first_resolution_year"] = 2009
        with self.assertRaisesRegex(ValueError, "complete"):
            catalog.validate(self.record)

    def test_inconsistent_dates(self):
        review = self.reviewed("solved")
        review["first_resolution_year"] = 2025
        with self.assertRaisesRegex(ValueError, "resolution year"):
            catalog.validate(self.record)
        review["first_resolution_year"] = 2009
        self.record["book"].update(status="solved", note="Synthetic commentary.")
        with self.assertRaisesRegex(ValueError, "resolved in the book"):
            catalog.validate(self.record)

    def test_indirect_attribution_needs_a_source_and_note(self):
        self.record["book"]["page"] = None
        self.record["book"]["note"] = "The source cites this ID."
        with self.assertRaisesRegex(ValueError, "missing page"):
            catalog.validate(self.record)
        self.reviewed("partial")
        catalog.validate(self.record)
        self.record["book"]["status"] = "open"
        with self.assertRaisesRegex(ValueError, "missing page"):
            catalog.validate(self.record)
        self.record["book"].update(status="unchecked", note="")
        with self.assertRaisesRegex(ValueError, "attribution"):
            catalog.validate(self.record)

    def test_known_by_is_only_an_upper_bound(self):
        review = self.reviewed("solved")
        for year, result in [(2000, "No"), (2004, "Unclear"), (2018, "Unclear")]:
            review["known_by_year"] = year
            catalog.validate(self.record)
            self.assertEqual(catalog.after_publication(self.record), result)
        review["first_resolution_year"] = 2017
        with self.assertRaisesRegex(ValueError, "known_by_year"):
            catalog.validate(self.record)

    def test_resolution_requires_label(self):
        review = self.reviewed("disproved")
        review["resolution_evidence"] = None
        with self.assertRaisesRegex(ValueError, "evidence"):
            catalog.validate(self.record)
        review.update(first_resolution_year=2010, resolution_evidence="preprint")
        catalog.validate(self.record)
        self.assertIn("disproved | preprint", catalog.render([self.record]))

    def test_generated_views_escape_untrusted_text(self):
        self.record["statement"] = 'A "quoted" sentence, followed by </script> and π.'
        self.record["interest"] = "=1+2"
        self.reviewed("partial")
        table = list(csv.DictReader(io.StringIO(catalog.export_csv([self.record]))))
        self.assertEqual(table[0]["statement"], self.record["statement"])
        self.assertEqual(table[0]["interest"], "'=1+2")
        html = catalog.export_html([self.record])
        payload = html.split('id="records" type="application/json">', 1)[1].split("</script>", 1)[0]
        self.assertEqual(json.loads(payload)[0]["statement"], self.record["statement"])

    def test_stale_downloads_are_detected(self):
        self.path.write_text(json.dumps(self.record), encoding="utf-8")
        for filename in ("catalog.csv", "catalog.html"):
            catalog.update_index(self.folder, check=False)
            (self.folder / filename).write_text("Stale", encoding="utf-8")
            with self.subTest(filename), self.assertRaisesRegex(ValueError, "stale"):
                catalog.update_index(self.folder, check=True)

    def test_index_is_sorted_escaped_and_reproducible(self):
        self.path.write_text(json.dumps(self.record), encoding="utf-8")
        second = self.path.with_name("1999-10.json")
        self.record["id"] = second.stem
        second.write_text(json.dumps(self.record), encoding="utf-8")
        self.assertEqual(catalog.update_index(self.folder, check=False), 2)
        index = self.folder / "README.md"
        result = index.read_text(encoding="utf-8")
        self.assertLess(result.index("[1999-2]"), result.index("[1999-10]"))
        self.assertIn("Synthetic &#124; fixture", result)
        self.assertEqual(catalog.update_index(self.folder, check=True), 2)
        index.write_text("Stale", encoding="utf-8")
        with self.assertRaisesRegex(ValueError, "stale"):
            catalog.update_index(self.folder, check=True)
        self.assertEqual(index.read_text(encoding="utf-8"), "Stale")


if __name__ == "__main__":
    unittest.main()
