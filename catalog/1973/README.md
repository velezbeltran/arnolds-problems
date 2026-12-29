# 1973 · Arnold’s Problems

<a id="top"></a>

[All years](../README.md#all-entries) · [Source edition](../../book/README.md) · [Review guide](../../CONTRIBUTING.md#evidence-and-status)

[1973-1](#problem-1973-1) · [1973-2](#problem-1973-2) · [1973-3](#problem-1973-3) · [1973-4](#problem-1973-4) · [1973-5](#problem-1973-5) · [1973-6](#problem-1973-6) · [1973-7](#problem-1973-7) · [1973-8](#problem-1973-8) · [1973-9](#problem-1973-9) · [1973-10](#problem-1973-10) · [1973-11](#problem-1973-11) · [1973-12](#problem-1973-12) · [1973-13](#problem-1973-13) · [1973-14](#problem-1973-14) · [1973-15](#problem-1973-15) · [1973-16](#problem-1973-16) · [1973-17](#problem-1973-17) · [1973-18](#problem-1973-18) · [1973-19](#problem-1973-19) · [1973-20](#problem-1973-20) · [1973-21](#problem-1973-21) · [1973-22](#problem-1973-22) · [1973-23](#problem-1973-23) · [1973-24](#problem-1973-24) · [1973-25](#problem-1973-25) · [1973-26](#problem-1973-26) · [1973-27](#problem-1973-27) · [1973-28](#problem-1973-28)

## Problem 1973-1

**Singularities in differential games**

Characterize generic singularities arising in differential games.

[Statement p. 15](../../book/arnolds-problems.pdf#page=30) · [JSON](1973-1.json)

**Book · unclear**

The statement asks for typical singularities without specifying a class of games or reporting a classification.

**Literature · unclear · 2026-12-29**

A search for singular surfaces and generic value-function singularities in differential games found examples of dispersal, universal and equivocal surfaces. The pursuit-evasion literature surveyed by Von Moll describes particular games. I found no genericity theorem specifying which types persist under perturbations of game data.

- [A. L. Von Moll, Skirmish-Level Tactics via Game-Theoretic Analysis, dissertation (2022)](<https://avonmoll.github.io/files/dissertation.pdf>) — Discussion of singular surfaces, especially references [88], [159–161] and [233].

**Research priority · medium**

A useful first case is persistence of a dispersal surface under small perturbations of a planar pursuit game.

singularity theory · game theory

[Back to 1973](#top)

## Problem 1973-2

**Typical convex hull singularities**

Determine which singularities occur generically on convex hulls.

[Statement p. 15](../../book/arnolds-problems.pdf#page=30) · [JSON](1973-2.json) · [p. 294 · Unsigned](../../book/arnolds-problems.pdf#page=308)

**Book · partial**

Sedykh’s linked discussion of 1972-12 classifies generic convex hull singularities in three-space and describes moduli in higher dimensions.

**Literature · partial · 2026-12-29**

Bogaevsky describes the boundary germs up to diffeomorphism for generic compact smooth hypersurfaces in affine four-space, adding two isolated persistent singularities to the lower-dimensional list. This leaves other codimensions and higher dimensions outside the classification.

- [I. A. Bogaevsky, Singularities of convex hulls of smooth hypersurfaces, preprint (2003)](<https://arxiv.org/abs/math/0302173>) — Abstract, classification in ambient dimension four.

**Research priority · medium**

The appearance of isolated types in four dimensions gives a test for how classifications change with ambient dimension.

Related questions · [1972-12](../1972/README.md#problem-1972-12) · [1981-28](../1981/README.md#problem-1981-28)

convex geometry · singularity theory

[Back to 1973](#top)

## Problem 1973-3

**Singularity theory in economics**

S. Smale and J. Debreux (as printed) ask for applications of singularity theory to economic models.

[Statement p. 16](../../book/arnolds-problems.pdf#page=31) · [JSON](1973-3.json) · [p. 294 · V.M. Zakalyukin](../../book/arnolds-problems.pdf#page=308)

**Book · solved**

Zakalyukin reports an application of Lagrangian and Legendrian maps to Ekeland’s disaggregation problem in market models, with very degenerate cases excluded.

**Literature · solved · indirect · 2026-12-29**

A concrete application suffices for this program. Chiappori and Ekeland formulate consumer aggregation via local decompositions of a differential form with positive coefficients and concave potentials. Zakalyukin reports a Lagrangian and Legendrian treatment in the volume, pp. 294–295. Ekeland and Nirenberg give criteria for generic forms in the convex formulation. This does not assert that all degenerate forms are covered or date the first economic application.

- [P.-A. Chiappori and I. Ekeland, A Convex Darboux Theorem, Annali della Scuola Normale Superiore di Pisa 25 (1997), 287–297](<https://www.numdam.org/item/ASNSP_1997_4_25_1-2_287_0.pdf>) — Opening discussion of the economic constraints on the decomposition.
- [V. M. Zakalyukin, Concave Darboux theorem, C. R. Acad. Sci. Paris I 327 (1998), 633–638](<https://doi.org/10.1016/S0764-4442(99)80092-5>) — Application attributed by the author in the comment on 1973-3, pp. 294–295.
- [I. Ekeland and L. Nirenberg, A Convex Darboux Theorem, Methods and Applications of Analysis 9 (2002), 329–344](<https://intlpress.com/api/bgcloud-front/resource/pdf/volume/1806623584179167234-1806623584179167234-dc115fa251efca1c5e7270a50a3490c0.pdf>) — Abstract, §1 Problem 1 and examples, reference [5].

**Research priority · low**

The economic model restricts the signs and curvature of the functions in the local normal form.

singularity theory · mathematical economics

[Back to 1973](#top)

## Problem 1973-4

**Undecidability of qualitative dynamics**

Prove algorithmic undecidability results for equilibrium stability and limit cycle problems.

[Statement p. 16](../../book/arnolds-problems.pdf#page=31) · [JSON](1973-4.json) · [p. 295 · Unsigned](../../book/arnolds-problems.pdf#page=309)

**Book · unclear**

The references include algebraic unsolvability of stability. The note does not establish algorithmic undecidability for both tasks.

**Literature · partial · 2026-12-29**

Korda’s 2026 preprint claims undecidability of Lyapunov stability at zero for rational homogeneous polynomial vector fields even for some fixed dimension and odd degree. This goes beyond the algebraic obstruction cited on p. 295. Searches for undecidable limit cycle problems also returned maximal-interval results for polynomial ODEs, which do not establish the cycle claim.

- [M. Korda, Lyapunov stability of polynomial vector fields is undecidable, arXiv preprint (2026)](<https://arxiv.org/pdf/2609.22058>) — Abstract and §6, fixed dimension and degree for Lyapunov stability.

**Research priority · medium**

A decision problem for cycles requires specifying the coefficient representation and whether one asks for existence or a count.

Related questions · [1976-31](../1976/README.md#problem-1976-31) · [1994-37](../1994/README.md#problem-1994-37)

dynamical systems · computability

[Back to 1973](#top)

## Problem 1973-5

**Implicit differential equations**

Find normal forms and bifurcations for differential equations that cannot be solved explicitly for the derivatives.

[Statement p. 16](../../book/arnolds-problems.pdf#page=31) · [JSON](1973-5.json) · [p. 295 · A.A. Davydov](../../book/arnolds-problems.pdf#page=309)

**Book · partial**

Davydov describes normal forms for generic first-order equations near folds and explains why pleated singularities require moduli.

**Literature · partial · 2026-12-29**

Davydov and coauthors classify phase curves up to smooth orbital equivalence for generic first-order implicit systems in the plane. Their list includes a Whitney umbrella in the space of directions. This local classification leaves bifurcations of arbitrary families and higher-order equations outside its scope.

- [A. A. Davydov, G. Ishikawa, S. Izumiya and W.-Z. Sun, Generic singularities of implicit systems of first order differential equations on the plane, arXiv preprint (2003)](<https://arxiv.org/abs/math/0302134>) — Abstract, generic local classification and additional umbrella case.

**Research priority · medium**

The discriminant projection gives a way to track how branches of solutions join across a fold.

differential equations · bifurcation theory

[Back to 1973](#top)

## Problem 1973-6

**Three-parameter local bifurcations**

Describe topological changes near a vector field singularity in three-parameter families, including the case of zero and two purely imaginary eigenvalues.

[Statement p. 16](../../book/arnolds-problems.pdf#page=31) · [JSON](1973-6.json)

**Book · unclear**

The statement singles out a zero eigenvalue with an imaginary pair but supplies no unfolding or classification.

**Literature · partial · 2026-12-29**

Baldomá, Ibáñez and Seara prove that a class of analytic Hopf-zero unfoldings exhibits Shilnikov homoclinic bifurcations. Their one- and two-parameter results describe behavior relevant to slices through the indicated singularity. They do not classify topological changes throughout general three-parameter families.

- [I. Baldomá, S. Ibáñez and T. M. Seara, Hopf-Zero singularities truly unfold chaos, preprint (2019)](<https://arxiv.org/pdf/1903.09023>) — Theorem 1.1 and Remark 1.2, genericity and dependence on the full jet.

**Research priority · unranked**

Exponentially small separatrix splitting can produce bifurcations invisible in a truncated normal form.

bifurcation theory · dynamical systems

[Back to 1973](#top)

## Problem 1973-7

**Smoothness of the μ-constant stratum**

Is the locus on which the Milnor number stays constant smooth?

[Statement p. 16](../../book/arnolds-problems.pdf#page=31) · [JSON](1973-7.json) · [p. 297 · S.M. Gusein-Zade](../../book/arnolds-problems.pdf#page=311)

**Book · disproved**

Gusein-Zade contrasts Wahl’s smoothness theorem in two variables with Luengo’s counterexample in higher dimension.

**Literature · disproved · published · 2026-12-29**

Luengo’s three-variable example disproves smoothness. Stevens clarifies that Luengo’s 1987 computation gives the μ*-constant stratum, fixing sectional Milnor numbers as well. His 1989 component result supplies the step from that singular stratum to nonsmoothness of the μ-constant stratum itself. The date here allows for that distinction.

- [I. Luengo, The μ-constant stratum is not smooth, Inventiones Mathematicae 90 (1987), 139–152](<https://doi.org/10.1007/BF01389034>) — Three-variable example and computation, pp. 139–152, qualified by Stevens’s later account.
- [E. Artal Bartolo, I. Luengo and A. Melle Hernández, Superisolated Surface Singularities, survey preprint (2005)](<https://arxiv.org/pdf/math/0509283>) — PDF pp. 8–9, degree-nine tangent cone example and Stevens’s component argument
- [J. Stevens, On the μ-constant stratum and the V-filtration: an example, Mathematische Zeitschrift 201 (1989), 139–144](<https://doi.org/10.1007/BF01162001>) — Component result for Luengo’s example, identified as [27] in the 2021 account.
- [J. Stevens, Conjectures on Stably Newton Degenerate Singularities, Arnold Mathematical Journal 7 (2021), 441–465](<https://doi.org/10.1007/s40598-021-00178-8>) — §3.2, Example 3.4, pp. 454–455, μ versus μ* and the component argument.

**Research priority · low**

The example transfers singularities of plane curve equisingularity loci to a surface deformation problem.

Related questions · [1975-6](../1975/README.md#problem-1975-6) · [1975-24](../1975/README.md#problem-1975-24) · [1976-13](../1976/README.md#problem-1976-13)

singularity theory

[Back to 1973](#top)

## Problem 1973-8

**Semicontinuity of modality**

Determine whether the number of moduli of a singularity varies semicontinuously under deformation.

[Statement p. 16](../../book/arnolds-problems.pdf#page=31) · [JSON](1973-8.json) · [p. 298 · S.M. Gusein-Zade](../../book/arnolds-problems.pdf#page=312)

**Book · solved**

Gusein-Zade attributes semicontinuity of proper modality to Gabrielov.

**Literature · solved · published · 2026-12-29**

For an isolated complex analytic function singularity the number of moduli is upper semicontinuous. Gabrielov proves this first for proper modality, measured by the equal-multiplicity locus in a versal deformation, and then identifies it with modality.

- [A. M. Gabrielov, Bifurcations, Dynkin diagrams, and modality of isolated singularities, Functional Analysis and Its Applications 8 (1974), 94–98](<https://www.math.purdue.edu/~gabriea/BifurcationsDynkinDiagramsModality.pdf>) — §3, Theorems 5 and 6 respectively.

**Research priority · low**

The equality connects orbit dimensions with a deformation-theoretic invariant.

singularity theory

[Back to 1973](#top)

## Problem 1973-9

**Lower deformations of critical points**

Analyze the discriminants, fundamental groups and vanishing cycles associated with lower deformations of critical points.

[Statement p. 16](../../book/arnolds-problems.pdf#page=31) · [JSON](1973-9.json)

**Book · unclear**

The statement poses a program for lower deformations and supplies no answer or separate commentary.

**Literature · partial · 2026-12-29**

For simple ADE critical points the standard deformation parameters multiply terms below the defining weighted degree. In this case the discriminant complement has the corresponding Artin group as fundamental group. This identification does not describe all lower deformations outside ADE or give their vanishing cycles.

- [D. Allcock and T. Basak, Generators for a complex hyperbolic braid group, preprint (2017)](<https://arxiv.org/abs/1702.05707>) — Introduction, p. 2, recalls the ADE discriminant complement identification as background.

**Research priority · unranked**

The first marginal deformation parameter marks where a lower slice can differ from the full versal base.

singularity theory · algebraic topology

[Back to 1973](#top)

## Problem 1973-10

**Geometric formulas for singularity invariants**

Prove the (2,2) formula for modality of a Newton-nondegenerate function of two variables and seek geometric formulas for the Milnor number and other invariants.

[Statement p. 16](../../book/arnolds-problems.pdf#page=31) · [JSON](1973-10.json) · [p. 298 · V.I. Arnold](../../book/arnolds-problems.pdf#page=312)

**Book · solved**

Arnold credits Kushnirenko and Gabrielov with solving the problem on geometric formulas for modality and related invariants.

**Literature · solved · published · 2026-12-29**

Kouchnirenko gives the Newton volume formula for the Milnor number under nondegeneracy and the plane right-modality rule. Kerner explicitly identifies the latter with Arnold’s conjecture and states the count of lattice points on or below the diagram with both coordinates at least two. The date bounds the named formulas, without assigning priority for each invariant suggested by the question.

- [A. G. Kouchnirenko, Polyèdres de Newton et nombres de Milnor, Invent. Math. 32 (1976), 1–31](<https://doi.org/10.1007/BF01389769>) — Introduction and §1 on Milnor numbers, Proposition 7.2 on modality as identified by Kerner.
- [D. Kerner, On some generalizations of Newton non-degeneracy for hypersurface singularities, arXiv preprint (2008, revised 2010)](<https://arxiv.org/pdf/0807.5135>) — p. 1, references to Arnold §9.9 and Kouchnirenko, and §5.5, p. 15.

**Research priority · unranked**

The lattice count makes it possible to compare the number of moduli with the Milnor number directly on a Newton diagram.

singularity theory

[Back to 1973](#top)

## Problem 1973-11

**Admissible quasihomogeneous weights**

Classify possible quasihomogeneity types of nondegenerately quasihomogeneous critical points in more than three variables.

[Statement p. 16](../../book/arnolds-problems.pdf#page=31) · [JSON](1973-11.json) · [p. 298 · V.I. Arnold](../../book/arnolds-problems.pdf#page=312)

**Book · partial**

Arnold reports Ivlev’s counterexample to the proposed sufficiency of nonnegative Poincaré coefficients for realizability of weights.

**Literature · solved · published · 2026-12-29**

Kouchnirenko gave a necessary and sufficient combinatorial test for realizable positive rational weights in any number of variables. Hertling and Kurbel explain its equivalence to existence of an isolated critical point, testing monomials on coordinate subsets. This classifies admissible systems without the failed positivity test. Earlier statements and a contemporary Orlik–Randell preprint complicate priority.

- [A. G. Kouchnirenko, Criterion for the existence of a nondegenerate quasihomogeneous function with given weights, Uspekhi Mat. Nauk 32:3 (1977), 169–170](<https://www.mathnet.ru/eng/rm3200>) — Theorem 1, refined combinatorial criterion, as identified in Remarks 2.3(iii) below.
- [C. Hertling and R. Kurbel, On the classification of quasihomogeneous singularities, Journal of Singularities 4 (2012), 131–153](<https://www.journalofsing.org/volume4/hertling-kurbel.pdf>) — Theorem 2.2(c) and Remarks 2.3(iii)–(v), including the 1976 statement and independent preprint.

**Research priority · low**

Testing subsets of variables detects obstructions invisible in the Poincaré polynomial.

Related questions · [1976-15](../1976/README.md#problem-1976-15)

singularity theory

[Back to 1973](#top)

## Problem 1973-12

**Asphericity of discriminant complements**

Is the discriminant complement of every finite-multiplicity function singularity a K(π,1)?

[Statement p. 16](../../book/arnolds-problems.pdf#page=31) · [JSON](1973-12.json)

**Book · unclear**

The question on p. 16 gives no result or restriction to simple germs. There is no separate comment.

**Literature · partial · 2026-12-29**

Deligne’s result gives asphericity for simple singularities. Allcock’s extension to unimodal singularities assumes a metric conjecture. These results do not establish asphericity for every finite-multiplicity germ.

- [D. Allcock, Completions, branched covers, Artin groups and singularity theory, preprint (2011)](<https://arxiv.org/abs/1106.3459>) — Theorem 1.8 and following paragraph, hypothesis of Conjecture 1.4 and attribution for the simple case.

**Research priority · medium**

Higher homotopy is invisible in presentations of the local braid group alone.

singularity theory · algebraic topology

[Back to 1973](#top)

## Problem 1973-13

**Topology of bifurcation diagrams**

Determine topological invariants of real and complex function bifurcation diagrams, starting with tabulated examples.

[Statement p. 16](../../book/arnolds-problems.pdf#page=31) · [JSON](1973-13.json)

**Book · unclear**

The statement calls for both real and complex examples without giving a table of invariants.

**Literature · partial · 2026-12-29**

Vassiliev lists the connected components of the discriminant complement for simple real function singularities. This supplies one invariant for a tabulated series of examples, leaving higher topology, other diagram types and the general complex case outside the result.

- [V.A. Vassiliev, Complements of discriminants of simple real function singularities, arXiv version (2021, revised 2022)](<https://arxiv.org/abs/2109.12287>) — Abstract and Theorem 5 for the D series.

**Research priority · medium**

Complement components can distinguish real deformations even when the complex singularity type is fixed.

singularity theory · bifurcation theory

[Back to 1973](#top)

## Problem 1973-14

**Coexistence of singularities in unfoldings**

Which singularities can occur together on one or several fibers in a versal unfolding of a fixed finite-multiplicity singularity?

[Statement p. 17](../../book/arnolds-problems.pdf#page=32) · [JSON](1973-14.json)

**Book · unclear**

The italic note identifies semicontinuity of the spectrum and bounds on Morse points as consequences of this line of inquiry. It gives no coexistence criterion.

**Literature · partial · 2026-12-29**

Steenbrink bounds the combined spectral counts of isolated hypersurface singularities arising in a deformation by those of the original singularity on each interval (t,t+1]. This gives necessary restrictions, without deciding which lists can occur or how to distribute them among distinct critical values.

- [J. H. M. Steenbrink, Semicontinuity of the singularity spectrum, Invent. Math. 79 (1985), 557–565](<https://webhomes.maths.ed.ac.uk/~v1ranick/papers/steenbrink1.pdf>) — Theorem 2.4, p. 562, on half-open intervals.

**Research priority · unranked**

The spectral inequalities can screen proposed configurations before one attempts to realize them on specified fibres.

singularity theory

[Back to 1973](#top)

## Problem 1973-15

**Cobordism of critical points**

Develop a cobordism theory for critical points of functions.

[Statement p. 17](../../book/arnolds-problems.pdf#page=32) · [JSON](1973-15.json) · [p. 298 · Unsigned](../../book/arnolds-problems.pdf#page=312)

**Book · unclear**

The unsigned bibliography points to boundary critical points, Lagrange and Legendre cobordisms and the framed Morse complex without stating a cobordism classification.

**Literature · partial · 2026-12-29**

Wrazidlo computes cusp cobordism of Morse functions on compact manifolds allowing boundary. In dimensions at least two the group is cyclic of order two in even dimensions and infinite cyclic in odd dimensions. This treats global functions with Morse critical points under a specific cobordism relation, leaving arbitrary singular germs outside the theorem.

- [D. J. Wrazidlo, Cusp cobordism group of Morse functions, preprint (2019)](<https://arxiv.org/pdf/1905.05712>) — Theorem 2.3 and Remark 2.4 on oriented and unoriented groups.

**Research priority · medium**

The choice of allowed singularities on the cobordism determines which critical-point counts survive.

Related questions · [1984-11](../1984/README.md#problem-1984-11)

singularity theory · topology

[Back to 1973](#top)

## Problem 1973-16

**Critical points of complex maps**

Extend critical point theory from scalar functions to smooth complex maps with higher-dimensional targets.

[Statement p. 17](../../book/arnolds-problems.pdf#page=32) · [JSON](1973-16.json) · [p. 299 · Unsigned](../../book/arnolds-problems.pdf#page=313)

**Book · partial**

The comment points to 1975-20, where Arnold and Goryunov describe classifications of simple map singularities in selected dimension ranges.

**Literature · partial · 2026-12-29**

Rimanyi’s 2026 preprint claims a map analogue of the Milnor–Tjurina inequality for finitely A-determined corank-one germs ℂ³ → ℂ⁴, with equality for quasihomogeneous germs. This addresses one numerical invariant in one pair of dimensions.

- [R. Rimanyi, Mond’s conjecture for corank-one maps from ℂ³ to ℂ⁴, preprint, 2026](<https://arxiv.org/abs/2610.03331>) — Abstract, bound on Aₑ-codimension by the image Milnor number.

**Research priority · medium**

Image topology gives a way to compare deformation parameters with vanishing cycles when the target dimension increases.

Related questions · [1975-20](../1975/README.md#problem-1975-20)

singularity theory

[Back to 1973](#top)

## Problem 1973-17

**Strata of bivariate functions**

Give a complete account of the stratification of the space of functions of two variables.

[Statement p. 17](../../book/arnolds-problems.pdf#page=32) · [JSON](1973-17.json) · [p. 299 · S.M. Gusein-Zade](../../book/arnolds-problems.pdf#page=313) · [p. 299 · V.A. Vassiliev](../../book/arnolds-problems.pdf#page=313)

**Book · open**

Gusein-Zade and Vassiliev explain why the smooth pieces of fixed Milnor number fail to provide the requested stratification.

**Literature · partial · 2026-12-29**

Campillo, Greuel and Lossen compute equations for the equisingular locus in a deformation with section of a reduced plane curve. In characteristic zero this describes a μ-constant piece. Gusein-Zade and Vassiliev explain that adjacencies can vary along such a piece. Computing it does not supply the refinements and incidence data for a full stratification of real and complex germs.

- [A. Campillo, G.-M. Greuel and C. Lossen, Equisingular calculations for plane curve singularities, J. Symbolic Comput. 42 (2007), 89–114](<https://doi.org/10.1016/j.jsc.2006.02.005>) — Abstract, algorithm for a deformation with section and its characteristic-zero interpretation.
- [S. M. Gusein-Zade and V. A. Vassiliev, comments on 1973-17, Arnold’s Problems (2004)](<https://doi.org/10.1007/b138219>) — Pages 299–300, failure of the frontier condition and references to examples with Nekhoroshev.

**Research priority · medium**

In a fixed versal base, changes in adjacency to Aₖ points test where a computed equisingular locus needs to be subdivided.

singularity theory

[Back to 1973](#top)

## Problem 1973-18

**Heat invariants and tube volumes**

Are heat expansion coefficients related to coefficients of the volume polynomial for tubular neighborhoods?

[Statement p. 17](../../book/arnolds-problems.pdf#page=32) · [JSON](1973-18.json)

**Book · unclear**

The question proposes a comparison with tube volume but supplies no coefficient identities.

**Literature · partial · 2026-12-29**

For a closed Euclidean submanifold the first two scalar heat-trace coefficients after removing the Gaussian factor are volume and one sixth of total scalar curvature. Weyl’s normalized tube coefficients k₀ and k₂ are volume and one half of total scalar curvature. These formulas give a direct low-order relation. I did not verify a general correspondence for the higher terms.

- [A. Burtscher and G. Heckman, Variations of Weyl’s tube formula, preprint (2021)](<https://arxiv.org/pdf/2102.04305>) — Page 1, Weyl formula with codimension factors and k₀, k₂.
- [D. V. Vassilevich, Heat kernel expansion: user’s manual, Physics Reports 388 (2003)](<https://arxiv.org/pdf/hep-th/0306138>) — Equations (4.26)–(4.28), with f = 1 and E = 0 for the scalar Laplacian.

**Research priority · medium**

The first useful comparison beyond scalar curvature involves quadratic curvature contractions.

spectral geometry · differential geometry

[Back to 1973](#top)

## Problem 1973-19

**Distinct critical values after morsification**

Can a morsification realize every count of distinct critical values from one to the Milnor number, and what is the real minimum?

[Statement p. 17](../../book/arnolds-problems.pdf#page=32) · [JSON](1973-19.json) · [p. 300 · V.A. Vassiliev](../../book/arnolds-problems.pdf#page=314)

**Book · partial**

Vassiliev cites A’Campo’s obstruction to two critical values for nonsimple complex singularities and gives a real obstruction even for a simple type.

**Literature · partial · 2026-12-29**

Vassiliev attributes the obstruction to exactly two values for nonsimple complex germs to A’Campo, giving a negative answer to universal realization. He also records the real D⁺₂ₖ obstruction when all critical points must be real. His later discussion distinguishes collisions that preserve Morse points from those producing a degenerate point. I found no general formula for the real minimum.

- [V. A. Vassiliev, comment on 1973-19, Arnold’s Problems (2004)](<https://doi.org/10.1007/b138219>) — Page 300, two-value obstruction and reference [1] to A’Campo, ICM Vancouver, pp. 395–404.
- [V. A. Vassiliev, A Few Problems on Monodromy and Discriminants, Arnold Math. J. 1 (2015), 201–209](<https://armj.math.stonybrook.edu/pdf-Springer-final/015-0011-9.pdf>) — Pages 203–204, Problems 1C and discussion of collisions of neighboring real critical values.

**Research priority · medium**

The real forms of a single complex type provide a test of how reality constraints change the minimum number of critical levels.

singularity theory · Morse theory

[Back to 1973](#top)

## Problem 1973-20

**Symmetries of a Rayleigh quotient**

Find all transformations of functions preserving the ratio of the squared L² norms of a function and its derivative.

[Statement p. 17](../../book/arnolds-problems.pdf#page=32) · [JSON](1973-20.json) · [p. 300 · Unsigned](../../book/arnolds-problems.pdf#page=314)

**Book · unclear**

Khesin’s note on 1986-12 mentions the connection with steady Euler flows but gives no description of the transformation group.

**Literature · unclear · 2026-12-29**

Searches for Rayleigh quotient preservers and Sobolev isometries found Lin’s rigidity result for isometries of positive unit spheres in anchored Sobolev spaces. That metric condition differs from preserving a ratio of quadratic forms. I found no classification for the stated ratio. The domain, boundary conditions and linearity of the maps are unspecified.

- [M.-R. Lin, Metric Rigidity in Anchored Sobolev Spaces on Intervals, preprint (2026)](<https://arxiv.org/abs/2607.27646>) — Abstract, positive unit spheres for a specified anchored Sobolev norm.

**Research priority · medium**

Linear maps on periodic functions provide a precise starting case with explicit eigenspaces of the Laplacian.

Related questions · [1986-12](../1986/README.md#problem-1986-12)

functional analysis

[Back to 1973](#top)

## Problem 1973-21

**Dynkin diagrams from local rings**

Construct the Dynkin diagram of each simple singularity, including E₇, as a quiver derived from subspaces of its local ring.

[Statement p. 17](../../book/arnolds-problems.pdf#page=32) · [JSON](1973-21.json)

**Book · partial**

The statement credits A. N. Shoshitaishvili with a construction for all the simple types except E₇.

**Literature · unclear · 2026-12-29**

A search for Shoshitaishvili’s construction, E₇ ideals and ADE quivers located a derived equivalence for graded matrix factorizations. This does not supply the requested arrangement of subspaces extracted from ideals. I could not verify an extension of the book’s construction to E₇.

- [H. Kajiura, K. Saito and A. Takahashi, Matrix Factorizations and Representations of Quivers II: type ADE case, preprint (2005)](<https://arxiv.org/abs/math/0511155>) — Abstract, derived equivalence for the path algebra.

**Research priority · medium**

E₇ tests whether ideal incidence alone can recover the diagram.

singularity theory · representation theory

[Back to 1973](#top)

## Problem 1973-22

**Degeneracy and omitted values**

Formulate a law relating Jacobian degeneracy to the omitted part of a map’s target, as seen in the Lyashko–Looijenga map for parabolic singularities.

[Statement p. 17](../../book/arnolds-problems.pdf#page=32) · [JSON](1973-22.json)

**Book · unclear**

The example (x,y) ↦ (x,xy) and the parabolic analogy motivate the proposed law. No general formulation is supplied.

**Literature · unclear · 2026-12-29**

In the simple elliptic example the algebraic Lyashko–Looijenga map covers configurations of distinct critical values by Jaworski’s theorem, as stated by Hertling and Roucairol. That result excludes collisions from the target under study. Searching for omitted values and degeneracy in Lyashko–Looijenga maps did not identify a general quantitative conservation law.

- [C. Hertling and C. Roucairol, Distinguished bases and Stokes regions for the simple and the simple elliptic singularities, preprint (2018)](<https://arxiv.org/abs/1806.00996>) — §6, Theorems 6.1 and 6.2 on the covering over distinct critical values.

**Research priority · medium**

Separating collisions of critical values from genuinely omitted configurations is essential to any proposed relation.

singularity theory

[Back to 1973](#top)

## Problem 1973-23

**Topological invariance of helicity**

Do volume-preserving homeomorphisms of the three-sphere preserve the helicity of divergence-free fields?

[Statement p. 18](../../book/arnolds-problems.pdf#page=33) · [JSON](1973-23.json) · [p. 300 · V.I. Arnold, B.A. Khesin](../../book/arnolds-problems.pdf#page=314)

**Book · open**

Arnold and Khesin call the three-sphere question open and cite Gambaudo and Ghys for a class of fields on a solid torus.

**Literature · partial · 2026-12-29**

Edtmair and Seyfaddini’s 2025 preprint proves equality of helicities for smooth, nowhere vanishing exact fields whose flows are conjugate for all times by a volume- and orientation-preserving homeomorphism. On S³ exactness follows from H²(S³) = 0. This goes beyond the earlier solid-torus suspension case of Gambaudo and Ghys. The printed question allows fields with zeros, which the theorem excludes.

- [O. Edtmair and S. Seyfaddini, A universal extension of helicity to topological flows, arXiv:2508.10609v1 (2025), preprint](<https://arxiv.org/pdf/2508.10609v1#page=3>) — §1.1, pp. 2–3, definition of conjugacy and Theorem 1.3. See §1.2, pp. 4–5, for the closing arcs and earlier suspension results.

**Research priority · unranked**

A homeomorphism may entangle the short arcs used to close long trajectories. The symplectic approach uses local transverse sections, which fail at rest points.

Related questions · [1984-12](../1984/README.md#problem-1984-12)

fluid dynamics · topology

[Back to 1973](#top)

## Problem 1973-24

**Helicity and torsion**

How is the asymptotic Hopf invariant related to Reidemeister or Ray–Singer torsion?

[Statement p. 18](../../book/arnolds-problems.pdf#page=33) · [JSON](1973-24.json) · [p. 301 · B.A. Khesin](../../book/arnolds-problems.pdf#page=315)

**Book · partial**

Khesin points to Schwarz’s treatment of the relation between the Hopf invariant and Ray–Singer torsion.

**Literature · partial · 2026-12-29**

Schwarz obtains analytic torsion as a partition function of a degenerate quadratic action. Khesin identifies the Hopf-invariant connection. The distinction is between a quadratic functional evaluated on one field and the partition function formed from it. The sources checked do not supply a fieldwise recovery of torsion from asymptotic linking.

- [A. S. Schwarz, The partition function of degenerate quadratic functional and Ray-Singer invariants, Letters in Mathematical Physics 2 (1978), 247–252](<https://scixplorer.org/abs/1978LMaPh...2..247S/abstract>) — Abstract, interpretation of analytic torsion via quadratic functionals.
- [B. A. Khesin, comment on 1973-24, Arnold’s Problems (2004)](<https://doi.org/10.1007/b138219>) — Page 301, attribution of the Hopf-invariant connection.

**Research priority · medium**

A precise comparison requires specifying the space of fields and the treatment of zero modes in the partition function.

Related questions · [1977-8](../1977/README.md#problem-1977-8)

fluid dynamics · topology

[Back to 1973](#top)

## Problem 1973-25

**Sakharov’s energy bound for knotted fields**

Do knotted or linked trajectories force a positive energy lower bound under volume-preserving rearrangements of the three-ball?

[Statement p. 18](../../book/arnolds-problems.pdf#page=33) · [JSON](1973-25.json) · [p. 301 · B.A. Khesin, A.M. Lukatskii](../../book/arnolds-problems.pdf#page=315)

**Book · partial**

Khesin and Lukatskii give lower bounds from nonzero helicity and certain invariant tori but leave cases such as linked hyperbolic trajectories unresolved.

**Literature · partial · 2026-12-29**

Komendarczyk’s preprint constructs fields in simply connected domains, including the ball, carried by two Hopf links with opposite linking numbers. Despite zero total helicity, the energy minimum stays positive even in the weak closure of the energy-decreasing rearrangements considered there. This uses linked tubes and supplies no conclusion from a lone knotted trajectory or isolated linked hyperbolic orbits.

- [R. Komendarczyk, On Woltjer’s force free minimizers and Moffatt’s magnetic relaxation, preprint (2020)](<https://arxiv.org/abs/2001.04616>) — §2, equation (11) and Theorem A, with the tube construction in Appendix A.

**Research priority · medium**

An isolated hyperbolic orbit need not have the invariant tube that carries flux in known energy bounds.

Related questions · [1991-1](../1991/README.md#problem-1991-1)

fluid dynamics · knot theory

[Back to 1973](#top)

## Problem 1973-26

**Relaxation of nonintegrable fields**

Can a nonintegrable field relax to a curl eigenfield, develop singularities in the limit or fail to converge?

[Statement p. 18](../../book/arnolds-problems.pdf#page=33) · [JSON](1973-26.json) · [p. 303 · B.A. Khesin, A.M. Lukatskii](../../book/arnolds-problems.pdf#page=317)

**Book · partial**

Khesin and Lukatskii describe limits with invariant tori or curl eigenfields and question whether generic relaxation has such a limit.

**Literature · partial · 2026-12-29**

Enciso and Peralta-Salas rule out topological equivalence to any magnetohydrostatic equilibrium for a locally generic family in analytic axisymmetric toroidal domains. This obstructs relaxation preserving field-line topology. It does not distinguish a singular limit, loss of topology at the limit or failure to converge for a specified evolution.

- [A. Enciso and D. Peralta-Salas, Obstructions to Topological Relaxation for Generic Magnetic Fields, Archive for Rational Mechanics and Analysis (2024)](<https://doi.org/10.1007/s00205-024-02078-5>) — Abstract, analytic toroidal domains and the locally generic obstruction.

**Research priority · medium**

Field-line invariants obstruct possible endpoints even without long-time estimates for the flow.

Related questions · [1986-12](../1986/README.md#problem-1986-12)

fluid dynamics

[Back to 1973](#top)

## Problem 1973-27

**Counting fibers of the critical-value map**

Give a combinatorial interpretation of the critical-value covering degree for simple singularities beyond type A, generalizing the count of labeled trees.

[Statement p. 18](../../book/arnolds-problems.pdf#page=33) · [JSON](1973-27.json) · [p. 303 · A.A. Glutsyuk, S.K. Lando](../../book/arnolds-problems.pdf#page=317)

**Book · partial**

Glutsyuk and Lando describe combinatorial models for related coverings and type D but report no explicit graphs for type E.

**Literature · solved · indirect · 2026-12-29**

For every ADE Weyl group of rank k, k! hᵏ/&#124;W&#124; counts ordered minimal reflection factorizations of a fixed Coxeter element. This includes E₆, E₇ and E₈ and answers the counting question without requiring a graph model. Chapuy and Stump attribute the real-group formula to Deligne’s 1974 letter, citing Tits and Zagier. The letter gives an indirect date bound. Bessis’s later correspondence also labels generic fibers.

- [P. Deligne, Letter to E. Looijenga, 9 March 1974, as cited by G. Chapuy and C. Stump](<https://arxiv.org/pdf/1211.2789>) — Formula (1), attribution immediately following it and bibliography [Del].
- [T. Douvropoulos, Lyashko-Looijenga morphisms and primitive factorizations of the Coxeter element, arXiv preprint (2018)](<https://arxiv.org/pdf/1808.10395>) — p. 2, Trivialization Theorem, and §4.2 on the correspondence.

**Research priority · medium**

Reflection factorizations supply a single finite model even in exceptional type.

Related questions · [1995-1](../1995/README.md#problem-1995-1)

singularity theory · combinatorics

[Back to 1973](#top)

## Problem 1973-28

**Betti densities of random neighborhoods**

Determine how normalized Betti numbers of neighborhoods of a random point set in expanding balls depend on radius and point density.

[Statement p. 18](../../book/arnolds-problems.pdf#page=33) · [JSON](1973-28.json)

**Book · unclear**

The definition on p. 18 presupposes a large-ball limit and specifies density but no particular point process. No limit theorem is given.

**Literature · partial · 2026-12-29**

Shirai and Suzaki prove convergence per unit volume in expectation for stationary point processes with all finite moments, and almost surely under ergodicity. Equal filtration levels give ordinary Betti numbers, including Čech complexes in growing balls. They restrict the centers to the window before building the complex. The printed question clips the entire union to the ball and asks about dependence on radius and density without specifying a law.

- [T. Shirai and K. Suzaki, A limit theorem for persistence diagrams of random filtered complexes built over marked point processes, preprint (2021)](<https://arxiv.org/pdf/2103.08868>) — Theorem 2.7, r = s, and §2 on filtrations and observation windows.

**Research priority · medium**

A concrete next comparison is to bound the effect of balls meeting the window boundary for a homogeneous Poisson process.

stochastic geometry · algebraic topology

[Back to 1973](#top)
