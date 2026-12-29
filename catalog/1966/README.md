# 1966 · Arnold’s Problems

<a id="top"></a>

[All years](../README.md#all-entries) · [Source edition](../../book/README.md) · [Review guide](../../CONTRIBUTING.md#evidence-and-status)

[1966-1](#problem-1966-1) · [1966-2](#problem-1966-2) · [1966-3](#problem-1966-3) · [1966-4](#problem-1966-4) · [1966-5](#problem-1966-5) · [1966-6](#problem-1966-6)

## Problem 1966-1

**Averaging over slow time**

Compare slow variables in a perturbed multifrequency system with the angle-averaged evolution from the same initial data up to time 1/ε.

[Statement p. 6](../../book/arnolds-problems.pdf#page=21) · [JSON](1966-1.json) · [p. 215 · Unsigned](../../book/arnolds-problems.pdf#page=229)

**Book · partial**

The unsigned note leads to Neishtadt on 1972-9 and 1972-10. He gives estimates outside exceptional sets under frequency hypotheses and describes resonance effects (pp. 260–262).

**Literature · partial · 2026-12-29**

Under frequency nondegeneracy the mean averaging error on the slow time scale is O(√ε). Outside an exceptional set of measure κ the error is O(√ε/κ). This leaves individual resonant initial conditions and degenerate frequency maps outside the guarantee.

- [A. Neishtadt and A. Okunev, Averaging and passage through resonances in two-frequency systems near separatrices, CERN seminar (2022)](<https://indico.cern.ch/event/1117554/attachments/2380210/4066752/talk_averaging.pdf>) — Slide 14, Systems with many frequencies, gives both estimates and credits Kasuga and Neishtadt.

**Research priority · medium**

Resonance capture makes the distinction between errors in measure and individual errors essential.

Related questions · [1972-9](../1972/README.md#problem-1972-9) · [1972-10](../1972/README.md#problem-1972-10)

differential equations · dynamical systems

[Back to 1966](#top)

## Problem 1966-2

**Long-time drift outside invariant tori**

For nearly integrable systems, how well does order-s averaging approximate actions outside invariant tori up to time ε⁻ˢ?

[Statement p. 6](../../book/arnolds-problems.pdf#page=21) · [JSON](1966-2.json) · [p. 216 · Unsigned](../../book/arnolds-problems.pdf#page=230) · [p. 216 · M.B. Sevryuk](../../book/arnolds-problems.pdf#page=230)

**Book · partial**

Sevryuk explains long-time stability under steepness assumptions and refinements near resonances. These estimates concern restricted time scales and systems.

**Literature · partial · 2026-12-29**

For analytic near-integrable Hamiltonians with a steep integrable part, Nekhoroshev stability bounds action drift by a positive power of ε over exponentially long times, including off invariant tori. This covers every fixed polynomial time scale in that class. It does not give the proposed comparison with a general order-s evolution equation without the stability hypotheses.

- [M. Guzzo, L. Chierchia and G. Benettin, The Steep Nekhoroshev’s Theorem, arXiv (2014)](<https://arxiv.org/abs/1403.6776>) — Theorem 1, confinement of actions and time of stability for n ≥ 3.

**Research priority · medium**

Steepness gives a benchmark for how long averaging should remain accurate near resonances.

Related questions · [1963-1](../1963/README.md#problem-1963-1) · [1978-3](../1978/README.md#problem-1978-3) · [1981-2](../1981/README.md#problem-1981-2)

Hamiltonian dynamics

[Back to 1966](#top)

## Problem 1966-3

**Generic Arnold diffusion**

With more than three degrees of freedom, do generic small perturbations permit an orbit visiting prescribed neighborhoods of two tori of equal unperturbed energy?

[Statement p. 7](../../book/arnolds-problems.pdf#page=22) · [JSON](1966-3.json) · [p. 224 · Unsigned](../../book/arnolds-problems.pdf#page=238)

**Book · open**

The reference leads to Sevryuk on 1963-1, p. 195, which expressly identifies the general diffusion conjecture as unresolved at the time.

**Literature · disproved · preprint · 2026-12-29**

As printed for k &gt; 3, equal unperturbed energies alone do not suffice. Gulkanov’s preprint gives a double well with equal-energy tori on opposite sides of an energy barrier. Small perturbations preserve the barrier, and an open set of integrable parts still has such pairs, ruling out genericity. The usual conjecture adds a common connected component, as in 1994-33. For that version Cheng and Xue obtain smooth convex diffusion for a residual set of small amplitudes. Gulkanov’s Theorem B claims every sufficiently small nonzero amplitude for generic analytic directions.

- [A. Gulkanov, The Arnold Diffusion Conjecture for Generic Analytic Hamiltonian Systems with Three or More Degrees of Freedom, preprint (22 December 2026)](<https://arxiv.org/abs/2612.36634v1>) — Example 3.6, pp. 29–30. For H₀ = (p₁² − 1)² + ∑ⱼ₌₂ⁿ pⱼ², the tori at level 1/4 in the two wells cannot cross p₁ = 0, where H₀ ≥ 1. The argument persists on a nonempty open set. Compare Definition 3.3 and Theorem B, p. 28, for the connected version.
- [J. Xue, Arnold diffusion and geodesic dynamics of blackholes, preprint (2020)](<https://arxiv.org/abs/2012.03047v1>) — §1.1.1, Conjecture 1.1 and the following paragraph, p. 5. The restatement groups all three IDs and adds connectedness to the wording on p. 7 of the book.
- [C.-Q. Cheng and J. Xue, Arnold diffusion for nearly integrable Hamiltonian systems, Science China Mathematics 66 (2023), 1649–1712, doi:10.1007/s11425-022-2118-1](<https://arxiv.org/pdf/1503.04153v5#page=3>) — Preprint version (2019), pp. 2–3, (1.1), Definition 1.2 and Theorem 1.3. For n ≥ 3, positive definite Hessian and Cʳ data (7 ≤ r ≤ ∞), fix finitely many balls centered on an unperturbed energy level above the minimum. The theorem allows any visiting order for a cusp-residual set of perturbations depending on the targets. This means open dense directions and a residual set of small amplitudes for each such direction.

Related questions · [1963-1](../1963/README.md#problem-1963-1) · [1994-33](../1994/README.md#problem-1994-33)

Hamiltonian dynamics

[Back to 1966](#top)

## Problem 1966-4

**Fixed points on the area-preserving torus**

Prove that an area-preserving map q ↦ q + f(q) of the two-torus with periodic f of zero mean, assumed a diffeomorphism, has at least three distinct fixed points and four counting multiplicity.

[Statement p. 7](../../book/arnolds-problems.pdf#page=22) · [JSON](1966-4.json) · [p. 224 · Unsigned](../../book/arnolds-problems.pdf#page=238)

**Book · solved**

The comment directs readers to 1972-33. On p. 285 Sevryuk credits Conley and Zehnder with both torus bounds, giving three distinct and four counted with multiplicity in dimension two.

**Literature · solved · published · 2026-12-29**

Conley and Zehnder give three distinct fixed points under the stated center-of-mass condition and four for nondegenerate fixed points. With only three distinct points at least one must therefore be multiple. Sevryuk reports both counts and mentions an earlier announcement by Eliashberg, so the date bounds publication without claiming priority.

- [C. Conley and E. Zehnder, The Birkhoff-Lewis fixed point theorem and a conjecture of V. I. Arnold, Inventiones Mathematicae 73 (1983)](<https://doi.org/10.1007/BF01393824>) — Abstract and torus fixed-point theorem, dimension two.
- [M. B. Sevryuk, comment on 1972-33, Arnold’s Problems (2004)](<https://doi.org/10.1007/b138219>) — Pages 284–285, torus bounds and earlier announcement.

**Research priority · low**

The zero mean excludes translations and makes the Hamiltonian torus theorem applicable.

Related questions · [1965-1](../1965/README.md#problem-1965-1) · [1965-2](../1965/README.md#problem-1965-2) · [1965-3](../1965/README.md#problem-1965-3) · [1972-33](../1972/README.md#problem-1972-33) · [1983-3](../1983/README.md#problem-1983-3) · [2002-12](../2002/README.md#problem-2002-12)

symplectic geometry · dynamical systems

[Back to 1966](#top)

## Problem 1966-5

**Two fixed-point bounds for a toroidal annulus**

Prove bounds of k+1 distinct and 2ᵏ total fixed points for a canonical map of Tᵏ × Bᵏ homotopic to the identity with linked lifted boundary spheres.

[Statement p. 7](../../book/arnolds-problems.pdf#page=22) · [JSON](1966-5.json) · [p. 224 · Unsigned](../../book/arnolds-problems.pdf#page=238)

**Book · unclear**

The comment traces the conjecture to Arnold’s ICM paper and refers to 1972-33. The results for closed manifolds there do not establish the linked boundary case.

**Literature · partial · 2026-12-29**

Fonda and Ureña’s preprint gives k+1 distinct periodic solutions for Hamiltonian flows with boundary displacements avoiding the inward or outward normal rays, and 2ᵏ for nondegenerate solutions under C² regularity. This covers such time maps on the torus times a ball. I could not verify either a reduction from linking alone to those hypotheses or the multiplicity count for degenerate maps.

- [A. Fonda and A. J. Ureña, A Poincaré–Birkhoff theorem for Hamiltonian flows on nonconvex domains, preprint (2018)](<https://arxiv.org/abs/1805.02980>) — Theorem 1.1 and condition (3) on the displacement at the boundary.

**Research priority · medium**

Linking gives topological information about displacement. The twist hypotheses in available fixed point theorems control its direction pointwise.

Related questions · [1965-1](../1965/README.md#problem-1965-1) · [1965-2](../1965/README.md#problem-1965-2) · [1965-3](../1965/README.md#problem-1965-3) · [1972-33](../1972/README.md#problem-1972-33) · [1983-3](../1983/README.md#problem-1983-3) · [2002-12](../2002/README.md#problem-2002-12)

symplectic geometry

[Back to 1966](#top)

## Problem 1966-6

**Entropy outside invariant tori**

Study ergodicity away from invariant tori in nearly integrable systems and determine whether the entropy is positive.

[Statement p. 7](../../book/arnolds-problems.pdf#page=22) · [JSON](1966-6.json) · [p. 225 · Unsigned](../../book/arnolds-problems.pdf#page=239)

**Book · unclear**

The note locates the question in §4 of Arnold’s Moscow ICM paper without reporting an answer.

**Literature · partial · 2026-12-29**

Burago, Chen and Ivanov construct arbitrarily small smooth perturbations of completely integrable systems in at least two degrees of freedom with positive metric entropy near a chosen Liouville torus. This existence theorem leaves the behavior of a given perturbation and ergodicity throughout the complement undetermined.

- [D. Burago, D. Chen and S. Ivanov, Flexibility of sections of nearly integrable Hamiltonian systems, arXiv preprint (2020, revised 2022)](<https://arxiv.org/pdf/2009.11651>) — Theorem 1.1, p. 3, localized perturbations producing positive metric entropy.

**Research priority · medium**

Positive entropy can be generated locally. Understanding how regions of irregular motion communicate requires information beyond local return maps.

Hamiltonian dynamics · ergodic theory

[Back to 1966](#top)
