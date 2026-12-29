# 1997 · Arnold’s Problems

<a id="top"></a>

[All years](../README.md#all-entries) · [Source edition](../../book/README.md) · [Review guide](../../CONTRIBUTING.md#evidence-and-status)

[1997-1](#problem-1997-1) · [1997-2](#problem-1997-2) · [1997-3](#problem-1997-3) · [1997-4](#problem-1997-4) · [1997-5](#problem-1997-5) · [1997-6](#problem-1997-6) · [1997-7](#problem-1997-7) · [1997-8](#problem-1997-8) · [1997-9](#problem-1997-9)

## Problem 1997-1

**Bifurcations beyond real critical points**

Describe the combinatorics of the bifurcation diagram for real trigonometric polynomials when some critical points are nonreal.

[Statement p. 117](../../book/arnolds-problems.pdf#page=132) · [JSON](1997-1.json)

**Book · open**

Shapiro’s comment on 1995-1 describes the count outside the maximal real critical-value case as open.

**Literature · unclear · 2026-12-29**

Searches for nonreal critical values, real Laurent polynomials and cyclic serpents led back to Shapiro’s component count. Shapiro identifies the result in his comment on 1995-1 as the maximal real case. I could not verify a count for the other chambers or a description of how their boundary strata meet.

- [B. Z. Shapiro, On the number of connected components of the space of trigonometric polynomials of degree n with 2n different critical values, Math. Notes 62 (1997), 529–534](<https://doi.org/10.1007/BF02358990>) — Component count, pp. 529–534. See the author’s scope clarification in Arnold’s Problems, p. 571.

**Research priority · medium**

The case of one nonreal conjugate pair tests which features of the cyclic ordering model survive.

Related questions · [1995-1](../1995/README.md#problem-1995-1)

singularity theory · combinatorics

[Back to 1997](#top)

## Problem 1997-2

**Counting and recognizing Matov selectors**

Count piecewise linear coordinate selectors and those built from nested minima and maxima using each argument once, recognize the latter and test whether others preserve generic Morse type.

[Statement p. 117](../../book/arnolds-problems.pdf#page=132) · [JSON](1997-2.json) · [p. 589 · F. Aicardi](../../book/arnolds-problems.pdf#page=603)

**Book · partial**

Aicardi counts unrestricted chamber choices and presents numerical evidence that Matov selectors become rare.

**Literature · partial · 2026-12-29**

The chamber convention gives n^(n!) unrestricted choices according to Aicardi. For selectors already represented by min and max, restriction to a two-element chain determines the lattice term function. Gurvich’s criterion recognizes the read-once case when all variables are essential and every minterm meets every maxterm in one variable. Arbitrary chamber choices need not define lattice terms. I did not verify a general Matov count or a converse to the generic Morse property.

- [M. Couceiro and J.-L. Marichal, Polynomial functions over bounded distributive lattices, arXiv version (2009)](<https://arxiv.org/abs/0901.4888>) — Lemma 2 and (8), determination by Boolean restriction on a bounded chain.
- [M. Karchmer, N. Linial, I. Newman, M. Saks and A. Wigderson, Combinatorial characterization of read-once formulae, Discrete Math. 114 (1993), 275–282](<https://www.math.ias.edu/~avi/PUBLICATIONS/MYPAPERS/KLNSW93/paper.pdf>) — Theorem 1.1, Gurvich criterion for monotone Boolean functions depending on every variable.

**Research priority · medium**

Testing generic Morse behavior on continuous selectors that fail the minterm criterion isolates the geometric converse.

combinatorics · Morse theory

[Back to 1997](#top)

## Problem 1997-3

**A vanishing two-form on a disk**

A. A. Agrachev and M. Ya. Zhitomirskii ask whether dβ must vanish somewhere on a disk if dα = α ∧ β and α is nonzero on the boundary but annihilates its tangents. They claim the conclusion fails on other surfaces with boundary.

[Statement p. 118](../../book/arnolds-problems.pdf#page=133) · [JSON](1997-3.json)

**Book · unclear**

The proposers state the disk assertion and claim failure on other surfaces with boundary. The entry supplies no proof or example for either part.

**Literature · unclear · 2026-12-29**

Searches for Agrachev and Zhitomirskii’s disk problem, dα = α ∧ β with a boundary leaf, and characteristic foliations on Martinet surfaces led to a local divergence estimate for a vector field generating the characteristic line field. The estimate gives no global vanishing criterion for dβ on a disk. I could not verify either the boundary assertion or the claimed contrast with other surfaces.

- [A. Belotto da Silva and L. Rifford, The Sard conjecture on Martinet surfaces, preprint (2016)](<https://arxiv.org/pdf/1608.04122>) — pp. 10–11, Lemma 2.3, estimate (2.3) for the divergence of the local generator on a smooth Martinet surface.

**Research priority · medium**

The boundary is a regular leaf of the kernel field. Interior singularities are allowed and can affect arguments based on holonomy.

differential geometry

[Back to 1997](#top)

## Problem 1997-4

**Forward motions of cooriented fronts**

Compute the directed graph of transitions achievable by forward motion for curves with few crossings and cusps, including the illustrated two-cusp change of coorientation.

[Statement p. 118](../../book/arnolds-problems.pdf#page=133) · [JSON](1997-4.json)

**Book · unclear**

The statement defines directed reachability and draws a test pair. No transitions are settled there.

**Literature · partial · 2026-12-29**

Colin, Ferrand and Pushkar rule out positive loops in the Legendrian embedding component of a cotangent fibre in the plane, while constructing positive loops in another component and for Legendrian immersions. These results constrain forward motion but do not enumerate arrows between low-complexity front classes or decide the illustrated two-cusp transition.

- [V. Colin, E. Ferrand and P. Pushkar, Positive isotopies of Legendrian submanifolds and applications, arXiv version (2010)](<https://arxiv.org/pdf/1004.5263>) — §1.3, Theorems 1–3 and §4.4, identifying the plane cotangent model with J¹(S¹).

**Research priority · medium**

The number of cusps during a positive isotopy is additional information beyond the endpoints.

contact geometry · plane curves

[Back to 1997](#top)

## Problem 1997-5

**Deciding equivalence without direct tangencies**

Can an algorithm decide whether two plane circle immersions can be joined through immersions avoiding direct self-tangencies?

[Statement p. 118](../../book/arnolds-problems.pdf#page=133) · [JSON](1997-5.json)

**Book · unclear**

Page 118 conjectures undecidability and speculates about modeling knot equivalence. It gives no reduction.

**Literature · unclear · 2026-12-29**

Chmutov, Goryunov and Murakami give a HOMFLY invariant unchanged under regular homotopies avoiding direct self-tangency. Distinct values obstruct a path. Searches for a decision algorithm and for complete invariants of such immersions did not establish a converse or prove undecidability.

- [S. Chmutov, V. Goryunov and H. Murakami, Regular Legendrian knots and the HOMFLY polynomial of immersed plane curves, Math. Ann. 317 (2000), 389–413](<https://doi.org/10.1007/s002080000057>) — §3.1 and Theorem 3.2, definition and construction of a J⁺-type invariant.

**Research priority · medium**

An effective obstruction would decide equivalence only if the surviving cases could also be certified.

plane curves · computability

[Back to 1997](#top)

## Problem 1997-6

**Special points along a parabolic boundary**

Can the connected parabolic boundary of a positive-Hessian-determinant region have just one elliptic special point, and must hyperbolic special points be at least as numerous?

[Statement p. 119](../../book/arnolds-problems.pdf#page=134) · [JSON](1997-6.json) · [p. 589 · F. Aicardi](../../book/arnolds-problems.pdf#page=603)

**Book · partial**

Aicardi describes a parabolic boundary with two elliptic and one hyperbolic special point, contradicting the proposed inequality while leaving the single-elliptic-point question separate.

**Literature · partial · 2026-12-29**

Aicardi’s comment on p. 589 describes a smooth example with two elliptic and one hyperbolic special point on one boundary component. Guadarrama-García’s polynomial results have extra hypotheses. Corollary 1 rules out a single positive special point for certain leading forms with a connected compact parabolic curve and unbounded hyperbolic locus. Theorem 2 proves the inequality under transversality and Euler characteristic conditions.

- [M. A. Guadarrama-García, On the non-existence of certain real algebraic surfaces, preprint (2025)](<https://arxiv.org/abs/2510.04025v1>) — Section 1, pp. 1–3. Corollary 1 and Theorems 1 and 2 specify the algebraic and topological assumptions.

**Research priority · high**

A single connected boundary component and a connected full parabolic locus impose different restrictions. This distinction matters when comparing the smooth construction with the polynomial estimates.

Related questions · [1995-3](../1995/README.md#problem-1995-3) · [1998-2](../1998/README.md#problem-1998-2)

differential geometry · singularity theory · real algebraic geometry

[Back to 1997](#top)

## Problem 1997-7

**Multiplicity of the projectivized Hessian**

D. A. Panov asks whether, for a generic smooth function F on the two-torus, the map [Fₓₓ ∶ Fₓᵧ ∶ Fᵧᵧ] takes each projective value at least four times.

[Statement p. 119](../../book/arnolds-problems.pdf#page=134) · [JSON](1997-7.json)

**Book · partial**

The paragraph following Panov’s question gives the four-preimage bound on the conic AC = B² via critical points of directional derivatives. Other projective values are not treated.

**Literature · unclear · 2026-12-29**

Albers and Tabachnikov identify Hamiltonian conformal points with scalar Hessians. Their torus Problem 2.6 asks even for existence, corresponding for nonzero Hessians to [1 ∶ 0 ∶ 1]. Searches for Panov’s projectivized Hessian and conformal points on flat tori found no four-preimage theorem or counterexample away from the conic.

- [P. Albers and S. Tabachnikov, On conformal points of area preserving maps and related topics, arXiv version (2022)](<https://arxiv.org/abs/2205.02611>) — Equation (1) and Problem 2.6, scalar-Hessian condition and the flat torus.

**Research priority · medium**

The scalar Hessian value offers a precise test case beyond the parabolic conic.

differential geometry · topology

[Back to 1997](#top)

## Problem 1997-8

**Stability of pyramid singularities**

When cusped sections of a caustic or bifurcation surface shrink to a vertex, do smooth or analytic normalizations persist in a conical region with continuous extension at the vertex?

[Statement p. 120](../../book/arnolds-problems.pdf#page=135) · [JSON](1997-8.json) · [p. 590 · V.I. Arnold](../../book/arnolds-problems.pdf#page=604) · [p. 590 · Yu.M. Baryshnikov, M. Garay](../../book/arnolds-problems.pdf#page=604) · [p. 591 · R. Uribe-Vargas](../../book/arnolds-problems.pdf#page=605)

**Book · partial**

Baryshnikov and Garay report stability for Example 4, while Uribe-Vargas cites a modulus at the vertex in the simplest Agrachev example.

**Literature · partial · 2026-12-29**

For the sub-Riemannian model of Example 2, Agrachev and collaborators find moduli at the origin and stability of a reparametrized big wave front. The modulus at the vertex does not rule out the requested normalization, which need only be a homeomorphism there. I found no uniform result for the caustics and circle families of all four examples in both regularity classes.

- [A. A. Agrachev, G. Charlot, J.-P. Gauthier and V. M. Zakalyukin, On stability of generic subriemannian caustic in the three-space, C. R. Acad. Sci. Paris 330 (2000), 465–470](<https://doi.org/10.1016/S0764-4442(00)00197-X>) — Abstract, moduli of generic contact caustics and stability of the reparametrized wave front.

**Research priority · medium**

The choice of regularity at the vertex determines whether a local modulus obstructs conical stability.

singularity theory · bifurcation theory

[Back to 1997](#top)

## Problem 1997-9

**Natural triples across mathematics**

Do the proposed triples of mathematical objects fit together in commuting diagrams whose connecting arrows themselves form natural triples? Study the system, including the suggested quaternionic analogues of connection and curvature.

[Statement p. 121](../../book/arnolds-problems.pdf#page=136) · [JSON](1997-9.json) · [p. 591 · V.I. Arnold](../../book/arnolds-problems.pdf#page=605) · [p. 594 · B.A. Khesin](../../book/arnolds-problems.pdf#page=608)

**Book · partial**

Arnold links several triples and Khesin describes a complex counterpart of curvature via meromorphic forms and polar homology.

**Literature · partial · 2026-12-29**

Dechant gives a uniform spinor construction from the root systems A₃, B₃, H₃ to D₄, F₄, H₄ and relates the binary groups to E₆, E₇, E₈ by McKay correspondence. In the direction suggested by Khesin, polar homology in degree q agrees with Dolbeault cohomology of type (n,n−q) for a smooth projective n-fold. These constructions explain specific links. Neither provides commuting diagrams across the entire table on p. 122 or a general rule for triples of arrows.

- [P.-P. Dechant, From the Trinity (A₃, B₃, H₃) to an ADE correspondence, arXiv:1812.02804 (2018)](<https://arxiv.org/pdf/1812.02804#page=8>) — Abstract and §2.2, Theorem 2.3. Even products of roots yield the four-dimensional root system.
- [B. Khesin, A. Rosly and R. Thomas, A Polar de Rham Theorem, arXiv:math/0305081v2 (2003)](<https://arxiv.org/pdf/math/0305081v2#page=8>) — Theorem 3.1 specifies the projective case of the homology analogy in Khesin’s comment on p. 594.

**Research priority · unranked**

A checkable diagram must specify its arrows and the sense in which the two compositions agree.

Related questions · [1979-4](../1979/README.md#problem-1979-4) · [1988-24](../1988/README.md#problem-1988-24) · [1998-16](../1998/README.md#problem-1998-16) · [1999-15](../1999/README.md#problem-1999-15)

mathematical structures · geometry

[Back to 1997](#top)
