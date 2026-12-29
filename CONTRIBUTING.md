# Building the catalog

## One record per printed problem

The [source scan](book/README.md) contains 772 distinct numbered statements. Use the printed year and ordinal as the stable identifier, written `YYYY-N` with an ASCII hyphen. Keep lettered subquestions together and explain which parts each result covers. Retain separate numbers for related or repeated questions.

1. Edit the existing JSON in `catalog/YYYY/`. Verify the printed statement and its start page. The [location table](book/locations.csv) is an independent inventory. Correct it only to fix a verified discrepancy. Keep the original PDF unchanged. The creation command is available for recovering a missing file.
2. Write a short independent synopsis in `statement`. Preserve the essential assumptions and conclusion. For long programs describe the main tasks and refer readers to the scan for the full conditions. Use short subject tags in `topics`. Record other proposers when identified.
3. Preserve each comment heading in `book.comments` with its printed start page and list of credited authors. An unsigned heading has an empty author list. Several comments may start on one page. Keep `book.related` reciprocal. These links include selected comparisons as well as references printed in the volume. Add the book’s assessment and a short explanation in `book.note`. If a different entry supplies the result, name it. Check for answers in the statement itself.
4. Review subsequent work separately. Record `review.as_of` as an ISO date in UTC, summarize the exact result and gaps in `review.finding`, and cite the evidence in `review.sources`. When the search is inconclusive, describe which sources or terms were checked.
5. Explain the mathematical payoff, likely obstacle or tractable special case in `interest`. Set `priority` to `high`, `medium`, `low` or leave it `unranked`. Priority is a judgment about where to spend research time.
6. Run `python3 tools/catalog.py index`, then both [local checks](README.md#local-checks). Commit the record and regenerated index, year guides, HTML and CSV files together.

The [record template](templates/problem.json) shows the fields used by the creation command. Each source in the review has this shape.

```json
{
  "citation": "Authors, title, venue or preprint, year",
  "url": "https://doi.org/…",
  "locator": "Theorem or page and the part of the problem it addresses"
}
```

## Evidence and status

Use the same vocabulary for the book and for a later review. Assess them independently. A book assessment describes the result as presented in this edition. A literature review can cite earlier or later work. Preserve any discrepancy between them. A comment may only give a reference. An empty comment list means no separate heading was found for that ID. Neither case establishes that a question is open.

| Status | Meaning |
| --- | --- |
| `unchecked` | No verdict recorded in this column. The entry may still have verified page numbers and pointers. |
| `unclear` | Evidence is missing, conflicting or insufficient to determine the status. |
| `open` | A dated, credible source explicitly states that the question remains open. |
| `partial` | A weaker result, special case or subset of the requested parts is established. |
| `solved` | A source reports a complete answer to the formulation under review. |
| `disproved` | A source provides a counterexample to the proposed claim. |

A failed search supports at most `unclear`. For a substantive status, cite the source and point to the theorem, counterexample or open-question passage. Check the definitions, domain, regularity, quantifiers and all subparts against the book. Flag preprints and disputed arguments in the finding. A paper mentioning the problem number alone establishes very little.

## Dating a resolution

For a complete solution or disproof, fill `review.first_resolution_year` only when the earliest public proof or counterexample is supported by the sources. Check earlier versions, references and the book’s comments. Leave it null if the date is uncertain. Cite the original work even when a later survey is clearer.

For a resolved entry set `resolution_evidence` to `published` for an identified publication, `preprint` for a provisional manuscript, or `indirect` for a retrospective attribution. Cite and distinguish any preprint version that precedes publication. If the exact first year is uncertain, leave it null and use `known_by_year` for a supported upper bound on the date. Leave both dates null if neither is established. For all other statuses both dates and the evidence label stay null.

The index marks **Yes** for first resolutions dated after 2004 and **No** when a resolution was already known before 2004. The label **Unclear** covers 2004, missing dates and a later upper bound without an established first year. A dash means the review has no complete resolution. A later republication or alternative proof does not move the date forward. Explain any same-year chronology in the finding.

## Parallel work

Assign disjoint problem IDs or year ranges. Keep search notes and attempts under [work/](work/README.md). When combining branches, merge the individual records first and regenerate the index once. If assessments differ, compare the cited statements and record the disagreement until it is resolved.
