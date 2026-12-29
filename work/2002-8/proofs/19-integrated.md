# Independent integrated review of [2002-8](../../../catalog/2002/2002-8.json)

29 December 2026. I read all 2,422 lines of the frozen [paper](../paper.tex),
SHA-256 `d13fa939fb6af1b676973d5ae091045b314e0d8f4ce3d0728ce59e1108a43e02`.
I used the statement on printed p. 144 and both notes on p. 626
(scan 159 and 640), the external sources below, and an independent
small-instance check. I did not use teammates' proof notes or their
enumeration scripts to form this verdict.

**Verdict.** No fatal or major defect found in the stated results.
The three-block numerical questions have a direct elementary answer
under the convention supported by Arnold's comment. In particular
one requested proportion has no pointwise limit. I also find the
general normalized subsequential laws credible as a candidate proof,
including the transfer to one total. That last step deserves external
review in view of the breadth of the claim. The first scope gap would
be a request for arbitrary unit-scale statistics for every pattern.
The normalized theorem does not determine these, nor does it classify
all coincidences among the profinite parameters outside the image
case. This review supplies neither a priority determination nor an
external verification of every result used as input.

## Interpretation, finite arithmetic and rank two

* The printed count of choices and the general question about random
  decompositions support the uniform law on ordered positive compositions
  at fixed n. The comparison with all transitive permutations in the
  signed comment points to cycle type up to conjugacy. Literal translation
  on the given labels would fail at the first two different shifts.
  The old-to-new convention and its inverse have identical partitions.
  Distinct encodings can coincide for subdivided runs, and the draft
  consistently keeps multiplicities in this situation.
* Embedding in a rotation of size n+b deletes exactly the b outside
  sites and leaves all gcd classes nonempty. For a divisor h of n,
  replacing the square side by n/h−1 removes the boundary maximum,
  then the extra excluded diagonal has sum n/h. These are the two
  totient terms. The forbidden case h=n would give −1 before the
  endpoint correction. Summing after omitting it gives the stated +1.
  I recover 22 and 22 at 11, and 38 and 48 at 12.
* The height law has summable reciprocal-square tails and the uniform
  absolute errors sum to the displayed total variation bound. A moving
  divisor event is valid under total variation. A normalized rectangle
  does not force a finite rectangle. I checked the endpoint corrections
  in the vertical-asymmetry integral, and recomputed the twelve integer
  floors summing to 6144. Partial summation of the divisor hyperbola
  count gives the stated constant for the first moment. The outer
  scaling for higher moments is n to the power s−1, with divisor errors
  negligible also when 1<s<2.
* Rank two with a connected inversion graph permits precisely the
  indicated two or three lines of nonzero coordinate pairs. Alternating
  the order within a line with another line would contradict inversion
  transitivity. Subdivision introduces polynomial run weights, with the
  boundary grid error still uniform through the largest step. In two
  runs the extra totient-ratio parameter is essential. Adding large
  new primes realizes even a strict loss of mass at all finite heights.
  In direct sums the external block argument controls large divisors.
  A three-run component absorbs the sum by a unimodular change of its
  three run totals. With only two-run components the group-image factor
  in the joint divisibility formula survives conditioning.
* Isolated blocks force pointwise fixed sites. The shortest-cycle
  hyperplane bound handles zero entries in the visit vectors and the
  empty congruence box at k=2. The proof of the reducible probability
  bound uses the later tightness theorem but that theorem uses only the
  short-cycle theorem, so I found no circularity. Singleton shares
  escape in the coordinatewise law and are correctly excluded from
  the claimed strong topology.

## Bands, ties and exact equalities

The partial gap rule leaves a finite injective graph with one chain
per omitted output start. The isolated seam is forced. Joining across
cyclic gaps gives the strips. Every strip endpoint is fixed by the
two boundary circuits once one phase per band is supplied. Thus the
product of strip counts is an upper bound even if some gluings fail
the horizontal cycle test. Equal visit vectors force synchronized
block itineraries and cyclic intervening gaps. Inflating one cycle
per band then taking a hypothetical common prime divisor proves
independence modulo that prime, even with zero-length blocks omitted.
The displacement pairing from two retained cycles gives isotropy.

For the shortest-row estimate the seam circuit has coefficient one,
and every band must occur elsewhere after fixed points are excluded.
In the second case, tS is at most n since all lengths are at least t.
The maximal circuit weight S depends only on the retained widths
inside the union of circuits avoiding the selected band. In the area
equation the two unknowns have no product term. Multiplying the widths,
twists, free lengths and the two-variable congruence bound leaves the
factor of at most 1/n in the proof. The reciprocal-width dyadic sum
converges. This controls both loss to zero rows and unbounded count.

