# 2000 · Arnold’s Problems

<a id="top"></a>

[All years](../README.md#all-entries) · [Source edition](../../book/README.md) · [Review guide](../../CONTRIBUTING.md#evidence-and-status)

[2000-1](#problem-2000-1) · [2000-2](#problem-2000-2) · [2000-3](#problem-2000-3) · [2000-4](#problem-2000-4) · [2000-5](#problem-2000-5) · [2000-6](#problem-2000-6) · [2000-7](#problem-2000-7) · [2000-8](#problem-2000-8) · [2000-9](#problem-2000-9) · [2000-10](#problem-2000-10) · [2000-11](#problem-2000-11) · [2000-12](#problem-2000-12)

## Problem 2000-1

**Counting parabolic curves on polynomial graphs**

A. Ortiz-Rodríguez asks for the maximum counts of closed and of all parabolic curves on a real polynomial graph of degree D, including whether a quartic can have four closed components.

[Statement p. 132](../../book/arnolds-problems.pdf#page=147) · [JSON](2000-1.json)

**Book · open**

The statement explicitly leaves even the four-oval existence question for quartics open.

**Literature · partial · 2026-12-29**

Ortiz-Rodríguez and Sottile answer the explicit quartic existence question affirmatively with four ovals. For degree d ≥ 4, Bertrand and Brugallé obtain at least (d−2)² compact components. Exact maxima in general, including the count of all components, need more evidence.

- [A. Ortiz-Rodríguez and F. Sottile, Real Hessian Curves (2005 preprint, revised 2006)](<https://arxiv.org/pdf/math/0504040>) — Introduction, pp. 1–2, for attribution, numbering and upper bound. Theorem 2 realizes four ovals.
- [B. Bertrand and E. Brugallé, On the number of connected components of the parabolic curve (2009 preprint, published 2010)](<https://arxiv.org/pdf/0904.4652>) — Introduction, pp. 1–2, and Theorem 1.1 for the general lower bound.

**Research priority · medium**

The quartic example supplies a test case. The compact and total component counts may require different constructions.

Related questions · [2001-1](../2001/README.md#problem-2001-1) · [2002-1](../2002/README.md#problem-2002-1)

real algebraic geometry · Hessian topology

[Back to 2000](#top)

## Problem 2000-2

**Parabolic curves on projective surfaces**

A. Ortiz-Rodríguez asks how many parabolic curves a degree D surface in real projective three-space can carry and how this maximum grows with D.

[Statement p. 133](../../book/arnolds-problems.pdf#page=148) · [JSON](2000-2.json)

**Book · partial**

The question reports a factor of about twenty between known constructions and an upper bound at the leading cubic order.

**Literature · partial · 2026-12-29**

For smooth parabolic curves, Bertrand and Brugallé construct d(d−2)² components and report the upper bound 2d(d−2)(5d−12)+2. The construction gives a cubic lower bound for the printed maximum. The precise leading constant and the maximum in the full question remain unsettled by this argument.

- [B. Bertrand and E. Brugallé, On the number of connected components of the parabolic curve (2009 preprint, published 2010)](<https://arxiv.org/pdf/0904.4652>) — Introduction, p. 1, for the ID and upper bound. Corollary 1.2, p. 2, for the lower bound using Theorem 1.1.

Related questions · [2001-2](../2001/README.md#problem-2001-2) · [2002-2](../2002/README.md#problem-2002-2)

real algebraic geometry · differential geometry

[Back to 2000](#top)

## Problem 2000-3

**Components of hyperbolic binary forms**

Count connected components of degree D real binary forms with indefinite Hessian off the origin and test the suggested linear growth.

[Statement p. 133](../../book/arnolds-problems.pdf#page=148) · [JSON](2000-3.json)

**Book · partial**

Arnold records connectedness in degrees three and four and at least two components for degree six.

**Literature · partial · 2026-12-29**

Gómez-Gutiérrez and Ortiz-Rodríguez report exactly (D−1)/2 components for odd D ≥ 3 and D/2 for even D ≥ 6. Distinct indices separate components, giving a lower bound. The converse in the cited preprint requires review. On p. 7 the authors project a homotopy of triples (F,F′,F″) onto its first coordinate. The text does not show that intermediate triples are derivative triples of that coordinate, or that it stays the restriction of a degree-D polynomial. This observation concerns the preprint argument and does not refute the count. Check the published proof before accepting the classification.

- [heineken11, Four entries from Arnold’s seminar, GitHub manuscript, commit 4262808](<https://github.com/heineken11/Solution-to-Arnold-s-Problems/blob/4262808395ee6941476c43bd3e77f130679d0f06/notes/Arnold-problems.tex#L137-L252>) — Theorem 3, the inverse-phase interpolation, the low-degree cases and the source note. The final note distinguishes the polynomial question.
- [V. A. Gómez-Gutiérrez and A. Ortiz-Rodríguez, On an Arnold’s Conjecture Concerning the Space of Hyperbolic Homogeneous Polynomials (2025 preprint, revised 2026)](<https://arxiv.org/pdf/2503.12219v3>) — Introduction, pp. 2–3, identifies the growth question on p. 139 of the book. Theorems 2.1–2.3 and the projection step on p. 7 concern polynomial components.
- [V. A. Gómez-Gutiérrez and A. Ortiz-Rodríguez, On an Arnold’s Conjecture Concerning the Space of Hyperbolic Homogeneous Polynomials, Revista de la Real Academia de Ciencias Exactas, Físicas y Naturales, Serie A, Matemáticas (2026)](<https://doi.org/10.1007/s13398-026-01897-3>) — Published article corresponding to the cited preprint. The proof observation above is limited to arXiv v3.

Related questions · [2001-3](../2001/README.md#problem-2001-3) · [2002-3](../2002/README.md#problem-2002-3) · [2002-4](../2002/README.md#problem-2002-4)

real algebraic geometry · Hessian topology

[Back to 2000](#top)

## Problem 2000-4

**Lines and embedded circles in the projective plane**

Compare numbers of arrangement types for generic lines and noncontractible circles in the projective plane, then consider affine and spatial versions with controlled intersections or knotting.

[Statement p. 133](../../book/arnolds-problems.pdf#page=148) · [JSON](2000-4.json)

**Book · unclear**

The statement extends the projective comparison to affine and spatial versions without giving estimates.

**Literature · partial · 2026-12-29**

For affine arrangements Felsner, Pilz and Schnider contrast 2^Θ(n log n) line types with 2^Θ(n²) types even for approaching pseudolines, which cross pairwise once. This establishes a growth gap in a restricted model. Generic projective noncontractible circles in the statement have no one-crossing condition. The unrestricted projective comparison, prescribed intersection counts for other affine embeddings and spatial knotting bounds require separate treatment.

- [S. Felsner, A. Pilz and P. Schnider, Arrangements of Approaching Pseudo-Lines, arXiv version (2020)](<https://arxiv.org/abs/2001.08419>) — Abstract and introduction, affine definition and comparison of numbers of isomorphism classes.

**Research priority · medium**

Fixing pairwise intersection numbers separates stretchability from complexity caused by repeated crossings.

combinatorics · topology

[Back to 2000](#top)

## Problem 2000-5

**A scaling law for volcanic eruptions**

Can one justify the reported growth like V^(−3/2) as V decreases for the number of Piton de la Fournaise eruptions emitting less than volume V?

[Statement p. 133](../../book/arnolds-problems.pdf#page=148) · [JSON](2000-5.json)

**Book · unclear**

The statement cites a proposed empirical scaling and asks for its explanation. The printed less-than threshold conflicts with the stated direction of growth.

**Literature · partial · 2026-12-29**

Lahaie and coauthors model threshold-driven magma transfer and fit simulated cumulative volumes to 76 eruptions from 1920–1992. This gives a proposed mechanism for power-law behaviour. The scan says volume less than V, whose count cannot increase when V decreases. Neither the threshold direction nor a derivation of the stated −3/2 exponent for that count is supported by the fit.

- [F. Lahaie, J.-R. Grasso, P. Marcenac and S. Giroux, Modélisation de la dynamique auto-organisée des éruptions volcaniques, C. R. Acad. Sci. Paris IIa 323 (1996), 569–574](<https://www.persee.fr/doc/cras_1251-8050_1996_num_323_7_27262?pageId=T2_570>) — English summary on p. 570 and Fig. 3, cumulative volume distribution and simulation.

**Research priority · medium**

A density, an exceedance count and a lower cumulative count have different scaling interpretations. Identifying the measured quantity comes first.

mathematical physics · scaling laws

[Back to 2000](#top)

## Problem 2000-6

**Metabolic rate and body mass**

Explain why a three-quarter power of mass might describe metabolic rate among similar organisms.

[Statement p. 133](../../book/arnolds-problems.pdf#page=148) · [JSON](2000-6.json)

**Book · unclear**

The statement contrasts the reported exponent with the surface-area prediction and cites West, Brown and Enquist without evaluating their proposed explanation.

**Literature · partial · 2026-12-29**

West, Brown and Enquist obtain three-quarter scaling in a model of space-filling branching transport networks with size-independent terminal units and minimized energy loss. White and Seymour instead report an exponent consistent with two-thirds for mammalian basal metabolism after controlling for confounders. These are a conditional explanation and contrasting interspecies evidence. Neither establishes a universal exponent within a species, as in the human example.

- [G. B. West, J. H. Brown and B. J. Enquist, A general model for the origin of allometric scaling laws in biology, Science 276 (1997), 122–126](<https://doi.org/10.1126/science.276.5309.122>) — Abstract, transport model assumptions and predicted metabolic scaling.
- [C. R. White and R. S. Seymour, Mammalian basal metabolic rate is proportional to body mass²ᐟ³, PNAS 100 (2003), 4046–4049](<https://doi.org/10.1073/pnas.0436428100>) — Abstract and results on the corrected mammalian basal metabolic rate exponent.

**Research priority · medium**

Within-species scaling and interspecies regression need separate empirical tests.

mathematical biology · scaling laws

[Back to 2000](#top)

## Problem 2000-7

**Scaling of island species and cell diversity**

Explain the reported scaling of island species counts as area to the ¼ power and of cell-type counts as the square root of gene number. Compare Kolmogorov’s square-root law for the radius of a typical minimal computing network.

[Statement p. 134](../../book/arnolds-problems.pdf#page=149) · [JSON](2000-7.json) · [p. 617 · V.I. Arnold](../../book/arnolds-problems.pdf#page=631)

**Book · unclear**

Arnold gives references for the species–area relation. The short comment supplies no common derivation of the exponents.

**Literature · partial · 2026-12-29**

Sólymos and Lele discuss the lognormal abundance model behind the quarter-power prediction and estimate a global island slope of 0.228 with substantial local variation. For the cell-type analogy, Samuelsson and Troein prove that the mean number of attractors in the Kauffman network model grows faster than any power. That model result does not measure actual cell types or derive the proposed common scaling with computer radius.

- [P. Sólymos and S. R. Lele, Global pattern and local variation in species–area relationships, Global Ecol. Biogeogr. 21 (2012), 109–120](<https://ftp-public.abmi.ca/home/publications/documents/356_Solymos_etal_2012-01-01_SpeciesAreaRelationships.pdf>) — p. 109, abstract and introduction, island data and lognormal prediction.
- [B. Samuelsson and C. Troein, Superpolynomial growth in the number of attractors in Kauffman networks, Phys. Rev. Lett. 90 (2003), 098701](<https://doi.org/10.1103/PhysRevLett.90.098701>) — Abstract, growth of the ensemble mean. Earlier version at arXiv:cond-mat/0211020.

**Research priority · medium**

The model predictions depend on whether one averages over networks, organisms or islands.

mathematical biology · scaling laws

[Back to 2000](#top)

## Problem 2000-8

**Bijections preserving complex subspaces**

Classify homeomorphisms and arbitrary bijections preserving complex subspaces in vector or projective space, testing whether conjugation and linear or projective maps exhaust the possibilities.

[Statement p. 134](../../book/arnolds-problems.pdf#page=149) · [JSON](2000-8.json) · [p. 618 · M.B. Sevryuk](../../book/arnolds-problems.pdf#page=632)

**Book · partial**

Sevryuk cites the smooth projective result. The question specifically raises lower regularity and general bijections.

**Literature · partial · 2026-12-29**

For projective dimension at least two, line-preserving bijections are semilinear. Continuity restricts the field automorphism to identity or conjugation, while discontinuous automorphisms are available with choice. The projective argument leaves the projective line and the vector formulation with only linear subspaces through zero untreated, in particular the freedom within each ray.

- [A. Corichi, Quantum Superposition Principle and Geometry, arXiv version (2004, revised 2026)](<https://arxiv.org/abs/quant-ph/0407242>) — Theorem 3, first paragraph of the proof on p. 6, before the extra symplectic hypothesis is used.
- [P.B. Larson and J. Zapletal, Discontinuous homomorphisms, selectors and automorphisms of the complex field, arXiv version (2018)](<https://arxiv.org/abs/1803.02740>) — Introduction, p. 2, automorphisms under choice and the contrast with weaker assumptions.

**Research priority · medium**

A classification on vectors must specify whether all affine translates are included and which radial changes are allowed.

Related questions · [2002-9](../2002/README.md#problem-2002-9) · [2002-10](../2002/README.md#problem-2002-10)

projective geometry · linear algebra

[Back to 2000](#top)

## Problem 2000-9

**Sturm–Hurwitz bounds on plane curves**

Extend the oscillation theorem and associated caustic constraints from the circle to algebraic plane curves of prescribed genus, including singular rational examples.

[Statement p. 134](../../book/arnolds-problems.pdf#page=149) · [JSON](2000-9.json) · [p. 618 · M.B. Sevryuk](../../book/arnolds-problems.pdf#page=632)

**Book · partial**

Sevryuk credits Natanzon with extensions of Sturm–Hurwitz to higher genus and tensors. Further constraints on caustics are addressed in 2002-13.

**Literature · partial · 2026-12-29**

Natanzon’s real trigonometric tensor expansion starting at n gives at least 2n − g zeros on the real ovals under the hypotheses of Theorem 7.3, including n &gt; g/2 for weights 0 and 1. This extends oscillation theory on smooth dividing real curves. It does not by itself count unavoidable caustic singularities, give an alternating length identity, or handle the singular cubic y² = x² + x³.

- [S. M. Natanzon, Trigonometric tensors on algebraic curves of arbitrary genus. An analogue of the Sturm–Hurwitz theorem, Russian Math. Surveys 50 (1995), 1286–1287](<https://doi.org/10.1070/RM1995v050n06ABEH002666>) — Theorem 2, pp. 1286–1287, for curves whose real part separates the complex curve.
- [S. M. Natanzon, Moduli of real algebraic surfaces, and their superanalogues. Differentials, spinors, and Jacobians of real curves, Russian Math. Surveys 54 (1999), 1091–1147](<https://www.mathnet.ru/eng/rm229>) — Theorem 7.3 and the following remark, pp. 1119–1120.

**Research priority · medium**

The nodal rational cubic is a test case for separating effects of the genus from those of singular branches.

Related questions · [1996-5](../1996/README.md#problem-1996-5) · [2002-13](../2002/README.md#problem-2002-13)

singularity theory · real algebraic geometry

[Back to 2000](#top)

## Problem 2000-10

**Phase transitions in optimal control**

How do optimal controls and the maximal long-time mean of a smooth objective lose smoothness in families with compact state and control manifolds, for a fixed initial state or when optimizing over it?

[Statement p. 135](../../book/arnolds-problems.pdf#page=150) · [JSON](2000-10.json) · [p. 620 · M.B. Sevryuk](../../book/arnolds-problems.pdf#page=634)

**Book · unclear**

Sevryuk points to Arnold’s work on mean optimization and the example that motivated it. The comment does not give a classification.

**Literature · partial · 2026-12-29**

Arnold describes jumps in the first or second derivative of the optimal mean for generic one-parameter families with restricted strategies. He explicitly cautions that even on the circle this need not describe optimization over all controls. This leaves the general strategy and value singularities for fixed or optimized initial conditions unresolved by that result.

- [V. I. Arnold, Optimization in Mean and Phase Transitions in Controlled Dynamical Systems, Funct. Anal. Appl. 36 (2002), 83–92](<https://doi.org/10.4213/faa186>) — Theorem 2 and the discussion on p. 90 limiting its scope to special admissible strategies.

**Research priority · medium**

The circle case already tests whether allowing arbitrary controls changes the list of singularities.

Related questions · [2000-11](../2000/README.md#problem-2000-11) · [2002-5](../2002/README.md#problem-2002-5)

optimal control · dynamical systems

[Back to 2000](#top)

## Problem 2000-11

**Extremal averages under density constraints**

Study phase transitions in the largest normalized mean of a smooth function when the density varies between prescribed positive smooth bounds.

[Statement p. 136](../../book/arnolds-problems.pdf#page=151) · [JSON](2000-11.json) · [p. 620 · Unsigned](../../book/arnolds-problems.pdf#page=634)

**Book · unclear**

The unsigned comment points to Arnold’s 2002 variational paper and to 2000-10, which describes the control motivation without specifying transition laws.

**Literature · partial · 2026-12-29**

Arnold studies the same upper and lower density constraints and reports topologically forced nonsmooth dependence of optimal means and strategies, including logarithmic singularities in even dimension. The abstract does not specify all genericity assumptions or a classification for arbitrary parameter families.

- [V. I. Arnold, On a Variational Problem Connected with Phase Transitions of Means in Controllable Dynamical Systems, Nonlinear Problems in Mathematical Physics and Related Topics I (2002), 23–34](<https://doi.org/10.1007/978-1-4615-0777-2_2>) — Chapter abstract, density constraints and logarithmic singularities.

**Research priority · medium**

Changes in level-set topology can affect both the maximal mean and the optimizing density.

Related questions · [2000-10](../2000/README.md#problem-2000-10) · [2002-6](../2002/README.md#problem-2002-6)

optimization · analysis

[Back to 2000](#top)

## Problem 2000-12

**Torus decompositions from cubic irrationalities**

For small SL(3,Z) matrices with positive irrational real eigenvalues, tabulate quotient tori of sails with all face lattice points marked. Compare face types, lattice lengths, vertex degrees and joint shape statistics under equal or area weighting with random octants, integer hulls of smooth bodies and planar Voronoi cells.

[Statement p. 136](../../book/arnolds-problems.pdf#page=151) · [JSON](2000-12.json) · [p. 620 · V.I. Arnold](../../book/arnolds-problems.pdf#page=634) · [p. 621 · M.B. Sevryuk](../../book/arnolds-problems.pdf#page=635)

**Book · partial**

Sevryuk cites results on periodicity and statistics of sails. The proposed tables and their detailed comparisons go beyond this survey.

**Literature · partial · 2026-12-29**

Karpenkov gives explicit face coordinates, identifications and lattice markings in special families. One two-triangle torus has b interior lattice points on its diagonal, with a positive-spectrum symmetry A⁻². His separate classification through entrywise absolute sum six allows other signs and determinants. Its diagrams classify types and do not provide the requested marked sample in the positive SL(3,Z) ensemble. The weighted comparisons and correlations across the proposed models remain unverified.

- [O. N. Karpenkov, On tori triangulations associated with two-dimensional continued fractions of cubic irrationalities, arXiv:0911.3025 (2009)](<https://arxiv.org/pdf/0911.3025>) — §3, Proposition 3.1 and proof, pp. 6–7, generators, side pairings and lattice points on BD.
- [O. Karpenkov, On two-dimensional continued fractions for the integer hyperbolic matrices with small norm, arXiv:0911.3040 (2009)](<https://arxiv.org/pdf/0911.3040>) — pp. 1–2, definition of H and diagrams following Theorem 1 for norms five and six.
- [O. Karpenkov, Constructing multidimensional periodic continued fractions in the sense of Klein, arXiv:math/0411031v3 (2008)](<https://arxiv.org/pdf/math/0411031>) — §4, Theorem 4.3, sufficient conditions for verifying a proposed fundamental domain.

**Research priority · unranked**

The same two triangles can carry different numbers of marked points. A table of combinatorial types alone loses that information.

Related questions · [1993-11](../1993/README.md#problem-1993-11) · [1993-33](../1993/README.md#problem-1993-33) · [2002-14](../2002/README.md#problem-2002-14) · [2003-9](../2003/README.md#problem-2003-9)

geometry of numbers · continued fractions

[Back to 2000](#top)
