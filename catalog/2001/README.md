# 2001 · Arnold’s Problems

<a id="top"></a>

[All years](../README.md#all-entries) · [Source edition](../../book/README.md) · [Review guide](../../CONTRIBUTING.md#evidence-and-status)

[2001-1](#problem-2001-1) · [2001-2](#problem-2001-2) · [2001-3](#problem-2001-3) · [2001-4](#problem-2001-4) · [2001-5](#problem-2001-5) · [2001-6](#problem-2001-6)

## Problem 2001-1

**Extrema and arrangements of Hessian components**

A. Ortiz-Rodríguez asks for maximum counts of compact and total Hessian components, and their arrangements, for real polynomial graphs of fixed degree and related algebraic functions.

[Statement p. 137](../../book/arnolds-problems.pdf#page=152) · [JSON](2001-1.json) · [p. 621 · Unsigned](../../book/arnolds-problems.pdf#page=635)

**Book · partial**

The statement discusses known estimates and highlights the quartic case. See the later review for the four-oval construction.

**Literature · partial · 2026-12-29**

For d ≥ 4, Bertrand and Brugallé attain (d−2)² compact components. Harnack’s bound for degree 2d−4 gives at most (2d−5)(d−3)+1. The quartic case is sharp at four, with an explicit polynomial from Ortiz-Rodríguez and Sottile. For d = 5 these bounds leave 9 through 11. Gómez-Gutiérrez and Ortiz-Rodríguez report in 2026 that no quintic attaining eleven is known to them. These bounds concern the smooth oval problem. Counts of all components, arrangements and other algebraic graphs require separate analysis.

- [A. Ortiz-Rodríguez and F. Sottile, Real Hessian Curves (2005 preprint, revised 2006)](<https://arxiv.org/pdf/math/0504040>) — Introduction, pp. 1–2, for attribution, numbering and upper bound. Theorem 2 realizes four ovals.
- [B. Bertrand and E. Brugallé, On the number of connected components of the parabolic curve (2009 preprint, published 2010)](<https://arxiv.org/pdf/0904.4652>) — Introduction, pp. 1–2, and Theorem 1.1 for the general lower bound.
- [V. A. Gómez-Gutiérrez and A. Ortiz-Rodríguez, On an Arnold’s Conjecture Concerning the Space of Hyperbolic Homogeneous Polynomials (2025 preprint, revised 2026)](<https://arxiv.org/pdf/2503.12219v3>) — Introduction, p. 1, for the quintic case and the distinction between count and arrangement.

**Research priority · high**

A single certified quintic with ten ovals would improve the cited construction. Eleven would meet the upper bound. A useful first test is to reproduce the quartic example with exact arithmetic.

Related questions · [1972-26](../1972/README.md#problem-1972-26) · [2000-1](../2000/README.md#problem-2000-1) · [2002-1](../2002/README.md#problem-2002-1)

real algebraic geometry · Hessian topology

[Back to 2001](#top)

## Problem 2001-2

**Parabolic loci on smooth real projective surfaces**

A. Ortiz-Rodríguez asks for maxima and arrangements of circular and all parabolic components on smooth surfaces in real projective three-space, and the asymptotics of the circular count.

[Statement p. 138](../../book/arnolds-problems.pdf#page=153) · [JSON](2001-2.json) · [p. 622 · Unsigned](../../book/arnolds-problems.pdf#page=636)

**Book · partial**

The problem gives lower and upper estimates of cubic order and asks for sharper asymptotics and possible arrangements.

**Literature · partial · 2026-12-29**

For d ≥ 4, Bertrand and Brugallé construct a surface with d(d−2)² components. Their introduction gives the Harnack upper bound 2d(d−2)(5d−12)+2. This determines cubic growth but leaves a gap in the leading constant and the exact maximum. The published construction has a smooth parabolic curve. The arrangement question and possible singular parabolic loci require separate treatment.

- [B. Bertrand and E. Brugallé, On the number of connected components of the parabolic curve (2009 preprint, published 2010)](<https://arxiv.org/pdf/0904.4652>) — Introduction, p. 1, for the ID and upper bound. Corollary 1.2, p. 2, for the lower bound using Theorem 1.1.

**Research priority · medium**

The construction turns one planar Hessian example into d copies on a surface. Improving the planar lower bound in 2001-1 could also improve this count.

Related questions · [1972-26](../1972/README.md#problem-1972-26) · [2000-2](../2000/README.md#problem-2000-2) · [2002-2](../2002/README.md#problem-2002-2)

real algebraic geometry · differential geometry

[Back to 2001](#top)

## Problem 2001-3

**Components of hyperbolic homogeneous functions**

Classify connected components of smooth angular functions whose degree D homogeneous extensions have indefinite Hessian away from zero, and of the polynomial subspace for positive integral D.

[Statement p. 138](../../book/arnolds-problems.pdf#page=153) · [JSON](2001-3.json)

**Book · partial**

The statement records connectedness in polynomial degree four and at least two components in degree six.

**Literature · partial · 2026-12-29**

The cited notes claim a classification for (a) at every real degree, with a sign distinction between positive and negative functions of index one. The formal statement records that distinction. The formalization has yet to be independently checked. For (b), the polynomial family on p. 2 of Gómez-Gutiérrez and Ortiz-Rodríguez gives different indices for same-parity integers m with √D &lt; m ≤ D, enough for a linear lower bound. The proposed exact count raises a separate question about polynomial paths, tracked under 2002-4.

- [heineken11, Four entries from Arnold’s seminar, GitHub manuscript, commit 4262808](<https://github.com/heineken11/Solution-to-Arnold-s-Problems/blob/4262808395ee6941476c43bd3e77f130679d0f06/notes/Arnold-problems.tex#L137-L252>) — Theorem 3, the inverse-phase interpolation, the low-degree cases and the source note. The final note distinguishes the polynomial question.
- [heineken11, Lean statement for 2001-3(a), commit 4262808](<https://github.com/heineken11/Solution-to-Arnold-s-Problems/blob/4262808395ee6941476c43bd3e77f130679d0f06/src/LowIndex.lean>) — ArnoldHyper.arnold_2001_3a states the equal-index and sign criterion. The repository README identifies the polynomial part as outside its scope.
- [A. Ortiz Rodríguez and F. Sánchez-Bringas, On the Arnold’s conjecture on hyperbolic homogeneous polynomials (2013 preprint)](<https://arxiv.org/pdf/1301.2364v2>) — Introduction, p. 2, identifies the linear growth conjecture on p. 139. Theorem 13, pp. 16–17, claims a lower bound from distinct indices.
- [V. A. Gómez-Gutiérrez and A. Ortiz-Rodríguez, On an Arnold’s Conjecture Concerning the Space of Hyperbolic Homogeneous Polynomials (2025 preprint, revised 2026)](<https://arxiv.org/pdf/2503.12219v3>) — Introduction, pp. 2–3, identifies the growth question on p. 139 of the book. Theorems 2.1–2.3 and the projection step on p. 7 concern polynomial components.

**Research priority · high**

Check the sign exception against the formulation for real degrees. Distinguish a path through smooth functions from a path through forms of fixed polynomial degree.

Related questions · [1972-26](../1972/README.md#problem-1972-26) · [2000-3](../2000/README.md#problem-2000-3) · [2002-3](../2002/README.md#problem-2002-3) · [2002-4](../2002/README.md#problem-2002-4)

real algebraic geometry · Hessian topology · differential geometry

[Back to 2001](#top)

## Problem 2001-4

**Which curves are caustics of periodic functions?**

Characterize plane curves arising as the non-Morse parameters of first-harmonic perturbations of a periodic function and examine higher harmonics and geometric generalizations.

[Statement p. 139](../../book/arnolds-problems.pdf#page=154) · [JSON](2001-4.json) · [p. 622 · V.I. Arnold](../../book/arnolds-problems.pdf#page=636)

**Book · partial**

Arnold identifies necessary conditions and relates the four-cusp constraint to wave front reversal. A sufficiency criterion is still sought.

**Literature · partial · 2026-12-29**

Arnold derives a signed curvature-radius formula, zero alternating length and at least four cusps for generic caustics. With exactly four cusps their positions form a parallelogram. These give necessary conditions. I did not verify a converse for unparametrized curves or the extensions to simultaneous vanishing through derivative 2n, polynomial restrictions on other curves and exact Lagrangian inputs.

- [V. I. Arnold, Astroidal geometry of hypocycloids and the Hessian topology of hyperbolic polynomials, Russian Mathematical Surveys 56 (2001), 1019–1083](<https://www.mathnet.ru/eng/rm452>) — Opening section on caustics of periodic functions, Theorems 2–4 and 6.

**Research priority · medium**

The signed radius formula suggests isolating the reconstruction problem for curves with a prescribed tangent-angle parametrization.

Related questions · [2002-12](../2002/README.md#problem-2002-12) · [2002-13](../2002/README.md#problem-2002-13)

singularity theory · differential geometry

[Back to 2001](#top)

## Problem 2001-5

**Chambers of the trigonometric discriminant**

For cos((n+1)φ) plus arbitrary real sine and cosine terms of frequencies 1 through n, describe the topology and boundary singularities of the regions with 2, 4, …, 2n+2 critical points off the non-Morse discriminant.

[Statement p. 140](../../book/arnolds-problems.pdf#page=155) · [JSON](2001-5.json)

**Book · partial**

The continuation on p. 141 describes a convex polyhedral model for the 2n+2 critical point region. It presents the affine Coxeter models for all regions as conjectural.

**Literature · partial · 2026-12-29**

For n = 1 Arnold identifies the discriminant as an astroid parametrized by a double critical point. Its interior gives four critical points and its exterior two. The maximal-count domain in higher degree has the polyhedral model cited in the statement. I could not verify analogous models or complete incidence data for all intermediate counts.

- [V. I. Arnold, Astroidal geometry of hypocycloids and the Hessian topology of hyperbolic polynomials, Russian Math. Surveys 56 (2001), 1019–1083](<https://doi.org/10.1070/RM2001v056n06ABEH000452>) — §9, Theorem 1, p. 1053, family A cos φ + B sin φ + cos 2φ.
- [V. I. Arnold, Arnold’s Problems (2004)](<https://doi.org/10.1007/b138219>) — Page 141, maximal chamber and 1997 cyclic serpents reference.

**Research priority · medium**

The intermediate chamber for a fixed third harmonic tests how boundary incidence changes when some critical points cease to be real.

singularity theory · topology

[Back to 2001](#top)

## Problem 2001-6

**Smooth envelopes near a semicubical cusp**

At each regular point of a curve with a semicubic cusp, take the parabola with vertex there, axis along the normal toward the curvature center and vertex radius h(R), where R is the curve’s curvature radius, h is smooth, h(0) = 0 and h(R) &gt; 0 for R &gt; 0. When is the additional envelope branch smooth at the cusp, and what changes for other tangent families?

[Statement p. 141](../../book/arnolds-problems.pdf#page=156) · [JSON](2001-6.json) · [p. 622 · Unsigned](../../book/arnolds-problems.pdf#page=636)

**Book · partial**

The statement gives the astroid with radius rule h(R) = 2R/3 as a smooth-envelope example and notes tangency at the cusp whenever the envelope is smooth.

**Literature · partial · 2026-12-29**

Capitanio treats tangent families with vanishing curvature radius. Generically the additional envelope branch is another semicubic cusp with the same tangent. The leading radius ratios 2/3 and 3/4 are exceptional, and typical families even there have singular additional branches. These results identify the special nature of the astroid example without giving a full smoothness criterion for all supports and functions h.

- [G. Capitanio, On the envelope of 1-parameter families of curves tangent to a semicubic cusp, Comptes Rendus Mathématique 335 (2002), 249–254](<https://doi.org/10.1016/S1631-073X(02)02472-X>) — Theorems 1–4 and Remark 1, especially the exceptional ratios and the comparison with Arnold’s astroid.
- [G. Capitanio, Cusp singularities of plane envelopes, preprint (2005)](<https://arxiv.org/abs/math/0511511>) — Introduction explicitly distinguishes 2001-6 from the smooth cusped tangential families studied subsequently.

**Research priority · medium**

The exceptional ratio 2/3 isolates the higher-order terms that distinguish the astroid from a typical tangent family.

differential geometry · singularity theory

[Back to 2001](#top)
