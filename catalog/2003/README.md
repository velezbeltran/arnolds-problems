# 2003 · Arnold’s Problems

<a id="top"></a>

[All years](../README.md#all-entries) · [Source edition](../../book/README.md) · [Review guide](../../CONTRIBUTING.md#evidence-and-status)

[2003-1](#problem-2003-1) · [2003-2](#problem-2003-2) · [2003-3](#problem-2003-3) · [2003-4](#problem-2003-4) · [2003-5](#problem-2003-5) · [2003-6](#problem-2003-6) · [2003-7](#problem-2003-7) · [2003-8](#problem-2003-8) · [2003-9](#problem-2003-9) · [2003-10](#problem-2003-10) · [2003-11](#problem-2003-11) · [2003-12](#problem-2003-12)

## Problem 2003-1

**Fermat–Euler statistics and turbulence**

Prove or disprove that the least period of aᵗ modulo n, for fixed a coprime to n, has Cesàro growth Cn/log n, at least for a = 2 and odd n.

[Statement p. 150](../../book/arnolds-problems.pdf#page=165) · [JSON](2003-1.json)

**Book · open**

Arnold introduces the 2003 list as open on p. 150. The proposed Cesàro law rests on computations, and p. 151 gives the averaging convention.

**Literature · partial · 2026-12-29**

Kurlberg and Pomerance give a conditional negative answer. Under the generalized Riemann hypothesis the mean grows faster than any constant times x/log x, including for base 2 over odd moduli. The unconditional upper bound does not exclude Arnold’s law. The unconditional result averaging also over bases has different quantifiers.

- [P. Kurlberg and C. Pomerance, On a problem of Arnold: the average multiplicative order of a given integer, Algebra Number Theory 7 (2013)](<https://math.dartmouth.edu/~carlp/arnoldfinal.pdf>) — Introduction, Theorem 1 and remarks on Shparlinski’s earlier conditional bound and the double average.

**Research priority · medium**

The point at issue is whether the fixed-base mean contradicts the experimental law unconditionally.

Related questions · [2003-2](../2003/README.md#problem-2003-2)

number theory · dynamical systems

[Back to 2003](#top)

## Problem 2003-2

**Spacing statistics of arithmetic progressions**

Study the normalized gap statistic (T/n²) Σ δᵢ² for T successive multiples of a modulo n with gcd(a,n) = 1. Compare random lengths with lengths from the continued-fraction convergents of a/n.

[Statement p. 151](../../book/arnolds-problems.pdf#page=166) · [JSON](2003-2.json)

**Book · open**

The 2003 introduction on p. 150 calls the questions open. On pp. 152–153 Arnold distinguishes the random-length and convergent-denominator samples and explicitly reports no theorem confirming the predicted stronger repulsion in the latter.

**Literature · partial · 2026-12-29**

For coprime pairs with denominator at most N, the authors obtain a mean approaching 2/3 + 1/(4 log 2) ≈ 1.027 with power-saving error when T is a convergent denominator at a prescribed interior fraction of the continued-fraction depth. Their conclusion explicitly distinguishes this average from a fixed denominator n and leaves general lengths for future work. This theorem alone does not settle both sampling rules.

- [E. Cesaratto, A. Plagne and B. Vallée, On the non-randomness of modular arithmetic progressions, DMTCS Proceedings AG (2006), 271–288](<https://dmtcs.episciences.org/3510/pdf>) — §§1.2–1.4, Theorem 1, pp. 272–274. §4, p. 287, lists the averaging limitations.

**Research priority · medium**

The distinction between averaging over all denominators and fixing one modulus is testable with exact sums. Check for follow-up work on the two sampling rules before trying new estimates.

Related questions · [2003-1](../2003/README.md#problem-2003-1)

number theory · continued fractions · discrete geometry

[Back to 2003](#top)

## Problem 2003-3

**Squaring graphs and Kepler cubes**

Determine the squaring graph of SL₂(𝔽ₚ) for every prime p. Extend the Kepler cube construction from p = 5, interpret the associated surface’s complex structure in group terms and study the analogous graphs and surfaces over Gaussian integers modulo p.

[Statement p. 154](../../book/arnolds-problems.pdf#page=169) · [JSON](2003-3.json)

**Book · partial**

Pages 154–156 describe the squaring graphs for p = 3 and 5, relate quaternion subgroups to the five cubes, give a chain-length criterion and point to the p = 7 construction. The general and complex-residue extensions remain questions.

**Literature · partial · 2026-12-29**

Arnold describes the dodecahedral model at p = 5 and finds fourteen quaternion subgroups in two conjugacy classes at p = 7. Qureshi and Reis study functional graphs for several classes including PGL₂ over finite fields. Their stated projective-group case does not give the requested SL₂ classification. I did not verify general cube or complex-residue surface constructions.

- [V. I. Arnold, Topology and statistics of formulae of arithmetics, Russian Math. Surveys 58 (2003), 637–664](<https://doi.org/10.1070/RM2003v058n04ABEH000641>) — §§7–9, especially Theorem 7 for the two classes of seven subgroups.
- [C. Qureshi and L. Reis, On the functional graph of the power map over finite groups, arXiv manuscript, 2021](<https://arxiv.org/abs/2107.00584>) — Abstract, scope of the flower-group formulas and projective general linear examples.

**Research priority · medium**

The squaring graph records the trees, while the incidence structure also requires the conjugation action.

finite groups · combinatorics

[Back to 2003](#top)

## Problem 2003-4

**Trace congruences for integer matrices**

Study the integer quotient ((tr A)ᵖ − tr(Aᵖ))/p in elementary symmetric functions for prime p and A in SL(n,ℤ). Extend the congruence to other coefficients and composite exponents, and analyze multinomial divisibility and the size, recurrence and patterns of valuations of scaled binomial differences, including the twisted case at 2.

[Statement p. 157](../../book/arnolds-problems.pdf#page=172) · [JSON](2003-4.json)

**Book · partial**

Pages 157–158 give the prime trace formula and prove divisibility in the coprime binomial case. Pages 159–162 distinguish empirical valuation patterns from proofs and ask about boundedness and recurrence.

**Literature · partial · 2026-12-29**

Arnold proves congruences modulo p² for scaled binomial and multinomial coefficients and treats Girard–Newton coefficients and trace congruences. He also gives a failure of the unrestricted matrix Euler extension at modulus six. Zarelua proves the prime-power trace conjecture for integer matrices. These results do not supply a general account of the quotient polynomials, all symmetric-function variants, or the exact valuation patterns and frequency questions on pp. 159–162.

- [V. I. Arnold, The matrix Euler–Fermat theorem, Izvestiya Mathematics 68 (2004), 1119–1128](<https://doi.org/10.1070/IM2004v068n06ABEH000510>) — Introduction on modulus six, Theorems 1–3 on coefficient congruences and Theorems 4–5 on traces and power sums.
- [A. V. Zarelua, On matrix analogs of Fermat’s little theorem, Mathematical Notes 79 (2006), 783–796](<https://www.mathnet.ru/eng/mzm2758>) — Abstract, prime-power trace congruence for algebraic integers and application to matrices.

**Research priority · medium**

Exact valuations distinguish systematic divisibility from additional cancellation in individual coefficients.

linear algebra · symmetric functions

[Back to 2003](#top)

## Problem 2003-5

**Local averages of Frobenius numbers**

For a primitive positive s-tuple with s &gt; 2, determine the scale and leading constant of the mean semigroup conductor over primitive tuples near its dilates, with fixed or sublinear averaging radius.

[Statement p. 162](../../book/arnolds-problems.pdf#page=177) · [JSON](2003-5.json)

**Book · unclear**

Page 163 gives Sylvester’s two-generator formula and conjectures a scale and constant for s &gt; 2, with either fixed or sublinear averaging radius. It gives no proof for that range.

**Literature · partial · 2026-12-29**

The book uses the conductor K = g + 1, where g is the largest unrepresentable integer. The scale is supported for expanding regions. Marklof gives a limit distribution for (g(a)+Σaᵢ)/(∏aᵢ)^(1/(d−1)) for d ≥ 3. Strömbergsson gives convergence of first moments and a strict lower bound for the support above ((d−1)!)^(1/(d−1)). For boxes bounded away from coordinate planes, the normalized shift from Σaᵢ vanishes uniformly under dilation. Thus in that model the mean has the proposed order but cannot have that exact leading constant. The book specifically averages over neighborhoods of Na of fixed radius or radius o(N). Dilated boxes of positive relative width do not establish this local asymptotic.

- [I. Aliev, M. Henk and A. Hinrichs, Expected Frobenius Numbers (2009 preprint, published 2011)](<https://arxiv.org/pdf/0910.2620>) — Introduction, p. 2, cites 2003-5 at equation (1.3). Corollary 1 on p. 3 concerns order of magnitude.
- [J. Marklof, The asymptotic distribution of Frobenius numbers (2009 preprint, revised 2010)](<https://arxiv.org/pdf/0902.3557>) — Theorems 1 and 2 give the distribution and its geometric description. The paper uses positive coefficients in representations.
- [A. Strömbergsson, On the limit distribution of Frobenius numbers (2011 preprint, published 2012)](<https://arxiv.org/pdf/1104.0108>) — Equation (1.1) for the shift, Corollary 2 and equations (1.19)–(1.24) on p. 5 for the first moment and strict lower bound.

**Research priority · high**

Determine which estimates for expanding regions remain uniform as the relative width of the averaging region shrinks.

Related questions · [2003-7](../2003/README.md#problem-2003-7)

number theory · asymptotic analysis · numerical semigroups · asymptotic statistics

[Back to 2003](#top)

## Problem 2003-6

**Multiplicity laws for frequent representations**

Extend Arnold’s maximal-orbit multiplicity law from finite unitary representations to orthogonal, quaternionic and infinite-group settings. Compare cumulative multiplicities for symmetric elliptic systems, including Laplacians on SO(3) and SU(2).

[Statement p. 163](../../book/arnolds-problems.pdf#page=178) · [JSON](2003-6.json)

**Book · partial**

Pages 164–165 report Arnold’s finite unitary theorem and numerical evidence for symmetric spectra. The other representation classes, infinite groups and general spectral comparison are posed as extensions.

**Literature · partial · 2026-12-29**

Arnold proves dimension-proportional multiplicities for maximal-orbit unitary representations of finite groups. Ramacher’s finite-group Weyl law gives the same proportions cumulatively for invariant elliptic operators on bounded Euclidean domains under his symbol, coercivity and boundary assumptions. The isotypic dimension carries a squared representation dimension. This does not settle orthogonal and quaternionic optimization, infinite groups including the SO(3) and SU(2) tests, or arbitrary symmetric elliptic systems.

- [V. I. Arnold, Frequent Representations, Moscow Math. J. 3:4 (2003)](<https://www.mathjournals.org/mmj/vol3-4-2003/abst3-4-2003.html>) — Opening abstract, dimension maximization and the finite unitary limit.
- [P. Ramacher, Reduced Weyl asymptotics for pseudodifferential operators on bounded domains I. The finite group case, arXiv preprint (2005)](<https://arxiv.org/pdf/math/0510261>) — Pages 1–3, hypotheses, counting function and Theorem 1.

**Research priority · medium**

Cumulative multiplicity and the dimension of an isotypic subspace differ by the dimension of the irreducible representation.

representation theory · spectral theory

[Back to 2003](#top)

## Problem 2003-7

**Near-maximal dimensions and Young diagram limits**

Count size-n Young diagrams of degree above the maximum minus C, also for growing C or a fixed relative loss. Seek analogues of the Vershik–Kerov statistics and Plancherel limit domains for other Coxeter groups and complex simple Lie algebras.

[Statement p. 165](../../book/arnolds-problems.pdf#page=180) · [JSON](2003-7.json)

**Book · partial**

Pages 166–167 give a dimension formula and report the Vershik–Kerov results and limit shape for type A. They leave the near-maximum counts and extensions to other groups as questions.

**Literature · partial · 2026-12-29**

Halasi, Hannusch and Nguyen bound the number of partitions with degree strictly between one quarter of the maximum and the maximum from below by the number of maximizers. Śniady gives asymptotic fluctuations for wreath products, including the hyperoctahedral groups of types B and C under Plancherel sampling. This does not supply an asymptotic count in a fixed additive or arbitrary relative window or a full set of Coxeter and Lie algebra analogues.

- [Z. Halasi, C. Hannusch and H. N. Nguyen, The largest character degrees of the symmetric and alternating groups, preprint (2014)](<https://arxiv.org/abs/1410.3055>) — Page 7, Proposition 8(1), lower bound for degrees in the interval (b₁/4, b₁).
- [P. Śniady, Gaussian fluctuations of representations of wreath products, preprint (2006, revised 2007)](<https://arxiv.org/abs/math/0601089>) — Abstract, Theorem 3.2 and Example 3.4 on the regular representation, taking G of order two.

**Research priority · medium**

Plancherel concentration weights a large dimension quadratically, whereas the requested statistic counts each diagram once.

Related questions · [2003-5](../2003/README.md#problem-2003-5)

representation theory · combinatorics

[Back to 2003](#top)

## Problem 2003-8

**Topological obstructions to elementary formulas**

Show that elliptic functions and integrals cannot be topologically equivalent to elementary functions, within a broader topological Galois theory.

[Statement p. 168](../../book/arnolds-problems.pdf#page=183) · [JSON](2003-8.json)

**Book · open**

Arnold explicitly calls the problem open on p. 168. He distinguishes the function and inverse-integral claims, sketches a possible argument for functions, and separates both from his result on dependence of periods on parameters (pp. 169–170).

**Literature · partial · 2026-12-29**

Khovanskii publishes a theorem attributed to Arnold’s December 2003 letter. A meromorphic function on a plane domain left-right topologically equivalent to an elliptic function is itself elliptic, hence nonelementary. The subsequent letter excerpt recalls an argument for inverse integrals with uncertainty about rigor. I could not verify a proof for the multivalued integrals or the enlarged class allowing arbitrary univalent functions.

- [A. G. Khovanskii, On solvability and unsolvability of equations in explicit form, Russian Math. Surveys 59 (2004), 661–736](<https://doi.org/10.1070/RM2004v059n04ABEH000759>) — §5.1.2, Theorem 5.4 and following discussion, pp. 704–705. The separate recollection about inverse functions follows the proof.

**Research priority · medium**

The meromorphic theorem uses the translation group of the source. The inverse integral has a different projection from its Riemann surface.

topology · Galois theory

[Back to 2003](#top)

## Problem 2003-9

**Classifying and sampling torus decompositions**

For SL(3,ℤ) matrices with distinct positive irrational eigenvalues, which torus decompositions of sails occur, with or without lattice markings? Determine face statistics as the matrix norm bound grows, and study equivalence, finiteness, algorithms and octant correlations for the associated operators and cubic fields.

[Statement p. 170](../../book/arnolds-problems.pdf#page=185) · [JSON](2003-9.json)

**Book · partial**

The statement discusses examples and numerical work of Karpenkov and identifies outstanding realization and equivalence questions.

**Literature · partial · 2026-12-29**

Karpenkov constructs explicit families of torus decompositions and tests equivalence of whole continued fractions via a commuting conjugate. His approximate face frequencies use an invariant measure. Arnold asks for sampling by bounded integral matrices. German and Tlyustangelov treat extra symmetries beyond field units. I found no complete realization test for marked quotients, bounded-matrix limiting law, classification or finiteness for a fixed field, or general account of correlations between octants.

- [O. N. Karpenkov, On tori triangulations associated with two-dimensional continued fractions of cubic irrationalities, arXiv (2009)](<https://arxiv.org/abs/0911.3025>) — Proposition 1.1 on equivalence and Propositions 3.1–3.3 on explicit families.
- [O. Karpenkov, On invariant Mobius measure and Gauss-Kuzmin face distribution, arXiv (2006)](<https://arxiv.org/abs/math/0610042>) — Abstract, invariant forms and numerical estimates for individual two-dimensional faces.
- [O. N. German and I. A. Tlyustangelov, Symmetries of a two-dimensional continued fraction, arXiv (2020)](<https://arxiv.org/abs/2007.02831>) — Abstract, Dirichlet symmetries and the criterion for a palindromic symmetry.

**Research priority · medium**

A bounded-matrix sample weights a sail according to how many operators represent it. Comparing it with an invariant-measure sample requires controlling that multiplicity.

Related questions · [2000-12](../2000/README.md#problem-2000-12) · [2002-14](../2002/README.md#problem-2002-14)

geometry of numbers · continued fractions

[Back to 2003](#top)

## Problem 2003-10

**Courant-type bounds for vector-valued eigenfunctions**

Extend Courant’s nodal theorem to elliptic systems and bundle sections by relating topology of zero sets, complements and normalized sections to spectral order.

[Statement p. 174](../../book/arnolds-problems.pdf#page=189) · [JSON](2003-10.json)

**Book · unclear**

The scalar nodal bound is recalled as motivation. The proposed reflection argument for pairs of eigenfunctions, winding bound on a circle and homotopy bounds for higher-rank sections are posed without conclusions.

**Literature · partial · 2026-12-29**

Akhiezer and Kazarnovskii give an exact mean count of joint zeros for n eigenfunctions in a common eigenspace on compact isotropy-irreducible homogeneous spaces. Buhovsky et al. prove bounds for persistent Betti numbers of zero sets and their complements for spectral subspaces of elliptic operators on bundles. Their counterexamples rule out several extensions with ordinary Betti numbers. The averaging and persistence versions answer different parts of the program.

- [D. Akhiezer and B. Kazarnovskii, On common zeros of eigenfunctions of the Laplace operator (2016 preprint, published 2017)](<https://arxiv.org/pdf/1605.07397>) — Introduction, p. 2, for the printed page and ID. Theorem 1.1 for the average count.
- [L. Buhovsky, J. Payette, I. Polterovich, L. Polterovich, E. Shelukhin and V. Stojisavljević, Coarse nodal count and topological persistence (2022 preprint, published 2024)](<https://arxiv.org/pdf/2206.06347>) — §1.1, p. 4, explicitly links the results to 2003-10. Theorem 1.2 and Proposition 1.11 distinguish persistent and ordinary counts.

**Research priority · high**

Separate generic, average and worst-case bounds. Investigate which assumptions on an analytic metric might give ordinary Betti-number bounds where smooth counterexamples obstruct them.

spectral theory · topology · spectral geometry

[Back to 2003](#top)

## Problem 2003-11

**Coulomb fields from eigenline curvature**

Study the curvature fields of normalized eigenvectors of Hermitian matrices, especially the singularity at a triple eigenvalue for order three, then higher orders and quaternionic Hermitian versions.

[Statement p. 175](../../book/arnolds-problems.pdf#page=190) · [JSON](2003-11.json)

**Book · partial**

Pages 175–176 give the inverse-square model for two levels and distinguish pairwise and triple collisions for three levels. The higher and quaternionic extensions are requested.

**Literature · partial · 2026-12-29**

The Berry curvature formula sums transitions with inverse squared energy gaps over the other eigenstates. It applies to simple Hermitian spectra of arbitrary size and locates possible divergences. Sadun and Segert compute second Chern numbers and analyze non-Abelian adiabatic curvature for half-odd-integer quadrupole systems. These examples do not classify the simultaneous singularities at triple and higher eigenvalue collisions or all hyper-Hermitian families.

- [D. Xiao, M.-C. Chang and Q. Niu, Berry phase effects on electronic properties, Reviews of Modern Physics 82 (2010), 1959–2007](<https://arxiv.org/pdf/0907.2021>) — Equations (1.13)–(1.14) and surrounding discussion, inverse squared gaps and degeneracies.
- [L. Sadun and J. Segert, Chern numbers for fermionic quadrupole systems, Journal of Physics A (1989)](<https://authors.library.caltech.edu/records/mx6xv-m7h37>) — Abstract, second Chern numbers, self-duality and spin dependence.

**Research priority · medium**

Separating the several small gaps near a triple eigenvalue is essential for comparing the curvature with an isolated monopole.

mathematical physics · differential geometry

[Back to 2003](#top)

## Problem 2003-12

**Cyclic orders on finite projective lines**

Characterize the permutations induced by PSL₂ over a prime field combinatorially, generalize the polyhedral models, and describe how the cyclic order on the remaining points changes with the distinguished pair.

[Statement p. 176](../../book/arnolds-problems.pdf#page=191) · [JSON](2003-12.json)

**Book · partial**

Arnold gives the affine stabilizer and describes geometry for p = 5 and 7, leaving the general characterization and change of cyclic order unresolved. The group order on p. 177 uses p²−1, while the ratio on p. 178 prints p²+1.

**Literature · partial · 2026-12-29**

Arnold describes the Kepler cube models for 5 and 7. For primes congruent to 1 modulo 4 the Paley two-graph gives a family of triples on the projective line preserved by PSL₂. The cited construction gives an invariant. It does not by itself establish that only the required permutations preserve it or give the change of cyclic order for arbitrary distinguished pairs.

- [V. I. Arnold, Topology and statistics of formulae of arithmetics, Russian Mathematical Surveys 58 (2003), 637–664](<https://doi.org/10.1070/RM2003v058n04ABEH000641>) — §§7–9, Kepler cubes and the heptagon surface.
- [F. C. Bussemaker, R. A. Mathon and J. J. Seidel, Tables of two-graphs, Eindhoven report 79-WSK-05 (1979)](<https://research.tue.nl/files/2498383/252951.pdf#page=23>) — P. 20, Paley two-graph on PG(1,q) and the two-transitive PSL(2,q) action.

**Research priority · medium**

The invariant must distinguish PSL₂ from larger permutation groups without singling out a point at infinity.

finite geometry · group actions

[Back to 2003](#top)
