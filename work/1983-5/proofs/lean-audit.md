# [1983-5](../../../catalog/1983/1983-5.json) · Statement and proof audit

30 December 2026. Internal AI review of the [planar formula](../plane.pdf), [finite formulas](../exact.pdf) and [Lean statements](../lean/Maxima.lean). See also the [question and encoding audit](24-scope.md) and [geometric manuscript](../paper.pdf).

## What is decided?

The [location record](../../../book/locations.csv) points to the [English question on p. 50](../../../book/arnolds-problems.pdf#page=65) and [S. V. Chmutov’s comment on p. 423](../../../book/arnolds-problems.pdf#page=437). The theorem treats every positive dimension and exact positive total degree. It counts points of **strict local maximum** on real affine space. Heights may differ. The weak interpretation can have infinitely many maxima even in degree two. Asking for a largest number of global maximizers would impose an additional comparison with every point of the space.

In general dimensions each formula gives an exact finite integer calculation with no remaining search over real polynomials. Neither formula is a practical numerical method for general inputs. Effective elimination over the reals is classical, as discussed in [Basu’s survey, §2](https://arxiv.org/abs/1409.1534). The claim here concerns the particular arithmetic constructions, their extremal interpretation and their formal verification. We have no priority finding.

## The plane theorem

The [closed formula](../plane.pdf) applies to every positive degree in two variables. The main statements in [PlaneAnswer.lean](../lean/PlaneAnswer.lean) are in the namespace `Arnold1983_5.Plane`.

* **Upper bound.** `bound` quantifies over every real plane polynomial. It uses the actual total degree and the cardinality of the set of strict local maxima. The finite-list argument in [PlaneUpper.lean](../lean/PlaneUpper.lean) regularizes any selected maxima before evaluating the determinant. It allows degenerate maxima and critical curves elsewhere.
* **Attainment.** `closed_form` is an `IsGreatest` statement for each of the four modes. The counts are $\lceil(d-1)^2/2\rceil$ except at $d=3$, where the answer is one. This gives zero for degree one. For cubics the restriction to a line rules out two strict maxima. For $d\ge4$ the formula strictly exceeds the upper bound for every smaller degree, so the examples attain the specified degree.
* **Reality and simplicity.** For $d\ge2$, `simultaneous` supplies one polynomial meeting both `allSimple` and `noNonreal`. The simple real list is injective and exhaustive, and no complex affine gradient zero can lie outside it. These extra hypotheses give the same extremal count. The argument does not identify the underlying classes of polynomials.
* **Coverage of all degrees.** The [even construction](../lean/PlaneTileEven.lean) begins at four. The [first odd construction](../lean/PlaneFirst.lean) begins at five and the [second](../lean/PlaneLast.lean) at seven. The latter includes the case where no further pairs follow the [three-way join](../lean/PlaneSectors.lean). The [lifting theorem](../lean/PlaneSeparate.lean) separates distinct scales and distinct points on the same face. Counts are taken on a single polynomial at one common value of the small parameter.
* **Separate checks.** [PlaneAttain.lean](../lean/PlaneAttain.lean) also proves the values through degree five using explicit polynomials. The all-degree construction needs neither the quartic table nor the quintic box calculations. The latter use integer bounds checked in the kernel.

This proof settles the planar count under the strict local interpretation. It leaves the original geometric argument, the classification of leading forms and the higher-dimensional numerical examples to separate review. No independent human review or literature priority finding is implied.

## Checks against weaker statements

* **The number of maxima is well defined.** `Nat.card` would return zero on an infinite set. [BoundSharp.lean](../lean/BoundSharp.lean) first bounds every finite list of strict maxima by $(d-1)^n$ and proves finiteness. The argument allows a nonisolated critical set elsewhere. Its finite spectrum is chosen for a fixed proposed list size, before selecting the perturbation.
* **The cutoff is not the proposed maximum.** [Maxima.lean](../lean/Maxima.lean) proves that the set of counts is nonempty and finite. The test at $k$ holds exactly if an actual count is at least $k$. The resulting positive thresholds form an initial segment. `IsGreatest` requires both membership and an upper bound, including when the answer is zero. No interpolation between polynomials with different counts is assumed.
* **All four statements concern ordinary polynomials.** The set being maximized over uses `MvPolynomial (Fin n) ℝ`, its actual total degree, gradient zeros and evaluation in real neighborhoods. All-real restrictions count distinct points, with separate clauses for simplicity or the absence of nonreal complex points. `plane_all_real` specializes to dimension two. The proof avoids assuming equivalence of the three restrictions. [Results.lean](../lean/Results.lean) orders the four answers.
* **Degenerate strict maxima matter.** At zero the polynomial $-X^4$ has a strict maximum and zero second derivative. [Regularize.lean](../lean/Regularize.lean) changes the polynomial for unrestricted feasibility and preserves the required number of interior maxima. It ensures nonsingularity on the previously processed balls and preserves exact degree, including for quadratics. The statement does not assert stability of a particular list of roots under an arbitrary perturbation. In the simple all-real case the witness uses the original polynomial.
* **A simple list really exhausts the roots.** A list of $N=(d-1)^n$ nonsingular real gradient zeros is an existential condition. [ExtraRoots.lean](../lean/ExtraRoots.lean) proves exhaustion in degree at least two. A hypothetical extra complex zero is kept fixed by translating the perturbation to that zero. The inverse function theorem protects the $N$ listed zeros in disjoint neighborhoods away from it. Interpolation forbids $N+1$ distinct solutions off a finite exceptional spectrum. Degree one has no positive thresholds.
* **The witness separates the right pairs.** [WitnessPoints.lean](../lean/WitnessPoints.lean) multiplies squared distances within each list. It imposes no disjointness between the maxima and the full critical list. The extra scalar imposes a nonzero product. The determinant factor upgrades a Gram factorization from semidefinite to positive definite. The gradient and Hessian tests use the same coefficient array at all points.

## Arithmetic audit

The [direct test](../lean/TwoForms.lean) reduces one ordinary integer polynomial equation $h=0$ to a pair of symmetric polynomial matrices. The exponent $D=2\deg h+1$ is odd. The stationary relations reduce degree strictly, so the same box basis works at every specialization. The sign of the first weight can cancel across points. Adding the square weight makes each positive point contribute two, while zeros and negative points contribute zero. The trace pairing counts distinct real zeros even with nilpotents in the quotient, as in [Cox, Theorem 5.3](https://arxiv.org/pdf/2007.12573#page=10).

The order of the two parameters is essential. For each sufficiently large fixed $b$ the penalty $t$ can be arbitrarily large while all accepted points stay in a compact set depending only on $b$. For example, $X^2+(XY-1)^2$ tends to zero along $(1/j,j)$ without having a zero. The fixed bound prevents such a sequence from passing. [LexSigns.lean](../lean/LexSigns.lean) takes the leading sign first in $t$, then in $b$. This is the sign for large $b$ followed by sufficiently large $t$ depending on $b$.

In the [elimination formula](../lean/Eliminate.lean), the inner existential search in [Project.lean](../lean/Project.lean) is over a finite vector of signs. The univariate query matrices clear denominators by an even power of the specialized leading coefficient. Identically zero polynomials and degree drops are handled before forming those matrices. The final panel has no real inputs. Both formulas use finite classical choices such as the ordering of tuples. The certificate gives no performance bound for evaluating them.

## Small calculations and replay

The [standard-library Python calculation](../experiments/25-traces.py) implements the two matrices directly with sparse integer polynomials. It checks divisibility in the characteristic-polynomial recurrence and the final zero matrix. It gave the following results, where the pair records the signatures for $w$ and $w^2$.

| $h$ | Matrix order | Signatures | Zero exists |
| --- | ---: | ---: | --- |
| $0$ | 1 | $(1,1)$ | Yes |
| $1$ | 1 | $(-1,1)$ | No |
| $X^2-1$ | 5 | $(1,3)$ | Yes |
| $X^2$ | 5 | $(1,1)$ | Yes |
| $X^2+1$ | 5 | $(-1,1)$ | No |
| $X+Y$ | 9 | $(1,1)$ | Yes |
| $X^2+Y^2$ | 25 | $(1,1)$ | Yes |

These exercises check the zero subroutine. The [exact low-degree counts](../lean/Results.lean) use separate mathematical proofs. The Python program, the calculation in coefficient space in sections 8–9 of the finite-formula draft and the full argument of the [earlier geometric paper](../paper.tex) are outside the certificate. In particular the four-variable quartic maximum has not been numerically determined here.

All [73 named declarations](../lean/Checks.lean) used exactly `propext`, `Classical.choice` and `Quot.sound`. The [verification script](../lean/verify.sh) exported their proofs and dependencies. Lean’s kernel accepted the export in an empty environment. The five additional checks by `nanoda_bin`, `con-ron`, `con-leche`, `lean4lean` and `leanchecker-paranoid` passed. A second build from fresh copies of the 1983-4 and 1983-5 project sources with the same pinned mathlib cache produced a byte-identical export and passed another kernel replay.

The uncompressed export containing the planar theorem had 10,203,916 lines and 542,406,329 bytes. Its SHA-256 digest was `286dbf930699fab45e7ec6e9d189e27e1d4e955194dd37f04a90a43510f12251`. The previous 55-declaration export at commit `533d566` covered the finite formulas. It contained 436,382,769 bytes with SHA-256 digest `57b720f7ced4306c68e3f2a720889e58299402d1071ed8b8a7c94af16521cf29`. The [proof guide](../lean/README.md) gives reproduction commands. Independent human review remains outstanding.
