# Building the catalog

## One record per printed problem

Use the book’s year and number as the stable identifier, written `YYYY-N` with an ASCII hyphen. Keep lettered subquestions together. Preserve their individual outcomes in the finding. If the numbering or statement is ambiguous, check the edition before adding the record.

1. Verify the number and page against the English edition. Run `python3 tools/catalog.py new ID --page PAGE --title "Short descriptive title"` with the verified values. This creates `catalog/YYYY/ID.json` without overwriting a record.
2. Write a short independent summary in `statement`. Preserve the hypotheses, quantifiers and requested conclusion. Use short subject tags in `topics`. Record who posed the problem if the book credits someone else.
3. Check the commentary. Set `book.status` and use `book.note` for the page, contributor and assessment, or document the absence of a comment. The original statement and the comment can be decades apart.
4. Review subsequent work separately. Record `review.as_of` as an ISO date, summarize the exact result and gaps in `review.finding`, and cite the evidence in `review.sources`. When the search is inconclusive, describe which sources or terms were checked.
5. Explain the mathematical payoff, likely obstacle or tractable special case in `interest`. Set `priority` to `high`, `medium`, `low` or leave it `unranked`. Priority is a judgment about where to spend research time.
6. Run `python3 tools/catalog.py index`, then both [local checks](README.md#local-checks). Commit the record and regenerated index together.

The [record template](templates/problem.json) shows the fields used by the creation command. Each source in the review has this shape.

```json
{
  "citation": "Authors, title, venue or preprint, year",
  "url": "https://doi.org/…",
  "locator": "Theorem or page and the part of the problem it addresses"
}
```

## Evidence and status

Use the same vocabulary for the book and for a later review. Assess them independently.

| Status | Meaning |
| --- | --- |
| `unchecked` | No assessment yet. |
| `unclear` | Evidence is missing, conflicting or insufficient to determine the status. |
| `open` | A dated, credible source explicitly states that the question remains open. |
| `partial` | A weaker result, special case or subset of the requested parts is established. |
| `solved` | The full question has an answer under the original assumptions. |
| `disproved` | A counterexample refutes the full proposed claim. |

A failed search supports at most `unclear`. For a substantive status, cite the source and point to the theorem, counterexample or open-question passage. Check the definitions, domain, regularity, quantifiers and all subparts against the book. Flag preprints and disputed arguments in the finding. A paper mentioning the problem number alone establishes very little.

## Dating a resolution

For a complete solution or disproof, fill `review.first_resolution_year` only when the earliest public proof or counterexample is supported by the sources. Check earlier versions, references and the book’s comments. Leave it null if the date is uncertain. Cite the original work even when a later survey is clearer.

The index marks **Yes** for verified first resolutions after 2004, **No** for earlier ones and **Unclear** for 2004 or missing dates. It shows a dash for questions without a verified full resolution in the current review. A later republication or alternative proof does not move the date forward. Explain any same-year chronology in the finding.

## Parallel work

Assign disjoint problem IDs or year ranges. Keep search notes and attempts under [work/](work/README.md). When combining branches, merge the individual records first and regenerate the index once. If assessments differ, compare the cited statements and record the disagreement until it is resolved.
