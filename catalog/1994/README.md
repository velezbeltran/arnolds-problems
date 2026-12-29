# 1994 · Arnold’s Problems

<a id="top"></a>

[All years](../README.md#all-entries) · [Source edition](../../book/README.md) · [Review guide](../../CONTRIBUTING.md#evidence-and-status)

[1994-1](#problem-1994-1) · [1994-2](#problem-1994-2) · [1994-3](#problem-1994-3) · [1994-4](#problem-1994-4) · [1994-5](#problem-1994-5) · [1994-6](#problem-1994-6) · [1994-7](#problem-1994-7) · [1994-8](#problem-1994-8) · [1994-9](#problem-1994-9) · [1994-10](#problem-1994-10) · [1994-11](#problem-1994-11) · [1994-12](#problem-1994-12) · [1994-13](#problem-1994-13) · [1994-14](#problem-1994-14) · [1994-15](#problem-1994-15) · [1994-16](#problem-1994-16) · [1994-17](#problem-1994-17) · [1994-18](#problem-1994-18) · [1994-19](#problem-1994-19) · [1994-20](#problem-1994-20) · [1994-21](#problem-1994-21) · [1994-22](#problem-1994-22) · [1994-23](#problem-1994-23) · [1994-24](#problem-1994-24) · [1994-25](#problem-1994-25) · [1994-26](#problem-1994-26) · [1994-27](#problem-1994-27) · [1994-28](#problem-1994-28) · [1994-29](#problem-1994-29) · [1994-30](#problem-1994-30) · [1994-31](#problem-1994-31) · [1994-32](#problem-1994-32) · [1994-33](#problem-1994-33) · [1994-34](#problem-1994-34) · [1994-35](#problem-1994-35) · [1994-36](#problem-1994-36) · [1994-37](#problem-1994-37) · [1994-38](#problem-1994-38) · [1994-39](#problem-1994-39) · [1994-40](#problem-1994-40) · [1994-41](#problem-1994-41) · [1994-42](#problem-1994-42) · [1994-43](#problem-1994-43) · [1994-44](#problem-1994-44) · [1994-45](#problem-1994-45) · [1994-46](#problem-1994-46) · [1994-47](#problem-1994-47) · [1994-48](#problem-1994-48) · [1994-49](#problem-1994-49) · [1994-50](#problem-1994-50) · [1994-51](#problem-1994-51) · [1994-52](#problem-1994-52) · [1994-53](#problem-1994-53)

## Problem 1994-1

**Equator intersections of pseudofunctions**

Show that an immersed area-bisecting loop on the sphere deformable to an equator without producing a proper half-area subloop meets every equator.

[Statement p. 98](../../book/arnolds-problems.pdf#page=113) · [JSON](1994-1.json)

**Book · solved**

The statement credits Givental with the equator-intersection result in a more general Lagrangian setting.

**Literature · solved · indirect · 2026-12-29**

Arnold’s 1995 account attributes at least two intersections with every great circle to Givental’s 1990 work. The precise pseudofunction definition requires the whole loop to bisect area modulo the sphere’s area throughout the deformation and excludes half-area subloops throughout. This is the area-preserving reading of the book. A deformation that preserves only the subloop condition is outside that statement. The date is an indirect upper bound.

- [V. I. Arnold, The geometry of spherical curves and the algebra of quaternions, Russian Math. Surveys 50:1 (1995), 1–68](<https://webhomes.maths.ed.ac.uk/~v1ranick/papers/arnold5.pdf>) — p. 63, definition and Givental’s theorem, and bibliography [14].
- [A. B. Givental, Nonlinear generalization of the Maslov index, Adv. Soviet Math. 1 (1990), 71–103](<https://doi.org/10.1090/advso/001/04>) — Original work cited in Arnold’s [14]. The sphere specialization was checked through Arnold.

**Research priority · medium**

Legendrian lifting explains why the restriction on proper subloops matters even when the total area is fixed.

symplectic geometry · spherical curves

[Back to 1994](#top)

## Problem 1994-2

**Four inflections of spherical pseudofunctions**

Prove that every spherical pseudofunction in the sense of 1994-1 has at least four inflection points.

[Statement p. 98](../../book/arnolds-problems.pdf#page=113) · [JSON](1994-2.json) · [p. 553 · S.L. Tabachnikov](../../book/arnolds-problems.pdf#page=567)

**Book · partial**

Tabachnikov cites the four-inflection theorem for embedded spherical curves that bisect area, leaving the extra freedom of immersions to consider.

**Literature · partial · 2026-12-29**

Ghomi bounds the number of inflections plus twice the number of double-point pairs for regular spherical curves whose convex hull contains the center. This yields four inflections in the embedded case. The pseudofunction definition permits self-intersections while restricting the homotopy and the areas of proper subloops. I found no deduction of four inflections under those restrictions alone.

- [M. Ghomi, Tangent lines, inflections, and vertices of closed curves, preprint (2012)](<https://arxiv.org/pdf/1201.1515>) — Theorem 1.2, inequality (4) and its specialization to simple regular curves.

**Research priority · medium**

A useful test is whether the area restriction rules out examples in which double points replace inflections in Ghomi’s bound.

differential geometry · spherical curves

[Back to 1994](#top)

## Problem 1994-3

**Half-area loops on a cylinder**

On S¹ × I consider half-area immersed loops deformable to a disk boundary through half-area immersions without proper half-area subloops. Prove they meet the equator and investigate four inflections for the central and Archimedean projections.

[Statement p. 98](../../book/arnolds-problems.pdf#page=113) · [JSON](1994-3.json)

**Book · partial**

The statement records four inflections in both senses for zero-area perturbations of the equator. It asks separately about equator intersection and the full class of 0-pseudofunctions.

**Literature · unclear · 2026-12-29**

Arnold’s survey distinguishes Chekanov’s quasifunctions on the cylinder, homotopic to its equator, and Givental’s pseudofunctions on the sphere. It treats a four-zero condition for a single-valued graph. Searches for 0-pseudofunctions and cylindrical inflections did not establish either equator intersection for the disk-boundary homotopy class or four inflections under the two projections.

- [V. I. Arnold, Topological problems of the theory of wave propagation, Russian Mathematical Surveys 51 (1996), 1–47](<https://www.mathnet.ru/eng/rm919>) — §6, pp. 25–26, Chekanov and Givental theorems and cylinder graph discussion

**Research priority · medium**

The winding class must be tracked when applying zero-section intersection results to immersed loops.

symplectic geometry · differential geometry

[Back to 1994](#top)

## Problem 1994-4

**Inflection bounds for Chebyshev systems**

For an embedded curve on S² meeting a great circle 2k times, put the stated lower bound of 2k inflections in a symplectic or contact framework and extend it to general Chebyshev systems.

[Statement p. 98](../../book/arnolds-problems.pdf#page=113) · [JSON](1994-4.json)

**Book · unclear**

The statement supplies the spherical 2k bound as a starting point without a symplectic or contact extension.

**Literature · unclear · 2026-12-29**

Searches on spherical inflections, great-circle crossings and Chebyshev systems found Tabachnikov’s sign-change and orthogonality results. These use a scalar function on the circle and permit a reparametrization. I found no identification of the 2k crossings with hypotheses forcing 2k inflections by this method, nor the requested general contact formulation.

- [S. Tabachnikov, Converse Sturm-Hurwitz-Kellogg theorem and related results, arXiv preprint (2007)](<https://arxiv.org/abs/0710.5902>) — Abstract, orthogonality to an n-dimensional Chebyshev system and n+1 sign changes.

**Research priority · medium**

An extension needs a geometric interpretation of both intersections and inflections in a Chebyshev system.

Related questions · [1981-9](../1981/README.md#problem-1981-9)

differential geometry · contact geometry

[Back to 1994](#top)

## Problem 1994-5

**Projecting and lifting convex curves**

Does every convex curve in ℝ²ⁿ admit a convex projection two dimensions lower or a convex lift two dimensions higher, and what holds projectively?

[Statement p. 99](../../book/arnolds-problems.pdf#page=114) · [JSON](1994-5.json) · [p. 553 · V.D. Sedykh](../../book/arnolds-problems.pdf#page=567)

**Book · solved**

Sedykh reports that Anisov gave affirmative answers to the projection and lifting questions.

**Literature · solved · indirect · 2026-12-29**

Sedykh explicitly credits Anisov with affirmative answers to this entry, covering projection and lifting under the convexity condition counting multiplicities. I verified the publication but could not check its theorem text separately for the odd-dimensional projective case. The full scope and the 1998 upper date bound rest on Sedykh’s retrospective attribution.

- [S. S. Anisov, Convex curves in RPⁿ, Proc. Steklov Inst. Math. 221 (1998), 3–39](<https://www.mathnet.ru/eng/tm632>) — Publication identified in Sedykh’s comment, Russian original pp. 9–47.
- [V. D. Sedykh, comment on 1994-5, Arnold’s Problems (2005)](<https://doi.org/10.1007/b138219>) — Page 553, affirmative answers attributed to Anisov [1].

**Research priority · medium**

Checking the projective parity conditions directly would clarify how the lift is constructed outside an affine chart.

convex geometry · projective geometry

[Back to 1994](#top)

## Problem 1994-6

**Persistence of four flattening points**

How far can a convex plane curve deform in space while retaining four flattenings, and does keeping both curve and dual embedded and unknotted suffice?

[Statement p. 99](../../book/arnolds-problems.pdf#page=114) · [JSON](1994-6.json) · [p. 553 · V.D. Sedykh](../../book/arnolds-problems.pdf#page=567) · [p. 553 · R. Uribe-Vargas](../../book/arnolds-problems.pdf#page=567)

**Book · partial**

Sedykh cites Arnold’s admissible homotopies and invariants, while Uribe-Vargas proposes preserving the knot of Frenet frames as a more general sufficient condition.

**Literature · partial · 2026-12-29**

Sedykh recalls the four-flattening theorem for smooth embedded curves without inflections on the boundary of their convex hull. His admissibility conditions also exclude particular tangencies and repeated osculating planes. The source does not establish that unknottedness and embeddedness of the curve and its dual suffice, or settle the Frenet-frame conjecture in the second comment.

- [V. D. Sedykh, Some invariants of admissible homotopies of space curves, Funct. Anal. Appl. 35 (2001), 284–293](<https://api.newton.ac.uk/website/v0/events/preprints/NI00020>) — Preprint p. 1, abstract and introduction, convex-hull theorem and admissibility conditions.

**Research priority · medium**

A deformation preserving the two knot types might still cross an osculation stratum that changes the flattening count.

Related questions · [1988-11](../1988/README.md#problem-1988-11) · [1998-6](../1998/README.md#problem-1998-6)

differential geometry · knot theory

[Back to 1994](#top)

## Problem 1994-7

**Contact invariance of self-linking numbers**

Do contactomorphisms of the unit cotangent bundle of the plane preserving circle orientation and plane coorientation preserve all the Legendrian self-linking numbers?

[Statement p. 99](../../book/arnolds-problems.pdf#page=114) · [JSON](1994-7.json)

**Book · solved**

The statement credits Giroux with invariance and distinguishes the separate question of connectedness of the contactomorphism group.

**Literature · partial · 2026-12-29**

Giroux’s Theorem 1 includes the interior of the disk and would supply the connectedness argument suggested in the book. Giroux and Massot later invalidate that proof, including Lemma 19 used for the interior. They retain the disk result relative to the boundary, sufficient for contactomorphisms supported away from infinity. I could not confirm the book’s independent attribution for unrestricted maps or a corrected argument at infinity.

- [E. Giroux, Sur les transformations de contact au-dessus des surfaces, arXiv version (2001)](<https://arxiv.org/pdf/math/0102009>) — Theorem 1, disk case pp. 10–12 and interior argument on p. 14.
- [E. Giroux and P. Massot, On the contact mapping class group of Legendrian circle bundles, arXiv version (2015)](<https://arxiv.org/pdf/1506.01162>) — §2, disk base case on p. 9, and §3.1 erratum on Proposition 10, Lemma 19 and Theorem 1.

**Research priority · medium**

The issue at infinity is absent for maps supported in a compact solid torus.

contact geometry · knot theory

[Back to 1994](#top)

## Problem 1994-8

**Bennequin inequality in cotangent bundles**

Find a Bennequin-type inequality for Legendrian curves in the unit cotangent bundle of a surface.

[Statement p. 99](../../book/arnolds-problems.pdf#page=114) · [JSON](1994-8.json) · [p. 554 · S.L. Tabachnikov](../../book/arnolds-problems.pdf#page=568)

**Book · partial**

Tabachnikov reports upper bounds in terms of HOMFLY and Kauffman polynomials for links in the plane’s contact-element space.

**Literature · partial · 2026-12-29**

For the plane’s contact-element space, identified with the contact solid torus J¹(S¹), the Kauffman bound is tb(L) ≤ −degₐ F_L in Lavrov and Rutherford’s conventions. Chmutov, Goryunov and Murakami also bound the minimum Bennequin–Tabachnikov number for regular representatives via HOMFLY. These results do not supply a formula for every base surface.

- [M. Lavrov and D. Rutherford, Generalized normal rulings and invariants of Legendrian solid torus links, Pacific J. Math. 258 (2012)](<https://msp.org/pjm/2012/258-2/pjm-v258-n2-p08-s.pdf>) — §2, equation (2.4), attribution and degree convention for the solid torus.
- [S. Chmutov, V. Goryunov and H. Murakami, Regular Legendrian knots and the HOMFLY polynomial of immersed plane curves, Math. Ann. 317 (2000), 389–413](<https://doi.org/10.1007/s002080000057>) — Theorem 5.4, regular representatives in ST*ℝ².

**Research priority · medium**

A general surface formulation has to accommodate nontrivial knot homology and the framing convention.

contact geometry · knot theory

[Back to 1994](#top)

## Problem 1994-9

**Flat symplectic transport for A₂ surfaces**

Does the universal Milnor fibration of the A₂ surface singularity in ℂ³ admit a flat symplectic connection?

[Statement p. 99](../../book/arnolds-problems.pdf#page=114) · [JSON](1994-9.json) · [p. 555 · V.I. Arnold](../../book/arnolds-problems.pdf#page=569)

**Book · unclear**

Arnold sketches a construction with branched double covers and identifies extension to the discriminant as an unresolved step.

**Literature · partial · 2026-12-29**

Gong, Wang and Xue describe the monodromy of the compact Milnor fibers up to symplectic isotopy. Their flat transport on a larger family would restrict only if the horizontal spaces were tangent to the slice. Appendix C singles out the flat connection question as separate.

- [W. Gong, Z. W. Wang and J. Xue, Dynkin plumbing, Dehn twists and entropy production, preprint (2026)](<https://arxiv.org/abs/2611.39272v1>) — Appendix C, p. 27, paragraph on 1994-9 and Theorems A and D.

**Research priority · high**

The missing tangency condition gives a concrete first calculation in a low-dimensional singularity.

singularity theory · symplectic geometry · symplectic topology

[Back to 1994](#top)

## Problem 1994-10

**Counting curve types by crossings and index**

Determine the growth in isotopy classes of immersed plane or spherical circles with n double points and test whether the index distribution becomes Gaussian.

[Statement p. 99](../../book/arnolds-problems.pdf#page=114) · [JSON](1994-10.json) · [p. 555 · S.V. Duzhin](../../book/arnolds-problems.pdf#page=569) · [p. 556 · S.K. Lando](../../book/arnolds-problems.pdf#page=570)

**Book · partial**

Duzhin describes finite enumerations and Lando gives an exponential upper bound, leaving precise asymptotics and index statistics unsettled.

**Literature · partial · 2026-12-29**

Chapman establishes existence of the exponential growth constant for rooted one-component shadows, a spherical curve model with a distinguished root. Schaeffer and Zinn-Justin’s finer power-law exponent is conjectural. I did not verify precise asymptotics for the unrooted isotopy conventions or a Gaussian limit for the index.

- [H. Chapman, Asymptotic laws for random knot diagrams, arXiv version (2016)](<https://arxiv.org/abs/1608.02638>) — §4.2, Theorem 9, nth-root limit for rooted knot shadows.
- [G. Schaeffer and P. Zinn-Justin, On the Asymptotic Number of Plane Curves and Alternating Knots, arXiv version (2003)](<https://arxiv.org/abs/math-ph/0304034>) — Abstract, conjectural power-law exponent and numerical tests.

**Research priority · medium**

Changing the root or the exterior face affects how a planar rotation index can be sampled.

plane curves · enumerative combinatorics

[Back to 1994](#top)

## Problem 1994-11

**Adiabatic curvature near eigenvalue collisions**

Describe how the curvature of the adiabatic connection for Hermitian matrices becomes singular near repeated eigenvalues.

[Statement p. 100](../../book/arnolds-problems.pdf#page=115) · [JSON](1994-11.json) · [p. 556 · V.I. Arnold](../../book/arnolds-problems.pdf#page=570)

**Book · partial**

Arnold describes Newton-type singularities at pairwise eigenvalue collisions and the corresponding structure near a triple collision.

**Literature · partial · 2026-12-29**

Ercolessi and coauthors analyze the three-level curvature in eight real parameters, locate the two double-degeneracy strata meeting at the triple collision and recover the inverse-square monopole singularity as a pair coalesces. This does not classify the germs at arbitrary multiplicity patterns.

- [E. Ercolessi, G. Marmo, G. Morandi and N. Mukunda, Geometry of mixed states and degeneracy structure of geometric phases for multi-level quantum systems. A unitary group approach, arXiv version, 2001](<https://arxiv.org/pdf/quant-ph/0105007>) — §7, singular terms of the curvature near double degeneracy, with the three-level formula (77).

**Research priority · unranked**

A triple crossing tests how two singular sets of pairwise degeneracies interact in a transverse slice.

differential geometry · spectral theory

[Back to 1994](#top)

## Problem 1994-12

**Long curves from deformed plane singularities**

Which long immersions arise from versal deformations of parametrized plane germs, how do they classify chambers, and how do local algebra and complexification affect their invariants?

[Statement p. 100](../../book/arnolds-problems.pdf#page=115) · [JSON](1994-12.json)

**Book · unclear**

Arnold asks about realization, stabilized diagrams, chambers, local-algebra formulas and complexification without giving a classification.

**Literature · unclear · 2026-12-29**

I searched for bifurcation chambers of parametrized plane germs, Arnold invariants of long curves and real morsifications. Chmutov discusses the Arf congruence for J⁻/2 and an integral extension for divides. That concerns real morsifications of plane equations. I could not verify the corresponding local-algebra formulas, chamber classification or complexification for versal deformations of parametrizations.

- [S. Chmutov, An integral generalization of the Gusein-Zade–Natanzon theorem, preprint (2002)](<https://arxiv.org/pdf/math/0207238>) — p. 1, distinction between the immersed divide, its knot and the singularity of the defining function.

**Research priority · medium**

A first comparison would distinguish chambers of real parametrizations with identical double-point counts.

singularity theory · plane curves

[Back to 1994](#top)

## Problem 1994-13

**Periodic orbits of volume-preserving Legendrian fields**

Study periodic orbits of divergence-free Legendrian fields on unit cotangent bundles of surfaces and on S³, including whether a nonsingular example can have fewer than two.

[Statement p. 100](../../book/arnolds-problems.pdf#page=115) · [JSON](1994-13.json) · [p. 557 · V.L. Ginzburg](../../book/arnolds-problems.pdf#page=571)

**Book · open**

Ginzburg surveys counterexamples to variants of the Seifert conjecture and states that their compatibility with the Legendrian condition is unknown.

**Literature · partial · 2026-12-29**

For the standard contact structure on S³, Bode and Peralta-Salas prove that periodic orbits have zero rotation number. They construct nonvanishing divergence-free Legendrian fields realizing prescribed Legendrian links whose components satisfy this condition. This leaves undecided whether a field with fewer than two closed orbits exists.

- [B. Bode and D. Peralta-Salas, The topology of stable electromagnetic structures and Legendrian fields on the 3-sphere, revised preprint (2023)](<https://arxiv.org/abs/2302.01043v2>) — Page 3, Theorem 1.2 and Remark 3.2. Section 4.1 proves the realization result.

**Research priority · high**

The link realization theorem constrains which periodic orbits can be prescribed. The book asks for a lower bound applying to all fields in the class.

Related questions · [1981-9](../1981/README.md#problem-1981-9)

contact geometry · dynamical systems

[Back to 1994](#top)

## Problem 1994-14

**Periodic trajectories in strong magnetic fields**

Use averaging to propose topological lower bounds for periodic magnetic trajectories in arbitrary dimensions extending the genus-dependent surface bound.

[Statement p. 100](../../book/arnolds-problems.pdf#page=115) · [JSON](1994-14.json) · [p. 559 · Unsigned](../../book/arnolds-problems.pdf#page=573)

**Book · partial**

The problem cites the known surface bound for large geodesic curvature as the model for the higher-dimensional estimate.

**Literature · partial · 2026-12-29**

For a compact symplectic magnetic manifold of dimension 2m, Ginzburg proposes at least cup-length plus one, possibly cup-length plus m, on every sufficiently low positive level, and the sum of Betti numbers for nondegenerate orbits. The latter recovers 2g + 2 on surfaces. Kerman proves the cup-length plus m bound for compatible metrics using a perturbation of the limiting flow. These proposals require a symplectic field. For any nonzero closed two-form on a closed manifold, the 2026 preprint of Assenza, Benedetti and Macarini gives one contractible orbit on each sufficiently low positive level. This leaves the requested topological multiplicity estimate for general fields and arbitrary dimensions unaccounted for.

- [V. L. Ginzburg, comment on 1981-9, in V. I. Arnold (ed.), Arnold’s Problems (2004)](<https://doi.org/10.1007/3-540-26866-9_2>) — Section 3, pp. 396–397, interprets Moser’s method as averaging and states the conjectural bounds and their hypotheses.
- [E. Kerman, Periodic orbits of Hamiltonian flows near symplectic critical submanifolds, International Mathematics Research Notices (1999)](<https://arxiv.org/abs/math/9903100v2>) — Theorem 2.4 gives a bound under global resonance conditions. Corollary 2.6 treats compatible metrics, and §3 gives the perturbation argument.
- [V. Assenza, G. Benedetti and L. Macarini, Periodic Magnetic Geodesics with Every Low Energy: Existence and Localization, preprint (2026)](<https://arxiv.org/abs/2609.21931v1>) — Section 3.2, Theorem A and Corollary B, p. 5, allow fields that vanish on part of the manifold.

Related questions · [1981-9](../1981/README.md#problem-1981-9) · [1982-24](../1982/README.md#problem-1982-24) · [1984-4](../1984/README.md#problem-1984-4) · [1988-30](../1988/README.md#problem-1988-30) · [1994-35](../1994/README.md#problem-1994-35) · [1996-17](../1996/README.md#problem-1996-17) · [1996-18](../1996/README.md#problem-1996-18)

Hamiltonian dynamics · differential geometry

[Back to 1994](#top)

## Problem 1994-15

**Convexity and osculating hyperplanes**

Does a projective curve meeting each osculating hyperplane only at the contact point meet every hyperplane at most n times with multiplicity in ℝPⁿ? Determine the components, boundary strata, bifurcation diagrams and stabilization of the convex-curve space.

[Statement p. 100](../../book/arnolds-problems.pdf#page=115) · [JSON](1994-15.json) · [p. 559 · V.D. Sedykh](../../book/arnolds-problems.pdf#page=573) · [p. 559 · B.Z. Shapiro](../../book/arnolds-problems.pdf#page=573) · [p. 559 · R. Uribe-Vargas](../../book/arnolds-problems.pdf#page=573)

**Book · partial**

Anisov and Uribe-Vargas disprove the proposed convexity criterion above dimension two, and Shapiro reports homotopy and component results for the space of convex curves.

**Literature · partial · 2026-12-29**

Uribe-Vargas gives counterexamples in every dimension above two. Shapiro’s account reports contractibility after fixing a Frenet frame at the marked point, and the statement credits Anisov with connectedness when orientation is disregarded. I did not verify a full boundary stratification, bifurcation diagrams or stabilization.

- [R. Uribe-Vargas, Weak convexity does not imply convexity for curves in RPⁿ, n &gt; 2, C. R. Acad. Sci. Paris I 335 (2002), 47–52](<https://doi.org/10.1016/S1631-073X(02)02435-4>) — Theorems 1 and 2, examples in even and odd dimensions.
- [V. I. Arnold (ed.), Arnold’s Problems, English second edition, 2004](<https://doi.org/10.1007/b138219>) — p. 101, continuation of 1994-15, and B. Z. Shapiro’s comment on p. 559, component and framed homotopy statements.

**Research priority · medium**

Testing a curve only against its own osculating hyperplanes misses other high-multiplicity intersections.

Related questions · [1984-1](../1984/README.md#problem-1984-1)

projective geometry · differential geometry

[Back to 1994](#top)

## Problem 1994-16

**Projective duality preserves convexity**

Show that the curve of osculating hyperplanes of a convex projective curve is itself convex.

[Statement p. 101](../../book/arnolds-problems.pdf#page=116) · [JSON](1994-16.json) · [p. 560 · B.A. Khesin](../../book/arnolds-problems.pdf#page=574)

**Book · solved**

The statement credits Khesin and Ovsienko with the proof and Kazarian with a simplification.

**Literature · solved · indirect · 2026-12-29**

Arnold explicitly reports that projective duality preserves convexity. Khesin cites the earlier paper with Ovsienko, which identifies the dual with the adjoint equation and treats closed nonoscillatory curves. I located the explicit convexity conclusion in Arnold’s 1995 paper and use that date conservatively, since the earlier statements I checked formulate the ingredients separately.

- [V. Yu. Ovsienko and B. A. Khesin, Symplectic leaves of the Gel’fand–Dikii brackets and homotopy classes of nondegenerate curves, Functional Analysis and Its Applications 24 (1990)](<https://www.math.toronto.edu/khesin/papers/Gelf.pdf>) — §3, pp. 35–36 on duality and Statement 1 on closed nonoscillatory curves.
- [V. I. Arnold, The geometry of spherical curves and the algebra of quaternions, Russian Mathematical Surveys 50 (1995)](<https://www.mathnet.ru/eng/rm1040>) — Page 67, consequence of the Chebyshev-system theorems.

**Research priority · medium**

The adjoint differential equation translates convexity into a zero-counting condition.

projective geometry

[Back to 1994](#top)

## Problem 1994-17

**Self-dual projective curves**

Classify curves in real projective space that are projectively equivalent to their dual curves.

[Statement p. 101](../../book/arnolds-problems.pdf#page=116) · [JSON](1994-17.json) · [p. 560 · B.Z. Shapiro](../../book/arnolds-problems.pdf#page=574) · [p. 561 · S.L. Tabachnikov](../../book/arnolds-problems.pdf#page=575)

**Book · partial**

Tabachnikov cites Wilczynski’s conic characterization under the extra assumptions of convexity and projective realization of the point-to-tangent correspondence.

**Literature · partial · 2026-12-29**

Fuchs and Tabachnikov construct self-dual curves and wave fronts in the real projective plane using Legendrian lifts. Fedorov’s 2026 preprint gives a construction for every irreducible reflexive self-dual algebraic plane curve over an algebraically closed field of characteristic other than 2. This leaves the broader smooth real and higher-dimensional classification separate.

- [D. Fuchs and S. Tabachnikov, Self-dual polygons and self-dual curves, preprint (2007), published 2009](<https://arxiv.org/abs/0707.1048v1>) — Introduction, question marked No. 1994-17. Section 6, especially Propositions 16, 17, 20 and 21.
- [T. Fedorov, Self-dual plane curves and Appell’s construction, preprint (2026)](<https://arxiv.org/abs/2611.41112v1>) — Introduction, pp. 2–3. Theorems A and B describe the algebraic plane curves and their normalizations.

**Research priority · high**

The two approaches use related contact geometry. One could test how the explicit algebraic constructions behave over the reals before tackling arbitrary smooth curves.

projective geometry · differential geometry · algebraic geometry

[Back to 1994](#top)

## Problem 1994-18

**Boundary of the Möbius curve component**

Describe the boundary of the component of curves in ℝP² with at least three inflections containing curves near a projective line.

[Statement p. 101](../../book/arnolds-problems.pdf#page=116) · [JSON](1994-18.json)

**Book · unclear**

The statement specifies the component by proximity to a projective line but does not describe its boundary.

**Literature · unclear · 2026-12-29**

Searches for Möbius curves, dangerous self-tangencies and projective inflection bounds located Arnold’s path to a one-inflection immersion crossing such a tangency. Chekanov and Pushkar give a three-cusp result for the affine contact-element space. Neither identifies the boundary of the component selected by the three-inflection inequality in the projective curve space.

- [V. I. Arnold, The geometry of spherical curves and the algebra of quaternions, Russian Math. Surveys 50 (1995), 1–68](<https://www.mathnet.ru/eng/rm1040>) — Page 68, conjecture on dangerous self-tangencies and Figure 27.
- [Yu. V. Chekanov and P. E. Pushkar’, Combinatorics of fronts of Legendrian links and the Arnol’d 4-conjectures, Russian Math. Surveys 60 (2005), 95–149](<https://doi.org/10.1070/RM2005v060n01ABEH000808>) — Theorem 0.3, §§9.8–9.9 and Theorem 9.6, distinguishing the projective conjecture from the affine theorem.

**Research priority · medium**

A change of Legendrian knot type and a loss of inflections are different events whose order matters along a deformation.

projective geometry · differential topology

[Back to 1994](#top)

## Problem 1994-19

**Boundary of the tennis immersion component**

Describe the boundary of the component of area-bisecting spherical immersions with at least four inflections that contains near-equatorial loops.

[Statement p. 101](../../book/arnolds-problems.pdf#page=116) · [JSON](1994-19.json)

**Book · unclear**

Arnold defines the component by the area and inflection requirements and gives no description of its boundary.

**Literature · partial · 2026-12-29**

Arnold describes an area-halving regular homotopy from the equator to an immersion with only two inflections. Thus the four-inflection restriction can fail along the deformation, even with area fixed. The example does not characterize the boundary of the component or its possible degenerations.

- [V. I. Arnold, The geometry of spherical curves and the algebra of quaternions, Russian Mathematical Surveys 50 (1995), 1–68](<https://doi.org/10.1070/RM1995v050n01ABEH001662>) — Page 64, tennis-ball theorem and the following immersed example using Fig. 24.

**Research priority · medium**

Studying a single loss of two inflections would help identify which local degeneracies lie on the boundary of the specified component.

spherical curves · differential topology

[Back to 1994](#top)

## Problem 1994-20

**Inevitable singularities of caustics**

Determine the caustic singularities of ellipsoids in dimension four and higher and test whether their counts give lower bounds for other hypersurfaces and Lagrangian collapses.

[Statement p. 101](../../book/arnolds-problems.pdf#page=116) · [JSON](1994-20.json) · [p. 561 · F. Aicardi](../../book/arnolds-problems.pdf#page=575)

**Book · partial**

Aicardi cites Joets and Ribotta’s analysis in dimension four and higher-dimensional observations, leaving the proposed universal minimality unconfirmed.

**Literature · partial · 2026-12-29**

Joets and Ribotta study the caustic for a three-dimensional ellipsoidal hypersurface in ℝ⁴. Lopes, Sotomayor and Garcia describe the umbilic and partially umbilic loci and curvature foliations of ellipsoids in that ambient dimension. These related data do not give a full higher-dimensional list or prove Zakalyukin’s proposed lower bounds for other hypersurfaces and Lagrangian collapses.

- [A. Joets and R. Ribotta, Caustique de la surface ellipsoïdale à trois dimensions, Experimental Math. 8 (1999), 49–55](<https://projecteuclid.org/euclid.em/1047477111>) — Pp. 49–55, the four-dimensional ambient case, as summarized by Aicardi on p. 561 of Arnold’s Problems.
- [D. Lopes, J. Sotomayor and R. Garcia, Umbilic Singularities and Lines of Curvature on Ellipsoids of ℝ⁴, preprint (2014)](<https://arxiv.org/abs/1405.2537>) — Abstract, principal curvature configurations for all three-dimensional ellipsoids.

**Research priority · medium**

Repeated principal curvatures locate possible coincidences of focal sheets. Universal lower bounds require an additional topological argument.

singularity theory · differential geometry

[Back to 1994](#top)

## Problem 1994-21

**Legendrian lifts of plane immersions**

Can every knot type in the unit cotangent bundle of the plane be obtained as the Legendrian lift of an immersed circle?

[Statement p. 101](../../book/arnolds-problems.pdf#page=116) · [JSON](1994-21.json) · [p. 561 · S.V. Chmutov, E. Ferrand](../../book/arnolds-problems.pdf#page=575)

**Book · solved**

The statement credits Shumakovich. Chmutov and Ferrand date his solution to 1995, credit Goryunov independently and report an extension to arbitrary surfaces.

**Literature · solved · published · 2026-12-29**

Chmutov, Goryunov and Murakami realize every unframed oriented knot type in ST*ℝ² by lifting a regular plane curve. They modify a tangle diagram with small curls to obtain the prescribed crossings without cusps. Remark 1.5 confirms Shumakovich’s independent unpublished proof. The book dates that proof to 1995 (p. 561), so the result was known by then. The first public proof date is uncertain.

- [S. Chmutov, V. Goryunov and H. Murakami, Regular Legendrian knots and the HOMFLY polynomial of immersed plane curves, Math. Ann. 317 (2000), 389–413](<https://pcwww.liv.ac.uk/~goryunov/cgm-springer.pdf#page=4>) — §1.3, Theorem 1.2 and Fig. 4 give the solid-torus construction. Remarks 1.5–1.6 credit the independent proof and point to Ferrand’s extension.

**Research priority · unranked**

The immersion condition rules out cusps in the projected curve. Realizing a prescribed framing would impose an additional constraint.

contact geometry · knot theory

[Back to 1994](#top)

## Problem 1994-22

**An affine chart for convex curves**

Show that every convex curve in even-dimensional real projective space avoids some hyperplane.

[Statement p. 101](../../book/arnolds-problems.pdf#page=116) · [JSON](1994-22.json) · [p. 561 · V.D. Sedykh](../../book/arnolds-problems.pdf#page=575)

**Book · solved**

Sedykh points to Anisov’s 1997 proof that every such curve lies in an affine chart.

**Literature · solved · indirect · 2026-12-29**

Arnold’s 1996 survey explicitly attributes hyperplane avoidance in RP²ⁿ to Anisov and Shapiro. Sedykh identifies the proof in Anisov’s chapter, published in 1997 although Arnold’s bibliography lists 1995. The cited 1991 Shapiro paper concerns nondegenerate curves and I could not locate this precise theorem there, so the date records the confirmed survey statement.

- [V. I. Arnold, Topological problems of the theory of wave propagation, Russian Math. Surveys 51:1 (1996), 1–47](<https://www.mathnet.ru/eng/rm919>) — §9, theorem on p. 31 and references [49]–[50].
- [S. Anisov, Projective convex curves, The Arnold-Gelfand Mathematical Seminars (1997), 93–99](<https://doi.org/10.1007/978-1-4612-4122-5_3>) — Chapter abstract on affinity, identified as a proof in Sedykh’s comment on p. 561.
- [B. Z. Shapiro and M. Z. Shapiro, On the number of connected components in the space of closed nondegenerate curves on Sⁿ, Bull. Amer. Math. Soc. 25 (1991), 75–80](<https://staff.math.su.se/shapiro/Articles/CurvRn.pdf>) — pp. 75–80, component classification cited as [49] in Arnold’s survey.

**Research priority · medium**

The affine chart permits Euclidean convexity methods in even projective dimension.

projective geometry

[Back to 1994](#top)

## Problem 1994-23

**Tangent fronts of convex curves**

Determine the topology and complementary regions of the family of tangent hyperplanes to a convex projective curve and whether its homeomorphism or diffeomorphism type varies.

[Statement p. 101](../../book/arnolds-problems.pdf#page=116) · [JSON](1994-23.json) · [p. 562 · B.Z. Shapiro](../../book/arnolds-problems.pdf#page=576)

**Book · solved**

Although the statement calls it open, Shapiro’s later comment reports homeomorphism of all such fronts and an unpublished diffeomorphism proof by Zakalyukin.

**Literature · solved · indirect · 2026-12-29**

Via projective duality Shapiro’s discriminant theorem gives homeomorphism of ambient pairs and ⌊n/2⌋ + 1 complementary components. The preprint’s main statement appears to reverse parity relative to its proof. The proof gives circle homotopy type for components with n − 2i &gt; 0 and a contractible elliptic region when n is even. Diffeomorphism is Conjecture 2 there. Shapiro later reports an unpublished proof by Zakalyukin. The complete verdict and its upper date rely on that indirect report, unlike the published topological result.

- [B. Shapiro, Discriminants of convex curves are homeomorphic, preprint (1996), Proc. Amer. Math. Soc. 126 (1998), 1923–1930](<https://arxiv.org/pdf/dg-ga/9608007>) — Preprint p. 2, Main proposition and Conjecture 2, compared with the proof of (b) on p. 7.
- [B. Z. Shapiro, comment on 1994-23, Arnold’s Problems (2004)](<https://doi.org/10.1007/b138219>) — Page 562, attribution of the smooth statement to Zakalyukin.

**Research priority · low**

The actual configuration-space fibration resolves the parity ambiguity in the preprint’s description of the regions.

projective geometry · topology

[Back to 1994](#top)

## Problem 1994-24

**Rationality of Poincaré series of moduli**

Are generating functions counting jet moduli generically rational for local metrics, vector fields, maps, differential equations and hyper-Kähler structures?

[Statement p. 102](../../book/arnolds-problems.pdf#page=117) · [JSON](1994-24.json) · [p. 562 · Unsigned](../../book/arnolds-problems.pdf#page=576)

**Book · unclear**

The comment refers to §1.1 of Arnold’s 1994 paper and its Russian translation. It gives no rationality result for the six classes or for the infinite-codimension exception criterion.

**Literature · partial · 2026-12-29**

For an algebraic pseudogroup transitive on the base and preserving an algebraic differential equation, Kruglikov gives an algebraic stratification outside an infinite-codimension subset. On each stratum the series is rational with only possible pole at 1, of order at most the dimension of the submanifolds. The hypotheses and exceptional set limit this conclusion.

- [B. Kruglikov, Poincaré function for moduli of differential-geometric structures, preprint (2018)](<https://arxiv.org/abs/1802.01322v1>) — Scope on p. 3 and Theorem 3 on p. 7. Section 3 gives examples.

**Research priority · medium**

The explicit rational functions can be checked against direct counts of differential invariants. Exceptional strata deserve separate attention.

differential geometry · singularity theory · invariant theory

[Back to 1994](#top)

## Problem 1994-25

**Sufficient jets with logarithmic terms**

Develop criteria for finite truncations to determine the equivalence class of expansions containing logarithms.

[Statement p. 102](../../book/arnolds-problems.pdf#page=117) · [JSON](1994-25.json) · [p. 562 · Unsigned](../../book/arnolds-problems.pdf#page=576)

**Book · unclear**

The note identifies §1.2 of Arnold’s 1994 paper. It does not specify a jet criterion or an equivalence group.

**Literature · partial · 2026-12-29**

Mardešić and coauthors give finite formal normal forms for two classes of one-variable power-log transseries. Peran explains why, for more general parabolic logarithmic series, finite normal forms cannot always be expected when the first correction has power exponent one. The choice of normalizing transformations matters. A finite normal form alone does not show that an ordinary finite input jet determines it.

- [P. Mardešić, M. Resman, J.-P. Rolin and V. Županović, Normal forms and embeddings for power-log transseries, Advances in Mathematics 303 (2016), 888–953](<https://www.sciencedirect.com/science/article/pii/S0001870816302638>) — §4.3, Theorem A on formal normal forms.
- [D. Peran, Normal forms of parabolic logarithmic transseries, Topological Methods in Nonlinear Analysis 63 (2024), 349–412](<https://arxiv.org/abs/2112.12187>) — Introduction pp. 3–4 and Main Theorem p. 7 of the preprint, scope of the finiteness assertion.

**Research priority · medium**

An order cutoff in the power of the variable can leave infinitely many logarithmic terms.

singularity theory · asymptotic analysis

[Back to 1994](#top)

## Problem 1994-26

**High-dimensional minimal attractors**

Can the dimension of a family of minimal Navier–Stokes attractors tend to infinity as viscosity tends to zero?

[Statement p. 102](../../book/arnolds-problems.pdf#page=117) · [JSON](1994-26.json) · [p. 563 · Unsigned](../../book/arnolds-problems.pdf#page=577)

**Book · unclear**

Lukatskii’s linked comment on 1971-11 (p. 254) states the weak and strong conjectures for minimal attractors. His estimates are upper bounds for maximal attractors and give no example of the requested growth.

**Literature · unclear · 2026-12-29**

Arnold and Khesin explicitly call the weak conjecture open with forcing proportional to viscosity. Drivas also distinguishes this version from estimates using unstable manifolds of steady flows. The printed 1994 question omits the forcing normalization, so the cited open statement need not cover its full scope. I found no example establishing the required growth for minimal attractors.

- [V. I. Arnold and B. A. Khesin, Topological Methods in Hydrodynamics, Springer (1998)](<https://www.math.toronto.edu/khesin/papers/1gro.pdf>) — Chapter I, §12, discussion of Kolmogorov’s weak and strong conjectures following (12.2).
- [T. D. Drivas, Winter school lecture 3 (2025)](<https://www.math.stonybrook.edu/~tdrivas/Courses/winterschool25/DrivasLecture3.pdf>) — Slide reproducing 1992-11 and discussion of the Babin–Vishik bound, pp. 16 ff.

**Research priority · medium**

Lower bounds on a global attractor can arise from unstable directions that disappear on every minimal attracting subset.

Related questions · [1971-11](../1971/README.md#problem-1971-11)

fluid dynamics · dynamical systems

[Back to 1994](#top)

## Problem 1994-27

**Least dimension of a fluid attractor**

Must the minimum dimension over all attractors of a Navier–Stokes system diverge as viscosity tends to zero?

[Statement p. 103](../../book/arnolds-problems.pdf#page=118) · [JSON](1994-27.json) · [p. 563 · Unsigned](../../book/arnolds-problems.pdf#page=577)

**Book · unclear**

Lukatskii at 1971-11, p. 254, identifies this as the strong Kolmogorov conjecture. The upper bounds concern maximal attractors and give no divergence of the minimum.

**Literature · disproved · published · 2026-12-29**

For an unrestricted Navier–Stokes system the minimum need not grow. Marchioro gives forced periodic two-dimensional flows with an attracting stationary state at every Reynolds number. Foias and coauthors detail the singleton global attractor with fixed nonzero first-mode forcing for all positive viscosities, so even the minimum stays zero. This does not decide existence of systems with divergent minimum, or a generic-forcing conjecture. Earlier priority is uncertain.

- [C. Marchioro, An example of absence of turbulence for any Reynolds number, Commun. Math. Phys. 105 (1986), 99–106](<https://doi.org/10.1007/BF01212343>) — Abstract, attracting stationary state on a flat two-torus for a class of forces.
- [C. Foias, O. Manley, R. Rosa and R. Temam, Navier–Stokes Equations and Turbulence, Cambridge University Press (2001)](<https://www.cambridge.org/core/books/abs/navierstokes-equations-and-turbulence/finite-dimensionality-of-flows/829410E8E7BFB8A983F51AF67D354F11>) — Chapter III, pp. 146–147, (3.31)–(3.35), and Appendix A.4, singleton attractor.

**Research priority · medium**

Any positive result needs hypotheses on the forcing that exclude globally attracting laminar flows.

Related questions · [1971-11](../1971/README.md#problem-1971-11)

fluid dynamics · dynamical systems

[Back to 1994](#top)

## Problem 1994-28

**Kinematic dynamo on a three-torus**

Can a steady incompressible flow on the flat three-torus drive exponential magnetic growth with diffusion, and can it be a fast dynamo?

[Statement p. 103](../../book/arnolds-problems.pdf#page=118) · [JSON](1994-28.json) · [p. 563 · Unsigned](../../book/arnolds-problems.pdf#page=577)

**Book · unclear**

Ya. B. Zeldovich asks about diffusion and fast growth on the three-torus. The pointer on p. 563 leads to Khesin’s report on pp. 404–405 of growth with diffusion in a ball. That report gives neither the specified torus construction nor a growth bound uniform as diffusivity vanishes.

**Literature · solved · preprint · 2026-12-29**

Coti Zelati, Sorella and Villringer report smooth steady incompressible velocities on the flat three-torus with exponential magnetic growth at a rate bounded below uniformly for all sufficiently small diffusivities. The initial magnetic field may depend on diffusivity. This covers both the growth and fast dynamo questions. Niebel credits this resolution and distinguishes his Lipschitz example. The proof is reported here as a preprint result.

- [M. Coti Zelati, M. Sorella and D. Villringer, Smooth autonomous fast dynamo action on the three-torus, preprint (2026)](<https://arxiv.org/abs/2609.04153v2>) — Page 2, Fast Dynamo Conjecture and Theorem 1.1. Section 6 proves the main result.
- [L. Niebel, A fast dynamo with zero topological entropy, revised preprint (2026)](<https://arxiv.org/abs/2608.02586v3>) — Conjecture 1.1, Theorem 1.2 and Remark 1.3 on the subsequent resolution of the smooth case.

**Research priority · medium**

The quantifiers distinguish this theorem from results that allow time dependence, weaker regularity or a subsequence of diffusivities. Those distinctions give concrete checks for a proof review.

Related questions · [1981-18](../1981/README.md#problem-1981-18)

fluid dynamics · magnetohydrodynamics · dynamical systems · partial differential equations

[Back to 1994](#top)

## Problem 1994-29

**Energy growth under a ball diffeomorphism**

Ya. B. Zeldovich and A. D. Sakharov ask whether a volume-preserving diffeomorphism of the three-ball can amplify the energy of some divergence-free field exponentially under repeated pushforward.

[Statement p. 103](../../book/arnolds-problems.pdf#page=118) · [JSON](1994-29.json) · [p. 564 · Unsigned](../../book/arnolds-problems.pdf#page=578)

**Book · solved**

Khesin’s comment on 1981-18 (p. 404) states that an ideal L² dynamo exists on any manifold. The time-one map of such an incompressible flow gives the requested iterates.

**Literature · solved · published · 2026-12-29**

Arnold and Khesin give a local sufficient condition for nondissipative exponential energy growth on any manifold, a divergence-free flow with a stagnation point having one positive eigenvalue. This applies inside a ball, and the time-one volume-preserving map gives the integer iterates. The authors describe the result as folklore, so 1998 is only a publication bound.

- [V. I. Arnold and B. A. Khesin, Topological Methods in Hydrodynamics, Springer (1998)](<https://www.math.utoronto.ca/khesin/papers/5dyn.pdf>) — Chapter V, Theorem 1.7 and Fig. 59, local estimate for magnetic energy under pushforward.

**Research priority · medium**

The magnetic energy can grow through stretching near a single saddle even if the volume of particles remaining nearby decreases.

Related questions · [1981-18](../1981/README.md#problem-1981-18)

fluid dynamics · dynamical systems

[Back to 1994](#top)

## Problem 1994-30

**Least Dirichlet energy under rearrangement**

Find the infimum of the Dirichlet energy of a given smooth disk function under smooth area-preserving changes of variables.

[Statement p. 103](../../book/arnolds-problems.pdf#page=118) · [JSON](1994-30.json) · [p. 564 · Unsigned](../../book/arnolds-problems.pdf#page=578)

**Book · unclear**

The note refers to 1986-12, where Khesin lists numerical studies and restrictions on stationary flows without a formula for the infimum.

**Literature · partial · 2026-12-29**

For zero boundary values and a single critical point, Arnold and Khesin give the radial equimeasurable minimizer. They also give a necessary condition on smooth minimizers in general. This leaves arbitrary boundary values and multiple critical points without a general infimum formula. Their energy includes a factor of one half.

- [V. I. Arnold and B. A. Khesin, Topological Methods in Hydrodynamics, Springer (1998)](<https://doi.org/10.1007/b97593>) — Chapter II, §2, Problem 2.1′, Proposition 2.7 and Theorem 2.8, pp. 78–79

**Research priority · high**

Multiple critical points constrain the topology of level sets under diffeomorphisms even when the distribution of values stays fixed.

Related questions · [1986-12](../1986/README.md#problem-1986-12)

calculus of variations · symplectic geometry

[Back to 1994](#top)

## Problem 1994-31

**Caustics in self-gravitating dust**

Do caustic topology and density blow-up orders in three-dimensional Vlasov–Poisson evolution of generic Lagrangian initial data match those for noninteracting particles?

[Statement p. 103](../../book/arnolds-problems.pdf#page=118) · [JSON](1994-31.json) · [p. 564 · Unsigned](../../book/arnolds-problems.pdf#page=578)

**Book · partial**

Bogaevsky’s comment on 1981-14, pp. 402–403, reports the first caustic bifurcation for one-dimensional analytic data. It highlights loss of smoothness of the self-consistent force and gives no general three-dimensional result.

**Literature · partial · 2026-12-29**

Roytvarf analyzes generic velocity and density singularities for a self-gravitating medium in one spatial dimension. This lower-dimensional model addresses the onset of caustics. Searches for post-crossing Vlasov–Poisson caustics did not verify either matching topology or matching density exponents in Euclidean three-space for generic initial Lagrangian sections.

- [A. Roytvarf, On the dynamics of a one-dimensional self-gravitating medium, Physica D 73 (1994), 189–204](<https://doi.org/10.1016/0167-2789(94)90156-2>) — Abstract, one-dimensional velocity and density singularities in general position.

**Research priority · medium**

Self-gravity changes the regularity of the force precisely where the usual smooth classification is needed.

Related questions · [1981-14](../1981/README.md#problem-1981-14)

partial differential equations · singularity theory

[Back to 1994](#top)

## Problem 1994-32

**Asymptotics of oscillation indices**

Determine how the maximal oscillation indices of generic families of oscillatory integrals grow with the number of parameters.

[Statement p. 103](../../book/arnolds-problems.pdf#page=118) · [JSON](1994-32.json) · [p. 565 · Unsigned](../../book/arnolds-problems.pdf#page=579)

**Book · unclear**

The unsigned comment traces the question to §1.7 of Arnold’s article without giving an asymptotic estimate.

**Literature · unclear · 2026-12-29**

A search for maximal oscillation indices, degrees of singularity and generic parameter families located Arnold’s discussion of Varchenko’s Newton-boundary formula and uniform estimates for small parameter counts. Neither a fixed-phase exponent nor a uniform estimate in low dimension gives the growth in p of β(p) and βₙ(p).

- [V. I. Arnold, Singularities of Ray Systems, ICM Warsaw (1983)](<https://www.mathunion.org/fileadmin/ICM/Proceedings/ICM1983.1/ICM1983.1.ocr.pdf>) — Page 38, Newton boundary and parameter-uniform estimates for oscillatory integrals.

**Research priority · medium**

The distinction between fixed and varying phase dimension matters when maximizing over allowable singularities.

asymptotic analysis · singularity theory

[Back to 1994](#top)

## Problem 1994-33

**Diffusion between nearly integrable tori**

For n &gt; 2, generic analytic H₀(p) and generic analytic periodic H₁(p,q,ε), can an orbit of H₀ + εH₁ visit any two prescribed neighborhoods of tori on one connected H₀ level component for every sufficiently small nonzero ε?

[Statement p. 104](../../book/arnolds-problems.pdf#page=119) · [JSON](1994-33.json) · [p. 565 · Unsigned](../../book/arnolds-problems.pdf#page=579)

**Book · open**

The joint discussion under 1963-1, p. 195, explicitly describes this generic diffusion conjecture as unsettled.

**Literature · solved · preprint · 2026-12-29**

Gulkanov’s December 2026 preprint claims the conjecture for n ≥ 3 on bounded action domains with fixed complex neighborhoods and supremum norms. For an open dense set of integrable parts, without convexity, a dense Gδ set of analytic perturbation families is chosen before the tori. For each pair on one level component and each pair of neighborhoods, an orbit joins them for every sufficiently small nonzero ε of either sign. The threshold may depend on those choices. The proof remains provisional. The earlier smooth convex theorem of Cheng and Xue has weaker amplitude quantifiers.

- [A. Gulkanov, The Arnold Diffusion Conjecture for Generic Analytic Hamiltonian Systems with Three or More Degrees of Freedom, preprint (22 December 2026)](<https://arxiv.org/abs/2612.36634v1>) — §§1.3–1.4, pp. 4–5, compare Arnold’s formulation and previous results. Definitions 3.1 and 3.3, Theorems A and C, and Remarks 3.4–3.5, pp. 27–29, specify the analytic topology, order of choices, parameter dependence and joint genericity.
- [C.-Q. Cheng and J. Xue, Arnold diffusion for nearly integrable Hamiltonian systems, Science China Mathematics 66 (2023), 1649–1712, doi:10.1007/s11425-022-2118-1](<https://arxiv.org/pdf/1503.04153v5#page=3>) — Preprint version (2019), pp. 2–3, (1.1), Definition 1.2 and Theorem 1.3. For n ≥ 3, positive definite Hessian and Cʳ data (7 ≤ r ≤ ∞), fix finitely many balls centered on an unperturbed energy level above the minimum. The theorem allows any visiting order for a cusp-residual set of perturbations depending on the targets. This means open dense directions and a residual set of small amplitudes for each such direction.

Related questions · [1963-1](../1963/README.md#problem-1963-1) · [1966-3](../1966/README.md#problem-1966-3)

Hamiltonian dynamics

[Back to 1994](#top)

## Problem 1994-34

**Hamiltonian instability without definiteness**

Is a generic analytic Hamiltonian equilibrium Lyapunov unstable whenever its quadratic part is neither positive nor negative definite?

[Statement p. 104](../../book/arnolds-problems.pdf#page=119) · [JSON](1994-34.json) · [p. 565 · Unsigned](../../book/arnolds-problems.pdf#page=579)

**Book · unclear**

The unsigned comment gives the 1994 source, §1.8, without a verdict. Unlike the preceding problem, this printed statement has no explicit lower bound on degrees of freedom.

**Literature · partial · 2026-12-29**

The printed entry omits a dimension caveat. Fayad and Krikorian explicitly except generic stability in two degrees of freedom and formulate the instability conjecture for elliptic equilibria in at least three. Fayad gives analytic unstable examples. A 2026 preprint proves perturbability to instability near locally integrable nondegenerate indefinite elliptic equilibria in at least five degrees of freedom while preserving an arbitrary finite normal-form jet. This does not prove generic instability across the intended class.

- [B. Fayad and R. Krikorian, Some questions around quasi-periodic dynamics, Proc. ICM (2018)](<https://www.imj-prg.fr/wp-content/uploads/2020/prix/fayad2018.pdf#page=8>) — §4.1, Conjecture 4.1, preceding exceptions and Question 21.
- [B. Fayad, Lyapunov unstable elliptic equilibria, arXiv preprint (2018)](<https://arxiv.org/pdf/1809.09059>) — pp. 2–3, discussion of Arnold’s §1.8 and Theorem A.
- [B. Fayad, J. Paradela, M. Saprykina and T. M. Seara, On the density of Lyapunov unstable elliptic equilibria, preprint (2026)](<https://arxiv.org/abs/2609.03722>) — Abstract and introduction, density result near integrable equilibria.

**Research priority · high**

The gap between finite normal-form perturbations and generic instability in the analytic topology is a precise target.

Hamiltonian dynamics · stability theory

[Back to 1994](#top)

## Problem 1994-35

**Periodic magnetic orbits on surfaces**

Does a normal magnetic field on a genus-g surface generically yield at least 2g + 2 closed trajectories of prescribed positive geodesic curvature?

[Statement p. 104](../../book/arnolds-problems.pdf#page=119) · [JSON](1994-35.json) · [p. 565 · Unsigned](../../book/arnolds-problems.pdf#page=579)

**Book · partial**

The statement reports the genus-dependent bound for sufficiently strong fields.

**Literature · partial · 2026-12-29**

The book reports the strong-field case for every genus. For genus zero and nonnegative Gaussian curvature, Schneider gives two oriented Alexandrov-embedded closed magnetic geodesics for positive field strength at every positive energy. His pinching hypothesis gives simple orbits. Ketover rules out simple orbits in one metric at geodesic curvature 1/2, which leaves immersed trajectories possible. These results do not settle the general 2g + 2 bound.

- [M. Schneider, Alexandrov embedded closed magnetic geodesics on S², revised preprint (2010)](<https://arxiv.org/abs/0903.1128v2>) — Pages 2–3. Equation (1.4) refers jointly to 1994-35 and 1996-18. Theorem 1.2 and Corollary 1.3 cover nonnegative Gaussian curvature.
- [M. Schneider, Closed magnetic geodesics on S², revised preprint (2010)](<https://arxiv.org/abs/0808.4038v4>) — Corollary 1.2 and the ensuing remark on p. 3 cite both problems and give simple orbits under pinching.
- [D. Ketover, Non-existence of closed embedded magnetic geodesics, preprint (2026)](<https://arxiv.org/abs/2611.16960v1>) — Theorems 1.2 and 1.3 concern embedded curves, a stronger requirement than closed orbits.

**Research priority · medium**

The distinction between a simple orbit and one bounding an immersed disk is consequential here. Test whether alternative multiplicity arguments still apply when curvature changes sign.

Related questions · [1981-9](../1981/README.md#problem-1981-9) · [1982-24](../1982/README.md#problem-1982-24) · [1984-4](../1984/README.md#problem-1984-4) · [1994-14](../1994/README.md#problem-1994-14) · [1996-17](../1996/README.md#problem-1996-17) · [1996-18](../1996/README.md#problem-1996-18)

Hamiltonian dynamics · differential geometry · magnetic flows

[Back to 1994](#top)

## Problem 1994-36

**Unbounded paths in quasiperiodic wave patterns**

For a quasiperiodic sum of equal waves directed to regular polygon vertices, are level loops enclosing the origin uniformly bounded, and can an unbounded trajectory occur?

[Statement p. 104](../../book/arnolds-problems.pdf#page=119) · [JSON](1994-36.json) · [p. 566 · Unsigned](../../book/arnolds-problems.pdf#page=580)

**Book · unclear**

The five-wave example illustrates the Hamiltonian. The comment cites an earlier formulation without answering either question.

**Literature · unclear · 2026-12-29**

Maltsev’s dihedral symmetry result allows open level lines at at most one energy. Away from it the size bound depends on energy. At the exceptional energy his alternative allows arbitrarily large closed components, with no prescribed interior point. I did not verify his hypotheses on the full phase family for each polygon, or find a uniform bound about the origin or an unbounded orbit for the specified phase.

- [A. Ya. Maltsev, On the Novikov problem for dihedral symmetry potentials, arXiv preprint (2025)](<https://arxiv.org/pdf/2505.07657>) — §II, p. 3, irrationality and singularity assumptions, and p. 6 before §III, energy-dependent diameter bound and alternative.

**Research priority · medium**

Large loops elsewhere in the plane need not surround the symmetry center.

Hamiltonian dynamics · quasiperiodic functions

[Back to 1994](#top)

## Problem 1994-37

**Decidability of equilibrium stability**

Can an algorithm decide stability of an equilibrium of a vector field given by polynomials with integer coefficients?

[Statement p. 104](../../book/arnolds-problems.pdf#page=119) · [JSON](1994-37.json) · [p. 566 · Unsigned](../../book/arnolds-problems.pdf#page=580)

**Book · unclear**

Page 566 refers to 1973-4. The references on p. 295 include algebraic unsolvability, which does not by itself rule out algorithms for integer input.

**Literature · solved · preprint · 2026-12-29**

Korda’s September 2026 preprint gives a provisional negative answer. The Main Theorem asserts undecidability of Lyapunov stability of the origin for rational homogeneous polynomial fields in some fixed dimension and fixed odd degree. Multiplying the field by a common positive denominator gives integer coefficients and merely rescales time by a positive constant, preserving stability. The proof has not been independently checked here.

- [M. Korda, Lyapunov stability of polynomial vector fields is undecidable, arXiv:2609.22058v2 (2026), preprint](<https://arxiv.org/pdf/2609.22058v2>) — p. 2, Main Theorem and §6, rational input and the fixed-dimension, fixed-degree construction.
- [M. Korda, Lyapunov stability of polynomial vector fields is undecidable, arXiv submission history (2026)](<https://arxiv.org/abs/2609.22058>) — Abstract and version history, claiming Arnold’s conjecture, submitted September 18 and revised September 25.

**Research priority · low**

The decision problem for integer input tests a stronger obstruction than the earlier result about algebraic criteria.

Related questions · [1973-4](../1973/README.md#problem-1973-4)

dynamical systems · computability

[Back to 1994](#top)

## Problem 1994-38

**Analytic solvability of equilibrium stability**

Is stability at the origin of a polynomial vector field analytically unsolvable using the listed rational, set, composition, differentiation and integration operations when (a) dimension n and degree d are both large, (b) d &gt; 1 and n &gt; N(d), or (c) n &gt; 2 and d &gt; D(n)? The text says “n-th degree” before distinguishing n and d.

[Statement p. 105](../../book/arnolds-problems.pdf#page=120) · [JSON](1994-38.json) · [p. 566 · Unsigned](../../book/arnolds-problems.pdf#page=580)

**Book · unclear**

The comment gives two sources for analytical solvability. The conjecture uses d as degree in (a)–(c) despite the earlier printed “n-th degree”.

**Literature · unclear · 2026-12-29**

A search for Arnold’s analytic solvability and polynomial stability found Korda’s 2026 preprint claiming algorithmic undecidability for rational homogeneous fields in a fixed dimension and odd degree. The theorem concerns algorithms on coefficients. I found no deduction excluding Arnold’s feasible maps with images, complements and primitives, or establishing the three threshold regimes.

- [M. Korda, Lyapunov stability of polynomial vector fields is undecidable, arXiv preprint (2026)](<https://arxiv.org/abs/2609.22058>) — Main Theorem and remarks, p. 2, scope of algorithmic undecidability.

**Research priority · medium**

The relation between a formula using unrestricted projections and an effective decision procedure needs separate justification.

Related questions · [1994-41](../1994/README.md#problem-1994-41) · [1994-42](../1994/README.md#problem-1994-42)

dynamical systems · real analysis

[Back to 1994](#top)

## Problem 1994-39

**Analytic tests for polynomial integrability**

Is integrability of nonlinear polynomial vector fields in dimension above one undecidable by the analytic operations of 1994-38?

[Statement p. 105](../../book/arnolds-problems.pdf#page=120) · [JSON](1994-39.json) · [p. 567 · Unsigned](../../book/arnolds-problems.pdf#page=581)

**Book · unclear**

The note traces the conjecture to §3 of Arnold’s 1994 article. It gives no decision procedure or impossibility result.

**Literature · unclear · 2026-12-29**

Searches for Arnold’s analytic solvability conjecture and algorithms for polynomial vector fields found algorithms for planar rational first integrals with a supplied degree bound. This restricts the integral as well as the field. It neither decides unrestricted integrability nor proves impossibility under the operations of 1994-38.

- [A. Bostan, G. Chèze, T. Cluzeau and J.-A. Weil, Efficient Algorithms for Computing Rational First Integrals and Darboux Polynomials of Planar Polynomial Vector Fields, arXiv version, 2013](<https://arxiv.org/abs/1310.2778>) — Abstract, distinction between field degree d and integral degree bound N.

**Research priority · unranked**

The distinction between the degree of a vector field and a bound on its integrals is essential for interpreting algorithmic results.

Related questions · [1994-41](../1994/README.md#problem-1994-41) · [1994-42](../1994/README.md#problem-1994-42)

dynamical systems · real analysis

[Back to 1994](#top)

## Problem 1994-40

**Analytic tests for Hamiltonian integrability**

Can the analytic operations of 1994-38 decide complete integrability for polynomial Hamiltonians of degree above two with at least two degrees of freedom?

[Statement p. 105](../../book/arnolds-problems.pdf#page=120) · [JSON](1994-40.json) · [p. 567 · Unsigned](../../book/arnolds-problems.pdf#page=581)

**Book · unclear**

The unsigned comment identifies §3 of Arnold’s 1994 essay as the source of the conjecture, without a proof.

**Literature · unclear · 2026-12-29**

Searches for analytic unsolvability and complete integrability of polynomial Hamiltonians located the higher variational equation obstruction of Morales-Ruiz, Ramis and Simó. Their necessary condition for meromorphic integrability along individual solutions does not decide whether the integrable coefficient locus is feasible under the operations of 1994-38 for every d &gt; 2 and n &gt; 1.

- [J. J. Morales-Ruiz, J.-P. Ramis and C. Simó, Integrability of Hamiltonian Systems and Differential Galois Groups of Higher Variational Equations, manuscript (2005)](<https://www.maia.ub.edu/dsg/2005/0506simo.pdf>) — Abstract, p. 1, commutativity condition at all variational orders.

**Research priority · medium**

An exclusion test for specific Hamiltonians leaves the complexity of the entire decision set undetermined.

Related questions · [1994-41](../1994/README.md#problem-1994-41) · [1994-42](../1994/README.md#problem-1994-42)

Hamiltonian dynamics · real analysis

[Back to 1994](#top)

## Problem 1994-41

**Geometric unsolvability after reparametrization**

Do the stability and integrability problems of 1994-38 through 1994-40 remain analytically unsolvable under every diffeomorphic change of parameters?

[Statement p. 106](../../book/arnolds-problems.pdf#page=121) · [JSON](1994-41.json) · [p. 567 · Unsigned](../../book/arnolds-problems.pdf#page=581)

**Book · unclear**

The comment identifies two formulations of the stability question and the source of the wider conjecture, without reporting a proof.

**Literature · unclear · 2026-12-29**

Searching geometric unsolvability and polynomial stability led to Korda’s 2026 preprint claiming algorithmic undecidability for rational homogeneous vector fields at fixed dimension and degree. This does not establish failure of Arnold’s feasible operations after every diffeomorphic parameter change. I found no such invariant obstruction for either integrability question.

- [M. Korda, Lyapunov stability of polynomial vector fields is undecidable, preprint, 2026](<https://arxiv.org/abs/2609.22058>) — Abstract, rational-input algorithmic decision problem for Lyapunov stability.

**Research priority · medium**

An arbitrary smooth reparametrization can change which operations on the original coefficients are available.

Related questions · [1994-38](../1994/README.md#problem-1994-38) · [1994-39](../1994/README.md#problem-1994-39) · [1994-40](../1994/README.md#problem-1994-40)

dynamical systems · differential topology

[Back to 1994](#top)

## Problem 1994-42

**Solvability outside shrinking exceptional sets**

Can any of 1994-38 through 1994-40 be solved outside each member of a nested sequence of exceptional submanifolds of increasing codimension?

[Statement p. 106](../../book/arnolds-problems.pdf#page=121) · [JSON](1994-42.json) · [p. 568 · Unsigned](../../book/arnolds-problems.pdf#page=582)

**Book · unclear**

The statement conjectures failure of almost solvability in all three cases. The comment cites §3 of the original essay without a verdict.

**Literature · unclear · 2026-12-29**

Searches for Arnold’s almost solvability and analytic unsolvability of polynomial stability and Hamiltonian integrability found no test covering each of the required nested exceptional submanifolds. Ahmadi and Parrilo prove strong NP-hardness for stability decisions, a different computational condition. I could not verify the conjecture for stability, ordinary integrability or complete Hamiltonian integrability.

- [A. A. Ahmadi and P. A. Parrilo, Stability of Polynomial Differential Equations: Complexity and Converse Lyapunov Questions, preprint (2013)](<https://arxiv.org/abs/1308.6833>) — Abstract, part (i), complexity of stability for cubic vector fields.

**Research priority · medium**

Clarify how the allowed parameter space varies with polynomial degree before interpreting the increasing codimensions.

Related questions · [1994-38](../1994/README.md#problem-1994-38) · [1994-39](../1994/README.md#problem-1994-39) · [1994-40](../1994/README.md#problem-1994-40)

dynamical systems · real analysis

[Back to 1994](#top)

## Problem 1994-43

**Explicit flows with exotic orbit spaces**

Can a polynomial, trigonometric, analytic or elementary field on ℝ⁵ yield an exotic ℝ⁴ as its orbit manifold, and can one write such a field explicitly?

[Statement p. 106](../../book/arnolds-problems.pdf#page=121) · [JSON](1994-43.json) · [p. 568 · Unsigned](../../book/arnolds-problems.pdf#page=582)

**Book · unclear**

The statement gives smooth realizability as background. Page 568 points to Arnold’s 1994 article without answering any of the more restrictive cases.

**Literature · unclear · 2026-12-29**

Calcut and Gompf discuss Arnold’s question and the smooth realization of each exotic ℝ⁴. Their quadratic polynomial example on ℝ⁵ has orbit space ℂP². Searches for real-analytic actions and explicit polynomial or trigonometric orbit spaces did not verify an exotic quotient under the stated restrictions or an elementary formula.

- [J. S. Calcut and R. E. Gompf, Orbit spaces of gradient vector fields, arXiv preprint (2011)](<https://arxiv.org/pdf/1105.5286>) — §1, p. 1, opening paragraphs on exotic ℝ⁴ and the polynomial Hopf example.

**Research priority · medium**

An analytic existence argument would still leave the stronger demand for an explicit vector field with a verifiable exotic quotient.

differential topology · dynamical systems

[Back to 1994](#top)

## Problem 1994-44

**Unbounded components of pseudoperiodic curves**

Must a nonperiodic curve in ℝⁿ defined as a fiber of a rank-(n−1) linear map plus a periodic term have just one noncompact component?

[Statement p. 106](../../book/arnolds-problems.pdf#page=121) · [JSON](1994-44.json) · [p. 568 · Unsigned](../../book/arnolds-problems.pdf#page=582)

**Book · disproved**

The printed entry attributes a counterexample to uniqueness of the noncompact component to Panov.

**Literature · disproved · published · 2026-12-29**

Panov constructs a stable pseudoperiodic map ℝ³ → ℝ² for which every regular level has multiple unbounded components. Arnold explicitly identifies Panov’s example as a negative answer to the maximal-rank nonperiodic question. The publication gives an upper date for the counterexample.

- [D. A. Panov, Multicomponent pseudoperiodic mappings, Functional Analysis and Its Applications 30 (1996)](<https://doi.org/10.1007/BF02509553>) — Abstract, stable three-dimensional counterexample for all regular levels.
- [V. I. Arnold, problem 1994-44, Arnold’s Problems, English edition (2004)](<https://doi.org/10.1007/b138219>) — Page 106 gives the rank and periodicity assumptions and credits Panov.

**Research priority · low**

Stability of the counterexample shifts the question to geometric conditions on the map that can guarantee uniqueness.

topology · dynamical systems

[Back to 1994](#top)

## Problem 1994-45

**Periodic points of analytic diffeomorphisms**

For an analytic diffeomorphism of a compact analytic manifold with only nondegenerate periodic points, is their number bounded exponentially in the period?

[Statement p. 106](../../book/arnolds-problems.pdf#page=121) · [JSON](1994-45.json) · [p. 569 · Unsigned](../../book/arnolds-problems.pdf#page=583)

**Book · open**

The note points to 1988-6. Kozlovskii explicitly says on p. 468 that an analogous rapid-growth example for periodic points of an analytic diffeomorphism is unknown. Sevryuk distinguishes the smooth examples on p. 470.

**Literature · disproved · published · 2026-12-29**

Asaoka’s real analytic Hamiltonian diffeomorphisms on the compact two-torus have only nondegenerate periodic points. For a prescribed sequence such as 2^(n²), even the least-period counts exceed it along a subsequence. The original 2016 generic-family formulation was revised because the analytic topology need not be Baire. The 2017 density result suffices.

- [M. Asaoka, Fast growth of the number of periodic points in generic families of two-dimensional real-analytic area-preserving diffeomorphisms, preprint (2016)](<https://arxiv.org/abs/1603.08639v1>) — Original abstract, superseded generic-family statement.
- [M. Asaoka, Abundance of fast growth of the number of periodic points in 2-dimensional area-preserving dynamics, Comm. Math. Phys. 356 (2017), 1–17](<https://doi.org/10.1007/s00220-017-2972-0>) — Theorem 1.1, definitions of least period and nondegeneracy, example and Baire warning immediately following.
- [M. Asaoka, Abundance of fast growth of the number of periodic points in 2-dimensional area-preserving dynamics, revised manuscript (2017)](<https://arxiv.org/pdf/1603.08639>) — Theorem 1.1 and subsequent remarks, revised formulation and explanation of the change from the first preprint.

**Research priority · low**

The torus examples directly test the nondegeneracy assumption that rules out trivial continua of periodic points.

Related questions · [1971-9](../1971/README.md#problem-1971-9) · [1988-6](../1988/README.md#problem-1988-6)

dynamical systems

[Back to 1994](#top)

## Problem 1994-46

**Periodic orbits of polynomial fields on a ball**

Is the number of periodic orbits of period at most T for a polynomial vector field on a compact ball bounded exponentially in T?

[Statement p. 107](../../book/arnolds-problems.pdf#page=122) · [JSON](1994-46.json) · [p. 569 · Unsigned](../../book/arnolds-problems.pdf#page=583)

**Book · unclear**

Sevryuk’s comment on 1988-6 reports rapid growth for smooth fields with nondegenerate closed trajectories. It does not supply an example for polynomial fields.

**Literature · unclear · 2026-12-29**

Arnold explicitly assumes nondegenerate periodic points for the preceding discrete problem in §3, but does not repeat that condition for polynomial flows. Counting all orbits would include an isochronous linear center with infinitely many orbits of the same period. Kaloshin’s superexponential result for differentiable maps does not settle the plausible intended question about isolated periodic orbits of polynomial flows.

- [V. I. Arnold, Sur quelques problèmes de la théorie des systèmes dynamiques, Journées mathématiques X-UPS (1994), 1–20](<https://doi.org/10.5802/xups.1994-01>) — §3, pp. 4–5, nondegeneracy assumption for maps and question about flows after Remark 2.
- [M. Robnik and V. G. Romanovski, On Urabe’s criteria of isochronicity, preprint (1998), posted 2000](<https://arxiv.org/abs/nlin/0003065>) — Introduction, linear restoring force and the common period of oscillation.
- [V. Kaloshin, Generic diffeomorphisms with superexponential growth of number of periodic orbits, preprint (1999)](<https://arxiv.org/abs/math/9902159>) — Abstract and §3.1, differentiable dynamics and approximation by polynomial maps.

**Research priority · medium**

A precise isolation condition would distinguish families at a center from growth of discrete closed orbits.

Related questions · [1971-9](../1971/README.md#problem-1971-9) · [1988-6](../1988/README.md#problem-1988-6)

polynomial dynamics

[Back to 1994](#top)

## Problem 1994-47

**Periodic points in typical smooth families**

Is periodic-point growth at most exponential for Lebesgue-almost every parameter in each typical smooth family with sufficiently many parameters?

[Statement p. 107](../../book/arnolds-problems.pdf#page=122) · [JSON](1994-47.json) · [p. 569 · Unsigned](../../book/arnolds-problems.pdf#page=583)

**Book · partial**

Kaloshin’s joint comment on 1992-13 gives a near-exponential estimate under a probability model for analytic perturbations, leaving the finite-dimensional family formulation distinct.

**Literature · partial · 2026-12-29**

Asaoka obtains fast growth in the smooth area-preserving category on surfaces. Berger and Turaev give a higher-dimensional symplectic result for families exhibiting an elliptic point. Berger’s general family theorem assumes finite differentiability. Genericity in a restricted symplectic space cannot by itself disprove the conjecture for arbitrary C∞ families.

- [P. Berger and D. Turaev, On Kolmogorov-typical properties of symplectic dynamics, preprint (2025)](<https://arxiv.org/abs/2507.11375v1>) — Theorem A and its proof. Conjecture 1.10, pp. 8–9, reproduces 1994-47 and identifies the symplectic restriction.
- [P. Berger, Generic family displaying robustly a fast growth of the number of periodic points, Acta Mathematica 227 (2021), 205–262](<https://arxiv.org/abs/1701.02393v2>) — Definition 0.2 and Problem 0.3, p. 2. Theorem B and the discussion preceding Conjecture 0.4 on pp. 5–6.
- [M. Asaoka, Abundance of fast growth of the number of periodic points in 2-dimensional area-preserving dynamics (2017)](<https://arxiv.org/abs/1603.08639v2>) — Introduction, statement of the second main result on typical growth and its relation to 1992-13 and 1994-47.

**Research priority · high**

This is a useful benchmark for distinguishing topological genericity in the space of maps from a measure statement inside generic parameter families.

Related questions · [1971-9](../1971/README.md#problem-1971-9) · [1988-6](../1988/README.md#problem-1988-6) · [1992-13](../1992/README.md#problem-1992-13)

dynamical systems · smooth dynamics

[Back to 1994](#top)

## Problem 1994-48

**Topological complexity of iterated intersections**

How quickly do invariants of Aⁿ(X) ∩ Y grow for compact submanifolds and smooth maps, and do exponential bounds hold almost always?

[Statement p. 107](../../book/arnolds-problems.pdf#page=122) · [JSON](1994-48.json) · [p. 570 · Unsigned](../../book/arnolds-problems.pdf#page=584)

**Book · partial**

Sevryuk’s comment on 1988-6, pp. 469–470, reports exponential bounds on Betti and Morse numbers for diffeomorphisms and almost every member of sufficiently large typical families of test manifolds Y. Fixed examples can grow arbitrarily fast. This leaves general smooth self-maps and other complexity measures.

**Literature · partial · 2026-12-29**

The preprint gives exponential lower bounds on transverse point counts in a family of Lagrangian sphere examples via Floer ranks. A general almost-everywhere upper bound is a different assertion. The analytic local counterexample in 1994-49 concerns a different measure of intersection complexity.

- [W. Gong, Z. W. Wang and J. Xue, Dynkin plumbing, Dehn twists and entropy production, preprint (2026)](<https://arxiv.org/abs/2611.39272v1>) — Appendix C, p. 28, “Floer ranks and iterated intersections”, Corollary 1.3 and equation (1.19).

**Research priority · medium**

Exponential lower bounds supply a scale against which to test upper bounds. The meaning of almost always and the transversality assumptions matter here.

Related questions · [1971-9](../1971/README.md#problem-1971-9) · [1988-6](../1988/README.md#problem-1988-6) · [1992-13](../1992/README.md#problem-1992-13)

dynamical systems · algebraic topology · symplectic topology

[Back to 1994](#top)

## Problem 1994-49

**Iterated intersections of plane curve germs**

Is local intersection multiplicity with a fixed plane curve germ at most exponential under iteration of a finite holomorphic germ when the two curves never coincide?

[Statement p. 107](../../book/arnolds-problems.pdf#page=122) · [JSON](1994-49.json) · [p. 570 · Unsigned](../../book/arnolds-problems.pdf#page=584)

**Book · unclear**

Sevryuk on 1988-6, p. 470, groups this with local intersection-growth problems and cites Arnold’s work. The discussion gives no exponential bound or counterexample for general finite holomorphic plane germs.

**Literature · disproved · published · 2026-12-29**

Gignac constructs a counterexample already in two complex dimensions. Fix f(x,y) = (x² − y⁴, y⁴). Given any proposed growth function, one can choose two holomorphic curve germs whose intersection multiplicities are finite for all iterates yet exceed that function infinitely often. The first preprint contains the construction. The journal version appeared in 2014.

- [W. Gignac, On the growth of local intersection multiplicities in holomorphic dynamics: a conjecture of Arnold, preprint (2012)](<https://arxiv.org/abs/1212.5272v1>) — Introduction and Main Theorem, p. 1, giving the map, quantifiers and connection to the book.
- [W. Gignac, On the growth of local intersection multiplicities in holomorphic dynamics: a conjecture of Arnold, Mathematical Research Letters 21 (2014), 713–731, doi:10.4310/MRL.2014.v21.n4.a7](<https://arxiv.org/abs/1212.5272v2>) — Theorem A and the construction in §1.
- [S. Saleh and J. W. Yap, Degree growth of iterates of curves and likely intersections, preprint (2026)](<https://arxiv.org/abs/2609.20580v2>) — Page 4, discussion between Theorem 1.11 and Remark 1.13 on the scope and disproof of 1994-49.

**Research priority · medium**

The polynomial map is fixed and explicit. The freedom to choose the germs carries the complexity, making this a useful case for checking exactly where stronger assumptions restore a bound.

Related questions · [1971-9](../1971/README.md#problem-1971-9) · [1988-6](../1988/README.md#problem-1988-6)

complex dynamics · singularity theory · holomorphic dynamics · complex geometry

[Back to 1994](#top)

## Problem 1994-50

**Generalized Milnor numbers under iteration**

For algebraic filtrations of pairs of jets, are finite generalized Milnor numbers of (AⁿX, Y) bounded exponentially when A is a finite holomorphic germ?

[Statement p. 108](../../book/arnolds-problems.pdf#page=123) · [JSON](1994-50.json) · [p. 570 · Unsigned](../../book/arnolds-problems.pdf#page=584)

**Book · unclear**

The pointer to Sevryuk on 1988-6 leads to pp. 470–471, where he groups this question with local intersection problems and cites Arnold [3]. He states no bound for arbitrary algebraic filtrations and finite holomorphic germs.

**Literature · partial · 2026-12-29**

For local biholomorphisms, Seigal and Yakovenko bound finite intersection multiplicities uniformly. Their Lemma 3 gives the algebraic jet conditions for the corresponding filtration by colength of the ideal generated by f(u) − g(v). Gignac cites both problems but states his counterexample for intersections of image curves, as in 1994-49. A proposed deduction for 1994-50 still needs independent checking. Parametrize his graphs by y and take Vᵢ to require that f₁(t) − g₁(f₂(t)) vanish to order at least i. Since the map sends y to y⁴, this should give 4ⁿ times the image intersection multiplicity after n iterations. Gignac does not state this filtration argument.

- [A. L. Seigal and S. Yakovenko, Local dynamics of intersections: V. I. Arnold’s theorem revisited, Israel Journal of Mathematics 201 (2014), 813–833](<https://arxiv.org/abs/1303.0472v1>) — Theorem 1 for the cyclic group generated by a local diffeomorphism. Section 2.1, Lemma 3, expresses a lower bound on colength by polynomial conditions on finite jets.
- [W. Gignac, On the growth of local intersection multiplicities in holomorphic dynamics: a conjecture of Arnold, preprint (2012)](<https://arxiv.org/abs/1212.5272v1>) — Introduction and Main Theorem, p. 1, cite both identifiers and state the result for plane curve intersections.
- [W. Gignac, On the growth of local intersection multiplicities in holomorphic dynamics: a conjecture of Arnold, Mathematical Research Letters 21 (2014), 713–731, doi:10.4310/MRL.2014.v21.n4.a7](<https://arxiv.org/abs/1212.5272v2>) — Theorem A, equation (1.1) and Propositions 1.1 and 2.1 give the map (x² − y⁴, y⁴), its action on the graphs and convergence of the defining series.
- [S. Saleh and J. W. Yap, Degree growth of iterates of curves and likely intersections, preprint (2026)](<https://arxiv.org/abs/2609.20580v2>) — Remark 1.12 on p. 4 identifies the curve intersection conjecture disproved by Gignac with 1994-49.

Related questions · [1971-9](../1971/README.md#problem-1971-9) · [1988-6](../1988/README.md#problem-1988-6)

complex dynamics · singularity theory

[Back to 1994](#top)

## Problem 1994-51

**Infinitesimal Hilbert problem for integrable fields**

Does the perturbation degree bound the zeros of the first-order Poincaré integral on a period annulus of an integrable polynomial plane field?

[Statement p. 108](../../book/arnolds-problems.pdf#page=123) · [JSON](1994-51.json) · [p. 570 · Unsigned](../../book/arnolds-problems.pdf#page=584)

**Book · partial**

Yakovenko’s comment on 1978-6, pp. 353–354, reports uniform finiteness of isolated zeros of Abelian integrals with both degrees bounded. It distinguishes the general non-Hamiltonian Poincaré integral and gives no bound depending solely on perturbation degree for all integrable fields.

**Literature · partial · 2026-12-29**

Binyamini, Novikov and Yakovenko prove a uniform estimate in the polynomial Hamiltonian case for fixed degree bounds on the Hamiltonian and the perturbing form. Their discussion of Darbouxian systems explains why the same proof does not extend to all integrable fields. A bound for the full class stated here has not been verified.

- [J. L. Bravo, P. Mardešić, D. Novikov and J. Pontigo-Herrera, Infinitesimal and tangential 16-th Hilbert problem on zero-cycles, preprint (2023)](<https://arxiv.org/abs/2312.03081v1>) — Page 6 reproduces the two questions on 1-cycles, 1994-51 and 1994-52. The paper’s new results concern 0-cycles.
- [G. Binyamini, D. Novikov and S. Yakovenko, On the number of zeros of Abelian integrals, Inventiones Mathematicae (2010), doi:10.1007/s00222-010-0244-0](<https://arxiv.org/abs/0808.2952v3>) — Section 1.2, Theorem 2 and equation (5), pp. 5–6. Section 1.3, Remark 4 on other integrable systems.

**Research priority · high**

Determine which properties of the period annulus permit effective zero counting when the level curves cease to be algebraic. A concrete test is the subclass of Darbouxian first integrals.

Related questions · [1978-6](../1978/README.md#problem-1978-6)

dynamical systems · polynomial dynamics · ordinary differential equations

[Back to 1994](#top)

## Problem 1994-52

**Real zeros of complete Abelian integrals**

Bound the real zeros of integrals of polynomial one-forms of fixed degree over ovals in a polynomial Hamiltonian’s level sets.

[Statement p. 108](../../book/arnolds-problems.pdf#page=123) · [JSON](1994-52.json) · [p. 571 · Unsigned](../../book/arnolds-problems.pdf#page=585)

**Book · partial**

Yakovenko’s comment on 1978-6 (pp. 353–355) credits Khovanskii and Varchenko with uniform finiteness for isolated zeros at fixed degrees. It distinguishes this from finding an effective general upper bound.

**Literature · solved · published · 2026-12-29**

Finiteness was known in 1984. The constructive question was answered by Binyamini, Novikov and Yakovenko, first posted in 2008. For deg H ≤ n+1 and form degree ≤ n, their bound is doubly exponential in n, counting multiplicities and summing over regular ovals. A 2026 preprint claims a polynomial improvement. The original explicit bound suffices for this assessment.

- [J. L. Bravo, P. Mardešić, D. Novikov and J. Pontigo-Herrera, Infinitesimal and tangential 16-th Hilbert problem on zero-cycles, preprint (2023)](<https://arxiv.org/abs/2312.03081v1>) — Page 6 reproduces the two questions on 1-cycles, 1994-51 and 1994-52. The paper’s new results concern 0-cycles.
- [G. Binyamini, D. Novikov and S. Yakovenko, On the number of zeros of Abelian integrals, first preprint (2008)](<https://arxiv.org/abs/0808.2952v1>) — Theorem 2 states the constructive Abelian integral bound in the first posted version.
- [G. Binyamini, D. Novikov and S. Yakovenko, On the number of zeros of Abelian integrals, Inventiones Mathematicae (2010), doi:10.1007/s00222-010-0244-0](<https://arxiv.org/abs/0808.2952v3>) — Section 1.2, Theorem 2 and equation (5), pp. 5–6. Section 1.3, Remark 4 on other integrable systems.
- [G. Dong, C. Liu and Y. Sun, A polynomial bound for the zeros of Abelian integrals, preprint (2026)](<https://arxiv.org/abs/2612.22725v1>) — Section 1.1 on the chronology of finiteness and effective bounds. Theorem 1.1 states the proposed improvement.

**Research priority · medium**

The distinction between knowing a bound exists and computing one is essential here. The newer polynomial estimate provides a separate candidate for proof checking.

Related questions · [1978-6](../1978/README.md#problem-1978-6) · [1979-16](../1979/README.md#problem-1979-16)

dynamical systems · algebraic geometry · real algebraic geometry

[Back to 1994](#top)

## Problem 1994-53

**Periodic orbits near a rotation domain**

For a holomorphic map near the circle analytically conjugate there to an irrational rotation, suppose the maximal rotation annulus and its boundary lie in the domain. Must every boundary point be approached by periodic points with their full orbits arbitrarily near the boundary, at least generically?

[Statement p. 109](../../book/arnolds-problems.pdf#page=124) · [JSON](1994-53.json) · [p. 571 · Unsigned](../../book/arnolds-problems.pdf#page=585)

**Book · unclear**

The comment refers to 1972-20, which discusses counterexamples for nonlinearizable circle maps and for disks. It gives no explicit resolution for a maximal annulus with closure inside the domain.

**Literature · unclear · 2026-12-29**

Searches for materialization of resonances, maximal rotation annuli and nearby periodic orbits found Pérez-Marco’s example without nearby periodic orbits for a nonlinearizable analytic circle map. It lacks the starting analytic annulus. The Siegel disk example cited by Glutsyuk and Sevryuk concerns a different domain. Neither establishes the boundary statement or its generic variant with the entire periodic orbit confined near the boundary.

- [R. Pérez-Marco, Sur les dynamiques holomorphes non linéarisables et une conjecture de V. I. Arnold, Annales scientifiques de l’École Normale Supérieure 26 (1993)](<https://doi.org/10.24033/asens.1681>) — Abstract, analytic circle example without local analytic conjugacy.
- [A. A. Glutsyuk and M. B. Sevryuk, comment on 1972-20, Arnold’s Problems (2004)](<https://doi.org/10.1007/b138219>) — Pages 269–270, distinct obstructions for linearization, annulus extension and Siegel disks.

**Research priority · medium**

Density of periodic points near a boundary would still leave the confinement of their complete orbits to control.

Related questions · [1972-20](../1972/README.md#problem-1972-20)

complex dynamics

[Back to 1994](#top)
