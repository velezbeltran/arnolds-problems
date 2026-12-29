"""Check the inventory and the mapping between print and scan pagination."""

import copy
import csv
import io
import unittest

from tools import catalog


class EnglishEditionTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.rows = catalog.read_records(catalog.ROOT / "catalog")

    def test_inventory(self):
        catalog.check_edition(self.rows)
        self.assertEqual(len(self.rows), 772)
        self.assertEqual(len({r["id"][:4] for r in self.rows}), 42)
        self.assertEqual(self.rows[0]["id"], "1956-1")
        self.assertEqual(self.rows[-1]["id"], "2003-12")
        self.assertEqual([r["book"]["page"] for r in self.rows],
                         sorted(r["book"]["page"] for r in self.rows))

    def test_missing_entry_and_incorrect_page(self):
        with self.assertRaisesRegex(ValueError, "printed entries"):
            catalog.check_edition(self.rows[1:])
        rows = copy.deepcopy(self.rows)
        rows[0]["book"]["page"] += 1
        with self.assertRaisesRegex(ValueError, "statement location"):
            catalog.check_edition(rows)

    def test_multiple_comments_on_one_page_are_preserved(self):
        first = self.rows[0]
        comments = first["book"]["comments"]
        self.assertEqual([c["page"] for c in comments], [182, 182])
        self.assertEqual(comments[0]["authors"], [])
        self.assertEqual(comments[1]["authors"], ["N.P. Dolbilin"])
        export = next(csv.DictReader(io.StringIO(catalog.export_csv([first]))))
        self.assertEqual(export["pdf_page"], "17")
        self.assertEqual(export["comment_pdf_pages"], "196 196")
        self.assertIn("Dolbilin", export["comments"])
        with self.assertRaisesRegex(ValueError, "comment locations"):
            row = copy.deepcopy(first)
            row["book"]["comments"].pop()
            catalog.check_edition([row, *self.rows[1:]])

    def test_two_headings_for_block_permutations(self):
        row = next(item for item in self.rows if item["id"] == "2002-8")
        self.assertEqual(row["book"]["comments"], [
            {"page": 626, "authors": []},
            {"page": 626, "authors": ["V.I. Arnold"]},
        ])
        export = next(csv.DictReader(io.StringIO(catalog.export_csv([row]))))
        self.assertEqual(export["comment_pdf_pages"], "640 640")

    def test_comment_index_totals(self):
        comments = [r["book"]["comments"] for r in self.rows]
        self.assertEqual(sum(bool(g) for g in comments), 526)
        self.assertEqual(sum(map(len, comments)), 637)
        self.assertEqual(sum(any(c["authors"] for c in g) for g in comments), 316)
        names = [a for g in comments for c in g for a in c["authors"]]
        self.assertEqual(len(names), 402)
        self.assertEqual(len(set(names)), 59)

    def test_invalid_links_and_comments(self):
        row = copy.deepcopy(self.rows[0])
        row["book"]["related"] = [row["id"]]
        with self.assertRaisesRegex(ValueError, "related IDs"):
            catalog.validate(row)
        row["book"]["related"] = ["1957-1"]
        with self.assertRaisesRegex(ValueError, "nonreciprocal"):
            catalog.check_edition([row, *self.rows[1:]])
        row["book"]["comments"][0]["page"] = 180
        with self.assertRaisesRegex(ValueError, "comment page"):
            catalog.validate(row)


if __name__ == "__main__":
    unittest.main()
