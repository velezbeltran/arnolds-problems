# [2002-8](../../../catalog/2002/2002-8.json) · Independent audit of §§7–8 · 29 December 2026

**Candidate proof review.** I checked `paper.tex` SHA-256
`ea40ece1014b8f5ccc5bb0bde9a84dd5e6dd7b6de1655fc5f8ebbad0f121bdc9`,
§§7–8 including §7.1 and their band-counting dependencies in §6.
Assume the uniform distribution on positive ordered compositions of
fixed total, and cyclicity meaning all cycles have the same length.
I find the stated conclusions supported for **every** full reversal
of fixed size $k\ge4$, conditional on the cited external theorems.
I found no unresolved implication in those sections. The next open
step in this draft is a fixed-total asymptotic for transitivity in
higher rank. The signed logarithmic limits alone do not provide it.

## Exceptional cyclic permutations and divisibility

* In §6 each internal gap surviving forever avoids block starts and
  follows a periodic orbit. At a terminal gap the strip on either side
  still has a well-defined successor, so the two boundary circuits of
  each band and their relative phase suffice for the upper count.
  Distinct visit types are essential for independence modulo primes.
  After replacing each selected cycle by its specified multiplicity,
  division of all block sizes by a common prime would repeat **each**
  type that many times. The multiplicities in the proof preclude this.
  In the second width count, $tS\le n$ follows since each width in
  $S$ has row length at least $t$. No assumption on coprimality
  of $t,S$ is needed.
* In §7, the marked first sites are invariant under the permutation.
  The prefix change at a block start is exactly its displacement with
  lengths replaced by mark totals, even if some totals vanish. The seam
  coordinate is independent of the prescribed sums in the split graph
  for feasible $Q>1$. A bridge would force its unit length divisible
  by $Q$, and a parallel pair counts as an even cycle. The free
  coordinate exponent is nonnegative, so substituting $Q=n/b$
  leaves a sum of $b^{-(k-h-s+1)}$ with exponent at least one.
  The error is needed. For $a=(1,1,1,1)$ the reversal has two
  2-cycles and translation gcd one.
* In §7.1, the limiting lengths need only record relations modulo
  the seam coordinate. Given a positive-mass discrete state, a third
  independent linear form with values in a window of width $2\eta n$
  costs at most $(1+2\eta n)n^{k-h-2}$ choices before twists.
  The open-window bound has the correct weak-limit direction.
  The modular lifting uses the same representative for all nonseam
  heads of each tail. This works over composite moduli too. Since
  $m\cdot y=1$, the converse to the subgroup test uses
  $u=m-dv$ whenever $v\cdot y=1/d$. The prefix identifications
  give a free coordinate per equivalence class other than the one
  containing zero, so the rank count has no exceptional primes.

## Primary inputs and loop argument

[Delecroix, p. 5](https://arxiv.org/pdf/1106.0807#page=5)
identifies the symmetric degrees $2g,2g+1$ with angular profiles
$(2g-1),(g,g)$ respectively. Neither has a regular marked point
for $g\ge2$. In applying
[DGZZ, Theorem 1.14 and Corollary 1.15, pp. 15–16](https://arxiv.org/pdf/1612.08374#page=15)
one can use the draft's truncation away from the coordinate faces, as
Theorem 1.14 requires relative compactness. The relevant bands use
orientation-preserving adjacency through the entire orbit. Allowing
the sign of adjacency to change in
[Zorich, slide 20](https://webusers.imj-prg.fr/~anton.zorich/Lectures2026/2026_M2_11.pdf#page=33)
would merge distinct bands for four unit lengths. The continuous
exchange and the draft's strips avoid this ambiguity. Positivity
comes from [Kontsevich–Zorich, Lemma 18](https://arxiv.org/pdf/math/0201292#page=30)
and [DGZZ, proof of Theorem 1.3](https://arxiv.org/pdf/1612.08374#page=12).
These are full-dimensional inputs. No slice equidistribution is presumed.

[Viana, Theorem 4.1](https://w3.impa.br/~viana/out/ietf.pdf#page=121)
gives a density bounded away from zero, and
[Lemma 4.16](https://w3.impa.br/~viana/out/ietf.pdf#page=136)
explicitly includes recurrence on the Rauzy class times the simplex.
Infinitely many returns follow by removing the inverse images of the
null exceptional set. Finiteness of the invariant measure is unnecessary.

For insertion after $i-1$ top wins the bottom winner is $i$,
and the top losers are $k,k-1,\dots,i+1$. Thus over the integers
$B_i A^{-1}-I$ has only row $i$ nonzero, with entries $-1$
before $i$, zero at $i$, and $+1$ thereafter. Reduction modulo
two gives the asserted action. Each inserted loop contributes its
$(i,k)$ entry to the product, and the final $A$ makes the whole
product positive. The proof needs recurrence only in this cylinder.
The endpoint occurrence controls column ratios independently of the
prefix. Shrinking atoms determine their point on a measurable event,
so martingale convergence on that event suffices. Pullback permutes
the densities because every branch is unimodular, and summing the
variances removes that permutation. This proves constancy without
assuming ergodicity of a congruence extension.

The one- and two-odd-block classes form a single orbit. Their excess
of even over odd total is $(k-3)/(k+1)$ as a fraction of the
orbit. The radial integration contributes $1/k!$, cancelling
simplex volume. Lifting by $b$ contributes $b^{-k}$, including
$1/b$ from the logarithmic weight. Hence the even dilations have
fraction $2^{-k}$ and the two signed means have the claimed positive
sign, including odd $k\ge5$. The shortest-cycle estimate controls
the discontinuity of the transitivity test at a single row, which
suffices even for convergence in the coordinatewise topology.

## Finite stress checks

Run `python3 work/2002-8/experiments/12-rauzy.py` with assertions on.
The script replayed both rows and the integer inverse matrices for
$4\le k\le40$, including positivity of the product. For all positive
compositions with $3\le k\le9$ and total at most 18, direct orbit
traversal confirmed the lifted-event equivalence and parity support.
It found respectively 0, 74, 170, 490, 482, 566, 486 cyclic exceptions
to the lifted event. These finite checks do not prove the limits.
