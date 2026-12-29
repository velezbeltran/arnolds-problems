"""Create, validate and index records from Arnold's Problems."""

import argparse
import html
import json
import re
import sys
from datetime import date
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
    check_keys(book, {"page", "status", "note"}, "book")
    check_keys(review, {"status", "as_of", "finding", "first_resolution_year", "sources"},
               "review")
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
    if status == "unchecked":
        require(checked is None and finding == "" and year is None and not sources,
                "an unchecked review must have empty review fields")
        return
    require(isinstance(checked, str) and re.fullmatch(r"[0-9]{4}-[0-9]{2}-[0-9]{2}", checked),
            "review.as_of must be YYYY-MM-DD")
    when = date.fromisoformat(checked)
    require(when <= date.today(), "review date is in the future")
    require(has_text(finding), "summarize evidence and gaps in review.finding")
    require(status == "unclear" or sources, "this assessment needs a source")
    for source in sources:
        check_keys(source, {"citation", "url", "locator"}, "source")
        require(all(map(has_text, source.values())), "incomplete source")
        url = urlsplit(source["url"])
        require(url.scheme in ("http", "https") and url.hostname, "invalid source URL")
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
    if year is None or year == PUBLICATION_YEAR:
        return "Unclear"
    return "Yes" if year > PUBLICATION_YEAR else "No"


def new_record(folder, identifier, page, title):
    path = folder / record_path(identifier)
    require(1 <= page <= 179, "statement page must be in 1–179")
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


def cell(text):
    return html.escape(" ".join(text.split())).replace("|", "&#124;")


def render(records):
    reviewed = sum(row["review"]["status"] != "unchecked" for row in records)
    later = sum(after_publication(row) == "Yes" for row in records)
    lines = [
        "# Problem catalog", "",
        "[Project](../README.md) · [Status definitions](../CONTRIBUTING.md#evidence-and-status)"
        " · [Dating a resolution](../CONTRIBUTING.md#dating-a-resolution)", "",
        "| Cataloged | Literature reviewed | Resolved after 2004 |",
        "| ---: | ---: | ---: |",
        f"| {len(records)} | {reviewed} | {later} |", "",
    ]
    if not records:
        lines.append("No problems have been entered yet. These counts describe catalog coverage only.")
    else:
        lines += [
            "Select an ID for the statement summary, evidence and research rationale. "
            "A dash means the review has no confirmed full resolution.", "",
            "| ID | Title | Topics | In book | Latest review | After 2004? | Checked | Priority |",
            "| --- | --- | --- | --- | --- | --- | --- | --- |",
        ]
        for row in records:
            identifier = row["id"]
            review = row["review"]
            values = [
                f"[{identifier}]({record_path(identifier).as_posix()})", cell(row["title"]),
                cell(", ".join(row["topics"])) or "—", row["book"]["status"],
                review["status"], after_publication(row), review["as_of"] or "—", row["priority"],
            ]
            lines.append("| " + " | ".join(values) + " |")
    return "\n".join(lines) + "\n\n_Generated by `python3 tools/catalog.py index`._\n"


def update_index(folder, *, check):
    records = read_records(folder)
    index = folder / "README.md"
    rendered = render(records)
    if check:
        require(index.exists() and index.read_text(encoding="utf-8") == rendered,
                "catalog index is stale. Run python3 tools/catalog.py index")
    else:
        index.write_text(rendered, encoding="utf-8")
    return len(records)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    commands = parser.add_subparsers(dest="command", required=True)
    new = commands.add_parser("new", help="start a verified entry without overwriting an existing file")
    new.add_argument("id", metavar="YYYY-N")
    new.add_argument("--page", type=int, required=True)
    new.add_argument("--title", required=True)
    commands.add_parser("index", help="validate records and rebuild catalog/README.md")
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
