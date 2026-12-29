# Arnold’s Problems

**[Project handoff](HANDOFF.md) · [Browse all 772 problems](catalog/README.md) · [Search offline](catalog/catalog.html) · [CSV](catalog/catalog.csv) · [Book and page guide](book/README.md)**

The supplied English edition of *Arnold’s Problems* has **772 numbered entries in 42 year groups**, from the [rumpled dollar](catalog/1956/README.md#problem-1956-1) to [finite projective lines](catalog/2003/README.md#problem-2003-12). Each record gives a title, an original synopsis, topic tags and the printed page. The count keeps lettered parts together and retains separate IDs for repeated questions. It replaces the earlier secondary estimate of 861.

## Using the catalog

* **On GitHub**, select a year in the [index](catalog/README.md#all-entries), then a problem number. Each year has a readable guide with book notes, related problems, reviews and references. The JSON link opens the underlying record.
* **For search**, download this private repository and open `catalog/catalog.html` locally. Search by number, topic, author or phrase. Filter by year, book assessment or literature status. Keep the `book` and `catalog` folders together for page links. GitHub’s file viewer may ignore the PDF page fragment.
* **For analysis**, use [catalog.csv](catalog/catalog.csv). It includes both printed and PDF viewer pages, separate review fields and source locators. The [location table](book/locations.csv) preserves every comment heading, including multiple comments on the same page.

## What the book reports

The scan contains **636 comment headings under 526 IDs**. Of these, 316 IDs have signed comments, with 59 contributors in the printed index. Many other notes point to a paper or to a related entry. The absence of a comment gives no information about whether the problem is open.

Each **Book** status records the assessment in the volume, including results mentioned in the statement. The **Literature** column reports a separate check of selected sources. An old open question can have a later solution. A partial result may have been superseded. Read the scope and dates before choosing a problem.

## Which questions were answered after publication?

The [chronological table](catalog/README.md#resolutions-dated-after-2004) separates published results and provisional preprints. It counts problem numbers, so one proof can appear more than once. The date is the earliest public proof or counterexample located when the evidence supports that attribution. We use 2004 for the English edition. The supplied printing bears a 2005 copyright date. See the [source guide](book/README.md) and [dating rules](CONTRIBUTING.md#dating-a-resolution).

| First public argument located | Problem | Result with a journal publication |
| --- | --- | --- |
| 2008 | [1980-1](catalog/1980/README.md#problem-1980-1) and [1994-52](catalog/1994/README.md#problem-1994-52) | [Binyamini, Novikov and Yakovenko](https://doi.org/10.1007/s00222-010-0244-0) gave an explicit uniform bound for isolated zeros of Abelian integrals. Uniform finiteness was already known. |
| 2012 | [1994-49](catalog/1994/README.md#problem-1994-49) | [Gignac](https://doi.org/10.4310/MRL.2014.v21.n4.a7) constructed iterated local intersection multiplicities that exceed an exponential bound. |
| 2014 | [1988-13](catalog/1988/README.md#problem-1988-13) | [Vassiliev](https://doi.org/10.1112/blms/bdv002) excluded algebraic cut volumes in even dimensions for bounded domains with smooth boundary, including nonconvex ones. |
| 2020 | [1970-14](catalog/1970/README.md#problem-1970-14) | [Havens and Koytcheff](https://doi.org/10.1007/s10711-021-00633-y) described the topology of knot spaces in a solid torus, including the fundamental groups. |

Six IDs have dated 2026 preprint claims in the table. The same instability result covers [1971-4](catalog/1971/README.md#problem-1971-4) and [1976-29](catalog/1976/README.md#problem-1976-29). The other four concern [stable Newton nondegeneracy](catalog/1976/README.md#problem-1976-8), [space-filling surfaces](catalog/1988/README.md#problem-1988-5), [convex cut volumes](catalog/1990/README.md#problem-1990-27) and [fast dynamos](catalog/1994/README.md#problem-1994-28). A result with only a “known by” date stays outside that table. For example, the [diffusion reviews](catalog/1994/README.md#problem-1994-33) distinguish connected and disconnected level sets and discuss a provisional 2026 manuscript.

## Where to start

I would start with **[1983-4, checkerboard imbalance](catalog/1983/README.md#problem-1983-4)**. For a fixed even number of lines, an arrangement with rational coordinates gives a checkable lower bound. A matching upper bound is a separate goal. Keep straight lines, pseudolines and multiple intersections distinct.

| Direction | Candidate | First check |
| --- | --- | --- |
| A concrete construction | [2001-1, Hessian curves](catalog/2001/README.md#problem-2001-1) | The cited bounds leave 9 to 11 compact ovals for smooth Hessian curves of quintic polynomials. Verify the nine-oval construction and check for more recent improvements before searching for ten. |
| An asymptotic question | [1986-7, meanders](catalog/1986/README.md#problem-1986-7) | Reconcile the bridge-count conventions and compare small exact counts with the published asymptotic conjecture. |
| An independent proof check | [1996-21, flow reversibility](catalog/1996/README.md#problem-1996-21) | Compare the proposed example and Lean statement with both parts of the printed question. The formal proof has yet to be replayed here. |

These are research priorities. The catalog summarizes reported results without independently certifying proofs. Each proposed project needs an updated search before proof work. See the [literature leads](catalog/LEADS.md), [review guide](CONTRIBUTING.md) and [research notes guide](work/README.md).

## Local checks

Run from the repository root with Python 3.11 or newer. The tools use the standard library and work offline.

```sh
python3 tools/catalog.py index
python3 tools/catalog.py check
python3 -m unittest discover -s tests
```

Edit the JSON records, then regenerate the index, year guides, HTML and CSV together. The supplied PDF belongs to this private repository. Keep other papers and OCR working files under the ignored `private/` directory.
