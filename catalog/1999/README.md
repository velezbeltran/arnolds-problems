# 1999 · Arnold’s Problems

<a id="top"></a>

[All years](../README.md#all-entries) · [Source edition](../../book/README.md) · [Review guide](../../CONTRIBUTING.md#evidence-and-status)

[1999-1](#problem-1999-1) · [1999-2](#problem-1999-2) · [1999-3](#problem-1999-3) · [1999-4](#problem-1999-4) · [1999-5](#problem-1999-5) · [1999-6](#problem-1999-6) · [1999-7](#problem-1999-7) · [1999-8](#problem-1999-8) · [1999-9](#problem-1999-9) · [1999-10](#problem-1999-10) · [1999-11](#problem-1999-11) · [1999-12](#problem-1999-12) · [1999-13](#problem-1999-13) · [1999-14](#problem-1999-14) · [1999-15](#problem-1999-15) · [1999-16](#problem-1999-16) · [1999-17](#problem-1999-17)

## Problem 1999-1

**Adjacency of simple curve germs**

Determine all possible specializations among simple singularities of parametrized complex curves in arbitrary ambient dimensions.

[Statement p. 127](../../book/arnolds-problems.pdf#page=142) · [JSON](1999-1.json)

**Book · unclear**

The statement asks for the full adjacency list. The following paragraph specifies complex parametrizations and also suggests real analogues.

**Literature · partial · 2026-12-29**

Stevens classifies simple complex parametrizations in arbitrary embedding dimension and gives explicit adjacencies, including those among sporadic types. Section 4 expressly says the arrows are selective. The full relation even after restricting to one branch is not certified by this list. The paper distinguishes deformation of a parametrization from deformation of its image.

- [J. Stevens, Simple curve singularities, J. Singul. 12 (2015), 191–206](<https://journalofsing.org/volume12/stevens.pdf>) — §2.3, Theorem 3.1 and the opening of §4 with the adjacency diagrams.

**Research priority · medium**

Checking the missing arrows between one-branch types would separate classification of objects from classification of their degenerations.

singularity theory

[Back to 1999](#top)

## Problem 1999-2

**Semigroups and adjacencies of curves**

List value semigroups of simple curve singularities, test whether they classify the germs and identify exactly which pairs permit adjacency.

[Statement p. 128](../../book/arnolds-problems.pdf#page=143) · [JSON](1999-2.json)

**Book · unclear**

The three parts distinguish recognition by semigroups, obstructions to adjacency and realization by some pair of germs. No list is given.

**Literature · partial · 2026-12-29**

Stevens classifies simple complex curve parametrizations in arbitrary embedding dimension, giving semigroup descriptions for monomial examples and deformation relations. He distinguishes simplicity of parametrizations from simplicity under deformations of the image. This does not verify that the semigroup determines every type or decide all forbidden and realized pairs, especially beyond simple germs.

- [J. Stevens, Simple curve singularities, J. Singularities 12 (2015), 191–206](<https://doi.org/10.5427/jsing.2015.12n>) — §3, Theorem 3.1 and preceding semigroup notation. Abstract distinguishes the two notions of simplicity.

**Research priority · medium**

Comparing parametrized deformations with deformations of the image is essential before extracting an adjacency list.

Related questions · [1999-5](../1999/README.md#problem-1999-5)

singularity theory · commutative algebra

[Back to 1999](#top)

## Problem 1999-3

**Stable simplicity of curve germs**

Does simplicity for a parametrized curve germ in ℂᴺ coincide with stable simplicity among germs realizable in that dimension?

[Statement p. 128](../../book/arnolds-problems.pdf#page=143) · [JSON](1999-3.json)

**Book · unclear**

The introduction on p. 127 specifies maps from a single complex line germ. The question on p. 128 gives no equivalence proof.

**Literature · unclear · 2026-12-29**

Stevens proves stability of simplicity in Lemma 1.6, but his definition also tests nearby multigerms with varying numbers of branches. Example 1.3 and the adjoining discussion distinguish that condition from ordinary A-simplicity of a single parametrization. The classification of stably simple germs alone does not prove that every fixed-target A-simple monogerm belongs to it. I could not verify the equivalence in Arnold’s convention.

- [J. Stevens, Simple curve singularities, Journal of Singularities 12 (2015)](<https://doi.org/10.5427/jsing.2015.12n>) — Example 1.3, Definitions 1.4–1.5 and Lemma 1.6 distinguish the deformation conventions.
- [P. A. Kolgushkin and R. Sadykov, Simple singularities of multigerms of curves, preprint (2000)](<https://arxiv.org/abs/math/0012040>) — Abstract and introduction distinguish their stable classification from Arnold’s irreducible case.

**Research priority · medium**

Compare the fixed-target and stabilized lists with the same number of source branches throughout.

singularity theory

[Back to 1999](#top)

## Problem 1999-4

**Filtered Artin algebras of curve germs**

List the filtered Artin algebras of simple parametrized curves (ℂ,0) → (ℂᴺ,0). Does the algebra or its action on 𝔪¹/𝒜_f, where 𝒜_f is generated by the component germs, determine type or semigroup? Does the semigroup recover the algebra or filtration? See 1999-1 for the real variant.

[Statement p. 128](../../book/arnolds-problems.pdf#page=143) · [JSON](1999-4.json)

**Book · unclear**

The two parts ask what the algebra and its action determine and what the semigroup recovers. No implication is asserted. The real variant is mentioned in 1999-1.

**Literature · unclear · 2026-12-29**

Searching filtered Artin algebras, semigroups and simple parametrizations located Stevens’s classification with a different simplicity test allowing nearby multigerms. I did not find the requested filtered algebra list or criteria relating the operator action, singularity type and semigroup in either direction, for complex germs or the real variant.

- [J. Stevens, Simple curve singularities, arXiv preprint (2013)](<https://arxiv.org/abs/1306.4612>) — Abstract and introduction on the distinction between simple parametrizations and simplicity in a fixed space of multigerms.

**Research priority · medium**

Simple parametrizations with a shared semigroup would test whether the filtration distinguishes types invisible to the semigroup.

commutative algebra · singularity theory

[Back to 1999](#top)

## Problem 1999-5

**Resolution graphs and moduli of curves**

List resolution graphs for simple curve singularities, relate them to semigroup classification and test whether moduli arise exactly when the resolutions acquire moduli.

[Statement p. 128](../../book/arnolds-problems.pdf#page=143) · [JSON](1999-5.json)

**Book · unclear**

The two parts ask for resolution graphs and a test for moduli. No examples are worked out beyond the suggestion of marked points on a projective line.

**Literature · partial · 2026-12-29**

Cabral, Neto and Silva construct plane resolution graphs from the Puiseux data of the branches. Stevens classifies simple parametrizations using a deformation convention allowing larger ambient space, with semigroup notation for monomial examples. These provide a plane procedure and a list of inputs. I found no corresponding graph inventory in arbitrary ambient dimension, criterion for semigroup determination of the analytic type, or equivalence of curve and resolution moduli.

- [J. Cabral, O. Neto and P. C. Silva, On the Resolution Graph of a Plane Curve, preprint (2014)](<https://arxiv.org/abs/1409.3948>) — Introduction and §2, especially Theorem 2.1 on the change in Puiseux data under blowup.
- [J. Stevens, Simple curve singularities, preprint (2013)](<https://arxiv.org/abs/1306.4612>) — Introduction, notation preceding Theorem 3.1 and that theorem’s classification of parametrizations.

**Research priority · medium**

The positions of marked points on exceptional components can retain data lost in the incidence graph.

Related questions · [1999-2](../1999/README.md#problem-1999-2)

singularity theory · algebraic geometry

[Back to 1999](#top)

## Problem 1999-6

**Stabilization of curve singularity strata**

Count local components of a simpler stratum in a versal deformation and study stabilization of its complement as ambient dimension or initial singularity complexity increases.

[Statement p. 128](../../book/arnolds-problems.pdf#page=143) · [JSON](1999-6.json)

**Book · unclear**

Parts (a)–(c) distinguish local irreducible components from two limits for the complement. None receives an assessment in the statement.

**Literature · unclear · 2026-12-29**

Searches for versal curve strata and stabilization found Vassiliev’s cohomological stability theorem for polynomial embeddings of ℂ into ℂᵏ, k ≥ 3, as degree grows. Its excluded set is the full discriminant in a global polynomial family. I could not verify the local component count for a prescribed simpler stratum, stabilization in ambient dimension, or stabilization with increasing complexity of the starting germ.

- [V. A. Vassiliev, Cohomology of spaces of complex knots, preprint (2022)](<https://arxiv.org/pdf/2207.08247>) — Definition of the discriminant on p. 1 and Theorem 1, p. 2, for fixed target dimension and increasing degree.

**Research priority · medium**

A comparison between polynomial families and local versal bases would need to preserve the particular excluded stratum.

singularity theory · algebraic topology

[Back to 1999](#top)

## Problem 1999-7

**Moduli on constant-codimension strata**

Study smoothness and irreducibility of the constant orbit-codimension stratum for a curve germ and relate its dimension and semicontinuity to modality.

[Statement p. 129](../../book/arnolds-problems.pdf#page=144) · [JSON](1999-7.json)

**Book · unclear**

Parts (a)–(c) ask about the geometry, dimension and modality of a stratum defined by orbit codimension. The entry records no results.

**Literature · unclear · 2026-12-29**

I searched for constant orbit codimension, internal modality and semigroups of parametrized curves. Stevens classifies simple parametrizations and shows that (t⁴,t⁵) is simple as a parametrization while its defining function is unimodal. Thus results on the Milnor-number stratum of an equation require care here. I could not verify smoothness, irreducibility, a dimension formula, semicontinuity or equality with modality for the specified orbit stratum.

- [J. Stevens, Simple curve singularities, arXiv (2013)](<https://arxiv.org/abs/1306.4612>) — Example 1.3 and Theorem 3.1, comparison of equivalences and classification of simple parametrizations.

**Research priority · medium**

Comparing curves with the same value semigroup but different orbit dimensions would test how much information the semigroup supplies.

singularity theory

[Back to 1999](#top)

## Problem 1999-8

**Statistics of the Frobenius conductor**

For large primitive n-tuples of positive generators, find the typical conductor K and test whether Kⁿ⁻¹ is close to (n−1)! times the product of the generators.

[Statement p. 129](../../book/arnolds-problems.pdf#page=144) · [JSON](1999-8.json) · [p. 614 · M.B. Sevryuk](../../book/arnolds-problems.pdf#page=628)

**Book · unclear**

Sevryuk proves the two-generator conductor formula and existence for general primitive tuples, leaving the statistical conjecture for three or more generators unsettled.

**Literature · partial · 2026-12-29**

For triples, Fel reports that the normalized conductor has an asymptotic lower bound √3, contradicting the proposed coefficient √2. Marklof describes a full limiting distribution of normalized Frobenius numbers for primitive vectors sampled in expanding domains via simplex covering radii. The sampling convention matters. A limit over fixed expanding regions does not alone imply a result in every shrinking relative neighborhood, so the broader statistical question is recorded separately from the failed coefficient.

- [L. G. Fel, Arnold’s conjectures on weak asymptotics and statistics of numerical semigroups S(d₁,d₂,d₃), preprint (2005)](<https://arxiv.org/abs/math/0512637v1>) — Section 5.1, Conjecture 1 and equations (53)–(59). Reference [2] identifies pp. 129–130 of the English edition.
- [J. Marklof, The asymptotic distribution of Frobenius numbers, revised preprint (2010)](<https://arxiv.org/abs/0902.3557v2>) — Theorems 1 and 2 on normalized Frobenius numbers and simplex covering radii. The introduction specifies the positive-coefficient convention.
- [A. Strömbergsson, On the limit distribution of Frobenius numbers, preprint (2011)](<https://arxiv.org/abs/1104.0108v1>) — Equation (1.1), Theorem 1 and the discussion of moments following (1.20), including Ustinov’s dimension-three result.

**Research priority · high**

Compare the sampling regimes and the conductor versus Frobenius conventions before interpreting numerical averages. The adjacent problems address the density of representable integers.

Related questions · [1981-26](../1981/README.md#problem-1981-26) · [1999-9](../1999/README.md#problem-1999-9) · [1999-10](../1999/README.md#problem-1999-10)

number theory · numerical semigroups

[Back to 1999](#top)

## Problem 1999-9

**Proportion represented below the conductor**

For n ≥ 3 large generators with gcd one, does the proportion of integers represented below the conductor tend to 1/n with overwhelming probability?

[Statement p. 129](../../book/arnolds-problems.pdf#page=144) · [JSON](1999-9.json) · [p. 616 · Unsigned](../../book/arnolds-problems.pdf#page=630)

**Book · unclear**

Sevryuk’s joint comment on 1999-8 proves the two-generator symmetry and half-density used as motivation for the higher-dimensional conjecture.

**Literature · unclear · 2026-12-29**

Fel claims a refutation for three generators. The weighted ratio of totals in (65)–(66) and a probability statement for typical tuples require separate justification. In addition, the strict inequalities in (71) alone would yield only weak inequalities after passage to a limit. Section 6.3 supplies a stronger claimed lower bound in (97). Its averaging assumptions need independent verification before counting a resolution.

- [L. G. Fel, Arnold’s conjectures on weak asymptotics and statistics of numerical semigroups S(d₁,d₂,d₃), preprint (2005)](<https://arxiv.org/abs/math/0512637v1>) — Section 5.2, Conjecture 2, equations (64)–(72), and §6.3, equations (94)–(97). Reference [2] identifies pp. 129–130 of the English edition.

**Research priority · high**

Compare unweighted sampling of tuples with sampling weighted by the conductor. The limiting argument has a concrete point where a uniform estimate is needed.

Related questions · [1999-8](../1999/README.md#problem-1999-8)

number theory · numerical semigroups

[Back to 1999](#top)

## Problem 1999-10

**Local density below the Frobenius conductor**

For a typical large primitive n-tuple with conductor K, does the density of representable integers near N below K follow (N/K)ⁿ⁻¹?

[Statement p. 130](../../book/arnolds-problems.pdf#page=145) · [JSON](1999-10.json) · [p. 616 · V.I. Arnold](../../book/arnolds-problems.pdf#page=630)

**Book · unclear**

Arnold specifies an average of atomic measures over primitive tuples in expanding domains after scaling each sum by the conductor and states a conjectural limit.

**Literature · unclear · 2026-12-29**

The printed commentary on p. 616 averages atomic measures of conductor-scaled sums over primitive generators in expanding domains. Fel relates the conjectured profile to the claimed disproof of the 1/m fraction for triples. Applying that argument here requires matching the averaging scheme and justifying passage from the averaged profile to the fraction in 1999-9. These steps have not been verified.

- [L. G. Fel, Arnold’s conjectures on weak asymptotics and statistics of numerical semigroups S(d₁,d₂,d₃), preprint (2005)](<https://arxiv.org/abs/math/0512637v1>) — Sections 5.2–5.3. Conjecture 3 and equations (73)–(74) relate the profile to 1999-9. Reference [2] identifies pp. 129–130 of the English edition.

**Research priority · medium**

Averaging raw atomic masses weights large conductors more heavily than averaging represented fractions. This matters when comparing with 1999-9.

Related questions · [1999-8](../1999/README.md#problem-1999-8) · [1999-11](../1999/README.md#problem-1999-11)

number theory · numerical semigroups

[Back to 1999](#top)

## Problem 1999-11

**Density with representation multiplicities**

Find the typical density of sums counting every nonnegative representation, including above the conductor, and compare it with the density counting each sum once.

[Statement p. 130](../../book/arnolds-problems.pdf#page=145) · [JSON](1999-11.json) · [p. 616 · Unsigned](../../book/arnolds-problems.pdf#page=630)

**Book · unclear**

Arnold’s joint comment on 1999-10 formulates the multiplicity-weighted version by counting each representation in the averaged measure.

**Literature · partial · 2026-12-29**

For fixed relatively prime positive generators, Woods records Schur’s quasipolynomial formula for the number of representations of N. Every constituent has leading term Nⁿ⁻¹/((n − 1)!∏ aᵢ). This includes large N above the conductor. It gives no uniform error for growing generators at conductor scale. I could not verify the proposed averaged measure or its comparison below the conductor with distinct sums in dimension at least three.

- [K. Woods, The generalized Frobenius problem via restricted partition functions, preprint (2020, revised version)](<https://arxiv.org/pdf/2011.00600>) — Proposition 6, p. 3, leading term for fixed generators and attribution to Schur.
- [V. I. Arnold, joint comment on 1999-10 and 1999-11, Arnold’s Problems (2004)](<https://doi.org/10.1007/b138219>) — Page 616, primitive generators in a dilated domain and normalization by K(a).

**Research priority · medium**

The fixed-generator quasipolynomial identifies what must be controlled uniformly before averaging over generators.

Related questions · [1999-10](../1999/README.md#problem-1999-10)

number theory · numerical semigroups

[Back to 1999](#top)

## Problem 1999-12

**Complexifying integers through braids**

What complex analogues of ℤ arise from the full and pure braid groups on two strands? Arnold suggests ℤ and ℤ² as alternatives.

[Statement p. 130](../../book/arnolds-problems.pdf#page=145) · [JSON](1999-12.json) · [p. 616 · Unsigned](../../book/arnolds-problems.pdf#page=630)

**Book · unclear**

Arnold conjectures ℤ or ℤ². The comments on 1998-10 and 1998-14 suggest holomorphic loops and an analogy with self-maps of Lie groups without deciding the two braid cases.

**Literature · unclear · 2026-12-29**

Arnold’s discussion of complexifying two-strand braids suggests polynomial pairs without a common zero and different conditions at infinity. Bergeron, Filom and Nariman record π₁ = ℤ for based degree-d rational maps and a cyclic group of order 2d for unbased maps. I found no identification of these particular boundary choices with both braid constructions or a derivation of the proposed ℤ² alternative.

- [V. I. Arnold, Polymathematics: Is Mathematics a Single Science or a Set of Arts? (2000), reprinted in Arnold: Swimming Against the Tide, ed. B. Khesin and S. Tabachnikov (2014)](<https://www.essra.org.cn/upload/202008/132419392399818989.pdf?id=30497965-27792991.scm#page=61>) — Pp. 43–44 on colored and ordinary braids and the leading terms of pairs of polynomials.
- [M. Bergeron, K. Filom and S. Nariman, Topological aspects of the dynamical moduli space of rational maps, preprint (2019, revised 2021)](<https://arxiv.org/abs/1908.10792>) — Proposition 2.4 comparing based and unbased rational maps.

**Research priority · medium**

The conditions at infinity affect the fundamental group of the proposed polynomial mapping space.

Related questions · [1998-10](../1998/README.md#problem-1998-10) · [1998-14](../1998/README.md#problem-1998-14)

braid groups · algebraic topology

[Back to 1999](#top)

## Problem 1999-13

**Coxeter numbers and oscillatory integrals**

Construct oscillatory integral theories for F₄, G₂, H₃, H₄ and I₂(p), seeking an analogue of β = 1/2 − 1/N for Coxeter number N and the singularity index defined by decay uniform under small deformations.

[Statement p. 130](../../book/arnolds-problems.pdf#page=145) · [JSON](1999-13.json)

**Book · unclear**

The formula β = 1/2 − 1/N is stated for simple and boundary singularities. The five requested families are presented as extensions to be constructed.

**Literature · unclear · 2026-12-29**

Arnold’s stationary-phase paper gives the Coxeter-number formula for ADE. Searches for deformation-uniform oscillatory estimates, folded diagrams and H₃, H₄ or dihedral singularities located reflection-group correspondences in contact geometry but no verified phase construction with the stated uniform bound for the requested list.

- [V. I. Arnold, Remarks on the stationary phase method and Coxeter numbers, Russian Mathematical Surveys 28(5) (1973), 19–48](<https://www.mathnet.ru/eng/rm4950>) — Theorem 3.1.9, discussion of Coxeter numbers and calculation on pp. 43–44 for the known families.

**Research priority · medium**

Matching one numerical exponent does not identify a natural phase family or control its small deformations.

asymptotic analysis · reflection groups

[Back to 1999](#top)

## Problem 1999-14

**Birth of a figure-eight tacnodal line**

Explain the figure eight seen by A. Ortiz-Rodríguez when an initially convex graph in a smooth one-parameter family first develops a hyperbolic region. The inflections of asymptotic curves trace a curve tangent to the parabolic boundary at two points.

[Statement p. 131](../../book/arnolds-problems.pdf#page=146) · [JSON](1999-14.json)

**Book · unclear**

The statement describes Ortiz-Rodríguez’s computer experiment and requests a rigorous explanation of the two tangencies and crossing.

**Literature · solved · published · 2026-12-29**

Uribe-Vargas explicitly identifies Arnold’s question and proves that a generic hyperbolic disk birth gives a flecnodal figure eight with two tangencies to the parabolic boundary. Theorem 5.2 assumes a Morse transition with a unique asymptotic direction in general position. This explains the observed pattern without asserting universality for degenerate families. Kabata already records the result in 2017 and credits Aicardi with the observation, while Uribe-Vargas cites Ortiz’s experiment. The 2020 preprint mentions a thesis and a 2002 precursor without dating this specific proof. It appeared in a journal in 2025.

- [R. Uribe-Vargas, Evolving Surfaces and Evolving Implicit Differential Equations Via Contact Geometry and Singularities, J. Dynamical Control Systems 31 (2025), article 22](<https://doi.org/10.1007/s10883-024-09697-x>) — Publication of the transition classification. Detailed locators refer to the preprint.
- [R. Uribe-Vargas, Evolving Surfaces and Evolving Implicit Differential Equations Via Contact Geometry and Singularities, arXiv preprint (2020)](<https://arxiv.org/pdf/2008.00967>) — Fig. 2 and p. 7, explicit statement of Arnold’s question and history. Theorem 5.2 and §7, A₃ transition.
- [Y. Kabata, Recognition of plane-to-plane map-germs and its application to projective differential geometry, Hokkaido University dissertation (2017)](<https://eprints.lib.hokudai.ac.jp/repo/huscap/all/65334/Yutaro_Kabata.pdf>) — Remark 6.4, figure eight and tangencies at the two cusps of Gauss.

**Research priority · medium**

The space-time Whitney umbrella explains the crossing as a stable feature of the transition.

differential geometry · bifurcation theory

[Back to 1999](#top)

## Problem 1999-15

**Strassen multiplication and division algebras**

How does Strassen’s seven-product multiplication of two-by-two matrices relate to the real, complex and quaternionic algebras?

[Statement p. 131](../../book/arnolds-problems.pdf#page=146) · [JSON](1999-15.json) · [p. 617 · Unsigned](../../book/arnolds-problems.pdf#page=631)

**Book · unclear**

The pointer on p. 617 identifies other discussions of the real, complex and quaternionic analogy but gives no derivation of the seven-product formula.

**Literature · partial · 2026-12-29**

Lysikov identifies the split quaternion algebra with the two-by-two matrix algebra of bilinear rank seven. Over ℝ the division algebra ℍ instead has rank eight, while over ℂ the quaternion algebra splits. This gives an algebraic interpretation of the distinction, leaving the broader proposed analogy without a unique formulation.

- [V. Lysikov, On bilinear algorithms for multiplication in quaternion algebras, preprint (2012)](<https://arxiv.org/pdf/1206.5501>) — Definition 2 and following discussion of the split case, then Theorem 1 for the nonsplit case.

**Research priority · medium**

Comparing split and division algebras isolates which multiplication counts can survive a change of scalar field.

Related questions · [1988-24](../1988/README.md#problem-1988-24) · [1997-9](../1997/README.md#problem-1997-9) · [1998-15](../1998/README.md#problem-1998-15) · [1998-16](../1998/README.md#problem-1998-16)

linear algebra · algorithms

[Back to 1999](#top)

## Problem 1999-16

**Straightening arrangements of plane curves**

Which arrangements of plane lines deformed into smooth curves with at most one transverse crossing per pair can be straightened, and at what size do obstructions first appear?

[Statement p. 132](../../book/arnolds-problems.pdf#page=147) · [JSON](1999-16.json)

**Book · unclear**

The question allows disjoint pairs and gives neither a criterion nor a minimal obstruction.

**Literature · partial · 2026-12-29**

Jungeblut gives a three-curve obstruction for this affine convention. Two curves cross and a third misses both. His §3.1 also quotes a nine-curve threshold, but the cited eight-curve stretchability result is projective and cannot exclude the affine example in his Remark 3.7. The thesis formulates combinatorial stretchability and its complexity. I did not verify a full geometric classification for the printed class.

- [P. Jungeblut, Capturing the Computational Complexity of Geometric Problems by the First-Order Theory of the Reals, KIT dissertation (2024)](<https://publikationen.bibliothek.kit.edu/1000170385/152789605>) — §3.1, Theorem 3.2 and §3.3, Remark 3.7 and Figure 3.4, three pseudolines
- [J. E. Goodman and R. Pollack, Proof of Grünbaum’s conjecture on the stretchability of certain arrangements of pseudolines, Journal of Combinatorial Theory A (1980)](<https://doi.org/10.1016/0097-3165(80)90038-2>) — Abstract, eight pseudolines in the projective plane

**Research priority · medium**

Distinguishing disjoint pairs from pairs meeting at infinity changes which small examples obstruct straightening.

discrete geometry · topology

[Back to 1999](#top)

## Problem 1999-17

**Anticircles, astroids and ellipse offsets**

Can an ellipse offset be an astroid, what higher-dimensional counterparts of the anticircle and astroid exist, and what dual curve arises by shifting ellipse tangents along normals?

[Statement p. 132](../../book/arnolds-problems.pdf#page=147) · [JSON](1999-17.json) · [p. 617 · F. Aicardi](../../book/arnolds-problems.pdf#page=631)

**Book · partial**

Kazarian and Uribe rule out projective and affine astroids among ellipse offsets, and Aicardi describes higher-dimensional duals and a cusp-free shifted-tangent curve.

**Literature · partial · 2026-12-29**

The literature supports the negative answer to Question 1. Krasauskas and Peternell describe nonzero offsets of a noncircular ellipse as nonrational octics, whereas the standard astroid has a rational parametrization via the circle. This is consistent with the English correction of the Russian edition. I did not independently verify the higher-dimensional duals in Question 2 or a full analysis of the shifted-tangent dual in Question 3.

- [R. Krasauskas and M. Peternell, Rational offset surfaces and their modeling applications, Nonlinear Computational Geometry, IMA Volumes 151 (2009), 109–136](<https://www.geometrie.tuwien.ac.at/geom/ig/peternell/Krasauskas_Peternell.pdf>) — Introduction, ellipse example giving degree eight and nonrationality of the offset.
- [J. Cufí and A. Reventós, A lower bound for the isoperimetric deficit, arXiv preprint (2016)](<https://arxiv.org/pdf/1605.06254>) — §4, p. 6, astroid parametrization and support function preceding Proposition 4.1.

**Research priority · medium**

The evolute, the offsets and the dual of translated tangents arise from distinct operations on the same ellipse.

projective geometry · differential geometry

[Back to 1999](#top)
