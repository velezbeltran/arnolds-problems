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

**Book · unclear**

The statement reports infinitely many index values, bounded above and unbounded below. The cross-reference to 2002-1 points to Arnold’s work on Hessian topology without saying whether the index separates components.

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

For a controlled flow on a compact manifold with compact control space, maximize the infinite-time average of a smooth state function, possibly choosing the initial state. Classify generic singularities of the strategy and value as external parameters vary, starting in low dimensions.

[Statement p. 142](../../book/arnolds-problems.pdf#page=157) · [JSON](2002-5.json) · [p. 624 · Unsigned](../../book/arnolds-problems.pdf#page=638)

**Book · open**

The statement calls the classification open even when all three manifolds have dimension one and notes individual stable singularities.

**Literature · partial · 2026-12-29**

Davydov and Mena Matos classify generic optimal average singularities for smooth one-parameter families on a circle, including a compact one-dimensional control manifold. They select an optimum among stationary motions and level cycles. Transitions between these strategies give either a corner at an interior stop or a one-sided logarithmic term of order p/&#124;log p&#124; at a boundary stop. They allow convexified velocities, which coincide with attainable scalar velocities for connected controls. This covers the highlighted circle case with free initial state. It does not classify all optimizing controls, fixed-start reachability effects or general higher-dimensional state and parameter spaces.

- [A. A. Davydov and H. Mena Matos, Generic phase transitions and profit singularities in Arnol’d’s model, Sbornik: Mathematics 198 (2007), 17–37](<https://doi.org/10.1070/SM2007v198n01ABEH003827>) — §1, admissible motions. §2, Theorem 2.1 and Tables 1 and 3 on cycles and stationary strategies. Theorem 2.6, Table 4 and Remark 3, pp. 23–24, for transitions.

**Research priority · medium**

The logarithmic singularity comes from a switching point meeting the boundary where stopping becomes possible. With more parameters it can interact with competing stationary optima.

Related questions · [2000-10](../2000/README.md#problem-2000-10)

optimal control · singularity theory

[Back to 2002](#top)

## Problem 2002-6

**Transitions in optimized spatial averages**

Classify generic changes in the optimum of a spatial average on a compact Riemannian manifold as the data and bounds on the density vary.

[Statement p. 143](../../book/arnolds-problems.pdf#page=158) · [JSON](2002-6.json) · [p. 624 · Unsigned](../../book/arnolds-problems.pdf#page=638)

**Book · partial**

The statement gives a threshold rule for the optimal density, choosing the upper bound above the threshold and the lower bound below. It singles out even-dimensional logarithmic terms as an obstacle to describing transitions.

**Literature · partial · 2026-12-29**

Arnold’s variational paper treats the spatial mean under pointwise density bounds. It reports topological causes of nonsmooth transitions and logarithmic singularities in even dimension. I did not verify a classification of the generic changes when the objective and both bounds vary together, including regularization of those logarithmic terms.

- [V. I. Arnold, On a Variational Problem Connected with Phase Transitions of Means in Controllable Dynamical Systems, Nonlinear Problems in Mathematical Physics and Related Topics I (2002), 23–34](<https://doi.org/10.1007/978-1-4615-0777-2_2>) — Abstract and pp. 23–34, density bounds and logarithmic singularities in the parameter dependence.

**Research priority · medium**

A critical value crossing the optimal threshold changes the geometry of the region carrying the upper density.

Related questions · [2000-11](../2000/README.md#problem-2000-11)

optimization · singularity theory

[Back to 2002](#top)

## Problem 2002-7

**Dirichlet minimizers under incompressible rearrangement**

For a generic smooth function on a Riemannian surface, study minimization of Dirichlet energy under area-preserving diffeomorphisms. On the disk, describe the singularities at the ends of the proposed crease when a saddle separates two maxima.

[Statement p. 143](../../book/arnolds-problems.pdf#page=158) · [JSON](2002-7.json) · [p. 625 · Unsigned](../../book/arnolds-problems.pdf#page=639) · [p. 625 · V.I. Arnold](../../book/arnolds-problems.pdf#page=639)

**Book · unclear**

Arnold identifies the same Euler equations in a hydrodynamic variational problem, without classifying the generic endpoint singularities.

**Literature · unclear · 2026-12-29**

Moffatt and Dormy describe Y-shaped current-sheet ends in two-dimensional magnetic relaxation. Chen, Yeates and Russell numerically observe a saddle collapsing to a line in Dirichlet seminorm minimization and report the general collapse assertion as a conjecture. Neither establishes a generic endpoint classification for minimizing limits of area-preserving rearrangements. Smooth diffeomorphic images themselves remain smooth.

- [K. Moffatt and E. Dormy, Self-Exciting Fluid Dynamos, Cambridge University Press (2019)](<https://doi.org/10.1017/9781107588691.020>) — Chapter 16, pp. 441–462, summary on saddle points and Y-type ends of current sheets.
- [L. Chen, A. R. Yeates and A. J. B. Russell, Optimal unstirred state of a passive scalar, J. Fluid Mech. 911 (2021), A30](<https://doi.org/10.1017/jfm.2020.1154>) — §1 on Linardatos and the collapse conjecture, numerical T = 3 example of saddle collapse.

**Research priority · medium**

The two-peak disk example tests which relaxation of the smooth orbit permits an extremal with a gradient jump.

calculus of variations · fluid dynamics

[Back to 2002](#top)

## Problem 2002-8

**Cycle statistics for permuted blocks**

Find limiting proportions of cyclic and transitive cyclic permutations from three reversed blocks, and study cycle-length statistics for general permutations of random blocks.

[Statement p. 144](../../book/arnolds-problems.pdf#page=159) · [JSON](2002-8.json) · [p. 626 · Unsigned](../../book/arnolds-problems.pdf#page=640) · [p. 626 · V.I. Arnold](../../book/arnolds-problems.pdf#page=640)

**Book · partial**

The unsigned note gives two earlier sources. Arnold gives finite counts and examples that fail rotation equivalence. The asymptotic frequencies are the target.

**Literature · partial · 2026-12-29**

Pak and Redlich prove that at fixed total size n with uniform positive block lengths, the proportion of three-block reversals forming a single cycle tends to 6/π². Zorich reports more general limiting statistics for bands of cycles under lattice sampling in dilated regions. Those counts use a different sampling scheme and coarser data. I did not verify the fixed-n proportion conjugate to arbitrary rotations or the full law of the Young diagrams in the question.

- [I. Pak and A. Redlich, Long cycles in abc-permutations, Functional Analysis and Other Mathematics 2 (2008)](<https://www.math.ucla.edu/~pak/papers/abc4.pdf>) — Page 1, Main Theorem, and §4, transitive probability for fixed n.
- [A. Zorich, Arnold’s Problem on interval exchange permutations, Lecture 11 (7 April 2026)](<https://webusers.imj-prg.fr/~anton.zorich/Lectures2026/2026_M2_11.pdf>) — PDF pages 28 and 34–35, size cutoff, cycle versus band counts, and limit theorem attributed to Delecroix, Goujard, Zograf and Zorich.

**Research priority · medium**

A single long cycle, several cycles of equal length and a collection of bands retain different information about an interval exchange.

Related questions · [1958-1](../1958/README.md#problem-1958-1)

combinatorics · interval exchanges

[Back to 2002](#top)

## Problem 2002-9

**Pseudocomplex transformations**

Which homeomorphisms or bijections preserve complex subspaces in the vector, affine and projective settings beyond standard maps and their conjugates?

[Statement p. 144](../../book/arnolds-problems.pdf#page=159) · [JSON](2002-9.json) · [p. 627 · Unsigned](../../book/arnolds-problems.pdf#page=641) · [p. 627 · V.I. Arnold](../../book/arnolds-problems.pdf#page=641)

**Book · partial**

Arnold singles out real smooth cases. The question extends to homeomorphisms and arbitrary bijections.

**Literature · partial · 2026-12-29**

Gorinov and coauthors classify affine and projective subspace-preserving bijections in complex dimension at least two by semiaffine and projectively semilinear maps. For homeomorphisms the field automorphism reduces to identity or conjugation, whereas arbitrary bijections allow discontinuous field automorphisms. These theorems test affine or projective flats. They do not settle the literal vector-only version testing just subspaces through zero, where the induced map on lines leaves freedom within each line.

- [A. G. Gorinov, Pseudocomplex and pseudo(bi)quaternion mappings, Functional Analysis and Its Applications 38 (2004), 149–150](<https://www.mathnet.ru/eng/faa110>) — Opening definition and discussion of the affine and projective versions.
- [A. Gorinov, R. Howard, V. Johnson and G. F. McNulty, Maps That Must Be Affine or Conjugate Affine: A Problem of Vladimir Arnold, Arnold Mathematical Journal 6 (2020), 213–229](<https://doi.org/10.1007/s40598-020-00147-7>) — Introduction p. 214 explicitly identifies 2002-9. Theorems 7 and 11 give the injective affine and projective classifications.

**Research priority · medium**

The distinction between linear and translated subspaces is essential when interpreting the stated smooth rigidity.

Related questions · [2000-8](../2000/README.md#problem-2000-8) · [2002-10](../2002/README.md#problem-2002-10)

projective geometry · affine geometry

[Back to 2002](#top)

## Problem 2002-10

**Left and right quaternionic subspaces**

Extend the subspace-preserving questions of 2002-9 to quaternionic spaces, allowing maps to exchange left and right subspaces.

[Statement p. 145](../../book/arnolds-problems.pdf#page=160) · [JSON](2002-10.json) · [p. 627 · Unsigned](../../book/arnolds-problems.pdf#page=641)

**Book · unclear**

The unsigned entry cites the seminar list and refers to 2002-9, where Arnold lists papers on smooth versions. Neither note states a classification for the quaternionic maps allowing left and right subspaces to be exchanged.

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

Define quaternionization taking tetrahedral A₃ to icosahedral H₃ and complexification taking octahedral B₃ to H₃. Seek analogous operations on triangle, square and pentagon symmetries A₂, B₂, H₂.

[Statement p. 145](../../book/arnolds-problems.pdf#page=160) · [JSON](2002-11.json) · [p. 627 · Unsigned](../../book/arnolds-problems.pdf#page=641)

**Book · unclear**

The statement credits the complex tetrahedron–octahedron construction and explicitly asks for a definition of quaternionization. The comment supplies provenance only.

**Literature · unclear · 2026-12-29**

Arnold’s projective construction gives A₃ → B₃. Searching for the A₃, B₃, H₃ trinity and quaternionic reflection groups led to Dechant’s spinor construction, which takes the three root systems separately into four dimensions. I could not verify an operation producing H₃ from A₃ and H₂ from A₂ together with the proposed complexifications.

- [V. I. Arnold, Complexification of tetrahedron and pseudo-projective transformations, Functional Analysis and Its Applications 35 (2001), 241–246](<https://doi.org/10.1023/A:1013188721655>) — Abstract, extension from real to complex projective transformations preserving a quadruple.
- [P.-P. Dechant, From the Trinity (A₃, B₃, H₃) to an ADE correspondence, Proceedings of the Royal Society A, accepted manuscript (2018)](<https://eprints.whiterose.ac.uk/id/eprint/137902/1/PPD_Trinity.pdf>) — §2, Theorem 2.3, spinor induction from three to four dimensions.

**Research priority · medium**

A natural operation would need to account for both ranks while retaining the geometry behind the known complex case.

reflection groups · quaternions

[Back to 2002](#top)

## Problem 2002-12

**Caustics on the cotangent cylinder**

Extend cusp bounds and Sturm–Hurwitz zero estimates for periodic functions to exact Lagrangian curves in the cotangent cylinder, allowing multivalued potentials.

[Statement p. 145](../../book/arnolds-problems.pdf#page=160) · [JSON](2002-12.json) · [p. 628 · Unsigned](../../book/arnolds-problems.pdf#page=642) · [p. 628 · V.I. Arnold](../../book/arnolds-problems.pdf#page=642)

**Book · unclear**

Arnold discusses the Chekanov–Pushkar wave front result and leaves its applicability to these Lagrangian caustics undecided.

**Literature · partial · 2026-12-29**

Chekanov and Pushkar prove Hurwitz bounds for Legendrian knots in the component of the zero section. Under orthogonality of a selected front function to harmonics 1 through k, Theorem 7.4 gives at least 2k+2 Arnold λ-points, improved to 2k+4 at λ = (k+1)². Theorem 7.5 bounds critical points. I could not verify that these counts give the full caustic statement for arbitrary exact Lagrangians with multivalued potential.

- [Yu. V. Chekanov and P. E. Pushkar, Combinatorics of fronts of Legendrian links and the Arnol’d 4-conjectures, Russian Math. Surveys 60 (2005), 95–149](<https://doi.org/10.1070/RM2005v060n01ABEH000808>) — §§7.1–7.5, definitions and Theorems 7.3–7.5, pp. 124–126.

**Research priority · medium**

The central comparison is between critical points of the generalized curvature map and actual cusps of the parameter caustic.

Related questions · [1965-1](../1965/README.md#problem-1965-1) · [1965-2](../1965/README.md#problem-1965-2) · [1965-3](../1965/README.md#problem-1965-3) · [1966-4](../1966/README.md#problem-1966-4) · [1966-5](../1966/README.md#problem-1966-5) · [1972-17](../1972/README.md#problem-1972-17) · [1972-33](../1972/README.md#problem-1972-33) · [1976-39](../1976/README.md#problem-1976-39) · [2001-4](../2001/README.md#problem-2001-4) · [2002-13](../2002/README.md#problem-2002-13)

symplectic geometry · singularity theory

[Back to 2002](#top)

## Problem 2002-13

**Caustics over general algebraic curves**

For a plane curve C and polynomial P, study the parameter locus where P + Ax + By restricted to C fails to be Morse. Extend the Sturm–Hurwitz and caustic properties from 2002-12 to these curves.

[Statement p. 146](../../book/arnolds-problems.pdf#page=161) · [JSON](2002-13.json) · [p. 628 · Unsigned](../../book/arnolds-problems.pdf#page=642) · [p. 628 · V.I. Arnold](../../book/arnolds-problems.pdf#page=642)

**Book · partial**

Arnold discusses algebraicity and genus and explains the difficulty of deriving higher-genus caustic information from known oscillation theorems.

**Literature · partial · 2026-12-29**

Arnold relates singularities of the caustic for the family P + Ax + By on a plane curve to flattenings of the graph of the restricted polynomial. A convex base gives at least four flattenings. The discussion of nonconvex algebraic curves suggests a program. I did not verify higher-genus bounds or analogues of the alternating length and cusp barycenter identities in general.

- [V. I. Arnold, Astroidal geometry of hypocycloids and the Hessian topology of hyperbolic polynomials, Russian Math. Surveys 56 (2001), 1019–1083](<https://doi.org/10.1070/RM2001v056n06ABEH000452>) — p. 1070, discussion following formula (5) on planar points of the lifted curve and the convex case.

**Research priority · medium**

The determinant for flattenings may help distinguish cusp bounds that use convexity from those that depend on the genus of the base.

Related questions · [2000-9](../2000/README.md#problem-2000-9) · [2001-4](../2001/README.md#problem-2001-4) · [2002-12](../2002/README.md#problem-2002-12)

singularity theory · real algebraic geometry

[Back to 2002](#top)

## Problem 2002-14

**Which marked tori come from cubic fields?**

Characterize torus cell decompositions and distinguished lattice points realized by quotients of sails for integer matrices with three positive eigenvalues.

[Statement p. 146](../../book/arnolds-problems.pdf#page=161) · [JSON](2002-14.json) · [p. 629 · Unsigned](../../book/arnolds-problems.pdf#page=643) · [p. 630 · V.I. Arnold](../../book/arnolds-problems.pdf#page=644)

**Book · partial**

Arnold illustrates the decomposition for the cubic golden ratio and discusses statistics, leaving the general realization question.

**Literature · partial · 2026-12-29**

Karpenkov exhibits marked torus decompositions in infinite families, including two triangles sharing a diagonal with variable lattice marks. His 2017 problem list asks for all realizable periodic decompositions in a formulation recording lattice congruence types and face distances. This richer inverse problem does not on its own settle the precise marked version here.

- [O. N. Karpenkov, On tori triangulations associated with two-dimensional continued fractions of cubic irrationalities, arXiv:0911.3025 (2009 posting)](<https://arxiv.org/pdf/0911.3025>) — Proposition 3.1 and accompanying diagram, marked diagonal and fundamental domain
- [O. Karpenkov, Open problems in geometry of continued fractions, preprint (2017)](<https://arxiv.org/pdf/1712.01450>) — Problems 9 and 11 and definition before Conjecture 10, periodic realizability and extra integer data

**Research priority · high**

The two-triangle families allow one to vary the marks while holding the underlying cell structure fixed.

Related questions · [2000-12](../2000/README.md#problem-2000-12) · [2002-15](../2002/README.md#problem-2002-15) · [2003-9](../2003/README.md#problem-2003-9)

continued fractions · geometry of numbers

[Back to 2002](#top)

## Problem 2002-15

**Comparing periodic continued-fraction digits**

Compare limiting digit frequencies pooled over continued fraction periods of real irrational roots of x² + px + q = 0 with integer p,q and p² + q² ≤ N, and of real irrational eigenvalues of SL(2,Z) matrices whose squared entries sum to at most N.

[Statement p. 147](../../book/arnolds-problems.pdf#page=162) · [JSON](2002-15.json) · [p. 631 · Unsigned](../../book/arnolds-problems.pdf#page=645) · [p. 631 · V.I. Arnold](../../book/arnolds-problems.pdf#page=645)

**Book · unclear**

Arnold conjectures agreement of the two statistics and proposes numerical comparisons.

**Literature · partial · 2026-12-29**

Arnold later reports that in the matrix ball the mean eigenvalue period tends to two and digit 1 has frequency 1/2, contradicting the proposed common Gauss law. He credits Bykovsky’s school with Gauss statistics on the quadratic side, but Lerner reports the pooled-period proof unpublished. Lerner obtains Gauss with geometric position weights for the larger root, taking the disk limit first. I did not verify the exact pooled quadratic law or a full comparison for all digits. Eigenvector slopes would give a different problem.

- [V. Arnold, Problems for the seminar, ICTP, 2007–2008, IC/2008/004 (2008)](<https://www.osti.gov/etdeweb/servlets/purl/21078118>) — Problem 4, pp. 5–6, unimodular eigenvalue periods in the Euclidean matrix ball and the comparison with Gauss at digit 1.
- [V. I. Arnold, Continued fractions of square roots of rational numbers and their statistics, Russian Mathematical Surveys 62 (2007), 843–855](<https://doi.org/10.1070/RM2007v062n05ABEH004453>) — Abstract and discussion of the 1993 conjecture and its attribution to Bykovsky’s school.
- [E. Yu. Lerner, About statistics of periods of continued fractions of quadratic irrationalities, arXiv preprint (2009)](<https://arxiv.org/pdf/0904.0616>) — §1, pp. 1–2, Conjecture 1, remark on nonpublication and Theorem 1 with geometric weighting.

**Research priority · medium**

Sampling all digits of pooled periods assigns more weight to longer periods. The determinant restriction also changes which quadratics occur.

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

Study the number h(D) of SL₂(ℤ)-orbits of all integral forms mx² + kxy + ny² with D = 4mn − k² &lt; 0, including its asymptotics as D tends to −∞.

[Statement p. 148](../../book/arnolds-problems.pdf#page=163) · [JSON](2002-17.json)

**Book · unclear**

The statement cites Arnold’s Theorem 13 for finiteness at each negative determinant and asks for asymptotics separately.

**Literature · partial · 2026-12-29**

With positive discriminant Δ = −D, Diao’s 2026 preprint bounds the sum over nonsquare Δ &lt; X of primitive SL₂(ℤ) class numbers by O(X^(3/2) √(log log X)/(log X)^(3/2)). This concerns averages, whereas the problem asks for individual determinants and allows imprimitive forms and square Δ. The class number formula for primitive nonsquare discriminants involves a varying regulator.

- [Y. Diao, On the average of class numbers of indefinite binary quadratic forms, preprint (2026)](<https://arxiv.org/abs/2610.28001v1>) — §1.1, definition of h⁺, formula (1.3) and Theorem 1.1, pp. 1–3.

**Research priority · medium**

The square-discriminant cases and variation of the regulator should be separated before comparing conjectural growth rates.

number theory · quadratic forms

[Back to 2002](#top)

## Problem 2002-18

**When do values of a quadratic form multiply?**

Estimate the frequency of integral binary quadratic forms whose represented values are closed under products and describe the resulting semigroups.

[Statement p. 148](../../book/arnolds-problems.pdf#page=163) · [JSON](2002-18.json)

**Book · partial**

Arnold records closure for products of three represented values. The frequency question concerns closure for pairs.

**Literature · partial · 2026-12-29**

Aicardi counts perfect forms in small coefficient cubes and gives a growth lower bound from a sufficient parametrization. Aicardi and Timorin classify integral bilinear composition laws that realize multiplication of values. Their Conjecture 0.1 is the converse from value-set closure to existence of such a law. These results do not give a limiting probability or describe every resulting semigroup.

- [F. Aicardi, On the number of perfect binary quadratic forms, Experimental Mathematics 13:4 (2004)](<https://doi.org/10.1080/10586458.2004.10504554>) — Abstract, coefficient cubes and lower bound from the image of Q.
- [F. Aicardi and V. Timorin, On binary quadratic forms with semigroup property, preprint (2004), published in Proc. Steklov Inst. Math. 258 (2007)](<https://arxiv.org/pdf/math/0412145>) — Conjecture 0.1, p. 2, and Theorem 1.1 on integral normed pairings.

**Research priority · medium**

The counting problem requires a sampling convention and a distinction between closure of values and bilinear composition of representations.

number theory · quadratic forms

[Back to 2002](#top)

## Problem 2002-19

**Divisibility in Euler’s congruence**

For coprime positive integers a and n with n &gt; 1, classify divisors N of φ(n) for which a raised to φ(n)/N is congruent to +1 or −1 modulo n. Pay particular attention to a = 2 and odd n.

[Statement p. 149](../../book/arnolds-problems.pdf#page=164) · [JSON](2002-19.json)

**Book · unclear**

The statement recalls Euler’s theorem and singles out base two for odd moduli. It does not classify either sign.

**Literature · partial · 2026-12-29**

Elsawy’s preprint reports results for both sign classes with base two and power-of-two divisors. Its abstract identifies earlier cases studied by Arnold. This covers a restricted family and does not give a general classification for arbitrary coprime bases and divisors.

- [A. N. Elsawy, Generalization of Some Arithmetical Properties of Fermat-Euler Dynamical Systems, arXiv preprint (2009)](<https://arxiv.org/abs/0910.5704>) — Abstract, scope of the two families and comparison with Arnold’s original cases.

**Research priority · medium**

The two signs and the separate base-two example need to be tracked independently.

number theory

[Back to 2002](#top)

## Problem 2002-20

**Statistics of geometric progressions modulo an integer**

For coprime positive integers a and n, in what respects does the sequence aᵗ mod n, t = 1, 2, …, behave randomly?

[Statement p. 149](../../book/arnolds-problems.pdf#page=164) · [JSON](2002-20.json)

**Book · unclear**

Page 149 gives no criterion or conclusion. Nearby 2002-22 proposes a period comparison for base two.

**Literature · unclear · 2026-12-29**

Arnold compares orbit spacings with random points on a circle. Aicardi’s computations often give a normalized sum of squared spacings near 1.5, below the large-sample random benchmark of 2. Arnold explicitly describes this as experimental. Searches for the stochasticity parameter and residue spacings did not establish a general law for all coprime pairs or for temporal correlations.

- [V. I. Arnold, Topology and statistics of formulae of arithmetics, Russian Math. Surveys 58 (2003), 637–664](<https://doi.org/10.1070/RM2003v058n04ABEH000641>) — §2, pp. 641–644, definition of the normalized spacing statistic and report of experiments.

**Research priority · medium**

Gap statistics of an unordered orbit and correlations of successive terms measure different kinds of randomness.

number theory · dynamical systems

[Back to 2002](#top)

## Problem 2002-21

**Average and fluctuations of the totient ratio**

Give a precise averaging interpretation of the value 6/π² for φ(n)/n and describe oscillations, variance and other distributional properties.

[Statement p. 149](../../book/arnolds-problems.pdf#page=164) · [JSON](2002-21.json)

**Book · unclear**

The statement motivates the constant by coprimality and numerical observations but asks for the precise limiting assertion and its proof.

**Literature · solved · indirect · 2026-12-29**

With n uniform up to N, the limiting mean is 6/π². The full limiting law is the product of independent factors 1−Bₚ/p with P(Bₚ=1)=1/p over primes. The second moment from this law gives variance ∏ₚ(1−2/p²+1/p³)−(6/π²)². The distribution function is continuous and strictly increasing on [0,1], so fluctuations persist across the interval. This treats oscillation as empirical spread, distinct from errors in short-interval sums. The law is attributed to Schoenberg in 1928, with strict increase documented by 1936.

- [E. Kowalski, Arithmetic Randonnée: An introduction to probabilistic number theory, author’s text (2021)](<https://people.math.ethz.ch/~kowalski/probabilistic-number-theory.pdf>) — §1.4, Proposition 1.4.1, Remark 1.4.2 and Exercise 1.4.3, product law and mean. The variance is the second moment of that product less the squared mean.
- [G. Tenenbaum and V. Toulmonde, Sur le comportement local de la répartition de l’indicatrice d’Euler, Functiones et Approximatio 35 (2006), 321–338](<https://doi.org/10.7169/facm/1229442631>) — §1.1, formula (1.1) and historical attribution to Schoenberg’s 1928 and 1936 papers [6–7].
- [I.J. Schoenberg, Über die asymptotische Verteilung reeller Zahlen mod 1, Mathematische Zeitschrift 28 (1928), 171–199](<https://doi.org/10.1007/BF01181156>) — Original result cited indirectly via §1.4 and reference [108] in Kowalski.

**Research priority · medium**

The singular continuous law explains why a stable empirical mean coexists with large fluctuations of individual values.

number theory · probability

[Back to 2002](#top)

## Problem 2002-22

**The Fermat–Euler dynamical system**

For large odd n, do the units in a single orbit of doubling modulo n behave like a random set? Compare its length and the number of available residues using the probability of a repeated sample.

[Statement p. 149](../../book/arnolds-problems.pdf#page=164) · [JSON](2002-22.json) · [p. 633 · Unsigned](../../book/arnolds-problems.pdf#page=647)

**Book · unclear**

The unsigned comment gives numerical tables and distinguishes empirical trends from established asymptotic results.

**Literature · unclear · 2026-12-29**

A search for statistical tests of randomness in the Fermat–Euler system found Arnold’s comparison of neighboring spacings with those of randomly chosen residues. The reported computations suggest repulsion. They do not establish a limiting spacing law or an asymptotic random model for an individual orbit across large odd moduli.

- [V. I. Arnold, Ergodic and arithmetical properties of geometrical progression’s dynamics and of its orbits, Moscow Math. J. 5 (2005), 5–22](<https://www.mathjournals.org/mmj/vol5-1-2005/abst5-1-2005.html>) — First abstract, randomness parameter based on neighbor distances and numerical observations.

**Research priority · unranked**

Spacing statistics and collision probabilities probe different meanings of randomness for an orbit sampled without repetition.

number theory · dynamical systems

[Back to 2002](#top)
