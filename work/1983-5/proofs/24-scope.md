# [1983-5](../../../catalog/1983/1983-5.json) · Scope and encoding audit

30 December 2026. This internal AI review covers the interpretation of the printed question and its translation into polynomial sign tests. See the [earlier source review](14-sources.md) for the literature and the history of the geometric results.

## What is being counted?

I compared the entry in [locations.csv](../../../book/locations.csv) with the [question on p. 50](../../../book/arnolds-problems.pdf#page=65) and [S. V. Chmutov’s comment on p. 423](../../../book/arnolds-problems.pdf#page=437). The question names degree $d$ and two variables, with $n$ variables in parentheses. Its special case of $(d-1)^2$ real critical points is planar. The comment points to earlier work, including Shustin on that case. Neither page explicitly specifies whether to count non-strict maxima, equal heights or roots with algebraic multiplicities.

[EncodeProblem.lean](../lean/EncodeProblem.lean) follows the [earlier manuscript](../paper.tex) by counting **distinct points of strict local maximum** on the whole real affine space. A strict maximum at $x$ requires $f(y)<f(x)$ for all sufficiently close $y\ne x$. The same height may occur at several points. One may also have strict maxima below other maxima. The convention matters. In $n\ge 2$ variables, the polynomial $-x_1^2$ has a hyperplane of weak maxima. The univariate polynomial $-x^4$ has a strict maximum with zero second derivative. A test requiring a negative definite Hessian throughout the unrestricted problem would miss that example.

## From polynomials to sentences

* [EncodePolynomial.lean](../lean/EncodePolynomial.lean) uses every monomial whose total exponent is at most $d$, including the constant and mixed terms. The coefficient lemma recovers the given array. Conversely every polynomial of total degree at most $d$ has such an array. For $d>0$ the exact-degree test requires a nonzero coefficient in total degree $d$. The polynomial and gradient expressions use integer coefficients in the combined variables for coefficients and points. A missing factor of a variable has exponent zero, so its differentiated term vanishes despite truncated subtraction on exponents.
* [Encode.lean](../lean/Encode.lean) tests pairwise distinctness of points through their coordinates. An inequality of points requires a difference in at least one coordinate. Requiring differences in every coordinate would incorrectly exclude, for example, the Cartesian grids in [EncodeExample.lean](../lean/EncodeExample.lean).
* Each maximum has its own strictly positive radius. The competing point ranges over the open box in every coordinate, excluding just the center. The sup metric on this finite product gives exactly these neighborhoods, as proved in `strictAt_iff`. The universal quantifier handles degenerate maxima without any inference from sampled nearby values.
* The sentence asks for **at least** $k$ maxima of one polynomial. The listed points share the same coefficient array. All coefficients, points and radii are bound. The two directions of `encode_iff` use the coefficient expansion and its converse. Maximizing over the resulting thresholds requires both a uniform finite bound and proof that the zero threshold is attainable in the chosen class.

## What does “all real” require?

The Lean files include the following conditions for positive $n,d$.

| Predicate | Restrictions on critical points |
| --- | --- |
| `feasible n d k false` | None. |
| `feasible n d k true` | Exactly $(d-1)^n$ distinct real critical points. |
| `feasibleSimple n d k` | Exactly $(d-1)^n$ distinct real critical points, each with nonsingular Hessian. |
| `feasibleComplex n d k` | Exactly $(d-1)^n$ distinct real critical points, and the complexified gradient has no nonreal affine zero. |

The second predicate uses `allReal`. Its injective list covers **every** real zero of the gradient by a biconditional, so a positive-dimensional real critical set cannot pass. The quantifier is over real points. The predicate contains no separate condition on solutions over the complex numbers. The third predicate in [EncodeSimple.lean](../lean/EncodeSimple.lean) is the convention for $M_n^{\mathrm{real}}(d)$ in the earlier manuscript. At each critical point it requires that the derivative matrix of the gradient annihilate only the zero vector. Differentiating a monomial twice along the same axis uses the decremented exponent on the second differentiation, as checked in `hessian_eval`. The Hessian test applies to all critical points including saddles and minima. The formal implication `feasibleSimple_feasible` goes from the third row to the second. The fourth predicate in [EncodeComplex.lean](../lean/EncodeComplex.lean) quantifies over two independent real vectors for the real and imaginary parts of a complex point. A complex partial vanishes if and only if both parts vanish. All coordinates of every resulting critical point must be real. The test concerns affine solutions. No equivalence of the last three rows is needed for the calculation.

For the **printed planar clause**, the three all-real readings agree by the following separate argument from §1 of [the earlier manuscript](../paper.tex). Suppose $m=d-1\ge 1$ and exactly $m^2$ real critical points exist. If the two partials have a common factor of maximal degree $r>0$, the coprime residual equations give at most $(m-r)^2$ points off that factor. A single zero partial gives no points off it. The reduced part of the common factor has degree $s\le r$. Every real zero of that part is isolated and hence singular by the implicit function theorem. A generic directional derivative has no common component with the reduced part, giving at most $s(s-1)$ such zeros by Bézout. Their sum is strictly below $m^2$ since $r(2m-2r+1)>0$. Thus the partials are coprime. Bézout forces both degrees to be $m$, each intersection simple, and no further intersection at infinity or over the complex numbers. Simplicity gives a nonsingular Hessian. The Lean encodings do not depend on this argument, and I do not extend that equivalence to higher dimension.

The grid construction in [EncodeExample.lean](../lean/EncodeExample.lean) deals with possible emptiness for every row. In each variable take a primitive of $\prod_{j=0}^{d-2}(t-j)$ and add the primitives. The real critical set is the full grid, and at each point the Hessian is diagonal with nonzero entries. The explicit factors exhaust even the complex zeros of the univariate derivative. For $d=1$ the product is empty and the polynomial is linear with no critical points. The zero threshold therefore remains feasible. This only concerns the number of maxima *required* by the threshold. It imposes no upper bound on how many the witness may have.

## Eliminating a real variable

I checked the following edge cases of [Sampling.lean](../lean/Sampling.lean). Identically zero polynomials have fixed sign zero and are replaced by one **only** in the auxiliary product $F$. The original family is retained in the sign comparison. If every polynomial vanishes identically, or the family is empty, the product is one and the auxiliary polynomial is $-(D+1)X$, with the valid sample zero. A repeated root of a nonzero polynomial is a root of $F$ and supplies its own sample. On an unbounded component where $F$ has no root, the weight $F^2/(1+X^2)^{D+1}$ tends to zero at infinity because $D\ge\deg F$. Its positive value at the given point forces a maximum away from all roots within the prescribed weak sign constraints. This handles exterior intervals without separately adjoining points at infinity. The leading coefficient in the derivative factor is $(\deg F-D-1)\operatorname{lc}(F)$, which cannot vanish.

[SplitVar.lean](../lean/SplitVar.lean) checks the order of substitutions for mixed monomials. The bound variable becomes the univariate argument at `none`. All `some i` remain parameters. The theorem `splitVar_eval` identifies substitution after conversion with the original multivariate evaluation at that assignment.

## Limits of the review

I found no mismatch in the encodings under these conventions. The interpretation excludes counting with algebraic multiplicity and asking solely for points attaining a global maximum. A formula obtained from these sentences does not by itself certify the earlier manuscript’s sharper closed expressions, asymptotic estimates or particular numerical examples. This review makes no priority claim.
