# [2002-8](../../../catalog/2002/2002-8.json) · Checking the fixed-total laws

**29 December 2026 UTC · Candidate answer for uniform ordered compositions.** I checked version `d13fa939fb6af1b676973d5ae091045b314e0d8f4ce3d0728ce59e1108a43e02` of [the manuscript](../paper.tex). The numerical question concerns permutations conjugate to a rotation, and the subset consisting of just one cycle. For general orders the paper studies sorted cycle lengths divided by the total size, with a separate analysis of exact equalities. These conventions are consistent with the examples on [printed pp. 144 and 626](../../../book/arnolds-problems.pdf#page=159).

## What survives the checks

* With three reversed blocks, $C_n=\sigma_{-2}(n)/\zeta(2)+O(\log^2(2n)/n)$, while $T_n=1/\zeta(2)+O(\log(2n)/n)$. The first expression tends to $6/\pi^2$ along primes and to one along factorials. The fixed-total transitive limit and ingredients of the cyclic calculation occur in earlier work. The book’s 22 out of 45 at eleven checks directly.
* For an irreducible pattern of inversion rank at least four, the proposed law for the row count and normalized rows is determined along each sequence of totals stabilizing modulo every fixed integer. The same paper handles rank two and the combination of irreducible pieces. With singleton pieces some mass can disappear in the coordinatewise limit. For pure rotations the additional totient parameter can matter.
* Four reversed blocks give different transitive limits according to parity even on totals $p,2p$ with $p$ tending to infinity through odd primes. The paper's factor $40/\pi^4$ is the one-cylinder proportion $4/9$ divided by $\zeta(4)$. The [lecture's slide 25](https://webusers.imj-prg.fr/~anton.zorich/Lectures2026/2026_M2_11.pdf#page=38) gives the cumulative proportion. It alone would be insufficient for the prediction at individual totals.

## Where a proof might fail

1. **Normalization and sampling.** A composition counts once even if an adjacent pair of blocks is artificially subdivided. For three reversed blocks, inducing the finite rotation gives $g=\gcd(a+b,b+c)$ cycles, with lengths differing by at most one. Exact equality needs $g\mid n$. Merely taking the limit of the shape would miss that condition.
2. **Short rows and exact coincidences.** In the fixed-size band argument the seam carries length one. Each choice of the remaining twists overcounts by at most the stated product of circumferences. In the second width estimate the selected $S$ is the sum of widths on a circuit, so $tS\le n$ because all its cycle lengths exceed or equal the minimum $t$. The potential differences lift modulo $d$ by using identical representatives on all heads out of each tail. Together these points justify detecting a rectangular atom by the state and a separate divisibility check. I also checked [the direct continuity argument](15-permutation-audit.md).
3. **Full-dimensional input.** Unique ergodicity applies at almost every limiting length. A repeating limiting trajectory would give a nonnegative visit vector in the kernel orthogonal to a strictly positive height vector. This excludes atoms at cuts even when taking a sequence of different cycles. In the marked-stratum proof the [Avila–Gouëzel–Yoccoz setup, §2.2 and Theorem 2.8](https://arxiv.org/pdf/math/0511614#page=5) allows multiplicity-one marks. The finite cover needs its own ergodicity argument. The two Lipschitz estimates along transverse period directions give the continuous representative, and the finite set of values then suffices by connectedness. [The separate geometric audit](02-geometric.md) addresses cusp mass and width tails. The uniform lattice bound $O(A^{k-1})$ for one prescribed saddle-connection vector survives a unimodular change of direction before counting.
4. **Transfer to one total.** I checked the scale selection against [Viana, Theorems 4.1 and 4.13 and equations (5.18)–(5.20)](https://w3.impa.br/~viana/out/ietf.pdf#page=171). The probability used to bound the waiting time lives on the finite suspension. The initial age distribution need only be absolutely continuous. The bounds $n^{1/r}\ll R\ll n^{1/3}$ can both be strict for $r=4$. The inverse histories branch at most $4k$ times because an ambiguity can only occur before a particular monotone coordinate grows past one. In the joint incidence count the product of the exact terms has weight $\Delta$ when compatible. The mixed terms have weight $\gcd(\Delta,Q)$. The exceptional-plane estimate makes their discrepancy summable when $r\ge4$. A single congruence or a real slab on its own would miss a necessary factor. See [the independent arithmetic audit](14-bilinear-audit.md).
5. **Arithmetic.** A transitive word compressed past a tie can be expanded with a zero coordinate. The surviving generators act there by the principal submatrix, which preserves the binary support argument. In the odd-prime computation, clearing a second neighbor excludes at most one nonzero choice, so the reduction works even at three. The fixed-count formula requires the powers of two and all prime powers dividing that count to be visible first. Predictions are taken at fixed factorial modulus before passing to its limit.
6. **Scope.** Arbitrary integer tests that change with the total need not follow from weak convergence of the normalized rows. In particular no error rate is established for the higher-rank transfer. The separate proposed endpoint and mixed-sum refinements are outside this review. No assertion of priority or external certification is made.

## Direct permutation census

The [independent C++17 program](../experiments/00-reversals.cpp) constructs the site map on every positive composition in its specified ranges and walks all its cycles. It does not induce an exchange or use a limiting formula to determine the counts. From the repository root, build into a temporary directory. The default run checks all reversals on three through seven blocks with total at most 21. The longer run adds selected larger totals.

~~~sh
out=$(mktemp -d)
c++ -O3 -std=c++17 work/2002-8/experiments/00-reversals.cpp -o "$out/reversals"
"$out/reversals" --long
~~~

A search cannot establish convergence. Here it can refute incorrect finite identities, particularly the mistaken assertion that every cyclic permutation is a dilation of a transitive one.

The run completed over **286,515,782 compositions** at 112 choices of block count and total. Selected exact counts follow. The last column is included in the preceding column.

| Blocks | Total | Compositions | Transitive | Cyclic | Cyclic outside dilations |
| ---: | ---: | ---: | ---: | ---: | ---: |
| 3 | 11 | 45 | 22 | 22 | 0 |
| 4 | 239 | 2,218,636 | 723,626 | 723,626 | 0 |
| 4 | 240 | 2,246,839 | 1,064,652 | 1,270,181 | 8,079 |
| 4 | 241 | 2,275,280 | 743,000 | 743,000 | 0 |
| 4 | 480 | 18,202,479 | 8,656,472 | 10,340,077 | 32,463 |
| 5 | 120 | 7,940,751 | 2,293,134 | 2,523,916 | 76,496 |
| 6 | 90 | 41,507,642 | 6,013,774 | 6,251,944 | 179,862 |

The composition count was checked against the binomial coefficient in each case. The parity, finite gcd, length and dilation tests returned no discrepancies. The run used the direct site map throughout.

## Decision and versions

The [first independent reader](04-integrated.md) and [second independent reader](19-integrated.md) reviewed the integrated paper at the hash above. I found no unresolved gap in the two numerical answers or the normalized subsequential laws under the specified model. The first reader requested an explicit explanation of the seam and marked cylinders. I compared the revised [source](../paper.tex) with the frozen version. It explains the nonseam chains as saddle connections, identifies what happens at the marked ends of the chord, and specifies continuous row tests in the global counting argument. The revised source has SHA-256 `7c5b855615372967f394f2c90b93113eda11a3cb5347caaaec6db1dd3527bdb7`. It compiled to 33 pages without unresolved references.

This is sufficient to move the team to the next question. The broad geometric and arithmetic transfer in sections 9–12 deserves independent expert scrutiny. No formal verification or external referee report is implied.
