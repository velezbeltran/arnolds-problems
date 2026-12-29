# Project handoff · Arnold’s Problems

**Start with the [catalog](catalog/README.md), [review guide](CONTRIBUTING.md) and [source edition](book/README.md).** The next milestone is to check the remaining literature leads against the printed questions. Save proof attempts for a later phase after choosing a verified target.

## What is on GitHub

The [catalog checkpoint](https://github.com/velezbeltran/arnolds-problems/commit/15ca317103eea2dd5e6ea2402d7a0e8da8b94e42) passed [GitHub Actions](https://github.com/velezbeltran/arnolds-problems/actions/runs/52431760114). These numbers describe that checkpoint. Use the current JSON records to plan new assignments.

| Measure | At the checkpoint |
| --- | --- |
| Printed inventory | 772 problem IDs in 42 year groups, 1956–2003. Lettered parts stay together. Repeated questions keep their separate IDs. |
| Commentary | 636 comment headings for 526 IDs. Several headings may share a page. The author index lists 59 contributors. |
| Book assessments | 423 recorded, 349 unchecked. Among the unchecked, 119 have a comment heading. Some are bibliographies or pointers. |
| Separate literature reviews | 98 recorded, 674 unchecked. Reviews report 18 solutions, 5 disproofs, 67 partial results, 1 explicitly open question and 7 unclear outcomes. |
| [First public resolutions dated after 2004](catalog/README.md#resolutions-dated-after-2004) | 11 IDs. Five have journal publications and six have provisional preprint claims. One argument can cover multiple IDs. |

**Coverage is complete at the level of numbered entries.** The summaries were prepared with OCR assistance. Check the scan before relying on a formula, a quantifier, a diagram or a claim of resolution. The literature review is selective, and the project has not independently certified the proofs. An unchecked entry gives no evidence about whether a problem is open.

## Next assignments

The [leads table](catalog/LEADS.md) maps 33 IDs to candidate references. Fourteen still need a review at the checkpoint. Research in progress at the session boundary produced no merged review for the IDs below. A fresh clone contains the inputs needed to resume.

| Suggested batch | IDs | What to check |
| --- | --- | --- |
| A · First local assignment | [1973-23](catalog/1973/README.md#problem-1973-23), [1994-21](catalog/1994/README.md#problem-1994-21) | Distinguish helicity on the three-sphere, results on the solid torus and realization of Legendrian lifts. Verify the earlier solution credited in the second comment. |
| B · Algebraic superposition | 1972-27, 1976-34, 1979-10, 1980-10, 1985-18 | Compare the precise functions, composition restrictions and Hodge-theoretic questions against the grouped citations. |
| C · Continued fractions | 1991-11, 1993-11, 1993-33, 2000-12 | Separate periodicity, sampling laws and realization of marked tori. Check the cited edition. |
| D · Asymptotics | 1990-9 | Match Berry’s error-function transition to a precise theorem and hypotheses. |
| E · Mathematical analogies | 1997-9, 1998-15 | Compare the proposed triples and competing quaternionic determinants with the scope of each question. |

These are proposed assignments. Before starting, check the current records and open branches or pull requests for overlapping work. Skip any ID already being handled. After A–E, prioritize questions explicitly open in the book with no separate review, then check the provisional resolution claims and their dates. [1983-4](catalog/1983/README.md#problem-1983-4) and [2001-1](catalog/2001/README.md#problem-2001-1) are candidates for a later proof project, subject to a fresh search.

## How local and cloud agents work together

GitHub is the shared record. Each machine has its own files and credentials. Local scratch files, unstaged changes and conversations do not follow a clone. The checked-in PDF is the owner’s copy for this **private** repository. Keep it and the repository history private. Keep working OCR, downloaded articles and raw search output in the ignored `private/` directory.

1. **Coordinator** assigns disjoint IDs and records the base commit and owner for each batch. A practical branch name is `review/1973-23-1994-21`. Use one clean branch or worktree per writer. The number of available workers depends on the session.
2. **Reviewer** reads [AGENTS.md](AGENTS.md), checks the exact statement and all subparts, and follows the commentary to primary sources. Edit `catalog/YYYY/YYYY-N.json`. Use [work/ID/literature.md](work/README.md) for substantive search notes when useful. Update the status text in the relevant row of [LEADS.md](catalog/LEADS.md) if it changes.
3. **Independent checker** compares the cited theorem and definitions to the scan. Identify missing cases, the earliest supported public date and the evidence type. Return disagreements explicitly. An experiment, a citation to a problem number or an unverified proof is insufficient to establish a solution.
4. **Integrator** combines the reviewed records. When workers share a checkout, only the integrator regenerates the shared files. On separate branches each proposed change should pass the checks below. If generated views conflict, merge the underlying JSON and manual notes first, then regenerate the views from the combined data.
5. **Return** the branch or patch, base commit, changed IDs, evidence and locators, unresolved cases, review date, checks run and the next action. Use a pull request for review when publishing is authorized. Check the Actions result before merging.

### Evidence rules

Keep `book.status` independent of `review.status`. The former describes what the volume reports. The latter describes the specific literature checked as of a UTC date. Require an explicit dated source for `open`. Use `partial` for a narrower theorem and `unclear` for insufficient or conflicting evidence. Preserve `unchecked` when no review has been done.

Use `first_resolution_year` only with evidence for the earliest public solution or counterexample. If a result was known by a year but precedence is uncertain, use `known_by_year` instead. Leave both unset for incomplete results. The comparison year is 2004, even though this printing bears a 2005 copyright. Same-year results have uncertain order. Distinguish provisional preprints from published papers.

### File map and checks

* [book/locations.csv](book/locations.csv) records the independent page inventory. In the 653-page scan, add 15 to a printed statement page and 14 to a comment page. Printed p. 180 is absent.
* Individual JSON records contain the editable summaries and evidence. Keep related links reciprocal. The [HTML template](templates/catalog.html) and [generator](tools/catalog.py) produce the index, 42 year guides, offline HTML and CSV. Edit the records or templates at the source.
* Python 3.11 or newer is sufficient for the offline checks. Run these from the repository root after edits.

```sh
python3 tools/catalog.py index
python3 tools/catalog.py check
python3 -m unittest discover -s tests
git diff --check
git status --short
```

The checks cover file identity, dates, citation fields, the scan checksum, statement and comment locations, reciprocal links and generated views. They do not verify the mathematical correctness of a review. The [Actions workflow](.github/workflows/check.yml) runs the catalog check and tests on pushes and pull requests.

To refresh the counts and list the remaining lead IDs from the current checkout, run the following in a POSIX shell.

```sh
python3 - <<'PY'
from collections import Counter
from tools.catalog import ROOT, read_records

rows = read_records(ROOT / "catalog")
leads = (ROOT / "catalog/LEADS.md").read_text(encoding="utf-8")
for field in ("book", "review"):
    print(field, Counter(r[field]["status"] for r in rows))
pending = [r["id"] for r in rows if r["review"]["status"] == "unchecked"
           and f'[{r["id"]}](' in leads]
print("Pending leads", len(pending), *pending)
PY
```
