# [1983-4](../../../catalog/1983/1983-4.json) · Even-size records and an independent check

**Evidence audit and exact lower-bound certificates, 2026-12-29 UTC.** Maximize the absolute checkerboard imbalance for \(n\) distinct real affine lines. The English statement on p. 50 imposes neither general position nor a restriction on directions. Tabachnikov on p. 423 cites Chekanov's 1986 asymptotic work. I checked both pages. The certificates below verify realizations for specific sizes, with no general construction claimed. A remaining challenge is attaining or improving the ceiling beyond the ranges certified in the team draft.

## How to read the earlier tables

S. Belëv, R. Parpalak and D. Utkin, [Задача Арнольда](https://parpalak.com/download/arnold.pdf), 12 October 2012, p. 10 and §3.5 (11), distinguish the optimization over wiring diagrams from realization by straight lines. The parameter \(k\) denotes the number of parallel pairs after excluding larger parallel classes. In §8.1 pp. 34–39 the numerical **upper bound precedes the reported score**. Per pp. 34, 40–41 a plus sign can indicate exhaustive search, matching a bound, or deduction from another case. They report complete even-size values through 26. The column below uses the highest plus-marked score for each available even size. At 28 and above it need not be the wiring maximum. The last column concerns only the independent script accompanying this note, so blanks make no assertion about constructions elsewhere.

| \(n\) | Even ceiling \(U\) | Reported score | \(k\) at that score with + | Table page | Straight witness checked here |
|---:|---:|---:|:---|---:|:---|
|2|separate|1|1|34|parallel lines|
|4|2|2|1|34|integer search|
|6|5|5|1, 3|34|integer search, 3|
|8|10|10|3|34|subset of 14|
|10|16|16|2|34|Fig. 35, p. 44|
|12|24|23|4|34|Fig. 37, p. 45|
|14|32|32|4, 6|35|Fig. 39, p. 46, 6|
|16|43|43|4|35|Fig. 41, p. 47|
|18|54|54|4, 6|35|Fig. 43, p. 48, 6|
|20|67|67|6|35|Fig. 45, p. 50|
|22|81|81|5, 7|35|—|
|24|97|97|6|36|Fig. 48, p. 53|
|26|113|113|7, 9|36|—|
|28|132|131|8|36|—|
|30|151|149|11, 15|37|—|
|32|172|170|7, 11, 15|37|—|
|34|194|192|16|37|—|
|38|242|240|18|38|—|
|40|269|266|19|38|—|

There is no even table for 36 or 42 in these pages. The report's §8.2 p. 40 appears to misprint \(A(12,3)=19\). Page 34 gives 22 there, consistent with the parity of \(1+12\cdot13/2-3\). The text says reaching 19 uses three defects, but (24) gives three defects at 22. Section 6.5 pp. 27–28 already describes an even family \(n=2^t\), \(k=n/2-1\), with a sketch using circle tangents and radii. Its authors explicitly distinguish zero defect from optimality. For comparison the newer [Parpalak–Utkin enumeration](https://arxiv.org/pdf/2607.29236v1), pp. 1–2, limits its search to odd sizes and omits stretchability. Their [straight-line paper](https://arxiv.org/pdf/2604.22035v1), abstract and §§4–5, concerns triangle maxima for the odd series \(18\cdot 2^t+1\). Triangle counts alone cannot be substituted for even checkerboard scores.

## Upper-bound scope

Write \(C=\binom n2\). For simple finite crossings and \(k\) parallel pairs, the real-valued relaxation of (23) p. 17 gives \(3\Delta\le C+n-3-k\). The combined argument in §8.2 p. 40 and Theorems 7–9 pp. 13–15 gives the other relaxed bound \(3\Delta\le C-3+3k\). Weighting the first by \(3/4\) gives, with integer rounding,
\[
 U=\lfloor n(2n+1)/12\rfloor-1 \qquad(n\ge4\text{ even}).
\]
The combined estimate is prior work. The 2012 authors explicitly consider multiple crossings and larger parallel classes in Theorems 1–2 pp. 4–6. They propose perturbations preserving parallelism when necessary. Theorem 2 leaves extension of its three-parallel example to the reader. Also the proof of Theorem 7 appears to presume one can bracket another commuting generator. A bracketed middle swap at \(n=4\) has no disjoint new swap, so an argument that keeps the existing brackets fixed needs justification. These observations concern proof scope and do not refute the extremal inequalities.

I checked the [team draft](../paper.tex) by counting sides without those reductions. A finite vertex of multiplicity \(m\) incurs loss \(\binom m2+m-3\) in both threefold bounds by inserting \(m\) edges and \(m-1\) in the face sum. At infinity, an \(s\)-fold direction incurs \(\binom s2\) in the affine inequality, and contributes at most \(3\mathbf1_{2\mid s}-(\binom s2+s-3)\) to the projective one for \(s\ge2\). Indeed each infinity arc splits its face once by convexity of the pointed-cone section. The sum of adjacent sign averages equals the signed number of arcs. Weighting as above costs at least three whenever any multiplicity is at least three, exceeding the loss from rounding. Pencils are separate. This verifies the unrestricted ceiling independently of any stretchability inference.

For \(n=12\) equality requires a simple projective arrangement with all majority faces triangular. Taking any one line as infinity would give a perfect diagram at eleven, excluded by [Parpalak–Utkin](https://arxiv.org/pdf/2607.29236v1), Theorem 4.10 p. 13 and Table 1 p. 32. I also tested the draft's recurrence without commuting disjoint swaps. Start from the identity, with one bit zero per interior even rank and a flag for whether rank one has been used. An increasing even swap requires its bit zero and sets it. An increasing odd swap requires all neighboring bits set and clears them, allowing rank one at most once. At reversal demand all bits and the flag set. These necessary conditions express exactly one extra vertex between successive endpoints at each black gap and no extra vertices at its outer ends. A memoized Python enumeration for \(n=3,5,9,11\) gave respectively \(1,16,1161187674624,0\) paths and \(4,26,4937,132196\) states. The word order counts here need not equal the draft's reduced counts. The zero at eleven agrees.

## Reproducible straight witnesses

Run `python3 work/1983-4/experiments/04-even.py`. The script uses only exact integer operations. For the seven cited figures I rendered the PDF and extracted polygon edges with Poppler. At interior vertices I followed opposite edges in cyclic order, paired nearly parallel directions and rounded unit normals and offsets at common scales of 10, 100 or 1000. The result gives fresh rational representatives of the reported scores. These are not claimed to recover the authors' original coordinates. I found the examples at four and six by bounded integer search and eight by subset search in the fourteen-line example. The script contains every coefficient needed for verification.

For \(ax+by=c\) with \(b>0\), sweep vertically from left to right, assigning positive sign below every line at the bottom. The initial gaps contribute one in total for even \(n\). Each nonparallel pair gives one additional region to the right of its ordinary crossing. The new gap has one more lower line than the number strictly below the vertex. Its sign is thus positive precisely for an odd number strictly below. Equal crossing abscissas involve disjoint swaps as all triples are checked. The determinant test obtains all signs without dividing and rejects repeated lines and finite triple points. The output verifies each reported difference and the selected parallel-pair count in the last column. This proves existence without relying on precision in the images or on a positive wiring search.

## Additional independent checks

I applied the same determinant sweep to the eight witnesses then available in [05-count.py](../experiments/05-count.py), using the conversion \((a,b)\mapsto(-a,1,b)\) for \(y=ax+b\). There were no repeated lines or finite triple crossings. The resulting \((n,k,\Delta)\) were \((12,4,23),(22,5,81),(26,7,113),(28,7,132),(30,7,151),(34,8,194),(42,10,296),(46,11,355)\). In particular the 28-line certificate improves on the 2012 page 36 report. I supplied the [compressed 27-line enumeration](https://raw.githubusercontent.com/parpalak/pseudoline-algorithms/master/data/exhaustive/27.uniq-p.txt.zst) used in that search. Its decompressed SHA-256 is \(\texttt{165ff721249b06b2d941cbb6ebd1598810861a75785a25de42d94dde2c498a1b}\). The coordinates alone suffice for the check.