For equal-length bands, a bridge in the split bipartite graph would
force the edge to have length divisible by the common length, excluding
the unit seam for length greater than one. Perturbation around an even
cycle thus removes a genuine dimension. The common translation vector
is primitive on a nontrivial transitive restriction. At length one all
sites would be fixed, impossible for a nonidentity block order. For
the limiting arithmetic test the potential construction can be run in
both directions. The horizontal sum changes by the tail weight. The
difference of prefix sums at corresponding block starts equals the
skew displacement of the marked count vector. A modular solution lifts
since all nonseam heads of a fixed tail can be given exactly the same
representative. Integer relations on the limiting ratios are countable,
and the exceptional thin-slab estimate uses the open-set inequality in
the correct direction. Consequently the argument identifying exact
cyclicity does not infer equality just from weak convergence.

## Geometric input

* The two edge paths separate strictly on opposite sides of the chord.
  Varying the imaginary periods locally preserves this, and subtracting
  the chord slope gives the travel times with the displayed signs.
  The relative cellular boundary of the face cancels. Prefix classes,
  including the seam, give genus r/2 and complex dimension k. Scaling
  by y takes a tube of width 1/y to one unit of transverse width.
  The resulting cylinder entry is the cycle length fraction times the
  ratio of its mean travel time to the mean over all sites.
* For any limiting repeated midpoint position a nonzero nonnegative
  integral itinerary would annihilate the independent real length
  vector. It would then annihilate the heights, impossible. Stationarity
  therefore removes endpoint atoms before unique ergodicity is applied.
  This works simultaneously for every choice of a cycle, including a
  potential exceptional small one.
* Ergodicity does not automatically lift to a finite cover. The proof
  handles this by controlling each half of the time averages on one
  period foliation, lifting to the cone for the Fubini argument, and
  passing to a continuous invariant representative. The transported
  saddle norm in the contracting coordinate indeed cannot increase.
  Sorting the values in the finite generic fiber then gives constancy by
  base ergodicity and connectedness. In the final shear argument the
  upper right entry of the three-factor matrix is exactly zero for
  the selected integer powers. Strong continuity gives diagonal
  invariance. This argument needs no quantitative mixing theorem.
* For named cylinder diagrams the incidence rank is the number of
  cylinders minus one. The relative crossing periods with vertical
  edges account for integrality, and a fixed-width twist cell is
  contractible in these named data. Its attached basis multiplicities
  do not vary. Large widths force a short boundary edge. At fixed
  lengths the twists cancel the circumference denominators in the
  elementary area bound. Sending a short integral saddle holonomy to
  a vertical primitive direction times its gcd preserves the unrestricted
  integral count. I obtain the same quadratic bound in the systole
  cutoff. The shear preserves real periods and all tested cylinder
  data. Domination by the unrestricted grid measure, the global
  fixed-width Riemann sums and the no-escape bound are all necessary
  for the proportions argument, and all are present. The period-box
  step uses the travel-time comparison before summing out the imaginary
  coordinates. This is why a full-dimensional count here does apply
  to the stated real grid.

## Transfer and arithmetic factors

* A Rauzy move has the given unimodular inverse and lifts visit vectors
  as well as lengths. The deleted segment exits immediately, also at
  a tie of distinct last letters. The loop argument uses inversion
  adjacency only for the current two orders. A complete winning round
  conjugates back to a unit transvection since the label has never
  previously lost. Positivity of a loop follows from positive diagonals
  and connectedness after spanning the loop algebra.
* In the path multiplicity estimate I checked both the case of adjacent
  last letters and the case of a new bottom predecessor. In the latter
  the old interior defect at that predecessor becomes the negative new
  end defect. A backward ambiguity forces the changed coordinate to
  have been zero or one. Along a forward history it can increase from
  such values at most twice. With the terminal defects fixed there
  are k−r free auxiliary coordinates at fixed column. This supplies
  the required uniform multiplicity power.
* The suspension-time argument needs recurrence as well as ergodicity
  for the infinite base measure. Its finite roof-weighted probability
  gives uniform absolute continuity of the time translates of the
  chosen initial law. The extra initial age costs at most log 2.
  Ending with the positive loop gives comparability of all columns.
  The selected prefix criterion is a property of the word alone. The
  relative lattice error of a cone is uniform by complete congruence
  boxes and the O(R/M) relative shell volume. No fixed-total law is
  obtained by simply differencing a cumulative asymptotic.
