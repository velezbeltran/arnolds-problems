"""Create, validate and index records from Arnold's Problems."""

import argparse
import csv
import hashlib
import html
import io
import json
import re
import sys
from itertools import groupby
from datetime import UTC, date, datetime
from pathlib import Path
from urllib.parse import urlsplit

ROOT = Path(__file__).resolve().parents[1]
TEMPLATE = ROOT / "templates/problem.json"
PUBLICATION_YEAR = 2004
STATUSES = {"unchecked", "unclear", "open", "partial", "solved", "disproved"}
RESOLVED = {"solved", "disproved"}
PRIORITIES = {"unranked", "high", "medium", "low"}


def require(condition, message):
    if not condition:
        raise ValueError(message)


def record_path(identifier):
    require(isinstance(identifier, str) and re.fullmatch(r"[0-9]{4}-[1-9][0-9]*", identifier),
            "use the printed ID in YYYY-N form")
    year = identifier[:4]
    require(1956 <= int(year) <= 2003, "problem year outside 1956–2003")
    return Path(year) / f"{identifier}.json"


def check_keys(obj, expected, label):
    require(isinstance(obj, dict), f"{label} must be an object")
    different = set(obj) ^ set(expected)
    require(not different, f"{label} has missing or unexpected fields: {sorted(different)}")


def has_text(value):
    return isinstance(value, str) and bool(value.strip())


def validate(record):
    check_keys(record, {"id", "title", "statement", "topics", "book", "review",
                        "priority", "interest"}, "record")
    record_path(record["id"])
    for key in ("title", "statement"):
        require(has_text(record[key]), f"fill in {key}")
    topics = record["topics"]
    require(isinstance(topics, list) and all(map(has_text, topics)), "invalid topics")
    priority = record["priority"]
    require(isinstance(priority, str) and priority in PRIORITIES, "invalid priority")
    require(isinstance(record["interest"], str), "interest must be text")
    if priority != "unranked":
        require(has_text(record["interest"]), "explain the priority in interest")

    book, review = record["book"], record["review"]
    check_keys(book, {"page", "comments", "related", "status", "note"}, "book")
    check_keys(review, {"status", "as_of", "finding", "first_resolution_year", "sources",
                        "resolution_evidence", "known_by_year"},
               "review")
    require(isinstance(book["comments"], list), "book.comments must be a list")
    previous = 182
    for comment in book["comments"]:
        check_keys(comment, {"page", "authors"}, "comment")
        page, authors = comment["page"], comment["authors"]
        require(type(page) is int and previous <= page <= 636, "invalid or unordered comment page")
        require(isinstance(authors, list) and all(map(has_text, authors)), "invalid comment authors")
        previous = page
    links = book["related"]
    require(isinstance(links, list) and all(map(has_text, links)) and
            len(links) == len(set(links)) and record["id"] not in links, "invalid related IDs")
    for identifier in links:
        record_path(identifier)
    if book["page"] is None:
        require(book["status"] == "unchecked" and has_text(book["note"]) and review["sources"],
                "missing page requires an unchecked book status, an ID attribution and a source")
    else:
        require(type(book["page"]) is int and 1 <= book["page"] <= 179,
                "statement page must be in 1–179")
    for key in ("book", "review"):
        status = record[key]["status"]
        require(isinstance(status, str) and status in STATUSES, f"invalid {key} status")
    require(isinstance(book["note"], str), "book.note must be text")
    if book["status"] != "unchecked":
        require(has_text(book["note"]), "provide evidence in book.note")

    status = review["status"]
    checked, finding = review["as_of"], review["finding"]
    year, sources = review["first_resolution_year"], review["sources"]
    require(isinstance(sources, list), "sources must be a list")
    evidence, latest = review["resolution_evidence"], review["known_by_year"]
    if status in RESOLVED:
        require(evidence in ("published", "preprint", "indirect"),
                "classify the resolution evidence")
    else:
        require(evidence is None and latest is None, "only complete resolutions have evidence labels and dates")
    if status == "unchecked":
        require(checked is None and finding == "" and year is None and not sources,
                "an unchecked review must have empty review fields")
        return
    require(isinstance(checked, str) and re.fullmatch(r"[0-9]{4}-[0-9]{2}-[0-9]{2}", checked),
            "review.as_of must be YYYY-MM-DD")
    when = date.fromisoformat(checked)
    require(when <= datetime.now(UTC).date(), "review date is in the future")
    require(has_text(finding), "summarize evidence and gaps in review.finding")
    require(status == "unclear" or sources, "this assessment needs a source")
    for source in sources:
        check_keys(source, {"citation", "url", "locator"}, "source")
        require(all(map(has_text, source.values())), "incomplete source")
        url = urlsplit(source["url"])
        require(url.scheme in ("http", "https") and url.hostname, "invalid source URL")
    if latest is not None:
        require(type(latest) is int and 1 <= latest <= when.year and year is None,
                "use known_by_year only when the first resolution year is uncertain")
    if year is not None:
        require(status in RESOLVED, "only complete resolutions may have a resolution year")
        require(type(year) is int and 1 <= year <= when.year, "invalid resolution year")
        require(book["status"] not in RESOLVED or year <= PUBLICATION_YEAR,
                "a problem resolved in the book cannot first be resolved later")


