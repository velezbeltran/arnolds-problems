# 1980 · Arnold’s Problems

<a id="top"></a>

[All years](../README.md#all-entries) · [Source edition](../../book/README.md) · [Review guide](../../CONTRIBUTING.md#evidence-and-status)

[1980-1](#problem-1980-1) · [1980-2](#problem-1980-2) · [1980-3](#problem-1980-3) · [1980-4](#problem-1980-4) · [1980-5](#problem-1980-5) · [1980-6](#problem-1980-6) · [1980-7](#problem-1980-7) · [1980-8](#problem-1980-8) · [1980-9](#problem-1980-9) · [1980-10](#problem-1980-10) · [1980-11](#problem-1980-11) · [1980-12](#problem-1980-12) · [1980-13](#problem-1980-13) · [1980-14](#problem-1980-14) · [1980-15](#problem-1980-15) · [1980-16](#problem-1980-16) · [1980-17](#problem-1980-17)

## Problem 1980-1

**Zero bounds for Abelian integrals**

Bound the number of zeros as h varies of the integral of P dx + Q dy around a level oval H = h.

[Statement p. 41](../../book/arnolds-problems.pdf#page=56) · [JSON](1980-1.json) · [p. 381 · Unsigned](../../book/arnolds-problems.pdf#page=395)

**Book · partial**

Yakovenko’s linked discussion of 1978-6 gives uniform finiteness and explicit estimates under additional hypotheses.

**Literature · solved · published · 2026-12-29**

The assessment follows the linked commentary in counting isolated real zeros for polynomial H, P and Q on regular ovals. The terse statement leaves these conventions implicit. For n at least max(deg H − 1, deg P, deg Q), Binyamini, Novikov and Yakovenko give an explicit doubly exponential bound in n, even summing over all ovals with multiplicities. The date tracks their first explicit uniform estimate, posted in 2008 and published in 2010. Uniform finiteness was known in 1984.

- [S. Yu. Yakovenko, comment on 1978-6, Arnold’s Problems, English edition (2004)](<https://doi.org/10.1007/b138219>) — Pages 352–355 include 1980-1, specify the isolated-zero convention and discuss polynomial Hamiltonians and the distinction between existence and computation.
- [G. Binyamini, D. Novikov and S. Yakovenko, On the number of zeros of Abelian integrals, first preprint (2008)](<https://arxiv.org/abs/0808.2952v1>) — Equation (1.4) and Theorem 2, pp. 4–5, state an explicit bound uniform in the coefficients.
- [G. Binyamini, D. Novikov and S. Yakovenko, On the number of zeros of Abelian integrals, Inventiones Mathematicae 181 (2010), 227–289, doi:10.1007/s00222-010-0244-0](<https://arxiv.org/abs/0808.2952v3>) — §1.2, equation (5), Theorem 2 and Remark 2, pp. 5–6, give the uniform bound and discuss sharpness. See also §1.3, Remark 4, on other integrable systems and §1.4 on finiteness.
- [G. Dong, C. Liu and Y. Sun, A polynomial bound for the zeros of Abelian integrals, preprint (2026)](<https://arxiv.org/abs/2612.22725v1>) — §1.1, pp. 1–2, distinguishes finiteness, the first explicit uniform bound and lower bounds. Theorem 1.1 on p. 3 proposes a polynomial estimate.

Related questions · [1978-6](../1978/README.md#problem-1978-6)

Abelian integrals · dynamical systems

[Back to 1980](#top)

## Problem 1980-2

**Counting periodic boundary solutions**

How many solutions of dx/dt = P(x,exp(it)) satisfy the boundary condition x(2π) = x(0)?

[Statement p. 41](../../book/arnolds-problems.pdf#page=56) · [JSON](1980-2.json) · [p. 381 · S. Yu. Yakovenko](../../book/arnolds-problems.pdf#page=395)

**Book · partial**

Yakovenko reports a coefficient-dependent doubly exponential upper bound by Ilyashenko for the periodic Abel equation.

**Literature · partial · 2026-12-29**

Ilyashenko bounds isolated periodic orbits of the real monic Abel equation by degree and coefficient size. The period-one normalization is immaterial, but monicity and real coefficients matter. This gives neither a general solution count for the printed P(x, exp(it)) nor a count of members of periodic families.

- [Yu. Ilyashenko, Hilbert-type numbers for Abel equations, growth and zeros of holomorphic functions, Nonlinearity 13 (2000)](<https://doi.org/10.1088/0951-7715/13/4/319>) — Abstract and first part, real monic equation with periodic coefficients.

**Research priority · medium**

A coefficient-independent bound would have to use the restricted time dependence.

Related questions · [1984-16](../1984/README.md#problem-1984-16)

differential equations

[Back to 1980](#top)

## Problem 1980-3

**Lotka–Volterra limit cycles**

Count cycles bifurcating near vanishing linear growth rates in a Lotka–Volterra family, including the role of integrals along levels of xᵖyᑫ(1−x−y)ʳ.

[Statement p. 41](../../book/arnolds-problems.pdf#page=56) · [JSON](1980-3.json) · [p. 383 · S. Yu. Yakovenko](../../book/arnolds-problems.pdf#page=397)

**Book · unclear**

Yakovenko credits Żołądek with a two-zero bound for quadratic perturbations, while Arnold’s postscript to 1979-26 calls this infinitesimal case open.

**Literature · partial · 2026-12-29**

Li and Llibre bound cyclicity by two for a particular quadratic reversible Lotka–Volterra period annulus. Meng and Zhao’s 2026 preprint describes the generalized Lotka–Volterra class as only partly covered. This does not verify the broad attribution to Żołądek on p. 384. Zeros of a first variation and cycles for the full family with higher terms also require separate bounds.

- [C. Li and J. Llibre, The cyclicity of period annulus of a quadratic reversible Lotka–Volterra system, Nonlinearity 22 (2009), 2971 ff.](<https://doi.org/10.1088/0951-7715/22/12/009>) — Abstract, two-cycle upper bound for the specified annulus.
- [Q. Meng and Y. Zhao, Cyclicity of period annuli of quadratic codimension four centers, preprint, 2026](<https://arxiv.org/abs/2611.33230>) — Abstract, distinction between special cases in Q₃ᴸⱽ and the Q₄ result.
- [S. Yakovenko, Commentaries to Arnol’d Problems, author’s manuscript for Arnold’s Problems (2004)](<https://www.researchgate.net/publication/250872080_Selected_commentaries_to_Arnol%27d%27s_problems>) — Problem 1980-3, attribution to Żołądek of an upper bound for isolated zeros of the Poincaré integral.

**Research priority · high**

The triangle integral and the displacement map of the full family have different degeneracy issues.

Related questions · [1978-6](../1978/README.md#problem-1978-6)

dynamical systems · Abelian integrals

[Back to 1980](#top)

## Problem 1980-4

**Demekhin’s periodic bifurcations**

E. A. Demëkhin asks for an explanation of the bifurcations of 2π-periodic solutions of k³x⁽⁴⁾ + kx″ + (x′)² = 0 as k varies.

[Statement p. 41](../../book/arnolds-problems.pdf#page=56) · [JSON](1980-4.json) · [p. 384 · M.B. Sevryuk](../../book/arnolds-problems.pdf#page=398)

**Book · unclear**

Sevryuk explains branching by reversibility and Floquet multipliers for an equation with right-hand side Q, whereas the printed question has zero there.

**Literature · unclear · 2026-12-29**

Demekhin studies secondary bifurcations of periodic traveling waves as the wave number varies. Sevryuk explains the branching by resonant Floquet multipliers in a formulation with flux parameter Q. The difference from p. 41 is substantive. Averaging the printed equation over a period leaves the mean of (x′)² equal to zero, incompatible with a nonconstant real periodic wave. The intended normalization remains unclear.

- [E. A. Demekhin, Bifurcation of the solution to the problem of steady traveling waves in a layer of viscous liquid on an inclined plane, Fluid Dynamics 18 (1983), 687–694](<https://doi.org/10.1007/BF01090989>) — Abstract, second paragraph, branching of periodic solutions and numerical continuation in wave number. The comparison of period averages is a check on the printed formulas.
- [M. B. Sevryuk, comment on 1980-4, Arnold’s Problems (2004)](<https://doi.org/10.1007/b138219>) — Pages 384–385, equation (1), branching curves in (s,Q) and reference [4].

**Research priority · medium**

The mean flux distinguishes the traveling-wave bifurcation problem from the zero right-hand side in the question.

differential equations · bifurcation theory

[Back to 1980](#top)

## Problem 1980-5

**Stability of contact fields**

Determine structural stability properties of contact fields in three-space.

[Statement p. 41](../../book/arnolds-problems.pdf#page=56) · [JSON](1980-5.json)

**Book · unclear**

The one-line question gives no criterion for equivalence of contact fields or behavior at infinity.

**Literature · partial · 2026-12-29**

For contact plane fields, Eliashberg states that all tight structures on ℝ³ are isomorphic. This controls equivalence within that class. It does not specify a neighborhood of stable perturbations on the open manifold or address the possible interpretation as dynamics of contact vector fields.

- [Y. Eliashberg, Contact 3-manifolds twenty years since J. Martinet’s work, Ann. Inst. Fourier 42 (1992), 165–192](<https://doi.org/10.5802/aif.1288>) — Theorem 2.1.4, uniqueness of the tight contact structure on ℝ³.

**Research priority · medium**

On a noncompact manifold the distinction between compactly supported perturbations and changes at infinity affects stability.

contact geometry · dynamical systems

[Back to 1980](#top)

## Problem 1980-6

**Mixed Hodge theory and the Jacobian problem**

Apply mixed Hodge structures to the Jacobian problem, attending to the distinction between analytic and algebraic settings.

[Statement p. 41](../../book/arnolds-problems.pdf#page=56) · [JSON](1980-6.json) · [p. 386 · A.G. Khovanskii](../../book/arnolds-problems.pdf#page=400)

**Book · open**

Khovanskii describes the Jacobian problem as open and reports no progress through mixed Hodge structures.

**Literature · unclear · 2026-12-29**

Friedland compares monodromy on affine and compactified fibers and studies monodromy invariants for Jacobian pairs. Searches for Keller maps, fiber purity and mixed Hodge structures did not establish an application of the weight or Hodge filtration to invertibility. The status of the full conjecture alone would not answer the methodological question.

- [A. G. Khovanskii, comment on 1980-6, Arnold’s Problems, English edition (2004)](<https://doi.org/10.1007/b138219>) — Page 386 records the absence of such an application at the time of writing.
- [S. Friedland, Monodromy, differential equations and the Jacobian conjecture, Annales Polonici Mathematici 72 (1999)](<https://matwbn.icm.edu.pl/ksiazki/apm/apm72/apm7233.pdf>) — §2, p. 228 and Proposition 2.9 contrast affine and compactified fibers. Theorem 5.11 on p. 245 treats invariants for Jacobian pairs.

**Research priority · medium**

Compare the monodromy on an affine fiber and its compactification to isolate the contribution from punctures at infinity.

Hodge theory · algebraic geometry

[Back to 1980](#top)

## Problem 1980-7

**Cobordism of caustics**

Develop a theory of cobordism intrinsic to caustics and distinguish it from Lagrangian cobordism.

[Statement p. 41](../../book/arnolds-problems.pdf#page=56) · [JSON](1980-7.json)

**Book · unclear**

The statement distinguishes cobordism of caustics from that of Lagrangians but supplies neither a definition nor a construction.

**Literature · unclear · 2026-12-29**

Searches for caustic cobordism, wave fronts and characteristic classes found Arnold’s discussion of restrictions on local changes of caustics and his separate treatment of Legendre cobordism. I could not verify a cobordism relation defined on the projected caustics independently of the underlying Lagrangians.

- [V. I. Arnold, Contact geometry and wave propagation, L’Enseignement Mathématique 36 (1990)](<https://doi.org/10.5169/seals-57908>) — Page 250, restrictions on changes of caustics and the ensuing discussion of Legendre cobordism.

**Research priority · medium**

A proposed invariant must specify how it handles two Lagrangian maps with the same critical value locus.

singularity theory · topology

[Back to 1980](#top)

## Problem 1980-8

**Real and complex codimension**

Explain agreement of real and complex codimensions for singularities and compare with modality and extended self-intersections of the swallowtail and umbrella.

[Statement p. 41](../../book/arnolds-problems.pdf#page=56) · [JSON](1980-8.json) · [p. 386 · Unsigned](../../book/arnolds-problems.pdf#page=400)

**Book · partial**

Vassiliev’s linked account of 1979-6 reports a real and complex codimension discrepancy on intersecting a μ-constant stratum with a fixed-multiplicity locus.

**Literature · partial · 2026-12-29**

Vassiliev and Serganova’s matroid construction gives unequal codimensions after intersecting a μ-constant stratum with a fixed-multiplicity locus. Vassiliev’s later account makes the modality conclusion conditional. This restricted discrepancy does not explain the usual equality or the prolonged double loci of the two named surfaces.

- [V. A. Vassiliev and V. V. Serganova, On the number of real and complex moduli of singularities of smooth functions and realizations of matroids, Math. Notes 49 (1991), 15–20](<https://doi.org/10.1007/BF01137056>) — Matroid example, pp. 15–20. See the author’s qualification in Arnold’s Problems, p. 371, comment on 1979-6.

**Research priority · medium**

The example separates codimension in an auxiliary slice from modality in the entire deformation space.

Related questions · [1979-6](../1979/README.md#problem-1979-6)

singularity theory

[Back to 1980](#top)

## Problem 1980-9

**Mixed Hodge theory for real varieties**

Use mixed Hodge structures to bound topology of real morsifications and study discriminants.

[Statement p. 41](../../book/arnolds-problems.pdf#page=56) · [JSON](1980-9.json) · [p. 386 · Unsigned](../../book/arnolds-problems.pdf#page=400) · [p. 386 · S.V. Chmutov](../../book/arnolds-problems.pdf#page=400)

**Book · partial**

Chmutov identifies early applications of mixed Hodge structures to real algebraic topology by Arnold and Kharlamov.

**Literature · partial · 2026-12-29**

Ambrosi and Manzaroli bound individual real Betti numbers near a totally real semistable degeneration by cohomology of complexes built from the strata. With extra purity and torsion conditions the rational ranks recover complex Hodge numbers via limiting mixed Hodge theory. The result does not give general estimates for real morsifications or discriminant topology.

- [E. Ambrosi and M. Manzaroli, Betti numbers of real semistable degenerations via real logarithmic geometry, arXiv (2022)](<https://arxiv.org/abs/2211.12134>) — Theorem 1.3.1, assumptions (a)–(c), and §1.4.5 on the limiting Hodge structure.

**Research priority · medium**

An estimate for individual Betti numbers would distinguish real smoothings with identical Euler characteristics.

Related questions · [1972-26](../1972/README.md#problem-1972-26)

Hodge theory · real algebraic geometry

[Back to 1980](#top)

## Problem 1980-10

**Hodge methods for superpositions**

Apply mixed Hodge structures to superposition problems by studying how the dimension of a smooth algebraic cycle is reflected in the classes it produces, for instance on a graph, a discriminant or its complement.

[Statement p. 42](../../book/arnolds-problems.pdf#page=57) · [JSON](1980-10.json)

**Book · unclear**

On p. 42 the dimension of an originating cycle motivates a method. The graph, discriminant and complement are suggested settings. The book gives no application under this number.

**Literature · partial · 2026-12-29**

Némethi and Steenbrink give a local application to p ∘ φ. For an abelian covering φ of a plane germ by a normal surface, the variation off the branch curve has type (0,0). Contributions supported on its punctured branches have type (1,1) and enter the spectral-pair formula as Tate twists of monodromy invariants. This separates contributions from strata of different dimensions in one composition problem. It does not recover the dimension of an arbitrary smooth cycle from its class or give an obstruction to superposition by fewer variables. The braid-group argument cited via Zusmanovich concerns complete superpositions and supplies no such Hodge criterion.

- [A. Némethi and J. H. M. Steenbrink, Spectral Pairs, Mixed Hodge Modules, and Series of Plane Curve Singularities, New York Journal of Mathematics 1 (1995), 149–177](<https://nyjm.albany.edu/j/1995/1-10.pdf>) — §6.1, pp. 162–164, especially Proposition 6.1 and Examples 6.2–6.3 on ramified abelian coverings.
- [J. Wolfson, Tschirnhaus transformations after Hilbert, arXiv:2001.06515v2 (2021)](<https://arxiv.org/pdf/2001.06515v2#page=42>) — P. 42, footnotes 12–14. The five numbers are grouped in a historical note. The following discussion distinguishes restrictions on division.
- [P. Zusmanovich, On the last question of Stefan Banach, arXiv:1408.2982v6 (2018)](<https://arxiv.org/pdf/1408.2982v6#page=6>) — P. 6, item (iii), and p. 10, [Nap]. The braid-group observation refers back to Napolitano’s comment on complete superpositions.

**Research priority · medium**

The branch-curve calculation gives a concrete test of how much information about support survives when classes from several strata enter the same cohomology group.

Related questions · [1972-27](../1972/README.md#problem-1972-27) · [1976-34](../1976/README.md#problem-1976-34) · [1979-10](../1979/README.md#problem-1979-10) · [1985-18](../1985/README.md#problem-1985-18)

Hodge theory · algebraic geometry

[Back to 1980](#top)

## Problem 1980-11

**Spectral inequalities under adjacency**

Prove that each ordered spectral number cannot decrease when passing to an adjacent simpler singularity, up to the smaller Milnor number.

[Statement p. 42](../../book/arnolds-problems.pdf#page=57) · [JSON](1980-11.json) · [p. 387 · Unsigned](../../book/arnolds-problems.pdf#page=401) · [p. 387 · S.V. Chmutov](../../book/arnolds-problems.pdf#page=401)

**Book · solved**

Chmutov credits Varchenko and Steenbrink with semicontinuity of the singularity spectrum.

**Literature · solved · published · 2026-12-29**

Steenbrink proves semicontinuity of the number of spectral values in each half-open interval (t, t + 1] for deformations of isolated hypersurface singularities. He identifies the resulting half-line inequalities with Arnold’s conjecture, giving the ordered comparison through the smaller Milnor number. Varchenko’s earlier open-interval result concerned lower-weight deformations of quasihomogeneous germs.

- [J. H. M. Steenbrink, Semicontinuity of the singularity spectrum, Inventiones Mathematicae 79 (1985), 557–565](<https://webhomes.maths.ed.ac.uk/~v1ranick/papers/steenbrink1.pdf>) — Page 562, §§2.3–2.4, comparison with Varchenko and general theorem.

**Research priority · low**

The ordered inequalities give computable necessary conditions for adjacency.

Related questions · [1975-8](../1975/README.md#problem-1975-8) · [1979-3](../1979/README.md#problem-1979-3) · [1981-24](../1981/README.md#problem-1981-24)

singularity theory

[Back to 1980](#top)

## Problem 1980-12

**A complex counterpart of homology**

Develop a complex analogue of homology theory.

[Statement p. 42](../../book/arnolds-problems.pdf#page=57) · [JSON](1980-12.json) · [p. 387 · Unsigned](../../book/arnolds-problems.pdf#page=401)

**Book · solved**

Khesin’s comment on 1979-4 presents his and Rosly’s polar homology as a holomorphic analogue built from meromorphic forms and residues.

**Literature · solved · published · 2026-12-29**

Khesin and Rosly’s 2000 preprint gives a holomorphic homology theory on complex projective manifolds. Chains carry meromorphic forms and the boundary takes residues on the polar divisor. They describe it in print in 2001. Khesin, Rosly and Thomas subsequently identify degree q polar homology with Dolbeault cohomology of type (n,n−q) for smooth projective n-folds. The date bounds this construction, without claiming priority among possible complexifications.

- [B. Khesin and A. Rosly, Polar Homology, preprint (2000)](<https://arxiv.org/abs/math/0009015>) — Abstract on chains and the residue boundary.
- [B. Khesin and A. Rosly, Polar Homology and Holomorphic Bundles, Philosophical Transactions of the Royal Society A 359 (2001), 1413–1427](<https://www.jstor.org/stable/3066343>) — Abstract and discussion of the holomorphic counterpart of singular chains.
- [B. Khesin, A. Rosly and R. Thomas, A Polar de Rham Theorem, preprint (2003)](<https://arxiv.org/abs/math/0305081>) — Theorem 3.1, comparison for smooth projective varieties.

**Research priority · low**

Residues provide a geometric boundary operator and a comparison with Dolbeault theory.

Related questions · [1979-4](../1979/README.md#problem-1979-4)

algebraic topology

[Back to 1980](#top)

## Problem 1980-13

**Recovering full convolution**

Can full convolution of invariants be recovered from its linearization by formulas analogous to Baker–Campbell–Hausdorff?

[Statement p. 42](../../book/arnolds-problems.pdf#page=57) · [JSON](1980-13.json)

**Book · unclear**

The Lie group formula is an analogy. The volume gives no reconstruction for convolutions of invariants here.

**Literature · unclear · 2026-12-29**

Searching for linearized convolution of reflection group invariants and Saito coordinates led to Dubrovin’s formula (4). It relates convolution to the Frobenius multiplication and at the origin recovers Arnold’s local-algebra identity. I found no derivation of the full operation solely from its linearization.

- [B. Dubrovin, Differential geometry of the space of orbits of a Coxeter group, preprint hep-th/9303152 (1993)](<https://people.sissa.it/~dubrovin/Papers/1993/dubrovin_1993_coxeter.pdf>) — Discussion of formula (4) immediately before Theorem 2, p. 7.

**Research priority · medium**

It matters which additional orbit-space data, such as a flat metric, are needed for reconstruction.

singularity theory

[Back to 1980](#top)

## Problem 1980-14

**Complex counterparts of Whitehead groups**

Find a complex analogue of generalized Whitehead groups, considering constructions from the fundamental group of a bifurcation complement.

[Statement p. 42](../../book/arnolds-problems.pdf#page=57) · [JSON](1980-14.json) · [p. 388 · Unsigned](../../book/arnolds-problems.pdf#page=402)

**Book · unclear**

The linked discussion at 1993-27 constructs pseudo-homology via successive projections but gives no characterization as generalized Whitehead groups.

**Literature · unclear · 2026-12-29**

Napolitano constructs noncommutative pseudo-homology groups for complex hypersurfaces. Searches for the quasiresolvent of a discriminant group and generalized Whitehead groups did not establish the proposed K-theoretic interpretation.

- [F. Napolitano, Pseudo-homology of complex hypersurfaces, C. R. Acad. Sci. Paris Sér. I 328 (1999), 1025–1030](<https://www.sciencedirect.com/science/article/pii/S0764444299803188>) — Abstract, sequence of noncommutative groups.

**Research priority · medium**

The first comparison to make is between projection-independent relations and the relations defining a Whitehead group.

Related questions · [1993-27](../1993/README.md#problem-1993-27) · [1998-9](../1998/README.md#problem-1998-9)

algebraic K-theory · singularity theory

[Back to 1980](#top)

## Problem 1980-15

**Canonical maps on bifurcation cohomology**

Do embeddings of versal bases induce canonical maps on cohomology of bifurcation complements, and can one define a stable ring?

[Statement p. 42](../../book/arnolds-problems.pdf#page=57) · [JSON](1980-15.json) · [p. 388 · Unsigned](../../book/arnolds-problems.pdf#page=402) · [p. 388 · V.A. Vassiliev](../../book/arnolds-problems.pdf#page=402)

**Book · partial**

Vassiliev describes canonical isomorphisms in the stable range and the resulting stable ring, leaving the homomorphisms outside that range unsettled.

**Literature · partial · 2026-12-29**

Vasil’ev defines stable classes by compatibility under every adjacency map for discriminants of zeros. He states that the maps can depend on the chosen component and inducing map. The note provides a stable ring but I did not verify a specific counterexample to unrestricted canonicity or an extension to diagrams of coincident critical values.

- [V. A. Vasil’ev, Stable cohomologies of complements to discriminant manifolds of singularities of holomorphic functions, Russian Math. Surveys 42(2) (1987), 307–308](<https://doi.org/10.1070/RM1987v042n02ABEH001330>) — §1, choices in the induced map and definition of stable classes, and §§2–3, stable rings.

**Research priority · medium**

Comparing two embeddings of the same adjacent stratum could expose where the unstable maps begin to depend on choices.

Related questions · [1975-19](../1975/README.md#problem-1975-19) · [1975-24](../1975/README.md#problem-1975-24) · [1976-28](../1976/README.md#problem-1976-28) · [1985-7](../1985/README.md#problem-1985-7) · [1985-22](../1985/README.md#problem-1985-22)

singularity theory · algebraic topology

[Back to 1980](#top)

## Problem 1980-16

**Modality of finite-multiplicity real germs**

Does a finite-multiplicity real function singularity have the same modality before and after complexification?

[Statement p. 42](../../book/arnolds-problems.pdf#page=57) · [JSON](1980-16.json) · [p. 389 · Unsigned](../../book/arnolds-problems.pdf#page=403)

**Book · unclear**

Vassiliev’s related discussion of 1979-6 identifies a codimension discrepancy but leaves several possible explanations for it.

**Literature · unclear · 2026-12-29**

Vasil’ev and Serganova prove a discrepancy in characteristic modality in three variables. Their corollaries allow ordinary real modality to exceed real characteristic modality. The alternative in which ordinary real and complex modalities differ therefore does not follow from their example alone. Searches on real versus complex modality and matroid realizations did not resolve this alternative.

- [V. A. Vasil’ev and V. V. Serganova, On the number of real and complex moduli of singularities of smooth functions and realizations of matroids, Mathematical Notes (1991)](<https://doi.org/10.1007/BF01137056>) — Theorem 1 and Corollaries 1–2, distinction between ordinary and characteristic modality

**Research priority · high**

One needs to control nearby real orbit families outside the constant-Milnor-number stratum.

Related questions · [1979-6](../1979/README.md#problem-1979-6)

singularity theory

[Back to 1980](#top)

## Problem 1980-17

**Topological Morse maxima**

Prove that maximizing a generic family over its parameter yields a function topologically equivalent to a Morse function.

[Statement p. 42](../../book/arnolds-problems.pdf#page=57) · [JSON](1980-17.json) · [p. 389 · Unsigned](../../book/arnolds-problems.pdf#page=403)

**Book · partial**

Sedykh’s comment on 1972-3 reports a generic smoothing theorem for extrema without explicitly asserting the Morse property here.

**Literature · partial · 2026-12-29**

Matov proves that for a generic smooth family on a locally trivial bundle with compact fibre, every germ of the fibrewise maximum is topologically regular or Morse. The definition is local. I did not verify a single global homeomorphism taking the entire maximum to a smooth Morse function.

- [V. I. Matov, The topological classification of germs of the maximum and minimax functions of a family of functions in general position, Russian Mathematical Surveys 37:4 (1982), 127–128](<https://doi.org/10.1070/RM1982v037n04ABEH003952>) — p. 127, §§0–2, definition of C-Morse and Theorem 1.

**Research priority · medium**

Passing from local topological Morse coordinates to one global smoothing is the crucial distinction.

Related questions · [1972-3](../1972/README.md#problem-1972-3)

Morse theory · optimization

[Back to 1980](#top)
