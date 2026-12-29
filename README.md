# Arnold’s Problems

**[Browse the catalog](catalog/README.md) · [Downloadable HTML](catalog/catalog.html) · [CSV](catalog/catalog.csv) · [Unmatched references](catalog/LEADS.md)**

## First literature review · 29 December 2026

This is a partial catalog of *Arnold’s Problems*, edited by Vladimir I. Arnold. We identified entries through citations to the printed problem numbers. **76 entries have literature reviews. Another 33 numbers have leads** awaiting a closer match. Download the HTML and open it locally to search by author, subject, ID or keyword, filter by status and read the evidence for each assessment.

| What the sources report | Problem IDs |
| --- | ---: |
| Solution | 16 |
| Counterexample | 4 |
| Partial result | 42 |
| Explicitly described as open | 1 |
| Status or scope unclear | 13 |

The published book is reported to contain [861 problems](https://en.wikipedia.org/w/index.php?oldid=1353754513). We have not checked that total against the full English text. The reviews favor questions with searchable citations, so these proportions cannot estimate the fraction of the book that is solved. Partial results may have been superseded. An inconclusive search does not establish that a problem is open.

### Which results appeared after the book?

The [chronological table](catalog/README.md#resolutions-dated-after-2004) lists **11 IDs** for which we found a first public solution or disproof after 2004. The first column gives the earliest public argument located. The author links give journal publication dates. Claims of historical priority and correctness remain subject to review.

| First proof located | Problem | What changed |
| --- | --- | --- |
| 2008 | [1994-52](catalog/1994/1994-52.json) | [Binyamini, Novikov and Yakovenko (2010)](https://doi.org/10.1007/s00222-010-0244-0) gave an explicit uniform bound for zeros of Abelian integrals. Finiteness had been established earlier. |
| 2012 | [1994-49](catalog/1994/1994-49.json) | [Gignac (2014)](https://doi.org/10.4310/MRL.2014.v21.n4.a7) gave a counterexample to exponential growth bounds for local intersection multiplicities. |
| 2014 | [1988-13](catalog/1988/1988-13.json) | [Vassiliev (2015)](https://doi.org/10.1112/blms/bdv002) excluded algebraic cut volumes for all bounded smooth domains in even dimension. |
| 2017 | [1989-2](catalog/1989/1989-2.json) | [Berger (2021)](https://doi.org/10.4310/ACTA.2021.v227.n2.a1) proved arbitrarily fast periodic-point growth on a residual subset of an open set in higher dimensions. The quantifiers matter. |
| 2020 | [1970-14](catalog/1970/1970-14.json) | [Havens and Koytcheff (2021)](https://doi.org/10.1007/s10711-021-00633-y) described the topology of knot spaces in a solid torus, determining the requested fundamental groups. |

These five results have journal publications. A further six IDs have **provisional 2026 preprint results** covering [instability](catalog/1971/1971-4.json), [stable Newton degeneracy](catalog/1975/1975-3.json) (also [1976-8](catalog/1976/1976-8.json)), [space-filling surfaces](catalog/1988/1988-5.json), [convex cut volumes](catalog/1990/1990-27.json) and [fast dynamos](catalog/1994/1994-28.json). The two Newton entries cite one counterexample theorem.

Of the other nine resolved IDs, four have evidence predating 2004 and five have uncertain timing. Two of the latter, [1996-15](catalog/1996/1996-15.json) and [2002-16](catalog/2002/2002-16.json), share a de Sitter orbit result with an unpublished predecessor.

### Where to start

I would start with **[1983-4, checkerboard imbalance](catalog/1983/1983-4.json)**. A proposed arrangement can be checked independently using exact coordinates. The first useful milestone is a certified lower bound at a single even size, with a matching upper bound as the harder target. Keep straight lines, pseudolines and non-simple intersections distinct.

| Goal | Candidate | First check |
| --- | --- | --- |
| Explore a short range of possibilities | [2001-1, Hessian curves](catalog/2001/2001-1.json) | The sources place the maximum for a quintic between 9 and 11 compact ovals. Reproduce the nine-oval example and check for any more recent improvement before searching for ten. |
| Study a documented open question | [1986-7, planar meanders](catalog/1986/1986-7.json) | Compare exact small counts for pairs of noncrossing matchings with the published asymptotic conjecture. Numerical agreement leaves the asymptotic question open. |
| Check an existing candidate proof | [1996-21, flow reversibility](catalog/1996/1996-21.json) | Compare the original definition of a reverser with the explicit three-dimensional flow and the linked Lean theorem. The repository's proof checks have not been repeated here. |

### Sources and limitations

The baseline is the [2004 English edition](https://openlibrary.org/books/OL3314443M) from Springer and PHASIS. The [contents scan](https://d-nb.info/969603320/04#page=2) locates [The Problems](https://doi.org/10.1007/3-540-26866-9_1) on pp. 1–179, [Comments](https://doi.org/10.1007/3-540-26866-9_2) on pp. 181–636 and the contributor index starting on p. 637.

The full text was unavailable for this pass. All book assessments remain unchecked. Eighteen statement pages are reported by the cited sources, and the other page fields are blank. The statements are working summaries. Reviews describe the results in the cited literature, including preprints, without independently re-proving them. The next pass should reconcile numbers, hypotheses, all subparts and editorial comments directly with the printed edition.

We searched by printed number, topic and authors, then followed references in research papers, reviews and public proof repositories. See the [review guide](CONTRIBUTING.md) for the evidence rules and [work/](work/) for the structure of future proof attempts.

## Local checks

Run from the repository root with Python 3.11 or newer. The tools use the standard library and work offline.

```sh
python3 tools/catalog.py index
python3 tools/catalog.py check
python3 -m unittest discover -s tests
```

Update individual JSON records and regenerate the three views. The dated review above is a snapshot. Keep local copies of books and papers in the ignored `private/` directory.