def after_publication(record):
    review = record["review"]
    if review["status"] not in RESOLVED:
        return "—"
    year = review["first_resolution_year"]
    if year is None:
        latest = review["known_by_year"]
        return "No" if latest and latest < PUBLICATION_YEAR else "Unclear"
    if year == PUBLICATION_YEAR:
        return "Unclear"
    return "Yes" if year > PUBLICATION_YEAR else "No"


def new_record(folder, identifier, page, title):
    path = folder / record_path(identifier)
    require(page is None or 1 <= page <= 179, "statement page must be in 1–179")
    require(has_text(title), "title cannot be empty")
    record = json.loads(TEMPLATE.read_text(encoding="utf-8"))
    record.update(id=identifier, title=title)
    record["book"]["page"] = page
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("x", encoding="utf-8") as output:
        json.dump(record, output, ensure_ascii=False, indent=2)
        output.write("\n")
    return path


def read_records(folder):
    require(folder.is_dir(), f"missing catalog directory: {folder}")
    records, errors = [], []
    for path in sorted(folder.rglob("*.json")):
        try:
            record = json.loads(path.read_text(encoding="utf-8"))
            validate(record)
            expected = record_path(record["id"])
            require(path.relative_to(folder) == expected, f"expected path {expected}")
            records.append(record)
        except ValueError as error:
            errors.append(f"{path.relative_to(folder)}: {error}")
    require(not errors, "\n".join(errors))
    return sorted(records, key=lambda row: tuple(map(int, row["id"].split("-"))))


def check_edition(records):
    """Compare the inventory with the independent scan locations, including repeated headings."""
    book = ROOT / "book"
    with (book / "arnolds-problems.pdf").open("rb") as pdf:
        checksum = hashlib.file_digest(pdf, "sha256").hexdigest()
    require(checksum == "6780cac0cf5b117cbc60d321b9b04268e67a23554687a395d3aaf41e9237b1b0",
            "the source PDF differs from the indexed edition")
    with (book / "locations.csv").open(encoding="utf-8", newline="") as f:
        locations = list(csv.DictReader(f))
    by_id = {r["id"]: r for r in records}
    require(len(records) == 772 and list(by_id) == [r["id"] for r in locations],
            "catalog IDs differ from the 772 printed entries in book/locations.csv")
    for year, group in groupby(by_id, key=lambda k: k[:4]):
        for ordinal, key in enumerate(group, 1):
            require(key == f"{year}-{ordinal}", f"gap in printed numbering at {key}")
    for row, source in zip(records, locations):
        key, data = row["id"], row["book"]
        require(row["topics"], f"{key} needs topic tags")
        require(data["page"] == int(source["print_page"]) == int(source["scan_page"]) - 15,
                f"{key} statement location differs from scan")
        pages = [item["page"] for item in data["comments"]]
        require(pages == list(map(int, source["comment_starts"].split())) ==
                [int(p) - 14 for p in source["comment_scan_starts"].split()],
                f"{key} comment locations differ from scan")
        for target in data["related"]:
            require(target in by_id and key in by_id[target]["book"]["related"],
                    f"{key} has a missing or nonreciprocal link to {target}")


def scan_link(page, offset):
    return f"[{page}](../book/arnolds-problems.pdf#page={page + offset})" if page else "—"


def cell(text):
    return html.escape(" ".join(text.split())).replace("|", "&#124;")


