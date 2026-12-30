# Arnold’s Problems

The goal of this project is to build a complete solutions manual for V. I. Arnold’s *Arnold’s Problems*. This repository [catalogs all 772 numbered problems](catalog/README.md), tracks what the mathematical literature has established, and uses AI to develop candidate proofs and counterexamples.

## Research manuscripts

**13 manuscripts on 10 problems · [8 problems with Lean proofs](#results-checked-in-lean) · [2 partial results without certificates](#partial-results) · 30 December 2026**

**Which questions are settled?** For [1983-5](work/1983-5/plane.pdf), the sharp number of strict local maxima in the plane is $\lceil(d-1)^2/2\rceil$ for every positive degree except three, where it is one. The bound is attained even when all $(d-1)^2$ critical points must be real and simple. For [1997-3](work/1997-3/paper.pdf), a polynomial counterexample disproves the disk assertion.

Each row below identifies the question the proof answers. Some certificates cover only part of a numbered problem. All thirteen drafts await independent human review. The [catalog](#catalog-status) records the literature separately, and a certificate alone establishes no claim of priority.

Select a **title** for the PDF or a **problem number** for the book and literature record. The [research report](work/RESEARCH.md) describes the internal reviews and failed arguments. You can also [replay the Lean proofs](#checking-the-lean-certificates).

### Results checked in Lean

The **statement audit** compares the formal result with the printed question. Each **proof guide** gives definitions and reproduction commands.

| Problem | Manuscript (PDF) | What Lean proves | Outside the certificate |
| --- | --- | --- | --- |
| [1983-5](catalog/1983/README.md#problem-1983-5) | **[The sharp number of local maxima of a plane polynomial](work/1983-5/plane.pdf)** · [TeX](work/1983-5/plane.tex)<br>[Finite formulas in every dimension](work/1983-5/exact.pdf) · [TeX](work/1983-5/exact.tex) · [Examples](work/1983-5/experiments/25-traces.py) | **Closed formula in the plane.** For degrees 1 through 8 the maxima are 0, 1, 1, 5, 8, 13, 18 and 25. In every positive dimension, exact finite formulas cover unrestricted polynomials and three versions of the all-real condition.<br>[Proof guide](work/1983-5/lean/README.md) · [Lean theorem](work/1983-5/lean/PlaneAnswer.lean) · [Statement audit](work/1983-5/proofs/lean-audit.md) | The [earlier geometric draft](work/1983-5/paper.pdf) uses a different argument. Its higher-dimensional examples, including the bounds of 38 to 41 for quartics in four variables, await verification. The general formulas are too large to settle that example in practice.<br>[TeX](work/1983-5/paper.tex) · [Quartic checks](work/1983-5/proofs/00-fourteen.md) |
| [1983-4](catalog/1983/README.md#problem-1983-4) | **[An exact formula for checkerboard imbalance](work/1983-4/exact.pdf)**<br>[TeX](work/1983-4/exact.tex) · [Small cases](work/1983-4/proofs/23-hermite.md) | **Exact finite formula.** For every $n$ it gives the greatest checkerboard imbalance for $n$ distinct real affine lines and proves attainment. Parallel lines and multiple crossings are allowed.<br>[Proof guide](work/1983-4/lean/README.md) · [Lean](work/1983-4/lean/Certificate.lean) · [Statement audit](work/1983-4/proofs/lean-audit.md) | The formula is too large to evaluate at 36 lines. The [companion paper](work/1983-4/paper.pdf) reports values through 35 and bounds of 216 to 218 at 36.<br>[TeX](work/1983-4/paper.tex) · [32-line diagram](work/1983-4/arrangement.pdf) · [Checks](work/1983-4/proofs/00-cells.md) |
| [1997-3](catalog/1997/README.md#problem-1997-3) | **[A polynomial counterexample on the disk](work/1997-3/paper.pdf)**<br>[TeX](work/1997-3/paper.tex) · [Review](work/1997-3/proofs/00-verdict.md) | **Disk assertion disproved.** The boundary conditions and $d\alpha=\alpha\wedge\beta$ hold while $d\beta$ is nonzero everywhere. The form $\alpha$ has one interior zero, permitted by the question.<br>[Proof guide](work/1997-3/lean/README.md) · [Lean](work/1997-3/lean/Certificate.lean) · [Statement audit](work/1997-3/proofs/lean-audit.md) | Extension to other surfaces. |
| [1988-24](catalog/1988/README.md#problem-1988-24) | **[Matrix discriminants as sums of squares](work/1988-24/paper.pdf)**<br>[TeX](work/1988-24/paper.tex) · [Review](work/1988-24/proofs/00-verdict.md) | **Proposed square counts settled.** In size two the minimum numbers of squares are 2, 3 and 5 for real symmetric, complex Hermitian and quaternionic Hermitian matrices respectively. Every larger size needs at least 3, 5 and 9. This covers polynomial squares and power series at zero.<br>[Proof guide](work/1988-24/lean/README.md) · [Lean](work/1988-24/lean/Answer.lean) · [Statement audit](work/1988-24/proofs/lean-audit.md) | A general formula for the minimum in larger sizes and the manuscript’s proposed exact minima of 5, 7 and 13 in size three and 5 in real size four. |
| [1997-6](catalog/1997/README.md#problem-1997-6) | **[A single elliptic point on a parabolic oval](work/1997-6/paper.pdf)**<br>[TeX](work/1997-6/paper.tex) · [Review](work/1997-6/proofs/00-verdict.md) | **Both questions answered under the stated genericity conditions.** The boundary of a positive Hessian disk can have a single elliptic focus and no hyperbolic special points. This disproves the proposed inequality.<br>[Proof guide](work/1997-6/lean/README.md) · [Lean](work/1997-6/lean/Panov.lean) · [Statement audit](work/1997-6/proofs/lean-audit.md) | Excluding all other parabolic curves and prescribing lists of saddles, nodes and foci. |
| [1999-9](catalog/1999/README.md#problem-1999-9) | **[Representable integers below the conductor](work/1999-9/paper.pdf)**<br>[TeX](work/1999-9/paper.tex) · [Review](work/1999-9/proofs/00-verdict.md) | **Conjecture disproved.** For each fixed $n\ge3$, the fraction of representable integers below the conductor stays a positive distance above $1/n$ once all generators are sufficiently large and jointly coprime. Under uniform sampling of primitive tuples in expanding regions, the probability of being sufficiently close to $1/n$ tends to zero.<br>[Proof guide](work/1999-9/lean/README.md) · [Lean](work/1999-9/lean/Answer.lean) · [Statement audit](work/1999-9/proofs/lean-audit.md) | The proposed full limiting distribution and its endpoint behavior. |
| [2001-5](catalog/2001/README.md#problem-2001-5) | **[Critical points of trigonometric polynomials](work/2001-5/paper.pdf)**<br>[TeX](work/2001-5/paper.tex) · [Review](work/2001-5/proofs/00-verdict.md) | **Partial classification.** In degree $n+1$ for $n\ge1$, the two-critical-point region is homeomorphic to $S^1\times\mathbb R^{2n-1}$. Lean identifies its closure and boundary, a point shared by all boundaries, and infinitely many based loop classes in each nonmaximal region. In degree two it classifies both regions and the four cusps of the astroid.<br>[Proof guide](work/2001-5/lean/README.md) · [Lean](work/2001-5/lean/Answer.lean) · [Statement audit](work/2001-5/proofs/lean-audit.md) | The full classification of the other regions in higher degrees and the polyhedral model of how they meet. |
| [2002-8](catalog/2002/README.md#problem-2002-8) | **[Cycles of block permutations](work/2002-8/paper.pdf)**<br>[TeX](work/2002-8/paper.tex) · [Review](work/2002-8/proofs/00-verdict.md) | **Three reversed blocks settled.** For uniform positive lengths of a given total, the single-cycle probability tends to $6/\pi^2$. The equal-cycle-length probability tends to $6/\pi^2$ along primes and to 1 along factorials, so it has no limit.<br>[Proof guide](work/2002-8/lean/README.md) · [Lean](work/2002-8/lean/Certificate.lean) · [Statement audit](work/2002-8/proofs/lean-audit.md) | The cycle statistics for arbitrary block orders and explicit error rates. |

### Partial results

| Problem | Manuscript (PDF) | Progress and remaining question | Files |
| --- | --- | --- | --- |
| [2001-1](catalog/2001/README.md#problem-2001-1) | **[Ten Hessian ovals for a quintic](work/2001-1/paper.pdf)** | An explicit quintic has ten smooth, unnested Hessian ovals. Can a quintic attain eleven? | [TeX](work/2001-1/paper.tex) · [Checks](work/2001-1/proofs/00-ten.md) |
| [1970-6](catalog/1970/README.md#problem-1970-6) | **[Conjugate times for Euler flows on surfaces](work/1970-6/paper.pdf)** | The draft gives a counting law for smooth steady flows on closed oriented surfaces. The case of three equal-amplitude waves on the triangular torus remains unresolved. | [TeX](work/1970-6/paper.tex) · [Checks](work/1970-6/proofs/07-smoothbook.md) |

## Catalog status

**[Browse all 772 problems](catalog/README.md) · [Search offline](catalog/catalog.html) · [CSV](catalog/catalog.csv) · [Book and page guide](book/README.md)**

All 772 entries have a literature review. The counts below reflect the cited sources, independently of the project manuscripts.

| Solved | Disproved | Partial | Explicitly open | Unclear |
| ---: | ---: | ---: | ---: | ---: |
| 120 | 30 | 472 | 3 | 147 |

“Open” requires a dated source that explicitly says the problem remains open. “Unclear” means the evidence does not support a verdict. See the [status definitions](CONTRIBUTING.md#evidence-and-status).

The supplied English edition of *Arnold’s Problems* has **772 numbered entries in 42 year groups**, from the [rumpled dollar](catalog/1956/README.md#problem-1956-1) to [finite projective lines](catalog/2003/README.md#problem-2003-12). Each record gives a title, an original synopsis, topic tags and the printed page. The count keeps lettered parts together and retains separate IDs for repeated questions. It replaces the earlier secondary estimate of 861.

## Using the catalog

* **On GitHub**, select a year in the [index](catalog/README.md#all-entries), then a problem number. Each year has a readable guide with book notes, related problems, reviews and references. The JSON link opens the underlying record.
* **For search**, download the repository and open `catalog/catalog.html` locally. Search by number, topic, author or phrase. Filter by year, book assessment or literature status. Keep the `book` and `catalog` folders together for page links. GitHub’s file viewer may ignore the PDF page fragment.
* **For analysis**, use [catalog.csv](catalog/catalog.csv). It includes both printed and PDF viewer pages, separate review fields and source locators. The [location table](book/locations.csv) preserves every comment heading, including multiple comments on the same page.

## What the book reports

The scan contains **637 comment headings under 526 IDs**. Of these, 316 IDs have signed comments, with 59 contributors in the printed index. Many other notes point to a paper or to a related entry. The absence of a comment gives no information about whether the problem is open.

Each **Book** status records the assessment in the volume, including results mentioned in the statement. The **Literature** column reports a separate check of selected sources. An old open question can have a later solution. A partial result may have been superseded. Read the scope and dates before choosing a problem.

## Which questions were answered after publication?

The [chronological table](catalog/README.md#resolutions-dated-after-2004) separates published results and provisional preprints. It counts problem numbers, so one proof can appear more than once. The date is the earliest public proof or counterexample located when the evidence supports that attribution. We use 2004 for the English edition. The supplied printing bears a 2005 copyright date. See the [source guide](book/README.md) and [dating rules](CONTRIBUTING.md#dating-a-resolution).

| First public argument located | Problem | Result with a journal publication |
| --- | --- | --- |
| 2008 | [1980-1](catalog/1980/README.md#problem-1980-1) and [1994-52](catalog/1994/README.md#problem-1994-52) | [Binyamini, Novikov and Yakovenko](https://doi.org/10.1007/s00222-010-0244-0) gave an explicit uniform bound for isolated zeros of Abelian integrals. Uniform finiteness was already known. |
| 2012 | [1990-1](catalog/1990/README.md#problem-1990-1) and [1994-49](catalog/1994/README.md#problem-1994-49) | [Gignac](https://doi.org/10.4310/MRL.2014.v21.n4.a7) constructed iterated local intersection multiplicities that exceed an exponential bound. |
| 2014 | [1988-13](catalog/1988/README.md#problem-1988-13) | [Vassiliev](https://doi.org/10.1112/blms/bdv002) excluded algebraic cut volumes in even dimensions for bounded domains with smooth boundary, including nonconvex ones. |
| 2020 | [1970-14](catalog/1970/README.md#problem-1970-14) | [Havens and Koytcheff](https://doi.org/10.1007/s10711-021-00633-y) described the topology of knot spaces in a solid torus, including the fundamental groups. |

Eight IDs have dated 2026 preprint claims in the table. One claim about deciding stability covers [1976-31](catalog/1976/README.md#problem-1976-31) and [1994-37](catalog/1994/README.md#problem-1994-37). A separate instability result covers [1971-4](catalog/1971/README.md#problem-1971-4) and [1976-29](catalog/1976/README.md#problem-1976-29). The other four concern [stable Newton nondegeneracy](catalog/1976/README.md#problem-1976-8), [space-filling surfaces](catalog/1988/README.md#problem-1988-5), [convex cut volumes](catalog/1990/README.md#problem-1990-27) and [fast dynamos](catalog/1994/README.md#problem-1994-28).

A result with only a “known by” date stays outside that table. For example, the [diffusion reviews](catalog/1994/README.md#problem-1994-33) distinguish connected and disconnected level sets and discuss a provisional 2026 manuscript.

## Reviewing the work

For a short argument, start with the [two-page disk counterexample](work/1997-3/paper.pdf) and [check the boundary condition](work/1997-3/proofs/00-verdict.md). For a computational example, compare the [quintic construction](work/2001-1/proofs/00-ten.md) with the independent [projection](work/2001-1/experiments/06-ten.py) and [subdivision](work/2001-1/experiments/09-ten.py) checks.

Other questions worth checking include the [counting conventions for meanders](catalog/1986/README.md#problem-1986-7) and the [formal statement about flow reversibility](catalog/1996/README.md#problem-1996-21). See the [literature leads](catalog/LEADS.md), [review guide](CONTRIBUTING.md), [research notes guide](work/README.md) and [project handoff](HANDOFF.md).

## Checking the Lean certificates

All eight projects use Lean and mathlib 4.37.1. Each proof passed Lean’s kernel and five additional checkers locally. A [second review](work/RESEARCH.md#what-the-certificates-establish) checked the scope of the results and replayed all eight proof exports. GitHub Actions runs the catalog checks and Python tests.

To reproduce the [disk counterexample](work/1997-3/lean/README.md), install Elan and run the following from the repository root. The first run downloads the pinned dependencies.

```sh
cd work/1997-3/lean
MATHLIB_NO_CACHE_ON_UPDATE=1 lake exe cache get Certificate.lean Mathlib.Tactic.NormNum
./verify.sh
```

The script builds the proof, checks its axioms and replays the exported proof in an empty Lean environment. Run `./verify.sh --all` to include the five additional checkers. Each proof guide above gives the initial download command for that project.

## Local checks

Run from the repository root with Python 3.11 or newer. The tools use the standard library and work offline.

```sh
python3 tools/catalog.py index
python3 tools/catalog.py check
python3 -m unittest discover -s tests
```

Edit the JSON records, then regenerate the index, year guides, HTML and CSV together. See [rebuilding the manuscripts](work/RESEARCH.md#reproducing-the-work) for the LaTeX workflow. Keep downloaded papers, OCR files and local proof exports under the ignored `private/` directory.

## Citing this project

The proposed solutions in these manuscripts were generated entirely by AI. I certainly make no claim to their authorship!

However, if it would be useful for you to have a citation for this project or the repository, please use the reference below. 🙂

> Beltran-Velez, Nicolas (maintainer). 2026. *Arnold’s Problems* [Research repository]. GitHub. [github.com/velezbeltran/arnolds-problems](https://github.com/velezbeltran/arnolds-problems)

<details>
<summary>BibTeX</summary>

```bibtex
@misc{arnoldsproblems2026,
  title        = {{Arnold's Problems}},
  year         = {2026},
  howpublished = {GitHub research repository},
  note         = {Maintained by Nicolas Beltran-Velez},
  url          = {https://github.com/velezbeltran/arnolds-problems}
}
```

</details>
