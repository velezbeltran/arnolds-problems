# 1976 · Arnold’s Problems

<a id="top"></a>

[All years](../README.md#all-entries) · [Source edition](../../book/README.md) · [Review guide](../../CONTRIBUTING.md#evidence-and-status)

[1976-1](#problem-1976-1) · [1976-2](#problem-1976-2) · [1976-3](#problem-1976-3) · [1976-4](#problem-1976-4) · [1976-5](#problem-1976-5) · [1976-6](#problem-1976-6) · [1976-7](#problem-1976-7) · [1976-8](#problem-1976-8) · [1976-9](#problem-1976-9) · [1976-10](#problem-1976-10) · [1976-11](#problem-1976-11) · [1976-12](#problem-1976-12) · [1976-13](#problem-1976-13) · [1976-14](#problem-1976-14) · [1976-15](#problem-1976-15) · [1976-16](#problem-1976-16) · [1976-17](#problem-1976-17) · [1976-18](#problem-1976-18) · [1976-19](#problem-1976-19) · [1976-20](#problem-1976-20) · [1976-21](#problem-1976-21) · [1976-22](#problem-1976-22) · [1976-23](#problem-1976-23) · [1976-24](#problem-1976-24) · [1976-25](#problem-1976-25) · [1976-26](#problem-1976-26) · [1976-27](#problem-1976-27) · [1976-28](#problem-1976-28) · [1976-29](#problem-1976-29) · [1976-30](#problem-1976-30) · [1976-31](#problem-1976-31) · [1976-32](#problem-1976-32) · [1976-33](#problem-1976-33) · [1976-34](#problem-1976-34) · [1976-35](#problem-1976-35) · [1976-36](#problem-1976-36) · [1976-37](#problem-1976-37) · [1976-38](#problem-1976-38) · [1976-39](#problem-1976-39) · [1976-40](#problem-1976-40) · [1976-41](#problem-1976-41) · [1976-42](#problem-1976-42)

## Problem 1976-1

**Real roots for prescribed Newton polyhedra**

Can real polynomial systems with prescribed Newton polyhedra attain the generic complex root count using only real solutions?

[Statement p. 24](../../book/arnolds-problems.pdf#page=39) · [JSON](1976-1.json)

**Book · unclear**

The statement asks whether all roots can be real for arbitrary prescribed polyhedra. It gives no example or assessment.

**Literature · disproved · published · 2026-12-29**

Sottile’s empty lattice tetrahedron with vertices 0, e₁, e₂ and (1,1,d) gives three identical Newton polytopes. A generic system has d complex roots, but the maximum real count is one for odd d and two for even d. Thus d ≥ 3 defeats the general existence claim. I verified the example in the 2002 revision of the 2001 survey preprint. Priority is uncertain.

- [F. Sottile, Enumerative Real Algebraic Geometry, preprint (2001, revised 2002), DIMACS Series 60 (2003), 139–180](<https://arxiv.org/pdf/math/0107179>) — Example 2.3, p. 4 of arXiv:math/0107179v2, compares P_d with Q_d and gives the real maximum for P_d.

**Research priority · low**

Two tetrahedra with the same normalized volume can have very different attainable real counts.

real algebraic geometry

[Back to 1976](#top)

## Problem 1976-2

**Intersections of limit cycles**

Find a sharp bound in terms of two polynomial degrees for intersections of limit cycles of the corresponding planar vector fields.

[Statement p. 24](../../book/arnolds-problems.pdf#page=39) · [JSON](1976-2.json) · [p. 327 · Unsigned](../../book/arnolds-problems.pdf#page=341)

**Book · partial**

Yakovenko’s discussion of 1978-6 derives explicit intersection bounds using Pfaffian methods without identifying a sharp attainable value.

**Literature · partial · 2026-12-29**

Yakovenko reports Khovanskii’s Bézout theorem for P-curves, giving at most (n+m)(2n+m)+n+1 isolated intersections for a pair of cycles. His account explicitly leaves sharpness undecided. I found no matching construction or proof of the optimal bound.

- [S. Yakovenko, Commentaries to Arnol’d Problems, author manuscript, citing A. Khovanskii, Fewnomials (1991), p. 26](<https://www.wisdom.weizmann.ac.il/~yakov/arnold-prob.pdf>) — Entry 1976-2, displayed bound in the comment and final sentence on sharpness.

**Research priority · medium**

The estimate treats the two degrees asymmetrically. Lower bounds for equal degrees would help measure the gap.

Related questions · [1978-6](../1978/README.md#problem-1978-6)

dynamical systems

[Back to 1976](#top)

## Problem 1976-3

**Convergence of second-order normal forms**

When do normal forms for the scalar equation y″ = f(x,y,y′) converge?

[Statement p. 24](../../book/arnolds-problems.pdf#page=39) · [JSON](1976-3.json)

**Book · unclear**

The printed equation is explicit in the highest derivative. The entry gives no convergence result and specifies no particular algorithm.

**Literature · solved · published · 2026-12-29**

For local point transformations, Kossovskiy and Zaitsev construct a complete normal form with an analytic normalizing map and analytic equation for analytic data, and a smooth version for smooth data. This answers convergence as existence of a convergent normalization. It does not assert that every formal normalization converges. Their 2016 preprint precedes journal publication.

- [I. Kossovskiy and D. Zaitsev, Normal form for second order differential equations, preprint (2016)](<https://arxiv.org/pdf/1611.08532>) — Pages 3–4, equation (1.5), Theorem 1 and Remark 2, including complex analytic data.
- [I. Kossovskiy and D. Zaitsev, Normal Form for Second Order Differential Equations, Journal of Dynamical and Control Systems 24 (2018), 541–562](<https://doi.org/10.1007/s10883-017-9380-9>) — Abstract and Theorem 1, complete local normalization.

**Research priority · low**

A complete normalization controls the substantial freedom left by the earlier preliminary form.

differential equations

[Back to 1976](#top)

## Problem 1976-4

**Curvature obstruction to linearity**

Develop a curvature form measuring the local failure of y″ = f(x,y,y′) to be equivalent to a linear equation.

[Statement p. 24](../../book/arnolds-problems.pdf#page=39) · [JSON](1976-4.json) · [p. 327 · S.L. Tabachnikov](../../book/arnolds-problems.pdf#page=341)

**Book · partial**

Tabachnikov connects the problem to transverse direction fields and describes Cartan connections as differential invariants.

**Literature · solved · indirect · 2026-12-29**

Under local point transformations the canonical Cartan connection gives the required obstruction. Its curvature vanishes identically precisely for equations locally equivalent to y″ = 0. Doubrov and Komrakov’s 1996 lectures, posted in 2016, give the criterion explicitly. Hachtoudi attributes the earlier projective connection construction to Cartan in 1924. The lecture date is a conservative bound for the explicit criterion.

- [B. Doubrov and B. Komrakov, The geometry of second-order ordinary differential equations, Nordfjordeid lectures (1996), preprint posted 2016](<https://arxiv.org/abs/1602.00913>) — Theorem 3 on the connection and Theorem 6(2)(ii), pp. 29–30, including the curvature interpretation in the proof.
- [M. Hachtoudi, Les espaces d’éléments à connexion projective normale, thesis (1937)](<https://www.numdam.org/item/THESE_1937__195__1_0.pdf>) — Introduction, discussion of Cartan’s application to point invariants of scalar second-order equations.

**Research priority · low**

The choice of equivalence matters because the curvature compares paths under coordinate changes on the plane.

differential equations · differential geometry

[Back to 1976](#top)

## Problem 1976-5

**Symplectic helicity and Lagrangian rotation**

Construct a symplectic or contact analogue of asymptotic helicity. On a Hamiltonian level H = h with ω restricted to the level equal to dα, the proposed Hopf integral is ∫_{H=h} α ∧ ωⁿ⁻¹ in ambient dimension 2n. How can one measure the mean rate of motion of a Lagrangian tangent plane under the flow?

[Statement p. 25](../../book/arnolds-problems.pdf#page=40) · [JSON](1976-5.json) · [p. 328 · B.A. Khesin](../../book/arnolds-problems.pdf#page=342) · [p. 328 · S.L. Tabachnikov](../../book/arnolds-problems.pdf#page=342)

**Book · open**

Khesin calls the proposed analogue open and Tabachnikov describes a related asymptotic Bennequin invariant.

**Literature · partial · 2026-12-29**

Contreras and coauthors measure Lagrangian rotation by the Maslov index per unit time. Given a reference Lagrangian distribution and their boundedness condition, the rate exists almost everywhere for an invariant probability measure, is integrable and is independent of the initial plane at the point. For the linking question, Kotschick and Vogel give Hopf integrals for Hamiltonian and Reeb trajectories linking a chosen closed oriented codimension-two submanifold null-homologous over ℝ, on a closed manifold with b₁ = 0. This auxiliary submanifold differs from the energy hypersurface. These results leave a general asymptotic interpretation of the displayed energy-level integral unverified.

- [G. Contreras, J.-M. Gambaudo, R. Iturriaga and G. P. Paternain, The asymptotic Maslov index and its applications, Ergodic Theory Dynam. Systems 23 (2003), 1415–1443](<https://webhomes.maths.ed.ac.uk/~v1ranick/papers/paternain.pdf#page=8>) — §2, pp. 1422–1423, equation (3), Lemma 2.1 and Proposition 2.2 on the angular rate and its average.
- [D. Kotschick and T. Vogel, Linking numbers of measured foliations, Ergodic Theory Dynam. Systems 23 (2003), 541–558, arXiv:math/0111209v3](<https://arxiv.org/pdf/math/0111209v3#page=9>) — Preprint pp. 9–10, Theorem 7 and Examples 8–9 give the linking formula and its symplectic and contact specializations.

**Research priority · unranked**

The Maslov index tracks rotation of the linearized flow. Asymptotic linking instead concerns the spatial trajectories themselves.

Related questions · [1990-16](../1990/README.md#problem-1990-16)

symplectic geometry · Hamiltonian dynamics

[Back to 1976](#top)

## Problem 1976-6

**Neighborhoods of rational curves**

Develop a theory of neighborhoods of embedded complex projective lines in complex manifolds.

[Statement p. 25](../../book/arnolds-problems.pdf#page=40) · [JSON](1976-6.json) · [p. 328 · M.B. Mishustin](../../book/arnolds-problems.pdf#page=342)

**Book · partial**

Mishustin reports a solution for projective lines in complex surfaces.

**Literature · partial · 2026-12-29**

Falla Luza and Loray describe the analytic classification of neighborhoods of rational curves of self-intersection +1 in complex surfaces using Mishustin’s convergent normal form and its residual coordinate freedom. This supplies a concrete surface theory. Higher-rank normal bundles are outside its scope.

- [M. Falla Luza and F. Loray, Projective structures, neighborhoods of rational curves and Painlevé equations, Moscow Mathematical Journal 23 (2023), 59–95](<https://arxiv.org/pdf/1707.07868>) — Extended version, Theorem 4.2 and Proposition 4.4 on normalization and its ambiguity.

**Research priority · medium**

The freedom in the normal form controls whether a neighborhood admits a transverse fibration.

Related questions · [1989-11](../1989/README.md#problem-1989-11)

complex geometry

[Back to 1976](#top)

## Problem 1976-7

**Tresse’s finiteness theorems**

A. Tresse asks for rigorous foundations for finiteness theorems on differential invariants.

[Statement p. 25](../../book/arnolds-problems.pdf#page=40) · [JSON](1976-7.json)

**Book · unclear**

Tresse is credited with the question. No hypotheses for a finiteness theorem or proof are supplied.

**Literature · solved · published · 2026-12-29**

For the classical local Lie–Tresse finiteness assertion, Kumpera gives a proof under explicit regularity assumptions on a Lie sheaf. Kruglikov and Lychagin later prove generation by finitely many invariants and invariant differentiations on regular open sets for formally integrable actions satisfying their density hypotheses. Their 2011 preprint, published in 2016, gives a global algebraic version off a singular set. The date records an early rigorous treatment without settling precedence.

- [A. Kumpera, Invariants différentiels d’un pseudogroupe de Lie II, J. Differential Geom. 10 (1975)](<https://doi.org/10.4310/jdg/1214432952>) — §23, Le théorème de Lie, especially Theorem 23.3.
- [B. Kruglikov and V. Lychagin, Invariants of pseudogroup actions: Homological methods and Finiteness theorem, arXiv preprint (2005)](<https://arxiv.org/pdf/math/0511711>) — Remark 3 and Theorem 16, p. 18.
- [B. Kruglikov and V. Lychagin, Global Lie-Tresse theorem, Selecta Math. 22 (2016), 1357–1411, preprint 2011](<https://arxiv.org/pdf/1111.5480>) — Theorem 2 and §3.2, rational-polynomial invariants.

**Research priority · medium**

A finite basis reduces equivalence questions to computing invariant derivatives on regular jets.

invariant theory · differential geometry

[Back to 1976](#top)

## Problem 1976-8

**Stable Newton nondegeneracy**

Can every finite-multiplicity function singularity be transformed into a Newton-nondegenerate germ after stabilization?

[Statement p. 25](../../book/arnolds-problems.pdf#page=40) · [JSON](1976-8.json) · [p. 329 · Unsigned](../../book/arnolds-problems.pdf#page=343)

**Book · unclear**

The unsigned comment identifies Problem 3 of Arnold’s 1976 list and its English translation. It gives no verdict on stable nondegeneracy.

**Literature · disproved · preprint · 2026-12-29**

McLean and Smith’s 2026 preprint proves existence of isolated complex hypersurface singularities that remain Newton degenerate under all stabilizations. Their obstruction uses the mixed Hodge structure of a contact locus. Stevens had proposed candidate examples in characteristic zero, without proving their stable degeneracy. This resolves the general question also mentioned in 1975-3, which adds a separate quasihomogeneous problem.

- [M. McLean and I. Smith, Isolated Hypersurface Singularities May Be Stably Degenerate, preprint (2026)](<https://arxiv.org/abs/2607.03497v1>) — Theorem 1.1 and the following sentence identify both 1975-3 and 1976-8. Definitions 2.4–2.8 and §7 give the scope and proof.
- [J. Stevens, Conjectures on Stably Newton Degenerate Singularities, Arnold Mathematical Journal (2021), DOI 10.1007/s40598-021-00178-8](<https://arxiv.org/abs/1406.0328v3>) — Introduction, pp. 1–2, identifies both entries. Example 3.8 and Conjecture 3.9 describe proposed examples.

**Research priority · medium**

The proof is existential. A small explicit example would clarify how the obstruction behaves under coordinate changes.

Related questions · [1975-3](../1975/README.md#problem-1975-3)

singularity theory

[Back to 1976](#top)

## Problem 1976-9

**Generic singularities of optimal synthesis**

Classify the singularities of optimal synthesis when the allowed velocities arise from a generic family of maps into tangent spaces.

[Statement p. 25](../../book/arnolds-problems.pdf#page=40) · [JSON](1976-9.json) · [p. 329 · A.A. Davydov](../../book/arnolds-problems.pdf#page=343)

**Book · partial**

Davydov reports regular synthesis and singularity classifications for generic planar bidynamical systems, leaving the general case unresolved.

**Literature · partial · 2026-12-29**

Piccoli classifies the singularities of generic planar minimum-time synthesis from the origin for systems linear in the control. The generic family of maps into tangent spaces in the question has neither that control restriction nor the planar dimension bound.

- [B. Piccoli, Classification of Generic Singularities for the Planar Time-Optimal Synthesis, SIAM J. Control Optim. 34 (1996), 1914–1946](<https://doi.org/10.1137/S0363012993256149>) — Abstract, planar classification and restrictions on the controls.

**Research priority · unranked**

Planar synthesis with a continuous family of allowed velocities offers a comparison with the case of two controls.

Related questions · [1981-21](../1981/README.md#problem-1981-21)

optimal control · singularity theory

[Back to 1976](#top)

## Problem 1976-10

**Measure of deviating trajectories**

Estimate asymptotically the measure of trajectories deviating under generic perturbation of a k-frequency quasiperiodic system with m slow variables.

[Statement p. 25](../../book/arnolds-problems.pdf#page=40) · [JSON](1976-10.json) · [p. 330 · Unsigned](../../book/arnolds-problems.pdf#page=344) · [p. 330 · A.I. Neishtadt](../../book/arnolds-problems.pdf#page=344)

**Book · partial**

Neishtadt interprets deviations through exceptional sets for averaging and points to the estimates under frequency hypotheses in 1972-10.

**Literature · partial · 2026-12-29**

Pronchatov bounds both the averaging error and the measure of exceptional initial data for analytic two-frequency systems with monotone frequency ratio along the averaged motion. For l &gt; 1 the common order bound is ε^(1/3 + 2/(9l+3)). This supplies neither a sharp equivalent nor a generic result for arbitrary numbers of phases.

- [V. E. Pronchatov, An error estimate for the averaging method in a two-frequency problem, Math. USSR-Sbornik 50 (1985)](<https://www.mathnet.ru/php/archive.phtml?jrnid=sm&option_lang=eng&paperid=2289&wshow=paper>) — Abstract, exceptional measure and error exponent for l &gt; 1

**Research priority · medium**

A matching lower estimate must distinguish trajectories captured by resonance from ordinary crossings.

Related questions · [1972-9](../1972/README.md#problem-1972-9)

dynamical systems

[Back to 1976](#top)

## Problem 1976-11

**Homology of vanishing limit cycles**

Build a complex whose homology records limit cycles collapsing into a singularity of a planar field.

[Statement p. 25](../../book/arnolds-problems.pdf#page=40) · [JSON](1976-11.json)

**Book · unclear**

The statement specifies the desired homology without a construction, and there is no separate comment.

**Literature · unclear · 2026-12-29**

Searches for homology of vanishing limit cycles, planar singularities and Bautin ideals found cyclicity results. Gavrilov reduces counting cycles from an open period annulus to a one-parameter deformation under finite cyclicity. That result neither treats the collapsing endpoint as part of the annulus nor supplies a chain complex for a singular point.

- [L. Gavrilov, Cyclicity of period annuli and principalization of Bautin ideals, arXiv preprint (2007)](<https://arxiv.org/abs/0705.1112>) — Abstract, finite cyclicity of an open period annulus.

**Research priority · medium**

The challenge is to encode the cycles themselves and their degeneration beyond a numerical cyclicity bound.

dynamical systems · homological algebra

[Back to 1976](#top)

## Problem 1976-12

**Fewnomial topology bounds**

A. G. Kushnirenko asks for bounds on the topology of real polynomial zero sets in several variables from the complexity of their formulas, exemplified by the number of monomials.

[Statement p. 25](../../book/arnolds-problems.pdf#page=40) · [JSON](1976-12.json) · [p. 330 · Unsigned](../../book/arnolds-problems.pdf#page=344) · [p. 331 · S.L. Tabachnikov](../../book/arnolds-problems.pdf#page=345)

**Book · partial**

The comments point to Khovanskii’s fewnomial bounds and Tabachnikov notes a counterexample to Itenberg and Roy’s proposed multivariate rule.

**Literature · solved · published · 2026-12-29**

Khovanskii bounds the total Betti number in terms of ambient dimension, codimension and monomial count, independent of degrees. This meets the stated goal for the complexity measure suggested by Kushnirenko. It does not assert sharpness or the stronger sign-counting conjecture mentioned in the comments. The monograph supplies an upper date bound only.

- [A. G. Khovanskii, Fewnomials, Translations of Mathematical Monographs 88 (1991)](<https://doi.org/10.1090/mmono/088>) — Chapter 2, Theorems 4–5, as identified by Yakovenko on p. 376 of Arnold’s Problems.
- [F. Bihan and F. Sottile, Betti number bounds for fewnomial hypersurfaces via stratified Morse theory, preprint (2008)](<https://arxiv.org/abs/0801.2554>) — Page 1, account of Khovanskii’s bounds in real space and the positive orthant. Theorem 1 treats smooth hypersurfaces in the positive orthant.

**Research priority · unranked**

The dependence on support size makes the estimates useful even for polynomials of very high degree.

Related questions · [1968-2](../1968/README.md#problem-1968-2)

real algebraic geometry

[Back to 1976](#top)

## Problem 1976-13

**Smoothness of stabilizer strata**

Is a μ-constant stratum smooth, and more generally is the locus of fixed stabilizer dimension smooth for complex algebraic actions on affine space?

[Statement p. 26](../../book/arnolds-problems.pdf#page=41) · [JSON](1976-13.json) · [p. 331 · Unsigned](../../book/arnolds-problems.pdf#page=345)

**Book · disproved**

Gusein-Zade’s linked discussion of 1973-7 cites Luengo’s counterexample to smoothness of the μ-constant locus, refuting the proposed general principle.

**Literature · disproved · published · 2026-12-29**

Luengo’s surface singularity with Milnor number 547 has a nonsmooth μ-constant stratum. His 1987 calculation concerns the finer μ*-constant locus, which also fixes sectional Milnor numbers. Stevens showed in 1989 that this locus is a component of the μ-constant stratum, supplying the missing implication. The counterexample also defeats the general stabilizer principle as proposed in the question. No separate linear representation example is claimed here.

- [I. Luengo, The μ-constant stratum is not smooth, Inventiones Mathematicae 90 (1987), 139–152](<https://doi.org/10.1007/BF01389034>) — Three-variable example and computation, pp. 139–152, qualified by Stevens’s later account.
- [E. Artal Bartolo, I. Luengo and A. Melle Hernández, Superisolated Surface Singularities, survey preprint (2005)](<https://arxiv.org/pdf/math/0509283>) — PDF pp. 8–9, degree-nine tangent cone example and Stevens’s component argument
- [J. Stevens, On the μ-constant stratum and the V-filtration: an example, Mathematische Zeitschrift 201 (1989), 139–144](<https://doi.org/10.1007/BF01162001>) — Component result for Luengo’s example, identified as [27] in the 2021 account.
- [J. Stevens, Conjectures on Stably Newton Degenerate Singularities, Arnold Mathematical Journal 7 (2021), 441–465](<https://doi.org/10.1007/s40598-021-00178-8>) — §3.2, Example 3.4, pp. 454–455, μ versus μ* and the component argument.

**Research priority · unranked**

A singular constant-Milnor-number stratum shows why controlling one numerical invariant does not guarantee smooth deformation parameters.

Related questions · [1973-7](../1973/README.md#problem-1973-7)

group actions · singularity theory

[Back to 1976](#top)

## Problem 1976-14

**Comparing real and complex modality**

Must a real function and its complexification have the same modality?

[Statement p. 26](../../book/arnolds-problems.pdf#page=41) · [JSON](1976-14.json) · [p. 331 · Unsigned](../../book/arnolds-problems.pdf#page=345)

**Book · unclear**

Vassiliev’s discussion of 1979-6 gives a codimension discrepancy whose implication for modality depends on additional conjectures.

**Literature · unclear · 2026-12-29**

Serganova and Vassiliev’s matroid construction separates real and complex moduli measured on a constant Milnor number stratum. The paper’s conclusion about modality is disjunctive. Searches for real versus complex modality of singularities did not verify that the gap persists for the maximum over nearby strata.

- [V. V. Serganova and V. A. Vassiliev, On the number of real and complex moduli of singularities of smooth functions and realizations of matroids, Mathematical Notes (1991)](<https://doi.org/10.1007/BF01137056>) — Three-variable example and discussion comparing modality and the number of moduli.

**Research priority · medium**

A comparison has to control neighboring strata that can carry more moduli than the original one.

Related questions · [1979-6](../1979/README.md#problem-1979-6)

singularity theory

[Back to 1976](#top)

## Problem 1976-15

**Weights for nondegenerate quasihomogeneous functions**

Which rational weight systems admit a nondegenerate quasihomogeneous function of weighted degree one?

[Statement p. 26](../../book/arnolds-problems.pdf#page=41) · [JSON](1976-15.json) · [p. 332 · Unsigned](../../book/arnolds-problems.pdf#page=346)

**Book · partial**

In the linked comment on 1973-11 Arnold reports Ivlev’s counterexample to a proposed criterion based on Poincaré coefficients.

**Literature · solved · published · 2026-12-29**

For positive weights Aᵢ &lt; N, the subset test (C2) is necessary and sufficient. For every nonempty index set J, at least &#124;J&#124; distinct indices k must have N − Aₖ representable by nonnegative combinations of the weights in J. Kouchnirenko gave a proof in 1977. Hertling and Kurbel also trace an earlier statement and a contemporary preprint by Orlik and Randell, leaving precedence uncertain.

- [A. G. Kouchnirenko, Criterion for the existence of a nondegenerate quasihomogeneous function with given weights, Uspekhi Mat. Nauk 32:3 (1977), 169–170](<https://www.mathnet.ru/rus/rm3200>) — Theorem 1, refined criterion, as identified in Hertling and Kurbel, Remark 2.3(iii).
- [C. Hertling and R. Kurbel, On the classification of quasihomogeneous singularities, J. Singularities 4 (2012), 131–153](<https://www.journalofsing.org/volume4/hertling-kurbel.pdf>) — §2, condition (C2), Theorem 2.2(c) and Remarks 2.3(iii)–(v) on earlier proofs.

**Research priority · low**

The subset test decides existence even when information from the Poincaré series is insufficient.

Related questions · [1973-11](../1973/README.md#problem-1973-11)

singularity theory

[Back to 1976](#top)

## Problem 1976-16

**Modality from Newton diagrams**

Compute modality from a nondegenerate germ’s Newton diagram and test the count of local basis monomials on or above it for semiquasihomogeneous germs.

[Statement p. 26](../../book/arnolds-problems.pdf#page=41) · [JSON](1976-16.json) · [p. 332 · Unsigned](../../book/arnolds-problems.pdf#page=346)

**Book · partial**

Vassiliev’s comment on 1972-13 gives the semiquasihomogeneous formula and the two-variable Newton result.

**Literature · partial · 2026-12-29**

Böhm, Marais and Pfister identify modality with the number of regular-basis monomials on or above the nondegenerate Newton boundary in two variables. They also give a lattice count for convenient series. This includes plane semiquasihomogeneous examples but does not verify the general higher-dimensional formula.

- [J. Böhm, M.S. Marais and G. Pfister, Classification of Complex Singularities with Non-Degenerate Newton Boundary, arXiv version (2020)](<https://arxiv.org/abs/2010.10185>) — Theorems 3.7 and 3.10 with Definition 3.8, and Theorem 6.1.

**Research priority · medium**

The role of the filtration in choosing a regular basis is essential to interpreting the count.

Related questions · [1975-6](../1975/README.md#problem-1975-6)

singularity theory

[Back to 1976](#top)

## Problem 1976-17

**Signature of the Milnor fiber**

Compute the signature of the middle-dimensional intersection form on the Milnor fibre of a Newton-nondegenerate function of n variables, for n congruent to three modulo four.

[Statement p. 26](../../book/arnolds-problems.pdf#page=41) · [JSON](1976-17.json) · [p. 333 · Unsigned](../../book/arnolds-problems.pdf#page=347)

**Book · unclear**

The note locates this as Problem 6 in Arnold’s 1976 paper and points to a later annotation without stating a signature formula.

**Literature · partial · 2026-12-29**

Kerner and Némethi compute signatures for Newton-nondegenerate surface families in three variables. They explain why the contribution at monodromy eigenvalue one needs information beyond the spectrum. I did not verify a general formula covering every n congruent to three modulo four.

- [D. Kerner and A. Némethi, The Milnor fibre signature is not semi-continuous, arXiv version, 2010](<https://arxiv.org/pdf/0907.5252>) — Introduction and Example 1.1, pp. 1–2, signature under a surface degeneration.

**Research priority · unranked**

The part of the intersection pairing at eigenvalue one is a useful test of how much information a Newton diagram retains.

singularity theory · algebraic topology

[Back to 1976](#top)

## Problem 1976-18

**Normal forms at fixed Newton diagram**

Find a common normal form for Newton-nondegenerate functions sharing a Newton diagram.

[Statement p. 26](../../book/arnolds-problems.pdf#page=41) · [JSON](1976-18.json) · [p. 333 · Unsigned](../../book/arnolds-problems.pdf#page=347)

**Book · unclear**

The unsigned heading identifies Problem 7 in Arnold’s 1976 list and mentions a 1981 annotation without stating a normal form.

**Literature · partial · 2026-12-29**

Böhm, Marais and Pfister give a normal form family covering the μ-constant stratum in the complex corank-at-most-two setting. Their construction uses a regular basis of the Milnor algebra of a special fibre. The fixed Newton polygon result does not establish a uniform construction for arbitrary corank.

- [J. Böhm, M. S. Marais and G. Pfister, Classification of Complex Singularities with Non-Degenerate Newton Boundary, preprint (2020)](<https://arxiv.org/pdf/2010.10185>) — Theorem 3.20, with the scope of the classifier on pp. 1–2.

**Research priority · medium**

Higher corank requires controlling simultaneous changes on intersecting faces of the Newton boundary.

singularity theory

[Back to 1976](#top)

## Problem 1976-19

**Jordan form of Newton monodromy**

Recover the Jordan form of the monodromy of a Newton-nondegenerate function from its Newton diagram.

[Statement p. 26](../../book/arnolds-problems.pdf#page=41) · [JSON](1976-19.json) · [p. 333 · Unsigned](../../book/arnolds-problems.pdf#page=347)

**Book · unclear**

The comment identifies Problem 8 of Arnold’s 1976 list and mentions a later annotation without reproducing its conclusion.

**Literature · partial · 2026-12-29**

Matsui and Takeuchi give combinatorial formulas for the Jordan block counts under convenience and Newton nondegeneracy. The statement does not require the diagram to meet every axis. Saito’s preprint on non-isolated singularities treats selected eigenvalues, leaving unrestricted coverage unverified.

- [Y. Matsui and K. Takeuchi, Motivic Milnor Fibers and Jordan Normal Forms of Milnor Monodromies, Publ. RIMS 50 (2014), 207–226](<https://doi.org/10.4171/PRIMS/130>) — Theorem 4.3(ii)–(iii), block counts for eigenvalues λ ≠ 1 and λ = 1 under convenience and nondegeneracy. Theorem 4.6 assumes prime compact faces as well.
- [T. Saito, Milnor monodromies and mixed Hodge structures for non-isolated hypersurface singularities, arXiv manuscript, 2017](<https://arxiv.org/abs/1710.05307>) — Abstract, restriction to part of the Jordan form.

**Research priority · medium**

The zeta function alone loses the block sizes, particularly for eigenvalue one.

singularity theory · linear algebra

[Back to 1976](#top)

## Problem 1976-20

**Components of real levels after morsification**

For a fixed real singularity, what is the largest number of connected components in a local level of a morsification?

[Statement p. 26](../../book/arnolds-problems.pdf#page=41) · [JSON](1976-20.json) · [p. 334 · Unsigned](../../book/arnolds-problems.pdf#page=348)

**Book · unclear**

The comment identifies Problem 9 of the 1976 collection and an addendum to its translation, without reporting a bound.

**Literature · partial · 2026-12-29**

For a real plane branch González Pérez and Risler report the sharp maximum of μ/2 compact ovals in a smoothing and construct maximal smoothings. This controls the compact part of a regular local level in that setting. It leaves the treatment of critical levels, restrictions on morsifications and general higher-dimensional germs unverified.

- [P. D. González Pérez and J.-J. Risler, Multi-Harnack smoothings of real plane branches, preprint (2008)](<https://arxiv.org/pdf/0808.0157v1>) — Introduction pp. 1–2, Risler’s sharp bound and the multi-parameter construction.

**Research priority · medium**

Distinguish ovals from components meeting the Milnor sphere when comparing local bounds.

singularity theory · real algebraic geometry

[Back to 1976](#top)

## Problem 1976-21

**Multivariable Chebyshev polynomials**

Which classical Chebyshev properties extend to morsifications with the fewest possible critical values in several variables?

[Statement p. 26](../../book/arnolds-problems.pdf#page=41) · [JSON](1976-21.json) · [p. 334 · Unsigned](../../book/arnolds-problems.pdf#page=348)

**Book · unclear**

Page 334 traces the question to Problem 10 in Arnold’s 1976 list. The comment gives no extension of the classical properties.

**Literature · unclear · 2026-12-29**

Searches for multivariable Chebyshev morsifications and folding polynomials found constructions concentrating many singularities at chosen levels. The construction below compares counts of points sharing a value. I found no verification that these families minimize the number of levels for the prescribed germ, nor a transfer theorem for classical extremal or composition properties under that constraint.

- [J. García Escudero, Hypersurfaces with many Aⱼ-singularities: explicit constructions, arXiv preprint (2012)](<https://arxiv.org/abs/1203.3691>) — Abstract, comparison of two line arrangements and folding polynomials.

**Research priority · medium**

An extremal claim requires both a lower bound on the number of critical levels and a deformation attaining it.

singularity theory · approximation theory

[Back to 1976](#top)

## Problem 1976-22

**Universal oscillatory integral indices**

Compute uniform decay indices for individual phases and generic parameter families, including the stabilized extremal index for codimension 1000.

[Statement p. 27](../../book/arnolds-problems.pdf#page=42) · [JSON](1976-22.json) · [p. 334 · Unsigned](../../book/arnolds-problems.pdf#page=348) · [p. 335 · V.N. Karpushkin](../../book/arnolds-problems.pdf#page=349)

**Book · partial**

Karpushkin tabulates uniform indices in small dimensions and parameter counts without a general formula.

**Literature · partial · 2026-12-29**

Karpushkin gives values for low parameter counts. Ruzhansky, Safarov and Khasanov report uniform decay O(&#124;λ&#124;⁻¹ᐟ² log(2+&#124;λ&#124;)) for a class of two-variable phases with quartic principal part under small C⁸ perturbations, using λ for frequency. This preprint estimate concerns individual phases. I found no general table of generic indices or value for β(1000).

- [V. N. Karpushkin, comment on 1976-22, Arnold’s Problems, English edition (2004)](<https://doi.org/10.1007/b138219>) — Page 335, tables for two variables through 12 parameters and higher dimensions through 10.
- [M. Ruzhansky, A. R. Safarov and G. A. Khasanov, Uniform estimates for oscillatory integrals with homogeneous polynomial phases of degree 4, preprint (2022)](<https://arxiv.org/abs/2205.06224>) — Page 2, condition (1.3) on the quartic and remainder, Theorem 1.6 and estimate (1.4).

**Research priority · medium**

Even a bound for stabilized indices beyond the tabulated range would connect uniform decay to the complexity of singularities.

Related questions · [1975-27](../1975/README.md#problem-1975-27)

harmonic analysis · singularity theory

[Back to 1976](#top)

## Problem 1976-23

**Geometry of shrinking preimages**

Describe merging branches by estimating projected volumes with multiplicities and other geometric quantities for preimages of shrinking balls under a map germ.

[Statement p. 27](../../book/arnolds-problems.pdf#page=42) · [JSON](1976-23.json) · [p. 335 · Unsigned](../../book/arnolds-problems.pdf#page=349)

**Book · unclear**

Pages 27–28 define variations and ask for their asymptotics. The comment cites the earlier problem and a translation with an added note, without reporting an estimate.

**Literature · partial · 2026-12-29**

Lion and Rolin prove log-analytic dependence of finite volumes in globally subanalytic families. This covers the top variation for bounded local preimages of shrinking balls in that setting. I did not locate a classification of branch mergers by the full collection of multiplicity-weighted projection integrals. The scan says diffeomorphism although the following discussion requires singular maps.

- [J.-M. Lion and J.-P. Rolin, Intégration des fonctions sous-analytiques et volumes des sous-ensembles sous-analytiques, Ann. Inst. Fourier 48 (1998), 755–767](<https://doi.org/10.5802/aif.1637>) — Abstract, conclusion on k-dimensional volumes of fibres.

**Research priority · medium**

Intermediate variations record how many connected pieces a typical projected fibre has, information lost by total volume.

singularity theory · integral geometry

[Back to 1976](#top)

## Problem 1976-24

**A unified ADE classification**

Find one classification theorem explaining recurring ADE diagrams across singularities, geometric optics, polytopes, reflection groups, Lie theory and representation theory.

[Statement p. 28](../../book/arnolds-problems.pdf#page=43) · [JSON](1976-24.json) · [p. 336 · Unsigned](../../book/arnolds-problems.pdf#page=350)

**Book · partial**

The statement acknowledges connections among some of the eight classifications. The comment points to earlier formulations and an addendum without presenting a common theorem.

**Literature · partial · 2026-12-29**

The McKay correspondence connects finite group representations and Kleinian surface singularities. Becerra, Katzarkov and Lupercio relate vanishing cycles to perfect complexes on a quotient orbifold by a derived equivalence and discuss the ADE quivers. I found no single theorem deriving all eight classifications, particularly the ones for wave fronts and caustics.

- [E. Becerra, L. Katzarkov and E. Lupercio, Revisiting the classical McKay correspondence, derived equivalences and the spectrum of Kleinian surface singularities: a look through the mirror, Serdica Math. J. 50 (2024), 285–304](<https://serdica.math.bas.bg/index.php/serdica/article/download/160/137/546>) — Abstract and §4.1 on Gabriel’s theorem and vanishing cycles.

**Research priority · medium**

Vanishing cycles give a concrete way to compare the diagrams of quivers and hypersurface singularities.

singularity theory · Lie theory

[Back to 1976](#top)

## Problem 1976-25

**Asphericity beyond simple singularities**

Are bifurcation complements for nonsimple functions and their levels K(π,1) spaces, and what topology occurs for more general differentiable maps?

[Statement p. 29](../../book/arnolds-problems.pdf#page=44) · [JSON](1976-25.json) · [p. 336 · Unsigned](../../book/arnolds-problems.pdf#page=350)

**Book · unclear**

The entry gives the ADE baseline. The unsigned comment on pp. 336–337 supplies earlier formulations without a verdict on the extension.

**Literature · partial · 2026-12-29**

Lönne computes braid monodromy and presents the fundamental group of the discriminant complement for versal unfoldings of Brieskorn–Pham singularities, including nonsimple cases. This addresses topology for the level discriminant. A presentation does not determine asphericity, and the two complements and the broader differentiable-map question remain distinct.

- [M. Lönne, Braid Monodromy of Hypersurface Singularities, habilitation thesis (1997), posted 2006](<https://arxiv.org/abs/math/0602371>) — Abstract, Brieskorn–Pham computation and final fundamental group presentation.

**Research priority · medium**

Explicit fundamental groups offer a starting point for testing higher homotopy in particular nonsimple families.

singularity theory · algebraic topology

[Back to 1976](#top)

## Problem 1976-26

**Bifurcation diagrams from automorphic forms**

Find the construction for surface singularities from automorphic forms corresponding to bifurcation diagrams of simple singularities from regular polyhedra.

[Statement p. 29](../../book/arnolds-problems.pdf#page=44) · [JSON](1976-26.json) · [p. 337 · Unsigned](../../book/arnolds-problems.pdf#page=351)

**Book · unclear**

The note identifies Problem 15 in Arnold’s 1976 article and a later comment in translation. It gives no construction in this volume.

**Literature · partial · 2026-12-29**

Looijenga’s treatment of triangle singularities gives a version of the missing construction for certain smooth deformation bases. A meromorphic automorphic form defines the discriminant, with divisor supported on an arrangement. The argument concerns smoothing components and imposes restrictions on the triangle data. I found no extension to every quasihomogeneous surface built from automorphic forms.

- [E. Looijenga, Compactifications defined by arrangements II. Locally symmetric varieties of type IV, preprint (2002)](<https://arxiv.org/abs/math/0201218>) — §10, pp. 42–45, especially the final paragraph on the smooth-base cases.

**Research priority · medium**

Hyperplane arrangements in period domains offer a concrete comparison with the ADE reflection discriminants.

singularity theory · complex geometry

[Back to 1976](#top)

## Problem 1976-27

**Whitehead groups and Picard–Lefschetz theory**

Complete Arnold’s commutative square by finding the Picard–Lefschetz analogue of the generalized Whitehead groups of Morse theory and the maps to it.

[Statement p. 29](../../book/arnolds-problems.pdf#page=44) · [JSON](1976-27.json) · [p. 337 · Unsigned](../../book/arnolds-problems.pdf#page=351)

**Book · unclear**

The note identifies Problem 16 in Arnold’s 1976 article and points to an added comment in translation. It gives no group or maps.

**Literature · unclear · 2026-12-29**

Searches pairing Picard–Lefschetz theory and vanishing cycles with generalized Whitehead groups, torsion and higher K-theory led to Igusa’s construction on the Morse side. It sends families of cellular chain complexes from generalized Morse functions to a Whitehead category. I could not verify a corresponding construction for vanishing cycles with both maps making Arnold’s square commute.

- [K. Igusa, Higher complex torsion and the framing principle, preprint (2003)](<https://arxiv.org/pdf/math/0303047>) — §2, p. 14, expansion functor for fiberwise generalized Morse functions, and §2.6, Definition 2.16, Whitehead category.

**Research priority · medium**

A candidate must explain how the Morse invariant transforms under passage to vanishing cycles.

algebraic topology · singularity theory

[Back to 1976](#top)

## Problem 1976-28

**Cohomological stability under adjacency**

Do adjacency maps stabilize cohomology rings of bifurcation complements of functions and level sets as they do for braid groups, and what is the limiting ring?

[Statement p. 29](../../book/arnolds-problems.pdf#page=44) · [JSON](1976-28.json) · [p. 337 · Unsigned](../../book/arnolds-problems.pdf#page=351)

**Book · partial**

Vassiliev’s linked discussions of 1975-19 and 1980-15 give stabilization results with more limited information for function bifurcation diagrams.

**Literature · partial · 2026-12-29**

Vassiliev constructs stable cohomology rings for complements of zero-level discriminants at fixed and at unrestricted dimension. The groups in degrees at least two are finite, with the unrestricted calculation expressed via symmetric groups. This leaves the analogous ring for collisions and degeneracies of critical values unverified.

- [V. A. Vassiliev, Stable cohomologies of complements to discriminant manifolds of singularities of holomorphic functions, Russian Math. Surveys 42:2 (1987), 307–308](<https://doi.org/10.1070/RM1987v042n02ABEH001330>) — pp. 307–308, definitions of stability and calculation for bifurcation diagrams of zeros.

**Research priority · medium**

The comparison of zero-level and critical-value discriminants tests which stable classes detect the ordering of critical values.

Related questions · [1975-19](../1975/README.md#problem-1975-19) · [1975-24](../1975/README.md#problem-1975-24) · [1980-15](../1980/README.md#problem-1980-15) · [1985-7](../1985/README.md#problem-1985-7)

singularity theory · algebraic topology

[Back to 1976](#top)

## Problem 1976-29

**Converse to Lagrange–Dirichlet stability**

Show that an equilibrium of a Newtonian system is unstable whenever its polynomial or analytic potential lacks a local minimum there.

[Statement p. 30](../../book/arnolds-problems.pdf#page=45) · [JSON](1976-29.json) · [p. 338 · Unsigned](../../book/arnolds-problems.pdf#page=352)

**Book · partial**

Sevryuk’s comment on 1971-4 records a proof in two degrees of freedom and Palamodov’s announcement with a sketch in higher dimensions.

**Literature · solved · preprint · 2026-12-29**

Yuan’s 2026 preprint proves Lyapunov instability at any critical point of a real analytic potential that is not a local minimum. Unlike 1971-4, this entry imposes no isolation condition. Theorem 1.1 covers that generality, including polynomial potentials. Appendix A identifies a gap in Palamodov’s 1995 announcement. A second 2026 preprint by Beretti, Jentzen and Kuckuck treats smooth kinetic metrics as well.

- [X. Yuan, Zero-energy asymptotic motions and Arnold’s instability problem, preprint (2026)](<https://arxiv.org/abs/2611.19880v2>) — Theorem 1.1, equation (1.1) and §1.1, pp. 1–2. The authors cite 1971-4 and explicitly remove isolation, yielding the statement on p. 30. See also Appendix A, Proposition A.1.
- [T. Beretti, A. Jentzen and B. Kuckuck, Resolution of the converse Lagrange–Dirichlet conjecture: Stability classification for locally definable potentials, preprint (2026)](<https://arxiv.org/abs/2612.37970v1>) — Theorem 1.2, Corollary 1.3 and §1.4, including the identification of Problem 1971-4 and citation of Yuan’s proof.

**Research priority · high**

Check how the proof treats nonisolated critical sets, the extra generality beyond the earlier formulation in 1971-4.

Related questions · [1971-4](../1971/README.md#problem-1971-4)

classical mechanics · dynamical systems

[Back to 1976](#top)

## Problem 1976-30

**Tangency for polynomial gradient trajectories**

R. Thom asks for at least one phase curve of a polynomial gradient system that approaches the critical point at the origin with a limiting tangent line.

[Statement p. 30](../../book/arnolds-problems.pdf#page=45) · [JSON](1976-30.json) · [p. 338 · Unsigned](../../book/arnolds-problems.pdf#page=352)

**Book · solved**

Glutsyuk and Novikov’s linked comments on 1972-23 credit Kurdyka, Mostowski and Parusiński with convergence of secant directions for analytic gradients, including polynomial ones.

**Literature · solved · published · 2026-12-29**

For a nonconstant polynomial, Moussu’s Theorem 3 supplies a real analytic trajectory approaching the critical point, hence a limiting secant line. This uses either time direction, choosing the sign of the potential so that the origin is not a local maximum for gradient descent. Kurdyka, Mostowski and Parusiński prove convergence of secants for every approaching trajectory in a 1999 preprint published in 2000. A constant potential has no nonstationary trajectories.

- [R. Moussu, Sur la dynamique des gradients. Existence de variétés invariantes, Math. Ann. 307 (1997), 445–460, as reported by Z. Szafraniec (2019)](<https://arxiv.org/pdf/1912.09149>) — p. 2 and [14], citing Moussu’s Theorem 3 on existence of analytic trajectories.
- [R. Moussu, Sur la dynamique des gradients. Existence de variétés invariantes, Math. Ann. 307 (1997), 445–460, as cited by C. Josz and W. Ouyang, Reachability of gradient descent, preprint (2025)](<https://arxiv.org/pdf/2509.12165>) — p. 2 after Theorem 2 and reference [21], reporting Moussu’s Theorem 3 for continuous time.
- [K. Kurdyka, T. Mostowski and A. Parusiński, Proof of the gradient conjecture of R. Thom, preprint (1999), Ann. Math. 152 (2000), 763–792](<https://arxiv.org/abs/math/9906212>) — Abstract and introduction, finite length of radial projection and convergence of secants.

**Research priority · unranked**

Existence at a prescribed critical point and convergence of the secant direction are independent checks in applying the gradient theorem.

Related questions · [1972-23](../1972/README.md#problem-1972-23)

dynamical systems · singularity theory

[Back to 1976](#top)

## Problem 1976-31

**Algorithmic decidability of polynomial stability**

Is equilibrium stability undecidable for rational polynomial systems, and how does this relate to existence of planar limit cycles and positivity of Abelian integrals?

[Statement p. 30](../../book/arnolds-problems.pdf#page=45) · [JSON](1976-31.json) · [p. 339 · Unsigned](../../book/arnolds-problems.pdf#page=353)

**Book · unclear**

The note traces earlier formulations and points to 1973-4. The cited algebraic obstruction there does not by itself establish algorithmic undecidability.

**Literature · solved · preprint · 2026-12-29**

Korda’s September 2026 preprint claims undecidability of Lyapunov stability at zero even for rational homogeneous polynomial fields of fixed dimension and degree. This answers the stated stability question provisionally. The planar limit-cycle and Abelian-integral tests are suggested routes in the text. The proof does not require or settle their undecidability.

- [M. Korda, Lyapunov stability of polynomial vector fields is undecidable, arXiv:2609.22058 (2026), preprint](<https://arxiv.org/html/2609.22058v2>) — §1, Main Theorem and Remark 1.2, prior algebraic and complexity results
- [M. Korda, Lyapunov stability of polynomial vector fields is undecidable, submission history (2026)](<https://arxiv.org/abs/2609.22058>) — v1 on 18 September and v2 on 25 September 2026

**Research priority · high**

Independent review of the reduction is valuable. The preprint reaches dimension five and singles out dimensions three and four for further work.

Related questions · [1973-4](../1973/README.md#problem-1973-4)

dynamical systems · computability

[Back to 1976](#top)

## Problem 1976-32

**Generic regularity in variational problems**

Can genericity exclude pathological singularities in obstacle, minimum-time and reachability problems, and which singularities remain on convex hulls of generic submanifolds?

[Statement p. 30](../../book/arnolds-problems.pdf#page=45) · [JSON](1976-32.json) · [p. 339 · Unsigned](../../book/arnolds-problems.pdf#page=353)

**Book · partial**

Sedykh’s comment on 1972-12 gives a low-dimensional classification for the convex hull subproblem and examples with functional moduli.

**Literature · partial · 2026-12-29**

Givental gives local models for generic obstacle ray systems. Bogaevsky’s preprint describes the convex hull of a generic compact smooth hypersurface in affine four-space, including two new isolated singularity types. Neither result ensures avoidance of infinite degeneracies for the entire minimum-time and reachability program or classifies convex hulls in all dimensions.

- [A. B. Givental, Singular Lagrangian manifolds and their Lagrangian maps, Journal of Soviet Mathematics 52 (1990), 3246–3278](<https://math.berkeley.edu/~giventh/papers/sing_lag_var.pdf>) — §6, Theorem 7 and corollary on generic obstacle ray systems.
- [I. A. Bogaevsky, Singularities of convex hulls of smooth hypersurfaces, arXiv preprint (2003)](<https://arxiv.org/abs/math/0302173>) — Abstract, four-dimensional ambient space and moduli of the two new types.

**Research priority · medium**

The appearance of moduli already in dimension four complicates any uniform list of generic singularities.

Related questions · [1972-12](../1972/README.md#problem-1972-12) · [1981-28](../1981/README.md#problem-1981-28)

calculus of variations · singularity theory

[Back to 1976](#top)

## Problem 1976-33

**Typical singularities of weak solutions**

Describe surface, curve and point singularities responsible for loss of smoothness in solutions of generic partial differential equations with smooth data.

[Statement p. 31](../../book/arnolds-problems.pdf#page=46) · [JSON](1976-33.json) · [p. 340 · Unsigned](../../book/arnolds-problems.pdf#page=354)

**Book · unclear**

The unsigned comment identifies the original problem and translation without stating any classification.

**Literature · partial · 2026-12-29**

For shock formation from smooth data, Haberman describes the generic first breaking by a cusp of the characteristics and a local Burgers model. This covers one mechanism for loss of smoothness, without a classification by singular stratum or function space for arbitrary equations and boundary data.

- [R. Haberman, Note on the Initial Formation of Shocks, SIAM J. Appl. Math. 46 (1986)](<https://doi.org/10.1137/0146002>) — Abstract, generic cubic at the first shock and local Burgers description.

**Research priority · unranked**

The cusp at first breaking gives a model for comparing loss of derivatives across equations.

partial differential equations · singularity theory

[Back to 1976](#top)

## Problem 1976-34

**Composition depth of algebraic functions**

Over an algebraically closed field k, let K be an algebraic closure of k(x₁,…,xₙ). Compare the subfields Mᵣ generated using algebraic functions of r variables and their stages Mᵣˢ allowing at most s − 1 iterations from the rational field. Can Mᵣ = K for r &lt; n? Count distinct fields in both families, find minimal bounds for a root of the general monic degree-n polynomial and consider countably many independent variables.

[Statement p. 31](../../book/arnolds-problems.pdf#page=46) · [JSON](1976-34.json) · [p. 340 · Unsigned](../../book/arnolds-problems.pdf#page=354)

**Book · partial**

The unsigned comment on p. 340 credits G. Shimura as joint proposer and refers to 1972-27 for the restricted complete-superposition bounds. Those bounds do not count these subfields. The first definition on p. 31 mentions an unbound s. The displayed union Mᵣ = ⋃ₛ Mᵣˢ clarifies the unrestricted reading.

**Literature · partial · 2026-12-29**

Reichstein explicitly identifies the Arnold–Shimura construction with level-r closure. Membership of a finite extension is equivalent to embedding it in a tower of steps of essential dimension at most r. Closure is idempotent and commutes with passage to the union over finitely generated subfields, addressing the infinite-variable formulation. For the generic root without a depth bound the complex minimum is one for 2 ≤ n ≤ 5. Edens and Reichstein recall upper bounds 2, 3, 4 in degrees 6, 7, 8 and prove sharper bounds in certain characteristics, including one for degree six in characteristic three. These results do not determine in general when Mᵣ exhausts K, how many fields are distinct, the minimum arity in higher degrees or the minimum number of stages.

- [Z. Reichstein, Hilbert’s 13th problem for algebraic groups, L’Enseignement Mathématique 71 (2025), 139–192](<https://doi.org/10.4171/LEM/1075>) — §§4 and 6, especially Definition 6.1, the attribution after Remark 6.2, and Proposition 6.3(a), (c), (d) on membership, directed unions and iterating closure.
- [O. Edens and Z. B. Reichstein, Hilbert’s 13th problem in prime characteristic, Documenta Mathematica 31 (2026), 385–399](<https://doi.org/10.4171/DM/984>) — Abstract, Conjecture 1.1 and (1.1), pp. 385–386, for complex coefficients. Theorem 1.2 and §2.1 for positive characteristic and the tower convention.
- [J. Wolfson, Tschirnhaus transformations after Hilbert, arXiv:2001.06515v2 (2021)](<https://arxiv.org/pdf/2001.06515v2#page=42>) — P. 42, footnotes 12–14. The five numbers are grouped in a historical note. The following discussion distinguishes restrictions on division.

**Research priority · high**

The arity bound controls the number of independent parameters at each step. Even a sharp bound on arity can leave the length of the tower undetermined.

Related questions · [1972-27](../1972/README.md#problem-1972-27) · [1979-10](../1979/README.md#problem-1979-10) · [1980-10](../1980/README.md#problem-1980-10) · [1985-18](../1985/README.md#problem-1985-18)

algebraic geometry · field theory

[Back to 1976](#top)

## Problem 1976-35

**Regions cut out by projective hypersurfaces**

How many connected regions can a degree-n hypersurface separate real projective k-space into?

[Statement p. 31](../../book/arnolds-problems.pdf#page=46) · [JSON](1976-35.json) · [p. 340 · Unsigned](../../book/arnolds-problems.pdf#page=354) · [p. 341 · V.M. Kharlamov](../../book/arnolds-problems.pdf#page=355) · [p. 342 · Unsigned](../../book/arnolds-problems.pdf#page=356)

**Book · partial**

Kharlamov gives general Morse bounds and a sharp plane bound realized by a general arrangement of lines.

**Literature · partial · 2026-12-29**

For unions of projective lines, Annor and Payne give an exact region count in terms of intersection multiplicities. This yields 1 + n(n−1)/2 regions for n lines in general position, the plane extremizer in Kharlamov’s comment. The calculation gives no sharp maximum for unrestricted hypersurfaces in higher dimensions, including singular surfaces in ℝP³.

- [D. Y. B. Annor and M. S. Payne, A note on the number of regions in a line arrangement, preprint (2022)](<https://arxiv.org/pdf/2205.09304>) — §2, equations (1)–(2), p. 2.

**Research priority · medium**

A sharp bound for surfaces has to accommodate singular and reducible surfaces as well as smooth examples.

Related questions · [1972-26](../1972/README.md#problem-1972-26)

real algebraic geometry · topology

[Back to 1976](#top)

## Problem 1976-36

**Arrangements of ovals on maximal curves**

Which configurations of ovals occur for real projective plane curves of degree d attaining the Harnack bound?

[Statement p. 31](../../book/arnolds-problems.pdf#page=46) · [JSON](1976-36.json) · [p. 342 · Unsigned](../../book/arnolds-problems.pdf#page=356) · [p. 342 · V.M. Kharlamov](../../book/arnolds-problems.pdf#page=356) · [p. 344 · Unsigned](../../book/arnolds-problems.pdf#page=358)

**Book · partial**

Kharlamov reports complete classification through degree seven and a few unresolved arrangements in degree eight.

**Literature · partial · 2026-12-29**

Orevkov rules out two real schemes for algebraic M-curves of degree eight. His full degree-eight classification concerns the more flexible pseudoholomorphic setting. Its constructions alone do not prove algebraic realizability. In a separate paper he realizes one of the outstanding algebraic schemes, leaving six undecided at that time. No all-degree classification was verified.

- [S. Yu. Orevkov, Classification of flexible M-curves of degree 8 up to isotopy, Geometric and Functional Analysis 12 (2002)](<https://www.math.univ-toulouse.fr/~orevkov/m8.pdf>) — pp. 723–724, Theorem 1.1 on algebraic exclusions and the ensuing pseudoholomorphic classification.
- [S. Yu. Orevkov, New M-Curve of Degree 8, Functional Analysis and Its Applications 36 (2002), 247–249](<https://www.math.univ-toulouse.fr/~orevkov/m711.pdf>) — Opening statement and Figure 1, construction with seven exterior ovals and nested groups of two and eleven.

**Research priority · medium**

A concrete test is whether an arrangement constructed by symplectic methods admits an algebraic representative.

Related questions · [1972-26](../1972/README.md#problem-1972-26)

real algebraic geometry

[Back to 1976](#top)

## Problem 1976-37

**Four limit cycles for quadratic fields**

Can a planar quadratic polynomial system have at least four limit cycles?

[Statement p. 31](../../book/arnolds-problems.pdf#page=46) · [JSON](1976-37.json) · [p. 344 · Unsigned](../../book/arnolds-problems.pdf#page=358) · [p. 344 · S. Yu. Yakovenko](../../book/arnolds-problems.pdf#page=358)

**Book · solved**

Yakovenko describes Shi Songling’s 1980 example with three small limit cycles near a focus and a fourth farther away.

**Literature · solved · published · 2026-12-29**

Yes. Shi and, independently, Chen and Wang constructed quadratic systems with four limit cycles. Yu and Zeng reproduce both systems and date the Chinese publications to 1979, a year before the English Shi paper cited in the book. This is an existence question, so no upper bound is needed.

- [S. Shi, A concrete example of the existence of four limit cycles for plane quadratic systems, Scientia Sinica (Chinese, 1979), 1051–1056, English edition 23 (1980), 153–158, reproduced by P. Yu and Y. Zeng](<https://publish.uwo.ca/~pyu/pub/preprints/YZ_IJBC2020.pdf#page=3>) — Equations (10)–(11) and reference Shi [1979], giving both publication dates.
- [P. Yu and Y. Zeng, Visualization of Four Limit Cycles in Near-Integrable Quadratic Polynomial Systems, Int. J. Bifurcation Chaos (2020)](<https://publish.uwo.ca/~pyu/pub/preprints/YZ_IJBC2020.pdf>) — Introduction and equations (10)–(13), including the independent Chen and Wang example.

**Research priority · low**

Local cyclicity near one focus cannot bound the number of cycles everywhere in the plane.

dynamical systems

[Back to 1976](#top)

## Problem 1976-38

**Thermodynamic singularities from interactions**

Derive the analytic properties and singularities of thermodynamic functions from a specified interaction potential.

[Statement p. 31](../../book/arnolds-problems.pdf#page=46) · [JSON](1976-38.json) · [p. 345 · Unsigned](../../book/arnolds-problems.pdf#page=359)

**Book · unclear**

The reference to Browder’s problem collection traces the question to XVI(D) without giving a result.

**Literature · partial · 2026-12-29**

Procacci and Yuhjtman derive a lower bound for the radius of convergence of the pressure expansion in activity from a stable tempered pair potential. This gives a region of analyticity for a continuum gas. It neither locates the first singularity nor specifies its type for general interactions.

- [A. Procacci and S.A. Yuhjtman, Convergence of Mayer and Virial expansions and the Penrose tree-graph identity, arXiv version (2015, revised 2016)](<https://arxiv.org/abs/1508.07379>) — Theorem 1, Mayer coefficient and convergence bounds.

**Research priority · medium**

For a concrete potential, comparing a guaranteed disk of analyticity with the nearest actual singularity would measure the loss in the coefficient estimates.

statistical mechanics

[Back to 1976](#top)

## Problem 1976-39

**A fixed point on the symplectic torus**

Must a Hamiltonian diffeomorphism of the two-torus have a fixed point?

[Statement p. 32](../../book/arnolds-problems.pdf#page=47) · [JSON](1976-39.json) · [p. 345 · Unsigned](../../book/arnolds-problems.pdf#page=359)

**Book · solved**

Sevryuk’s comment on 1972-33 identifies the hypothesis as Hamiltonian and credits Conley and Zehnder with stronger fixed-point bounds on standard tori.

**Literature · solved · published · 2026-12-29**

Conley and Zehnder give at least three fixed points for a Hamiltonian diffeomorphism of the standard two-torus, allowing degeneracies. The book defines “homologous to the identity” in this Hamiltonian sense (p. 285, note 1). Mere triviality on homology would allow fixed-point-free translations. Zehnder dates the proof to 1982. The 1983 publication supplies an upper bound on public availability, with an earlier surface announcement noted by Sevryuk.

- [C. C. Conley and E. Zehnder, The Birkhoff–Lewis fixed point theorem and a conjecture of V. I. Arnold, Invent. Math. 73 (1983), 33–49](<https://doi.org/10.1007/BF01393824>) — Opening fixed-point result for the two-torus, p. 33.
- [E. Zehnder, The beginnings of symplectic topology in Bochum in the early eighties, arXiv version, 2019](<https://arxiv.org/pdf/1906.08618>) — Discussion of the torus conjecture and translations, and the proof through p. 14.

**Research priority · low**

Translations show why the volume’s Hamiltonian convention matters even for the weakest fixed-point claim.

Related questions · [1965-1](../1965/README.md#problem-1965-1) · [1965-2](../1965/README.md#problem-1965-2) · [1965-3](../1965/README.md#problem-1965-3) · [1972-33](../1972/README.md#problem-1972-33) · [1983-3](../1983/README.md#problem-1983-3) · [2002-12](../2002/README.md#problem-2002-12)

symplectic geometry

[Back to 1976](#top)

## Problem 1976-40

**Mathematical definitions of turbulence**

Formulate a mathematical notion of turbulence and seek suitable existence and uniqueness theorems for three-dimensional Navier–Stokes equations.

[Statement p. 32](../../book/arnolds-problems.pdf#page=47) · [JSON](1976-40.json) · [p. 346 · Unsigned](../../book/arnolds-problems.pdf#page=360)

**Book · unclear**

The comment locates the problem in Browder’s collection, item XXI(E), without proposing a definition or theorem.

**Literature · partial · 2026-12-29**

Albritton, Brué and Colombo construct distinct Leray solutions with zero initial velocity and the same force. Hou, Wang and Yang’s preprint reports computer-assisted nonuniqueness even without forcing for particular initial data. These weak-solution results constrain possible uniqueness statements. They do not give a general mathematical characterization of turbulence or resolve global smooth well-posedness for smooth data.

- [D. Albritton, E. Brué and M. Colombo, Non-uniqueness of Leray solutions of the forced Navier-Stokes equations, Ann. Math. 196 (2022), 415–455](<https://doi.org/10.4007/annals.2022.196.1.3>) — Abstract, common body force and zero initial data.
- [T. Hou, Y. Wang and C. Yang, Nonuniqueness of Leray-Hopf solutions to the unforced incompressible 3D Navier-Stokes Equation, preprint (2025)](<https://arxiv.org/pdf/2509.25116>) — Theorem 1 and §2 on the construction of multiple weak solutions.

**Research priority · medium**

The role of data regularity and admissibility in selecting a flow is central to the uniqueness question.

fluid dynamics · partial differential equations

[Back to 1976](#top)

## Problem 1976-41

**Physical systems with unstable attractor dynamics**

Identify natural systems exhibiting exponential separation of trajectories and instability within attracting regimes.

[Statement p. 32](../../book/arnolds-problems.pdf#page=47) · [JSON](1976-41.json) · [p. 346 · Unsigned](../../book/arnolds-problems.pdf#page=360)

**Book · unclear**

The comment gives §1 of Arnold’s 1977 problem collection as the source and names no physical example.

**Literature · partial · 2026-12-29**

Tucker verifies a robust strange attractor for the Lorenz equations, a reduced convection model. Luzzatto, Melbourne and Paccaut record a positive Lyapunov exponent for its physical measure. This establishes internal exponential instability in the model. I did not verify the correspondence for a specific physical experiment.

- [W. Tucker, The Lorenz attractor exists, C. R. Acad. Sci. Paris I 328 (1999), 1197–1202](<https://doi.org/10.1016/S0764-4442(99)80439-X>) — Abstract, existence and persistence under coefficient perturbations.
- [S. Luzzatto, I. Melbourne and F. Paccaut, The Lorenz attractor is mixing, arXiv manuscript, 2004](<https://arxiv.org/abs/math/0410231>) — Introduction, p. 1, physical measure and positive Lyapunov exponent preceding Theorem 1.

**Research priority · medium**

The distinction between a reduced model and the physical system matters when testing robustness.

dynamical systems · mathematical physics

[Back to 1976](#top)

## Problem 1976-42

**Computational detection of attractors**

Develop algorithms to detect approach to an attractor and estimate its dimension, topology, ergodic properties and exponential instability.

[Statement p. 32](../../book/arnolds-problems.pdf#page=47) · [JSON](1976-42.json) · [p. 346 · Unsigned](../../book/arnolds-problems.pdf#page=360)

**Book · unclear**

The reference to §2 of Arnold’s 1977 paper gives the origin of the numerical program without assessing its three tasks.

**Literature · partial · 2026-12-29**

Grassberger and Procaccia give algorithms for estimating a correlation exponent from a scalar time series. This addresses the dimension question with a particular statistic. It does not certify entry into an attracting neighborhood, recover topology in general or decide positive entropy from finite data.

- [P. Grassberger and I. Procaccia, Measuring the strangeness of strange attractors, Physica D 9 (1983), 189–208](<https://doi.org/10.1016/0167-2789(83)90298-1>) — Abstract, single-variable extraction algorithms and comparison with dimension and Lyapunov exponents.

**Research priority · medium**

A test of transient detection should distinguish slow convergence from persistent dynamics.

dynamical systems · numerical analysis

[Back to 1976](#top)