def entry_link(identifier, label=None, prefix=""):
    return f"[{label or identifier}]({prefix}{identifier[:4]}/README.md#problem-{identifier})"


def render_year(records):
    year = records[0]["id"][:4]
    lines = [f"# {year} · Arnold’s Problems", "", '<a id="top"></a>', "",
             f"[All years](../README.md#all-entries) · [Source edition](../../book/README.md) · "
             f"[Review guide](../../CONTRIBUTING.md#evidence-and-status)", "",
             " · ".join(f'[{r["id"]}](#problem-{r["id"]})' for r in records), ""]
    for row in records:
        key, b, v = row["id"], row["book"], row["review"]
        links = [f'[JSON]({key}.json)']
        if b["page"]:
            links.insert(0, f'[Statement p. {b["page"]}](../../book/arnolds-problems.pdf#page={b["page"] + 15})')
        links.extend(f'[p. {c["page"]} · {cell(", ".join(c["authors"]) or "Unsigned")}]'
                     f'(../../book/arnolds-problems.pdf#page={c["page"] + 14})' for c in b["comments"])
        lines += [f"## Problem {key}", "", f'**{cell(row["title"])}**', "",
                  cell(row["statement"]), "", " · ".join(links), ""]
        if b["note"]:
            lines += [f'**Book · {b["status"]}**', "", cell(b["note"]), ""]
        elif not b["comments"]:
            lines += ["No separate comment heading found.", ""]
        if v["status"] != "unchecked":
            info = [v["status"], v["as_of"]]
            if v["resolution_evidence"]:
                info.insert(1, v["resolution_evidence"])
            lines += [f'**Literature · {" · ".join(info)}**', "", cell(v["finding"]), ""]
            for source in v["sources"]:
                text = cell(source["citation"]).replace("[", "&#91;").replace("]", "&#93;")
                lines.append(f'- [{text}](<{source["url"]}>) — {cell(source["locator"])}')
            lines.append("")
        if row["interest"]:
            lines += [f'**Research priority · {row["priority"]}**', "", cell(row["interest"]), ""]
        if b["related"]:
            lines += ["Related questions · " + " · ".join(entry_link(k, prefix="../")
                                                        for k in b["related"]), ""]
        lines += [" · ".join(map(cell, row["topics"])), "", f"[Back to {year}](#top)", ""]
    return "\n".join(lines)


def render(records):
    reviewed = sum(row["review"]["status"] != "unchecked" for row in records)
    later = sum(after_publication(row) == "Yes" for row in records)
    lines = [
        "# Problem catalog", "",
        "[Project](../README.md) · [HTML](catalog.html) · [CSV](catalog.csv) · [Book](../book/) · [Literature leads](LEADS.md) · [Status definitions](../CONTRIBUTING.md#evidence-and-status)"
        " · [Dating a resolution](../CONTRIBUTING.md#dating-a-resolution)", "",
        "| Cataloged | Literature reviewed | Reported resolutions after 2004 |",
        "| ---: | ---: | ---: |",
        f"| {len(records)} | {reviewed} | {later} |", "",
    ]
    if not records:
        lines.append("No problems have been entered yet. These counts describe catalog coverage only.")
    else:
        lines += [
            "Select an ID for the statement, evidence and research rationale. Counts refer "
            "to printed IDs. One result can address more than one ID. A dash indicates no "
            "full resolution in the review. Preprint claims are provisional.", "",
            "### Resolutions dated after 2004", "",
            "| First public proof located | ID | Result | Evidence | Question |",
            "| --- | --- | --- | --- | --- |",
        ]
        dated = [r for r in records if after_publication(r) == "Yes"]
        for row in sorted(dated, key=lambda r: r["review"]["first_resolution_year"]):
            r, key = row["review"], row["id"]
            lines.append(f'| {r["first_resolution_year"]} | {entry_link(key)} '
                         f'| {r["status"]} | {r["resolution_evidence"]} | {cell(row["title"])} |')
        lines += [
            "", "## All entries", "",
            "Select a year, then a problem ID for its summary, notes and sources. "
            "Page numbers link to the [local scan](../book/README.md). "
            "Comment pages include bibliographic pointers. An unchecked assessment leaves "
            "the outcome undecided. The two status columns refer to the book and to the "
            "separate literature review.", "",
        ]
        groups = [(y, list(rows)) for y, rows in groupby(records, lambda r: r["id"][:4])]
        lines += [" · ".join(f"[{y}](#year-{y}) ({len(rows)})" for y, rows in groups), ""]
        for year, rows in groups:
            lines += [
                f"### Year {year}", "",
                "| ID | Question | Page | Comments | Book | Literature | After 2004? | Priority |",
                "| --- | --- | ---: | --- | --- | --- | --- | --- |",
            ]
            for row in rows:
                identifier, book = row["id"], row["book"]
                pages = dict.fromkeys(c["page"] for c in book["comments"])
                values = [
                    entry_link(identifier), cell(row["title"]),
                    scan_link(book["page"], 15),
                    ", ".join(scan_link(p, 14) for p in pages) or "—",
                    book["status"], row["review"]["status"], after_publication(row),
                    row["priority"] if row["priority"] != "unranked" else "—",
                ]
                lines.append("| " + " | ".join(values) + " |")
            lines += ["", "[Back to years](#all-entries)", ""]
    return "\n".join(lines) + "\n\n_Generated by `python3 tools/catalog.py index`._\n"


