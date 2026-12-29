# 2002 · Arnold’s Problems

<a id="top"></a>

[All years](../README.md#all-entries) · [Source edition](../../book/README.md) · [Review guide](../../CONTRIBUTING.md#evidence-and-status)

[2002-1](#problem-2002-1) · [2002-2](#problem-2002-2) · [2002-3](#problem-2002-3) · [2002-4](#problem-2002-4) · [2002-5](#problem-2002-5) · [2002-6](#problem-2002-6) · [2002-7](#problem-2002-7) · [2002-8](#problem-2002-8) · [2002-9](#problem-2002-9) · [2002-10](#problem-2002-10) · [2002-11](#problem-2002-11) · [2002-12](#problem-2002-12) · [2002-13](#problem-2002-13) · [2002-14](#problem-2002-14) · [2002-15](#problem-2002-15) · [2002-16](#problem-2002-16) · [2002-17](#problem-2002-17) · [2002-18](#problem-2002-18) · [2002-19](#problem-2002-19) · [2002-20](#problem-2002-20) · [2002-21](#problem-2002-21) · [2002-22](#problem-2002-22)

## Problem 2002-1

**Compact and total counts for Hessian curves**

For a polynomial of degree D in two real variables maximize the total and closed components of its graph’s parabolic locus, with special attention to quartics.

[Statement p. 141](../../book/arnolds-problems.pdf#page=156) · [JSON](2002-1.json) · [p. 623 · Unsigned](../../book/arnolds-problems.pdf#page=637) · [p. 623 · V.I. Arnold](../../book/arnolds-problems.pdf#page=637)

**Book · partial**

The printed bounds for the closed count have different quadratic leading coefficients. The four-component quartic was still posed as a question.

**Literature · partial · 2026-12-29**

Ortiz-Rodríguez and Sottile answer the explicit quartic existence question affirmatively with four ovals. For degree d ≥ 4, Bertrand and Brugallé obtain at least (d−2)² compact components. Exact maxima in general, including the count of all components, need more evidence.

- [A. Ortiz-Rodríguez and F. Sottile, Real Hessian Curves (2005 preprint, revised 2006)](<https://arxiv.org/pdf/math/0504040>) — Introduction, pp. 1–2, for attribution, numbering and upper bound. Theorem 2 realizes four ovals.
- [B. Bertrand and E. Brugallé, On the number of connected components of the parabolic curve (2009 preprint, published 2010)](<https://arxiv.org/pdf/0904.4652>) — Introduction, pp. 1–2, and Theorem 1.1 for the general lower bound.

Related questions · [1972-26](../1972/README.md#problem-1972-26) · [2000-1](../2000/README.md#problem-2000-1) · [2001-1](../2001/README.md#problem-2001-1) · [2002-2](../2002/README.md#problem-2002-2) · [2002-3](../2002/README.md#problem-2002-3) · [2002-4](../2002/README.md#problem-2002-4)

real algebraic geometry · Hessian topology

[Back to 2002](#top)

## Problem 2002-2

**Maximum parabolic components in projective space**

Sharpen the bounds on the number of connected components of the parabolic locus of a smooth degree D surface in real projective three-space.

[Statement p. 142](../../book/arnolds-problems.pdf#page=157) · [JSON](2002-2.json) · [p. 623 · Unsigned](../../book/arnolds-problems.pdf#page=637)

**Book · partial**

The statement gives cubic lower and upper estimates, leaving a gap in the leading constant.

**Literature · partial · 2026-12-29**

For smooth parabolic curves, Bertrand and Brugallé construct d(d−2)² components and report the upper bound 2d(d−2)(5d−12)+2. The construction gives a cubic lower bound for the printed maximum. The precise leading constant and the maximum in the full question remain unsettled by this argument.

- [B. Bertrand and E. Brugallé, On the number of connected components of the parabolic curve (2009 preprint, published 2010)](<https://arxiv.org/pdf/0904.4652>) — Introduction, p. 1, for the ID and upper bound. Corollary 1.2, p. 2, for the lower bound using Theorem 1.1.

Related questions · [1972-26](../1972/README.md#problem-1972-26) · [2000-2](../2000/README.md#problem-2000-2) · [2001-2](../2001/README.md#problem-2001-2) · [2002-1](../2002/README.md#problem-2002-1)

real algebraic geometry · differential geometry

[Back to 2002](#top)

## Problem 2002-3

**Is the null-direction index complete?**

Classify components of smooth D-hyperbolic angular functions and decide whether rotation of the two Hessian null directions determines the component.

[Statement p. 142](../../book/arnolds-problems.pdf#page=157) · [JSON](2002-3.json) · [p. 624 · Unsigned](../../book/arnolds-problems.pdf#page=638)

**Literature · unclear · 2026-12-29**

The pinned AI-assisted manuscript reports a positive answer for D &gt; 1. The printed question does not explicitly impose this restriction. Compare 2001-3(a) for other degrees. For 2m angular zeros it gives index 1−m/2, and interpolates inverse phase and log amplitude at fixed m. The associated Lean declaration states an equivalence between component membership and a common Cartesian index. This is a candidate resolution. The formal definitions have not been independently matched to the printed question, and the Lean checks have not been rerun locally. Historical priority is unverified.

- [heineken11, Four entries from Arnold’s seminar, GitHub manuscript, commit 4262808](<https://github.com/heineken11/Solution-to-Arnold-s-Problems/blob/4262808395ee6941476c43bd3e77f130679d0f06/notes/Arnold-problems.tex#L137-L252>) — Theorem 3, the inverse-phase interpolation, the low-degree cases and the source note. The final note distinguishes the polynomial question.
- [heineken11, Lean statement for 2002-3, commit 4262808](<https://github.com/heineken11/Solution-to-Arnold-s-Problems/blob/4262808395ee6941476c43bd3e77f130679d0f06/src/HyperbolicPlane.lean>) — ArnoldHyper.arnold_2002_3 and smooth_join_cartesian give the Cartesian formulation and connecting path.
- [heineken11, Project README, commit 4262808](<https://github.com/heineken11/Solution-to-Arnold-s-Problems/blob/4262808395ee6941476c43bd3e77f130679d0f06/README.md>) — Entry table and “What to inspect” describe the verification scope, use of AI and limits on priority claims.

**Research priority · high**

A compact independent audit could compare the topology, the index convention and the class of allowed paths with the printed question before evaluating the formal proof.

Related questions · [2000-3](../2000/README.md#problem-2000-3) · [2001-3](../2001/README.md#problem-2001-3) · [2002-1](../2002/README.md#problem-2002-1) · [2002-4](../2002/README.md#problem-2002-4)

Hessian topology · differential geometry

[Back to 2002](#top)

## Problem 2002-4

**Growth of the number of hyperbolic polynomial components**

Count connected components of homogeneous degree D real binary forms with indefinite Hessian off the origin and determine whether this count grows linearly.

[Statement p. 142](../../book/arnolds-problems.pdf#page=157) · [JSON](2002-4.json) · [p. 624 · Unsigned](../../book/arnolds-problems.pdf#page=638)

**Book · partial**

The closely related 2001-3(b) records a lower bound in degree six and describes the growth law as conjectural.

**Literature · partial · 2026-12-29**

Gómez-Gutiérrez and Ortiz-Rodríguez report exactly (D−1)/2 components for odd D ≥ 3 and D/2 for even D ≥ 6. Distinct indices separate components, giving a lower bound. The converse in the cited preprint requires review. On p. 7 the authors project a homotopy of triples (F,F′,F″) onto its first coordinate. The text does not show that intermediate triples are derivative triples of that coordinate, or that it stays the restriction of a degree-D polynomial. This observation concerns the preprint argument and does not refute the count. Check the published proof before accepting the classification.

- [heineken11, Four entries from Arnold’s seminar, GitHub manuscript, commit 4262808](<https://github.com/heineken11/Solution-to-Arnold-s-Problems/blob/4262808395ee6941476c43bd3e77f130679d0f06/notes/Arnold-problems.tex#L137-L252>) — Theorem 3, the inverse-phase interpolation, the low-degree cases and the source note. The final note distinguishes the polynomial question.
- [V. A. Gómez-Gutiérrez and A. Ortiz-Rodríguez, On an Arnold’s Conjecture Concerning the Space of Hyperbolic Homogeneous Polynomials (2025 preprint, revised 2026)](<https://arxiv.org/pdf/2503.12219v3>) — Introduction, pp. 2–3, identifies the growth question on p. 139 of the book. Theorems 2.1–2.3 and the projection step on p. 7 concern polynomial components.
- [V. A. Gómez-Gutiérrez and A. Ortiz-Rodríguez, On an Arnold’s Conjecture Concerning the Space of Hyperbolic Homogeneous Polynomials, Revista de la Real Academia de Ciencias Exactas, Físicas y Naturales, Serie A, Matemáticas (2026)](<https://doi.org/10.1007/s13398-026-01897-3>) — Published article corresponding to the cited preprint. The proof observation above is limited to arXiv v3.

**Research priority · high**

Check whether the homotopy can be made through restrictions of homogeneous forms. The smooth interpolation for 2002-3 alone does not establish that additional condition.

Related questions · [1972-26](../1972/README.md#problem-1972-26) · [2000-3](../2000/README.md#problem-2000-3) · [2001-3](../2001/README.md#problem-2001-3) · [2002-1](../2002/README.md#problem-2002-1) · [2002-3](../2002/README.md#problem-2002-3)

Hessian topology · real algebraic geometry

[Back to 2002](#top)

## Problem 2002-5

**Singularities of time-average optimization**

Classify generic singularities in the best control and optimal time average as external parameters vary, starting in low dimensions.

[Statement p. 142](../../book/arnolds-problems.pdf#page=157) · [JSON](2002-5.json) · [p. 624 · Unsigned](../../book/arnolds-problems.pdf#page=638)

**Book · open**

The statement calls the classification open even when all three manifolds have dimension one and notes individual stable singularities.

Related questions · [2000-10](../2000/README.md#problem-2000-10)

optimal control · singularity theory

[Back to 2002](#top)

## Problem 2002-6

**Transitions in optimized spatial averages**

Classify generic changes in the optimum of a spatial average on a compact Riemannian manifold as the data and bounds on the density vary.

[Statement p. 143](../../book/arnolds-problems.pdf#page=158) · [JSON](2002-6.json) · [p. 624 · Unsigned](../../book/arnolds-problems.pdf#page=638)

Related questions · [2000-11](../2000/README.md#problem-2000-11)

optimization · singularity theory

[Back to 2002](#top)

## Problem 2002-7

**Dirichlet minimizers under incompressible rearrangement**

Describe singularities of minimizers of Dirichlet energy among area-preserving rearrangements of a generic initial function, even on a disk.

[Statement p. 143](../../book/arnolds-problems.pdf#page=158) · [JSON](2002-7.json) · [p. 625 · Unsigned](../../book/arnolds-problems.pdf#page=639) · [p. 625 · V.I. Arnold](../../book/arnolds-problems.pdf#page=639)

**Book · unclear**

Arnold identifies the same Euler equations in a hydrodynamic variational problem, without classifying the generic endpoint singularities.

calculus of variations · fluid dynamics

[Back to 2002](#top)

## Problem 2002-8

**Cycle statistics for permuted blocks**

Find limiting proportions of cyclic and transitive cyclic permutations from three reversed blocks, and study cycle-length statistics for general permutations of random blocks.

[Statement p. 144](../../book/arnolds-problems.pdf#page=159) · [JSON](2002-8.json) · [p. 626 · V.I. Arnold](../../book/arnolds-problems.pdf#page=640)

**Book · partial**

Arnold gives finite counts and examples that fail rotation equivalence. The asymptotic frequencies are the target.

Related questions · [1958-1](../1958/README.md#problem-1958-1)

combinatorics · interval exchanges

[Back to 2002](#top)

## Problem 2002-9

**Pseudocomplex transformations**

Which homeomorphisms or bijections preserve complex subspaces in the vector, affine and projective settings beyond standard maps and their conjugates?

[Statement p. 144](../../book/arnolds-problems.pdf#page=159) · [JSON](2002-9.json) · [p. 627 · Unsigned](../../book/arnolds-problems.pdf#page=641) · [p. 627 · V.I. Arnold](../../book/arnolds-problems.pdf#page=641)

**Book · partial**

Arnold singles out real smooth cases. The question extends to homeomorphisms and arbitrary bijections.

Related questions · [2000-8](../2000/README.md#problem-2000-8) · [2002-10](../2002/README.md#problem-2002-10)

projective geometry · affine geometry

[Back to 2002](#top)

## Problem 2002-10

**Left and right quaternionic subspaces**

Extend the subspace-preserving questions of 2002-9 to quaternionic spaces, allowing maps to exchange left and right subspaces.

[Statement p. 145](../../book/arnolds-problems.pdf#page=160) · [JSON](2002-10.json) · [p. 627 · Unsigned](../../book/arnolds-problems.pdf#page=641)

**Literature · partial · 2026-12-29**

For the affine homeomorphism version, Gorinov reports an affirmative solution in his 2004 paper. The later paper gives a two-sided affine classification for injective maps over general division algebras in dimension at least three, distinguishing automorphisms from anti-automorphisms. The earlier result is the one he identifies as answering the printed problem. Its 2004 publication alone cannot determine precedence relative to the book. The reference to 2002-9 also suggests vector and projective variants and arbitrary bijections. Their full scope is outside this assessment.

- [A. G. Gorinov, Two-Sided Fundamental Theorem of Affine Geometry (2017 preprint, published 2022)](<https://arxiv.org/pdf/1702.07701>) — Theorem 1 and the immediately following discussion on p. 1 explicitly identify 2002-10 and the solution in reference [3].
- [A. G. Gorinov, Pseudocomplex and Pseudo(bi)quaternion Mappings, Functional Analysis and Its Applications 38 (2004)](<https://doi.org/10.1023/B:FAIA.0000034045.39410.47>) — Original 2004 paper, identified by Gorinov in reference [3] of the later work. The identification is based on his retrospective account.

**Research priority · low**

A useful test of the chronology rules. The later generalization and the original quaternionic solution have very different dates.

Related questions · [2000-8](../2000/README.md#problem-2000-8) · [2002-9](../2002/README.md#problem-2002-9)

affine geometry · quaternions

[Back to 2002](#top)

## Problem 2002-11

**A quaternionic analogue of the tetrahedron**

Define quaternionization of symmetry groups in a way that explains the proposed transition from tetrahedral to icosahedral symmetry and its planar analogue.

[Statement p. 145](../../book/arnolds-problems.pdf#page=160) · [JSON](2002-11.json) · [p. 627 · Unsigned](../../book/arnolds-problems.pdf#page=641)

reflection groups · quaternions

[Back to 2002](#top)

## Problem 2002-12

**Caustics on the cotangent cylinder**

Extend cusp bounds and Sturm–Hurwitz zero estimates for periodic functions to exact Lagrangian curves in the cotangent cylinder, allowing multivalued potentials.

[Statement p. 145](../../book/arnolds-problems.pdf#page=160) · [JSON](2002-12.json) · [p. 628 · Unsigned](../../book/arnolds-problems.pdf#page=642) · [p. 628 · V.I. Arnold](../../book/arnolds-problems.pdf#page=642)

**Book · unclear**

Arnold discusses the Chekanov–Pushkar wave front result and leaves its applicability to these Lagrangian caustics undecided.

Related questions · [1965-1](../1965/README.md#problem-1965-1) · [1965-2](../1965/README.md#problem-1965-2) · [1965-3](../1965/README.md#problem-1965-3) · [1966-4](../1966/README.md#problem-1966-4) · [1966-5](../1966/README.md#problem-1966-5) · [1972-17](../1972/README.md#problem-1972-17) · [1972-33](../1972/README.md#problem-1972-33) · [1976-39](../1976/README.md#problem-1976-39) · [2001-4](../2001/README.md#problem-2001-4) · [2002-13](../2002/README.md#problem-2002-13)

symplectic geometry · singularity theory

[Back to 2002](#top)

## Problem 2002-13

**Caustics over general algebraic curves**

Which properties of caustics for periodic functions persist if the base circle is replaced by a general plane curve and the function by a restricted polynomial?

[Statement p. 146](../../book/arnolds-problems.pdf#page=161) · [JSON](2002-13.json) · [p. 628 · Unsigned](../../book/arnolds-problems.pdf#page=642) · [p. 628 · V.I. Arnold](../../book/arnolds-problems.pdf#page=642)

**Book · partial**

Arnold discusses algebraicity and genus and explains the difficulty of deriving higher-genus caustic information from known oscillation theorems.

Related questions · [2000-9](../2000/README.md#problem-2000-9) · [2001-4](../2001/README.md#problem-2001-4) · [2002-12](../2002/README.md#problem-2002-12)

singularity theory · real algebraic geometry

[Back to 2002](#top)

## Problem 2002-14

**Which marked tori come from cubic fields?**

Characterize torus cell decompositions and distinguished lattice points realized by quotients of sails for integer matrices with three positive eigenvalues.

[Statement p. 146](../../book/arnolds-problems.pdf#page=161) · [JSON](2002-14.json) · [p. 629 · Unsigned](../../book/arnolds-problems.pdf#page=643) · [p. 630 · V.I. Arnold](../../book/arnolds-problems.pdf#page=644)

**Book · partial**

Arnold illustrates the decomposition for the cubic golden ratio and discusses statistics, leaving the general realization question.

Related questions · [2000-12](../2000/README.md#problem-2000-12) · [2002-15](../2002/README.md#problem-2002-15) · [2003-9](../2003/README.md#problem-2003-9)

continued fractions · geometry of numbers

[Back to 2002](#top)

## Problem 2002-15

**Comparing periodic continued-fraction digits**

Compare limiting digit frequencies in periods of random quadratic irrationalities and real eigenvalues of random integral unimodular two-by-two matrices under the stated size cutoffs.

[Statement p. 147](../../book/arnolds-problems.pdf#page=162) · [JSON](2002-15.json) · [p. 631 · Unsigned](../../book/arnolds-problems.pdf#page=645) · [p. 631 · V.I. Arnold](../../book/arnolds-problems.pdf#page=645)

**Book · unclear**

Arnold conjectures agreement of the two statistics and proposes numerical comparisons.

Related questions · [1993-11](../1993/README.md#problem-1993-11) · [2002-14](../2002/README.md#problem-2002-14)

continued fractions · number theory

[Back to 2002](#top)

## Problem 2002-16

**Modular orbits inside and outside the absolute**

Describe accumulation of modular orbits at the boundary of the hyperbolic disk and investigate distribution and ergodicity for exterior orbits in de Sitter space.

[Statement p. 148](../../book/arnolds-problems.pdf#page=163) · [JSON](2002-16.json) · [p. 632 · Unsigned](../../book/arnolds-problems.pdf#page=646) · [p. 633 · V.I. Arnold](../../book/arnolds-problems.pdf#page=647)

**Book · unclear**

Arnold describes density in the exterior and asks how such orbits are distributed. Density alone gives no equidistribution law.

**Literature · partial · 2026-12-29**

Part (b) concerns exterior orbits. Gorodnik and Nevo explicitly report a solution for the de Sitter orbit problem. In dimension two they prove convergence after division by t to an invariant integral for almost every initial point. In higher dimensions the normalization is exp((d−2)t), and the limiting measure depends on the initial point. The survey gives the latter limit for every dense orbit and compactly supported continuous test function. Earlier unpublished work credited to F. Maucourant leaves the first solution date uncertain. This review leaves part (a), accumulation of interior orbits on the boundary, unassessed.

- [A. Gorodnik and A. Nevo, On Arnol’d’s and Kazhdan’s equidistribution problems (2010 preprint)](<https://arxiv.org/pdf/1009.5076>) — §1.2, pp. 3–4, gives the printed references and credits Maucourant.
- [A. Gorodnik and A. Nevo, Ergodic theory and the duality principle on homogeneous spaces (2012 preprint, published 2014)](<https://arxiv.org/pdf/1205.4413>) — Introduction, de Sitter example following Theorem 1.3, equations (1.5)–(1.7) and Theorems 1.1 and 1.3.
- [A. Gorodnik and A. Nevo, Quantitative ergodic theorems and their number-theoretic applications (2013 preprint)](<https://arxiv.org/pdf/1304.6847>) — §9, equations (9.3)–(9.5), including the distinction between almost every initial point and all dense orbits.

**Research priority · low**

This is a useful benchmark for checking the quantifiers in an ergodic theorem. Keep the overlap with 1996-15 explicit when counting distinct results.

Related questions · [1963-6](../1963/README.md#problem-1963-6) · [1963-7](../1963/README.md#problem-1963-7) · [1963-8](../1963/README.md#problem-1963-8) · [1963-9](../1963/README.md#problem-1963-9) · [1963-10](../1963/README.md#problem-1963-10) · [1963-11](../1963/README.md#problem-1963-11) · [1963-12](../1963/README.md#problem-1963-12) · [1996-15](../1996/README.md#problem-1996-15)

ergodic theory · homogeneous dynamics

[Back to 2002](#top)

## Problem 2002-17

**Class counts of indefinite binary forms**

How does the number of modular equivalence classes of integral binary quadratic forms with fixed negative determinant behave as the determinant tends to minus infinity?

[Statement p. 148](../../book/arnolds-problems.pdf#page=163) · [JSON](2002-17.json)

No separate comment heading found.

number theory · quadratic forms

[Back to 2002](#top)

## Problem 2002-18

**When do values of a quadratic form multiply?**

Estimate the frequency of integral binary quadratic forms whose represented values are closed under products and describe the resulting semigroups.

[Statement p. 148](../../book/arnolds-problems.pdf#page=163) · [JSON](2002-18.json)

**Book · partial**

Arnold records closure for products of three represented values. The frequency question concerns closure for pairs.

number theory · quadratic forms

[Back to 2002](#top)

## Problem 2002-19

**Divisibility in Euler’s congruence**

This entry concerns possible exponents in variants of Euler’s congruence for coprime integers.

[Statement p. 149](../../book/arnolds-problems.pdf#page=164) · [JSON](2002-19.json)

No separate comment heading found.

number theory

[Back to 2002](#top)

## Problem 2002-20

**Statistics of geometric progressions modulo an integer**

The question concerns randomness in the residue sequence of powers of a fixed integer.

[Statement p. 149](../../book/arnolds-problems.pdf#page=164) · [JSON](2002-20.json)

No separate comment heading found.

number theory · dynamical systems

[Back to 2002](#top)

## Problem 2002-21

**Average and fluctuations of the totient ratio**

Make the weak limit 6/π² for φ(n)/n precise and describe fluctuations, variance and other distributional properties.

[Statement p. 149](../../book/arnolds-problems.pdf#page=164) · [JSON](2002-21.json)

No separate comment heading found.

number theory · probability

[Back to 2002](#top)

## Problem 2002-22

**The Fermat–Euler dynamical system**

This entry concerns the statistical behavior of doubling orbits among the invertible residues for large odd moduli.

[Statement p. 149](../../book/arnolds-problems.pdf#page=164) · [JSON](2002-22.json) · [p. 633 · Unsigned](../../book/arnolds-problems.pdf#page=647)

**Book · unclear**

The unsigned comment gives numerical tables and distinguishes empirical trends from established asymptotic results.

number theory · dynamical systems

[Back to 2002](#top)
