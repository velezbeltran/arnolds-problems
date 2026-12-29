# 1975 · Arnold’s Problems

<a id="top"></a>

[All years](../README.md#all-entries) · [Source edition](../../book/README.md) · [Review guide](../../CONTRIBUTING.md#evidence-and-status)

[1975-1](#problem-1975-1) · [1975-2](#problem-1975-2) · [1975-3](#problem-1975-3) · [1975-4](#problem-1975-4) · [1975-5](#problem-1975-5) · [1975-6](#problem-1975-6) · [1975-7](#problem-1975-7) · [1975-8](#problem-1975-8) · [1975-9](#problem-1975-9) · [1975-10](#problem-1975-10) · [1975-11](#problem-1975-11) · [1975-12](#problem-1975-12) · [1975-13](#problem-1975-13) · [1975-14](#problem-1975-14) · [1975-15](#problem-1975-15) · [1975-16](#problem-1975-16) · [1975-17](#problem-1975-17) · [1975-18](#problem-1975-18) · [1975-19](#problem-1975-19) · [1975-20](#problem-1975-20) · [1975-21](#problem-1975-21) · [1975-22](#problem-1975-22) · [1975-23](#problem-1975-23) · [1975-24](#problem-1975-24) · [1975-25](#problem-1975-25) · [1975-26](#problem-1975-26) · [1975-27](#problem-1975-27) · [1975-28](#problem-1975-28) · [1975-29](#problem-1975-29) · [1975-30](#problem-1975-30)

## Problem 1975-1

**Discrete invariants from Newton polyhedra**

For a generic singularity, recover signature, modality, singularity index, integral monodromy, variation, Bernstein polynomial and sectional Milnor numbers from its Newton polyhedron.

[Statement p. 21](../../book/arnolds-problems.pdf#page=36) · [JSON](1975-1.json)

**Book · unclear**

The statement proposes dependence on the Newton polyhedron for generic singularities and lists invariants to compute. It supplies no recovery formulas.

**Literature · partial · 2026-12-29**

Brzostowski, Krasiński and Oleksik compute the gradient Łojasiewicz exponent of a Newton-nondegenerate isolated surface singularity in three complex variables from its Newton diagram. Their formula uses intercepts of the nonexceptional faces, with the exceptional case handled separately. This adds an example to the program of recovering discrete invariants. It leaves Arnold’s specific list, including integral monodromy and Bernstein polynomials, outside this review.

- [S. Brzostowski, T. Krasiński and G. Oleksik, The Łojasiewicz exponent of nondegenerate surface singularities, Canadian Mathematical Bulletin, DOI 10.4153/S0008439523000528 (online 2023)](<https://arxiv.org/abs/2010.06071v1>) — §1 identifies 1975-1. Theorem 1, its comments and Corollary 1 describe the formula and its hypotheses.

**Research priority · medium**

For a computational test, compare the face formula on small examples with the corresponding gradient inequalities. Higher-dimensional generalizations require attention to exceptional faces.

singularity theory

[Back to 1975](#top)

## Problem 1975-2

**Reconstructing Newton data**

Can one recover the Newton polyhedron and face terms of a nondegenerate germ vanishing to order at least three, and the weights in the quasihomogeneous case?

[Statement p. 21](../../book/arnolds-problems.pdf#page=36) · [JSON](1975-2.json)

**Book · unclear**

The statement asks separately about the diagram, quasihomogeneous exponents and face terms. It gives no reconstruction rule.

**Literature · partial · 2026-12-29**

For plane germs admitting a normalized nondegenerate representative, branch characteristic exponents and intersection numbers recover the normalized Newton polygon up to exchanging variables. For a given weighted homogeneous complex polynomial of order at least three with an isolated singularity, the normalized weights are unique. Neither result recovers arbitrary face coefficients or a higher-dimensional diagram independently of coordinates.

- [J. Böhm, M. S. Marais and G. Pfister, Classification of Complex Singularities with Non-Degenerate Newton Boundary, preprint (2020)](<https://arxiv.org/pdf/2010.10185>) — Remark 3.29, p. 13, uniqueness under normalization.
- [S. Brzostowski and T. Krasiński, Isolated homogeneous and semi-homogeneous hypersurface singularities, XXXVII Conference on Analytic and Algebraic Geometry, Łódź (2016)](<https://dspace.uni.lodz.pl/bitstream/handle/11089/16405/Spodzieja%20i%20in._Materia%C5%82y%20na%20XXXVII%20Konferencj%C4%99.pdf?isAllowed=y&sequence=1>) — §2, Proposition 1, pp. 12–13, uniqueness of weights for the specified representative.

**Research priority · medium**

One must distinguish the diagram in chosen coordinates from an invariant of the right-equivalence class.

singularity theory

[Back to 1975](#top)

## Problem 1975-3

**Reducing a degenerate Newton polyhedron**

Can a weighted coordinate change shrink the Newton polyhedron of a degenerate quasihomogeneous function, and does every finite-Milnor-number germ admit a stably Newton-nondegenerate representative?

[Statement p. 21](../../book/arnolds-problems.pdf#page=36) · [JSON](1975-3.json)

**Book · unclear**

The statement identifies a restricted question about weighted changes. The note on 1976-8 gives the provenance of the broader stable equivalence question without a verdict on either part.

**Literature · partial · 2026-12-29**

McLean and Smith’s 2026 preprint disproves the general stable nondegeneracy claim, also stated as 1976-8. Its construction adds higher-degree terms to a homogeneous polynomial. This does not answer the separate question about shrinking the Newton polyhedron of a degenerate quasihomogeneous function by a quasihomogeneous coordinate change.

- [M. McLean and I. Smith, Isolated Hypersurface Singularities May Be Stably Degenerate, preprint (2026)](<https://arxiv.org/abs/2607.03497v1>) — Theorem 1.1 and the following sentence identify both 1975-3 and 1976-8. Definitions 2.4–2.8 and §7 give the scope and proof. Pages 1–2 describe the form of the example.
- [J. Stevens, Conjectures on Stably Newton Degenerate Singularities, Arnold Mathematical Journal (2021), DOI 10.1007/s40598-021-00178-8](<https://arxiv.org/abs/1406.0328v3>) — Introduction, pp. 1–2, identifies both entries. Example 3.8 and Conjecture 3.9 describe proposed examples.

**Research priority · medium**

The restricted question asks what weighted coordinate changes can do before any stabilization. Small weight systems give a tractable test case.

Related questions · [1976-8](../1976/README.md#problem-1976-8)

singularity theory

[Back to 1975](#top)

## Problem 1975-4

**Upper bases for Newton normal forms**

Can a Newton-nondegenerate germ be put in normal form using a suitable upper basis, possibly one valid for all higher terms with the same principal part?

[Statement p. 21](../../book/arnolds-problems.pdf#page=36) · [JSON](1975-4.json)

**Book · unclear**

The two questions distinguish an individual normal form from a basis uniform in the higher terms. Only the implication between them is supplied.

**Literature · partial · 2026-12-29**

For convenient complex plane germs with nondegenerate Newton boundary, Böhm, Marais and Pfister use the above-boundary monomials of a regular basis of the principal part for the normal form. The choice therefore works across higher terms in this setting. I did not verify the same statement for arbitrary dimension and diagram.

- [J. Böhm, M. S. Marais and G. Pfister, Classification of Complex Singularities with Non-Degenerate Newton Boundary, arXiv manuscript, 2020](<https://arxiv.org/abs/2010.10185>) — Proposition 3.19, citing Boubakri et al., Corollary 4.6. Compare Theorem 3.20 for the larger family.

**Research priority · medium**

Uniformity in higher terms would allow the basis to be computed once for each principal part.

singularity theory

[Back to 1975](#top)

## Problem 1975-5

**Equivalent quasihomogeneous patterns**

Does affine equivalence of weight-one exponent configurations extend to higher-weight configurations after reindexing and carry one upper basis to the other?

[Statement p. 21](../../book/arnolds-problems.pdf#page=36) · [JSON](1975-5.json)

**Book · unclear**

The proposed correspondence allows a nonmonotone change of the excess weight. Neither this extension nor transport of upper bases is established there.

**Literature · unclear · 2026-12-29**

Searching for affine equivalence of quasihomogeneous patterns and upper bases led to Hertling and Kurbel’s combinatorial criteria for a prescribed support to admit an isolated singularity. These do not compare positive exponent sets of weight 1 + β across a reindexing or identify the two upper bases.

- [C. Hertling and R. Kurbel, On the classification of quasihomogeneous singularities, preprint version 2 (2016)](<https://arxiv.org/pdf/1009.0763v2>) — Theorem 2.2, support and weight conditions for isolated singularities.

**Research priority · medium**

Separate the lattice-point correspondence from compatibility with the Jacobian ideals.

singularity theory · combinatorics

[Back to 1975](#top)

## Problem 1975-6

**Linearity of the μ-constant stratum**

For Newton-nondegenerate functions, is the constant-Milnor-number locus in a standard versal deformation linearly generated by weakly upper monomials, and is it smooth in general?

[Statement p. 21](../../book/arnolds-problems.pdf#page=36) · [JSON](1975-6.json) · [p. 309 · A.M. Gabrielov](../../book/arnolds-problems.pdf#page=323)

**Book · partial**

Gabrielov cites work on homogeneous functions, while Gusein-Zade’s linked comment on 1973-7 records the failure of smoothness in general.

**Literature · partial · 2026-12-29**

Luengo’s example defeats smoothness in general. Stevens explains that the singular μ*-constant locus computed there is an irreducible component of the μ-constant stratum. He also reports a Newton-nondegenerate stabilization, which would obstruct linearity in that class. The displayed stabilized expression in Example 3.4 omits the original x⁹ term. I could not confirm the precise nondegenerate representative from that display, so the restricted verdict remains provisional.

- [I. Luengo, The μ-constant stratum is not smooth, Invent. Math. 90 (1987), 139–152](<https://doi.org/10.1007/BF01389034>) — Counterexample, with the μ* qualification discussed by Stevens.
- [J. Stevens, Conjectures on Stably Newton Degenerate Singularities, Arnold Math. J. 7 (2021), 441–465](<https://doi.org/10.1007/s40598-021-00178-8>) — Example 3.4, pp. 454–455, and reference [27] on the component assertion.

**Research priority · medium**

Checking the stabilization in the earlier V-filtration calculation would clarify whether the same example answers both questions.

Related questions · [1973-7](../1973/README.md#problem-1973-7) · [1976-16](../1976/README.md#problem-1976-16)

singularity theory

[Back to 1975](#top)

## Problem 1975-7

**Topological type across μ-constant strata**

Can topologically equivalent complex singularities lie on different constant-Milnor-number strata?

[Statement p. 21](../../book/arnolds-problems.pdf#page=36) · [JSON](1975-7.json) · [p. 310 · V.A. Vassiliev](../../book/arnolds-problems.pdf#page=324)

**Book · solved**

Vassiliev describes two distinct strata of complex three-variable germs interchanged by conjugation, giving topologically equivalent examples.

**Literature · solved · indirect · 2026-12-29**

Yes. Vassiliev attributes to the 1991 matroid construction a pair of distinct constant-μ components exchanged by complex conjugation, giving topologically equivalent germs in three variables. Theorem 2 explicitly asserts absence of real representatives. The stronger statement about distinct conjugate components comes from the author’s retrospective account.

- [V. A. Vassiliev and V. V. Serganova, On the number of real and complex moduli of singularities of smooth functions and matroid realizations, Mathematical Notes 49 (1991), 15–20](<https://doi.org/10.1007/BF01137056>) — §1, Theorem 2 and the ensuing matroid construction.
- [V. A. Vassiliev, comment on 1975-7, Arnold’s Problems, English edition (2004)](<https://doi.org/10.1007/b138219>) — Page 310 explicitly identifies the two strata and the homeomorphism.

**Research priority · low**

The example separates topological equivalence from deformability at fixed Milnor number. The real structure of the matroid realization space is central to that distinction.

singularity theory · topology

[Back to 1975](#top)

## Problem 1975-8

**Variation of the singularity index**

Does the singularity index satisfy a semicontinuity property under deformation?

[Statement p. 22](../../book/arnolds-problems.pdf#page=37) · [JSON](1975-8.json) · [p. 310 · S.V. Chmutov](../../book/arnolds-problems.pdf#page=324)

**Book · solved**

Chmutov credits Varchenko with semicontinuity for the complex singularity index, distinguished from the real oscillatory setting of 1972-5.

**Literature · solved · published · 2026-12-29**

Steenbrink proves lower semicontinuity of the complex index, the least spectral number plus one, for arbitrary deformations of isolated hypersurface singularities. The book credits Varchenko, whose 1983 note assumes a sufficiently degenerate critical point. Steenbrink distinguishes those earlier cases from the general theorem. Real oscillatory decay is a separate question.

- [A. N. Varchenko, Semicontinuity of the complex singularity index, Funct. Anal. Appl. 17 (1983), 307–309](<https://www.mathnet.ru/eng/faa1581>) — Theorem 1 and its corollary, on sufficiently degenerate critical points and the low-dimensional cases.
- [J. H. M. Steenbrink, Semicontinuity of the singularity spectrum, Invent. Math. 79 (1985), 557–565](<https://webhomes.maths.ed.ac.uk/~v1ranick/papers/steenbrink1.pdf>) — Theorem 2.11 and the immediately following comparison with Varchenko.

**Research priority · low**

The complex invariant gives a deformation bound even where real oscillatory estimates require further hypotheses.

Related questions · [1979-3](../1979/README.md#problem-1979-3) · [1980-11](../1980/README.md#problem-1980-11)

singularity theory

[Back to 1975](#top)

## Problem 1975-9

**Counting μ-constant strata**

Is the number of strata at Milnor number 32 a power of two, and what pattern governs these counts as the Milnor number varies?

[Statement p. 22](../../book/arnolds-problems.pdf#page=37) · [JSON](1975-9.json) · [p. 310 · V.I. Arnold](../../book/arnolds-problems.pdf#page=324)

**Book · unclear**

Arnold reports no result known to him on the count at 32 or the pattern in the earlier counts.

**Literature · unclear · 2026-12-29**

Arnold’s classification tabulates stable μ-equivalence classes only through 16. Searches for counts of μ-constant strata at Milnor number 32 and extensions of that classification did not verify s(32) or a rule for the sequence. Counts of individual normal forms need not count these classes.

- [V. I. Arnold, Local normal forms of functions, Inventiones Mathematicae 35 (1976), 87–109](<https://webhomes.maths.ed.ac.uk/~v1ranick/papers/arnold15.pdf>) — Opening table of the number ν of stable μ-equivalence classes.

**Research priority · medium**

Checking a proposed enumeration against the printed table through μ = 16 would test how it treats moduli.

singularity theory · combinatorics

[Back to 1975](#top)

## Problem 1975-10

**Finiteness of quasihomogeneous patterns**

For fixed dimension, are there finitely many combinatorial or affine types of convex hulls of weight-one monomial exponents?

[Statement p. 22](../../book/arnolds-problems.pdf#page=37) · [JSON](1975-10.json)

**Book · unclear**

The entry asks about two equivalence relations on exponent hulls and supplies no result or separate commentary.

**Literature · disproved · indirect · 2026-12-29**

For the printed condition on exponents alone, Veselov and Shevchenko’s knapsack examples have 2s vertices with s unbounded. Zolotykh also describes the slack coordinate z = c − ax − by. Its graph gives the same hull up to affine equivalence in the weight-one plane with weights (a/c, b/c, 1/c). Thus already three variables give infinitely many combinatorial and affine types. This application uses no isolated-singularity hypothesis. The survey reports an earlier deposited manuscript, whose date I did not independently verify.

- [N. Yu. Zolotykh, On the number of vertices in integer linear programming problems, survey preprint (2006)](<https://arxiv.org/pdf/math/0611356>) — Page 3, slack variable for knapsacks, and p. 7, Theorem 5 [VS], sharp examples with 2s vertices. The reference [VS] identifies S. I. Veselov and V. N. Shevchenko’s VINITI manuscript 450–79.

**Research priority · low**

The distinction between arbitrary positive weights and weights admitting specific singularities matters for finiteness.

singularity theory · convex geometry

[Back to 1975](#top)

## Problem 1975-11

**Real and complex bifurcation complements**

Are complex function bifurcation complements aspherical, and are the connected components of their real counterparts contractible?

[Statement p. 22](../../book/arnolds-problems.pdf#page=37) · [JSON](1975-11.json)

**Book · unclear**

Arnold conjectures a negative answer and recalls Thom’s different expectation. Neither is presented as a theorem for both questions.

**Literature · partial · 2026-12-29**

Looijenga proves asphericity for simple complex function singularities, taking the bifurcation variety to mean failure to have the full set of distinct critical values. Knörrer’s complete intersection in 1972-14 does not settle the single-function question. The search also checked Vassiliev’s preprint on real parabolic discriminants, which counts candidate components for a different exceptional set. I could not verify general complex asphericity or real chamber contractibility.

- [E. Looijenga, The complement of the bifurcation variety of a simple singularity, Inventiones Mathematicae 23 (1974), 105–116](<https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0023/PPN356556735_0023.pdf#page=112>) — Introduction, p. 105, definition of Bif and K(π,1) conclusion for the simple case.
- [V. A. Vassiliev, Complements of discriminants of real parabolic function singularities, preprint (2022)](<https://arxiv.org/abs/2208.10929>) — Abstract and introduction on the scope of the component enumeration.

**Research priority · medium**

The critical-value covering explains why simple complex cases are accessible. A real chamber count alone cannot detect higher homotopy.

singularity theory · algebraic topology

[Back to 1975](#top)

## Problem 1975-12

**Fully real morsifications**

Can every real function germ of Milnor number μ be perturbed to produce μ real Morse critical points?

[Statement p. 22](../../book/arnolds-problems.pdf#page=37) · [JSON](1975-12.json) · [p. 311 · S.M. Gusein-Zade](../../book/arnolds-problems.pdf#page=325)

**Book · partial**

Gusein-Zade and A’Campo obtain real morsifications for plane germs whose zero curve has no conjugate pairs of nonreal branches.

**Literature · partial · 2026-12-29**

Portilla Cuadrado’s 2026 preprint claims real morsifications for all reduced real plane curve germs, including conjugate nonreal branches excluded from the book’s result. It requires all critical points to be real and Morse, with the saddles at level zero. The theorem does not cover general functions of three or more variables.

- [P. Portilla Cuadrado, Real morsifications via the trace map, arXiv preprint (2026)](<https://arxiv.org/pdf/2608.07212>) — Definition preceding Theorem A and Theorem A, p. 1.

**Research priority · medium**

The plane argument exploits branches of the normalization. Higher-dimensional singularities lack that curve decomposition.

singularity theory · real algebraic geometry

[Back to 1975](#top)

## Problem 1975-13

**Fewest critical values in a morsification**

When a critical point of multiplicity μ splits into μ Morse points, is the least number of distinct critical values one more than the dimension or corank?

[Statement p. 22](../../book/arnolds-problems.pdf#page=37) · [JSON](1975-13.json) · [p. 311 · S.V. Chmutov](../../book/arnolds-problems.pdf#page=325)

**Book · partial**

Chmutov reports that two critical values force simplicity and discusses a separate polynomial version solved in two variables.

**Literature · partial · 2026-12-29**

Looijenga credits A’Campo with two-value morsifications for the plane germs underlying the simple singularities, including D₄. This gives fewer than the conjectured three values already in corank two. It does not supply the requested minimum for general germs.

- [E. Looijenga, The discriminant of a real simple singularity, Compositio Math. 37 (1978), 51–62](<https://www.numdam.org/item/CM_1978__37_1_51_0.pdf>) — §1.5, pp. 54–55, two-value morsification after dropping the suspension variable.

**Research priority · medium**

The two-value cases suggest sorting collisions by singularity type before seeking a bound by corank.

singularity theory · Morse theory

[Back to 1975](#top)

## Problem 1975-14

**Topological invariance of corank**

Does topological equivalence of function singularities preserve the dimension of the Hessian kernel?

[Statement p. 22](../../book/arnolds-problems.pdf#page=37) · [JSON](1975-14.json) · [p. 311 · Unsigned](../../book/arnolds-problems.pdf#page=325)

**Book · unclear**

The linked comment by Vassiliev on 1972-32 reports no results known to him.

**Literature · partial · 2026-12-29**

For reduced holomorphic germs, Fernandes, Jelonek and Sampaio give a positive answer for ambient bi-Lipschitz maps at singular points in all dimensions and for ambient homeomorphisms in three variables. Sampaio also proves topological invariance modulo two at critical points and constancy in continuous families with fixed positive finite Milnor number. These preprint results leave the general topological question beyond three variables unsettled in this review.

- [A. Fernandes, Z. Jelonek and J. E. Sampaio, Proof of the metric Arnold’s corank problem, preprint (2025)](<https://arxiv.org/abs/2509.03447v2>) — Problem 1.1 on p. 2 gives the book and comment pages. Theorems 3.1 and 4.4 cover the metric case and three variables.
- [J. E. Sampaio, On the Arnold corank, the Zariski multiplicity, and the tangent Milnor fiber problems, preprint (2026)](<https://arxiv.org/abs/2610.19357v1>) — Theorems 4.1, 4.3 and 4.5 establish parity, the three-variable case and constancy in families.

**Research priority · high**

For four variables, identify which distinct coranks of the same parity survive the known topological restrictions. This narrows the search to particular pairs of singularities.

Related questions · [1972-32](../1972/README.md#problem-1972-32)

singularity theory · topology

[Back to 1975](#top)

## Problem 1975-15

**Absorbing and splitting Morse points**

Which singularities can absorb or shed an A₁ point, and why do chains through successive codimensions connect every μ-constant stratum to A₁?

[Statement p. 22](../../book/arnolds-problems.pdf#page=37) · [JSON](1975-15.json) · [p. 311 · S.M. Gusein-Zade](../../book/arnolds-problems.pdf#page=325)

**Book · partial**

Gusein-Zade gives sufficient conditions for splitting off a Morse point in two variables.

**Literature · partial · 2026-12-29**

Splitting off one Morse point corresponds to a drop of one in the Milnor number at the remaining singularity. Gusein-Zade’s result, reported by Brzostowski and Krasiński, gives this drop for irreducible plane curves. For every X₉ germ the minimum positive drop is two, so a single Morse point cannot split off. The homogeneous plane curve calculations give further first drops. These results do not classify all possible absorptions and splittings or establish chains through every codimension. A list of attainable Milnor numbers alone gives no such chain.

- [A. Bodin, Jump of Milnor numbers, Bulletin of the Brazilian Mathematical Society 38 (2007), 389–396](<https://arxiv.org/abs/math/0502052v2>) — §1, pp. 1–2, identifies Arnold’s unit-jump question. Theorem 2 treats irreducible Newton-nondegenerate plane curves and the following discussion cites Gusein-Zade’s unrestricted irreducible case.
- [S. Brzostowski and T. Krasiński, The jump of the Milnor number in the X₉ singularity class, Central European Journal of Mathematics 12 (2014), 429–435](<https://arxiv.org/abs/1301.1168v1>) — §1 defines the least positive drop and reports Gusein-Zade’s irreducible plane curve result. Theorem 5 treats every X₉ germ. Proposition 3 and Corollary 2 compare special and generic members of W₁,₀.
- [S. Brzostowski, T. Krasiński and J. Walewska, Milnor numbers in deformations of homogeneous singularities, Bulletin des Sciences Mathématiques 168 (2021), 102973](<https://arxiv.org/abs/1404.7704v2>) — §1, pp. 1–3, relates the deformation sequences to 1975-15 and 1982-12. Theorem 1 restricts the deformations to Newton-nondegenerate ones. Theorems 3–4 treat the first drop without that restriction.

Related questions · [1982-12](../1982/README.md#problem-1982-12)

singularity theory

[Back to 1975](#top)

## Problem 1975-16

**Cancellation of isolated singularities**

Does equivalence of the direct sums f⊕g and f⊕h imply equivalence of g and h for isolated singularities?

[Statement p. 22](../../book/arnolds-problems.pdf#page=37) · [JSON](1975-16.json)

**Book · unclear**

The cancellation question on p. 22 does not specify the equivalence relation or supply an argument.

**Literature · partial · 2026-12-29**

For analytic right equivalence over the reals or complexes, uniqueness in the splitting lemma covers cancellation of a nondegenerate quadratic summand when the remaining germs have order at least three. Searches for Thom–Sebastiani cancellation and uniqueness of direct sums did not verify cancellation for an arbitrary isolated common summand.

- [G.-M. Greuel and G. Pfister, The Splitting Lemma in any Characteristic, preprint (2025)](<https://arxiv.org/pdf/2507.17078>) — Theorem 2.4, uniqueness of the residual analytic germ up to right equivalence.

**Research priority · medium**

The first case beyond the splitting lemma has a common summand with a degenerate Hessian.

singularity theory

[Back to 1975](#top)

## Problem 1975-17

**Defining a series of singularities**

Give an intrinsic criterion for singularities to belong to a common series.

[Statement p. 22](../../book/arnolds-problems.pdf#page=37) · [JSON](1975-17.json) · [p. 312 · V.V. Goryunov](../../book/arnolds-problems.pdf#page=326) · [p. 312 · S.M. Gusein-Zade](../../book/arnolds-problems.pdf#page=326)

**Book · partial**

Goryunov and Gusein-Zade describe Siersma’s approach via limits with nonisolated singularities.

**Literature · partial · 2026-12-29**

Pellikaan gives a jet-based definition of a stem and characterizes complex analytic stems by an irreducible critical curve with transverse A₁ type off the origin. This characterizes possible limits in that setting but does not identify all germs in a common series.

- [R. Pellikaan, On hypersurface singularities which are stems, Compositio Mathematica 71 (1989), 229–240](<https://www.numdam.org/article/CM_1989__71_2_229_0.pdf>) — §1, examples, limitation of the definition and Theorem 1.1

**Research priority · medium**

The intrinsic test for a stem separates classifying limits from classifying their finite perturbations.

singularity theory

[Back to 1975](#top)

## Problem 1975-18

**Splittings of simple singularities**

Classify all ways a simple singularity can decompose.

[Statement p. 22](../../book/arnolds-problems.pdf#page=37) · [JSON](1975-18.json) · [p. 313 · V.A. Vassiliev](../../book/arnolds-problems.pdf#page=327)

**Book · solved**

Vassiliev credits Lyashko’s 1976 classification of decompositions of simple function singularities.

**Literature · solved · indirect · 2026-12-29**

Chislenko explicitly credits Lyashko with the complex classification via Dynkin diagrams and supplies a real analogue using R-diagrams, with tables for small multiplicities. The 1976 bound refers to the complex function-germ question identified by Vassiliev. The attribution was checked through Chislenko and the original publication record.

- [O. V. Lyashko, Decomposition of simple singularities of functions, Functional Analysis and Its Applications 10 (1976), 122–128](<https://www.mathnet.ru/eng/faa2149>) — Original article, Russian pp. 49–56, classified result identified in Chislenko’s opening paragraph.
- [Yu. S. Chislenko, Распадения простых особенностей вещественных функций, Funktsional. Anal. i Prilozhen. 22:4 (1988), 52–67](<https://www.mathnet.ru/eng/faa1151>) — p. 52, attribution to [12] and description of Theorem 1 for real functions.

**Research priority · low**

Diagram criteria separate the complex classification from additional real constraints.

singularity theory

[Back to 1975](#top)

## Problem 1975-19

**Stable cohomology of bifurcation complements**

Compute stable cohomology rings of function bifurcation complements for fixed variable count and in the limit of increasing dimension.

[Statement p. 23](../../book/arnolds-problems.pdf#page=38) · [JSON](1975-19.json) · [p. 313 · V.A. Vassiliev](../../book/arnolds-problems.pdf#page=327)

**Book · partial**

Vassiliev reports stabilization and degreewise finite generation but says the full rings had not been computed.

**Literature · partial · 2026-12-29**

Nekrasov constructs a simplicial resolution and proves stabilization of the cohomology groups as μ grows in the one-variable Aμ series. This leaves the multiplicative structure and the requested general n and increasing-n computations unverified. Results for the discriminant of zeros concern a different excluded set.

- [N. A. Nekrasov, On the cohomology of the complement of the bifurcation diagram of the singularity Aμ, Funct. Anal. Appl. 27 (1993), 245–250](<https://www.mathnet.ru/eng/faa724>) — Russian abstract, stabilization theorem for increasing μ.

**Research priority · unranked**

Low-degree cup products in the one-variable series provide a test beyond additive stabilization.

Related questions · [1975-24](../1975/README.md#problem-1975-24) · [1976-28](../1976/README.md#problem-1976-28) · [1980-15](../1980/README.md#problem-1980-15) · [1985-7](../1985/README.md#problem-1985-7) · [1985-22](../1985/README.md#problem-1985-22) · [1998-8](../1998/README.md#problem-1998-8)

singularity theory · algebraic topology

[Back to 1975](#top)

## Problem 1975-20

**Simple map singularities and ADE**

Classify simple singularities of maps between manifolds of given dimensions and identify the role of the ADE classification.

[Statement p. 23](../../book/arnolds-problems.pdf#page=38) · [JSON](1975-20.json) · [p. 313 · V.I. Arnold](../../book/arnolds-problems.pdf#page=327) · [p. 314 · V.V. Goryunov](../../book/arnolds-problems.pdf#page=328)

**Book · partial**

Arnold and Goryunov report classifications for curves and maps from higher to lower dimension, with only selected cases covered in the opposite direction.

**Literature · partial · 2026-12-29**

Goryunov classifies simple projecting germs onto spaces of the same or smaller dimension. Stevens classifies complex curve parametrisations in all embedding dimensions and obtains ADE for plane curves when neighbours are taken in the versal deformation. The paper distinguishes this from simplicity in a fixed multigerm space. The remaining gap in these sources is the general case of a higher-dimensional target with source dimension greater than one.

- [V. V. Goryunov, Simple projecting maps, Siberian Math. J. (1984)](<https://doi.org/10.1007/BF00969508>) — Abstract, classification for target dimension at most the source dimension.
- [J. Stevens, Simple curve singularities, J. Singularities 12 (2015), 191–206, preprint (2013)](<https://arxiv.org/pdf/1306.4612>) — Linked preprint, abstract, Theorem 3.1 and §4, lists of parametrisations.

**Research priority · unranked**

The change from fixed multigerms to neighbours in a versal deformation can alter which curves qualify as simple.

Related questions · [1973-16](../1973/README.md#problem-1973-16)

singularity theory

[Back to 1975](#top)

## Problem 1975-21

**Numerical invariants from Newton diagrams**

Express numerical invariants of generic singularities, including signature and the genus of a one-dimensional Milnor fiber, through the Newton diagram.

[Statement p. 23](../../book/arnolds-problems.pdf#page=38) · [JSON](1975-21.json) · [p. 315 · Unsigned](../../book/arnolds-problems.pdf#page=329)

**Book · solved**

The editors consider the numerical problem solved in principle using Khovanskii’s methods relating formulas and geometry.

**Literature · partial · 2026-12-29**

Both named examples admit formulas in the convenient Newton-nondegenerate complex case. For a plane curve, combine the diagram formulas for the Milnor number μ and branch count r in the Cassou-Noguès–Płoski preprint with the topology of the Milnor fiber to get genus (μ − r + 1)/2. For an isolated surface in three variables, Kerner and Némethi recover the signature from volumes and lattice points, including the correction from size-two Jordan blocks at eigenvalue one. The Łojasiewicz formula adds another numerical invariant. This review verifies these cases without extending the book’s general assessment to every numerical invariant or dimension.

- [P. Cassou-Noguès and A. Płoski, Invariants of plane curve singularities and Newton diagrams, arXiv preprint (2012)](<https://arxiv.org/abs/1207.1600v1>) — Proposition 4.8 and Corollary 5.9 give the branch count and Milnor number for convenient nondegenerate complex plane curves. Theorem 6.4 compares equisingularity types.
- [P. Portilla Cuadrado and N. Salter, Vanishing cycles, plane curve singularities and framed mapping class groups, Geometry &amp; Topology 25 (2021), 3179–3228](<https://arxiv.org/abs/2004.01208v2>) — §2.1, p. 6, identifies the first Betti number of the connected orientable Milnor fiber with μ and its boundary components with the branches.
- [D. Kerner and A. Némethi, The Milnor fibre signature is not semi-continuous, Contemporary Mathematics 538 (2011), 369–376](<https://arxiv.org/abs/0907.5252v3>) — §§2.1–2.2, pp. 2–3, give the Newton volume formula and the lattice counts determining the three inertia indices. Example 2.1 evaluates the signature.
- [S. Brzostowski, T. Krasiński and G. Oleksik, The Łojasiewicz exponent of non-degenerate surface singularities, Canadian Mathematical Bulletin, DOI 10.4153/S0008439523000528 (online 2023)](<https://arxiv.org/abs/2010.06071v1>) — The introduction links 1968-2 and 1975-21 to 1975-1 and distinguishes analytic from topological invariance. Theorem 1 and comment (i) compute the gradient exponent in three variables.

singularity theory

[Back to 1975](#top)

## Problem 1975-22

**Stabilizing by quadratic variables**

Determine how adding squares of extra variables changes the main invariants of a singularity.

[Statement p. 23](../../book/arnolds-problems.pdf#page=38) · [JSON](1975-22.json) · [p. 315 · Unsigned](../../book/arnolds-problems.pdf#page=329)

**Book · partial**

The editors regard stabilization as largely understood through the structure of double branched coverings.

**Literature · partial · 2026-12-29**

For isolated complex hypersurface singularities the Sebastiani–Thom product gives the vanishing lattice and monodromy of a sum in separate variables. A square contributes a rank-one factor with monodromy −1, preserving the Milnor number and reversing the monodromy sign at each suspension. The problem leaves the full list of invariants unspecified.

- [L. Brillon, R. Ramazashvili, V. Schechtman and A. Varchenko, Vanishing Cycles and Cartan Eigenvectors, Arnold Mathematical Journal (2017)](<https://armj.math.stonybrook.edu/pdf-Springer-final/017-0065.pdf>) — PDF p. 7 on stabilization and monodromy, §4 on the Sebastiani–Thom product.

**Research priority · medium**

The parity change in the intersection pairing matters even when the lattice rank stays fixed.

singularity theory

[Back to 1975](#top)

## Problem 1975-23

**Real forms of complex singularities**

Compare real and complex modalities and stratifications, identify real M-singularities and decide which complex stratifications arise by complexification.

[Statement p. 23](../../book/arnolds-problems.pdf#page=38) · [JSON](1975-23.json) · [p. 316 · V.I. Arnold](../../book/arnolds-problems.pdf#page=330)

**Book · partial**

Arnold cites Vinberg’s example separating real and complex modality for algebraic group actions and leaves questions about M-singularities unresolved.

**Literature · partial · 2026-12-29**

Böhm, Marais and Steenpaß determine the real right-equivalence classes and matching normal-form parameters for rational input in the corank-two unimodal case. This distinguishes real forms in a restricted class. I found no general comparison of modalities, criterion for M-singularities or test for complexification of whole stratifications.

- [J. Böhm, M. S. Marais and A. Steenpaß, The Classification of Real Singularities Using Singular. Part III: Unimodal Singularities of Corank 2, preprint (2015)](<https://arxiv.org/abs/1512.09028>) — Abstract, input conditions and enumeration of real representatives.

**Research priority · medium**

Comparing real representatives within one complex type is a first step toward understanding which strata survive over the reals.

Related questions · [1979-6](../1979/README.md#problem-1979-6)

singularity theory · real algebraic geometry

[Back to 1975](#top)

## Problem 1975-24

**Strata of fixed orbit codimension**

Are fixed-codimension strata smooth, can they become irreducible in larger complex versal deformations, and does cohomology of their complements stabilize?

[Statement p. 23](../../book/arnolds-problems.pdf#page=38) · [JSON](1975-24.json) · [p. 316 · V.A. Vassiliev](../../book/arnolds-problems.pdf#page=330)

**Book · partial**

Vassiliev reports failure of smoothness, irreducibility in suitable larger deformations and cohomological stabilization for invariant closed semialgebraic jet conditions.

**Literature · partial · 2026-12-29**

Vassiliev’s stable irreducibility theorem gives a sufficiently deep deformation in the holomorphic function setting for a fixed finite-multiplicity singularity. This addresses the second question there. It does not extend all three conclusions to arbitrary group actions, caustics and wave fronts, or identify stabilization for complements of arbitrary nonclosed strata.

- [V.A. Vassiliev, Stable cohomologies of complements to discriminant manifolds of singularities of holomorphic functions, Russian Mathematical Surveys 42:2 (1987), 307–308](<https://www.mathnet.ru/eng/rm2458>) — §6, theorem on stable irreducibility in versal bases.

**Research priority · medium**

The distinction between removing a stratum and removing its closure affects which jet-space stability theorems apply.

Related questions · [1973-7](../1973/README.md#problem-1973-7) · [1975-19](../1975/README.md#problem-1975-19) · [1976-28](../1976/README.md#problem-1976-28) · [1980-15](../1980/README.md#problem-1980-15) · [1985-7](../1985/README.md#problem-1985-7) · [1985-22](../1985/README.md#problem-1985-22)

singularity theory · group actions

[Back to 1975](#top)

## Problem 1975-25

**Caustics in Zeldovich’s pancake model**

Study Lagrangian singularities of evolving cosmological caustics, including effects of gravity, particle fusion and nonpotential flows.

[Statement p. 23](../../book/arnolds-problems.pdf#page=38) · [JSON](1975-25.json) · [p. 317 · V.I. Arnold](../../book/arnolds-problems.pdf#page=331)

**Book · partial**

Arnold regards the basic caustic analysis as largely complete and reports limited results on the additional physical effects.

**Literature · partial · 2026-12-29**

Feldbrugge and collaborators derive caustic conditions using deformation eigenvalues and eigenvectors, allow vorticity and dissipation, and treat the three-dimensional Zel’dovich approximation. This does not establish a classification for a self-gravitating flow with particle fusion.

- [J. Feldbrugge et al., Caustic Skeleton &amp; Cosmic Web, JCAP 05 (2018), 027](<https://doi.org/10.1088/1475-7516/2018/05/027>) — Abstract, general Lagrangian fluids and the three-dimensional approximation.

**Research priority · unranked**

Caustic formation and the physical merger of streams impose different conditions on a model of gravitational collapse.

Related questions · [1981-14](../1981/README.md#problem-1981-14)

singularity theory · cosmology

[Back to 1975](#top)

## Problem 1975-26

**Versal deformations of structured matrices**

Find normal forms, bifurcation diagrams and cohomology rings for deformations of matrix classes such as symmetric and unitary matrices.

[Statement p. 23](../../book/arnolds-problems.pdf#page=38) · [JSON](1975-26.json) · [p. 318 · V.I. Arnold](../../book/arnolds-problems.pdf#page=332)

**Book · partial**

Arnold reports work on the spectral sequence for Hermitian eigenvalue multiplicity strata and rings of curvature forms.

**Literature · partial · 2026-12-29**

For Hermitian matrices with simple spectrum the integral ring is generated by eigenline Chern classes modulo positive-degree symmetric polynomials. This addresses the complement of one multiplicity discriminant. It leaves the requested collection of versal normal forms, diagrams and rings for other matrix classes unaccounted for.

- [V. A. Vassiliev, Spaces of Hermitian operators with simple spectra and their finite-order cohomology, arXiv version (2014)](<https://arxiv.org/pdf/1407.7238>) — Proposition 1, equation (3), p. 3.

**Research priority · medium**

For unitary spectra, eigenvalues on a circle lack the natural linear ordering used for Hermitian eigenlines.

linear algebra · bifurcation theory

[Back to 1975](#top)

## Problem 1975-27

**Uniform asymptotics near caustics**

Bound oscillatory integrals uniformly near caustics, find maximal unavoidable singularity indices by parameter count and extend the estimates to saddle-point integrals.

[Statement p. 24](../../book/arnolds-problems.pdf#page=39) · [JSON](1975-27.json) · [p. 320 · V.I. Arnold](../../book/arnolds-problems.pdf#page=334) · [p. 320 · V.N. Karpushkin](../../book/arnolds-problems.pdf#page=334)

**Book · partial**

Arnold credits Varchenko and Karpushkin with progress on oscillatory integrals and Vassiliev and Baryshnikov with saddle-point results.

**Literature · partial · 2026-12-29**

Greenblatt gives estimates uniform under linear perturbations, including nearly sharp decay for nondegenerate Newton data in a restricted range. These estimates do not determine the largest unavoidable index for every parameter count or provide a general saddle-point extension.

- [M. Greenblatt, Oscillatory integrals and weighted gradient flows, arXiv manuscript, 2024](<https://arxiv.org/abs/2403.12751>) — Theorem 1.1 and §2, application to Newton-nondegenerate phases with index below 1/2.

**Research priority · medium**

Uniformity in linear perturbations controls Fourier decay but leaves more general unfoldings to analyze.

Related questions · [1972-5](../1972/README.md#problem-1972-5) · [1976-22](../1976/README.md#problem-1976-22)

harmonic analysis · singularity theory

[Back to 1975](#top)

## Problem 1975-28

**Singularities of envelopes**

Use Lagrangian and Legendrian maps to analyze envelopes of generic families of submanifolds.

[Statement p. 24](../../book/arnolds-problems.pdf#page=39) · [JSON](1975-28.json) · [p. 320 · V.I. Arnold](../../book/arnolds-problems.pdf#page=334)

**Book · unclear**

Arnold lists twelve sources on envelopes and wave fronts. These pointers alone leave the breadth of the classification unclear.

**Literature · partial · 2026-12-29**

Reeve and Zakalyukin classify local envelopes of chords for a generic curve and surface in three-space. In both transverse propagation settings away from the original submanifolds they obtain A₂, A₃ and A₄ caustics. Arbitrary dimensions and general families of submanifolds lie outside that classification.

- [G. M. Reeve and V. M. Zakalyukin, Propagations from a space curve in three space with indicatrix a surface, Journal of Singularities 6 (2012)](<https://doi.org/10.5427/jsing.2012.6k>) — Theorems 1.4 and 1.6 on transverse chord envelopes.

**Research priority · medium**

The chord model isolates the effect of transversality on the list of wave-front singularities.

singularity theory · symplectic geometry

[Back to 1975](#top)

## Problem 1975-29

**Singularities in variational families**

Describe singularities of solutions to generic variational problems, including families with a prescribed or arbitrary finite number of parameters.

[Statement p. 24](../../book/arnolds-problems.pdf#page=39) · [JSON](1975-29.json) · [p. 321 · A.A. Agrachev, V.I. Arnold, A.A. Davydov](../../book/arnolds-problems.pdf#page=335)

**Book · partial**

Agrachev, Arnold and Davydov report a classification for three-dimensional contact distributions and partial results for four-dimensional quasi-contact distributions.

**Literature · partial · 2026-12-29**

Agrachev, Chakir and Gauthier classify generic singularities of the exponential map for contact sub-Riemannian metrics in dimension three and distinguish seven symbols for germs of semi-conjugate loci in their classification. These constrained length problems leave the general variational setting and arbitrary finite-parameter families untreated.

- [A. A. Agrachev, El-H. Chakir El-A. and J. P. Gauthier, Sub-Riemannian metrics on ℝ³, Canadian Math. Soc. Conf. Proc. 25 (1998)](<https://people.sissa.it/~agrachev/agrachev_files/sub-Riem_in_R3.pdf>) — Pages 29–32, Figure 1.1 and §3.5, classification of semi-conjugate loci.

**Research priority · medium**

The three-dimensional contact classification offers a starting point for studying changes of the cut locus in one-parameter families.

Related questions · [1981-21](../1981/README.md#problem-1981-21)

calculus of variations · singularity theory

[Back to 1975](#top)

## Problem 1975-30

**Singularities of implicit equations**

Analyze singularities in implicit ordinary and partial differential equations.

[Statement p. 24](../../book/arnolds-problems.pdf#page=39) · [JSON](1975-30.json) · [p. 326 · V.I. Arnold](../../book/arnolds-problems.pdf#page=340)

**Book · partial**

Arnold describes Davydov’s substantial solution for ordinary equations and more limited progress for partial differential equations.

**Literature · partial · 2026-12-29**

Davydov and coauthors classify generic local families of phase curves of implicit first-order planar ODE systems up to smooth orbital equivalence. Their extra case beyond vector fields and scalar implicit equations involves a Whitney umbrella in the space of directions. This scope leaves the PDE part and higher-dimensional systems untreated.

- [A. A. Davydov, G. Ishikawa, S. Izumiya and W.-Z. Sun, Generic singularities of implicit systems of first order differential equations on the plane, preprint (2003)](<https://arxiv.org/abs/math/0302134>) — Abstract, scope of the local classification and the additional singularity.

**Research priority · medium**

The planar classification provides models against which one can compare the characteristic directions of implicit first-order PDEs.

differential equations · singularity theory

[Back to 1975](#top)