def export_csv(records):
    stream = io.StringIO(newline="")
    writer = csv.writer(stream, lineterminator="\n")
    writer.writerow(["id", "title", "topics", "status", "after_2004", "first_resolution_year",
                     "known_by_year", "resolution_evidence", "priority", "interest", "statement",
                     "finding", "as_of", "book_page", "book_status", "book_note", "sources",
                     "pdf_page", "comment_pages", "comment_pdf_pages", "comments", "related"])
    for row in records:
        r, b = row["review"], row["book"]
        refs = "\n".join(f'{s["citation"]} — {s["locator"]} {s["url"]}' for s in r["sources"])
        values = [row["id"], row["title"], ", ".join(row["topics"]), r["status"],
                  after_publication(row), r["first_resolution_year"], r["known_by_year"],
                  r["resolution_evidence"], row["priority"], row["interest"], row["statement"],
                  r["finding"], r["as_of"], b["page"], b["status"], b["note"], refs,
                  b["page"] + 15 if b["page"] else None,
                  " ".join(str(c["page"]) for c in b["comments"]),
                  " ".join(str(c["page"] + 14) for c in b["comments"]),
                  "\n".join(f'p. {c["page"]} · {", ".join(c["authors"]) or "Unsigned"}'
                            for c in b["comments"]), ", ".join(b["related"])]
        writer.writerow(["'" + v if isinstance(v, str) and v.lstrip().startswith(("=", "+", "-", "@"))
                         else v for v in values])
    return stream.getvalue()


def export_html(records):
    template = (ROOT / "templates/catalog.html").read_text(encoding="utf-8")
    data = [{**row, "after": after_publication(row)} for row in records]
    payload = json.dumps(data, ensure_ascii=False).replace("<", r"\u003c")
    return template.replace("{{ROWS}}", payload)


def update_index(folder, *, check):
    records = read_records(folder)
    if folder == ROOT / "catalog":
        check_edition(records)
    views = {
        "README.md": render(records),
        "catalog.csv": export_csv(records),
        "catalog.html": export_html(records),
    }
    for year, group in groupby(records, lambda r: r["id"][:4]):
        views[f"{year}/README.md"] = render_year(list(group))
    for filename, rendered in views.items():
        path = folder / filename
        if check:
            require(path.exists() and path.read_text(encoding="utf-8") == rendered,
                    f"{filename} is stale. Run python3 tools/catalog.py index")
        else:
            path.write_text(rendered, encoding="utf-8")
    return len(records)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    commands = parser.add_subparsers(dest="command", required=True)
    new = commands.add_parser("new", help="start a verified entry without overwriting an existing file")
    new.add_argument("id", metavar="YYYY-N")
    new.add_argument("--page", type=int, help="omit when only the citation identifies the number")
    new.add_argument("--title", required=True)
    commands.add_parser("index", help="validate records and rebuild Markdown, CSV and HTML views")
    commands.add_parser("check", help="validate records and check the index without writing")
    args = parser.parse_args()
    folder = ROOT / "catalog"
    try:
        if args.command == "new":
            path = new_record(folder, args.id, args.page, args.title)
            print(f"Created {path.relative_to(ROOT)}. Fill in statement before indexing.")
        else:
            count = update_index(folder, check=args.command == "check")
            print(f"Catalog OK ({count} records).")
    except (ValueError, OSError) as error:
        print(error, file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