* I recomputed all three incidence factors. The free lattice for the
  two exact equations has index L divided by the gcd of the minors.
  The mixed projection costs the additional modulus divided by its gcd
  with that divisor. For two slabs the solution fraction is that gcd
  divided by the square of the modulus. The smooth density removes
  the coordinate Jacobians with exactly the stated powers of R.
  The short determinant planes contribute \(O(D^{3-r})\)
  by the reduced basis count, and dependent pairs cost \(O(n/R^r)\). The choices of scale
  in the paper make both limiting errors usable even at r=4. The order
  of limits is essential and respected. Full-dimensional residue
  invariance is exact for each loop after taking that grid limit.
  Uniform replacement on moving cones uses a height-ratio bound, not
  a uniform rate of ergodic convergence along the paths.
* The odd prime orbit proof has a nonzero choice left even at three
  when the second clearing rules out one scalar. The conjugated
  directions along chordless shortest paths span the full lift fiber,
  including radical directions. At two the transpose orbit of the
  square generators has all even corrections because all intermediate
  coordinates are odd. At a fixed height the gcd cannot exceed the
  height, so conditioning on those divisibility tests at finite modulus
  is legitimate. In the image case evaluating a uniform primitive tuple
  removes precisely the all-divisible choices and gives the stated Euler
  product. Outside the image the kernel permits a unit evaluation and
  unrestricted affine translations. The binary necessary condition
  plus uniform orbit weights suffice for the one-row formula.
* For odd reversals the alternating kernel has unit total. The restricted
  layers of sizes q and q+1 correspond to complementary binary supports.
  At least five coordinates exclude simultaneous transitivity. The
  shortest-cycle estimate excludes spurious limiting rows of size 1/d
  in a nontransitive layer. The positive multiplicities therefore
  recover the unordered residue pair, including zero and half residues.
  A recurrent sign on the factorial moduli gives one consistent sign.
  For two or more components the Haar marginals are unrestricted, which
  explains why the isolated two-run totient parameter is absent in
  the direct-sum sampling rule.

## Independent checks and sources

Using direct permutations on sites I checked all 106,799 pairs of a
nonidentity order and an ordered positive composition for 2 through 5
blocks and total at most 12. I walked the chains from output starts,
grouped strip cycles and compared widths with multiplicities of visit
vectors. I checked the modular potential test for d=2,3,4,5 against
the gcd of actual site displacements, the rectangular implication,
binary unit-orbit membership for transitive cases, and the gcd formula
for three reversed blocks. No disagreement. This is a small arithmetic
cross-check only.

For the prior three-block results I inspected [Wolfe, p. 4](https://math.mit.edu/documents/spur/SPURAbstracts2010.pdf#page=4),
[Pak–Redlich, especially §5.2](https://www.math.ucla.edu/~pak/papers/abc4.pdf)
and [their erratum](https://www.math.ucla.edu/~pak/papers/abcfix.pdf).
The sign caution in the draft is warranted. The linked
[Baygoushev copy, printed pp. 4 and 8](https://www.sch2.ru/images/Metod_materials/Baygushev_paper.pdf)
defines vertical asymmetry as height divided by length and gives the
entry disputed in the paper. The three closure intervals agree with
[Sanna, p. 1](https://arxiv.org/pdf/1507.08091#page=1).

I checked [Viana, p. 25, Theorems 4.1, 4.13, Lemma 4.16,
Corollary 4.27 and p. 171](https://w3.impa.br/~viana/out/ietf.pdf),
[Avila–Gouëzel–Yoccoz §2.2, Theorem 2.8, Propositions 2.10–2.11
and p. 7](https://arxiv.org/pdf/math/0511614),
[Kontsevich–Zorich Lemma 18](https://arxiv.org/pdf/math/0201292#page=30)
and [Delecroix–Goujard–Zograf–Zorich Corollary 1.15](https://arxiv.org/pdf/1612.08374#page=16).
The marked-point convention in AGY allows multiplicity one. The
one-cylinder input is on the original component, with regular marks
added on the saddle graph and labels transported along paths.
[Delecroix, p. 5](https://arxiv.org/pdf/1106.0807#page=5) identifies
the reversal components. The four-block constant agrees with
[Zorich, lecture 11, PDF p. 38](https://webusers.imj-prg.fr/~anton.zorich/Lectures2026/2026_M2_11.pdf#page=38)
when interpreted under the grouped cutoff law. The source does not
supply the stronger pointwise formula.
