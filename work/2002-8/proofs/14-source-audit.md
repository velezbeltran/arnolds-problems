# [2002-8](../../../catalog/2002/2002-8.json) · Independent source audit · 2026-12-29 UTC

**Status.** Partial verification. For the reversal of three positive, internally ordered blocks, take the uniform distribution on ordered triples of sum exactly \(n\). The targets are the proportion conjugate in \(S_n\) to a translation modulo \(n\), the proportion transitive, and the extension to the partition of cycle lengths for arbitrary prescribed block order. **First gap.** None of the general interval exchange results inspected below establishes a law of individual cycle lengths on each exact-total slice in arbitrary dimension.

## Printed scope

I checked the English statement on p. 144 and the comments on p. 626 against the scan indices 159 and 640. The second page has an unsigned source heading followed by a signed V. I. Arnold heading. The location table and catalog at the start of this audit record only the signed one. The unsigned note identifies problem 8 of the January 2002 seminar list. This discrepancy was reported to the coordinator.

The binomial count fixes positive ordered parts. The general question also specifies a random decomposition of \(n\), without an explicit probability law. Repeated encodings can matter if adjacent blocks stay consecutive in order. A claim for uniformly weighted decompositions should say so. Reversing the choice of active versus passive permutation inverts the map, with no change in its cycle type.

Arnold's remark about rotation equivalence and his example of 22 transitive cases among 45 at \(n=11\) support the conjugacy reading. Literal translation in the original numbering is impossible here. In the old-to-new convention the offsets on the first two blocks differ by \(a+b\), strictly between zero and \(n\). A permutation with \(h\) equal cycles is conjugate to addition of \(h\) mod \(n\), since the latter has exactly \(h\) cycles of length \(n/h\). For comparison, with a uniform element of \(S_n\), counting unordered cycles up to cyclic shift gives
\[
 \Pr(\text{cyclic})=\sum_{h\mid n} \frac{1}{h! (n/h)^h}
 =\frac{1}{n}+O(n^{-2}).
\]
Indeed each term for \(h\ge2\) is at most \(h^2/(n^2h!)\). This checks the side observation on p. 626, where the denominator changes to \(n!\).

## Exact total and prior results

* I. Pak and A. Redlich, [Long Cycles in abc-Permutations](https://www.math.ucla.edu/~pak/papers/abc4.pdf), author version dated 8 May 2007, journal publication 2008. Page 1 defines a long cycle as a single cycle, gives the gcd criterion in Lemma 1 and the fixed-total limit \(1/\zeta(2)\) in the Main Theorem. The abstract's claim of resolving Arnold's problem has this narrower scope.
* D. Baygushev, [On Geometry of Young Diagrams for Arnold Permutations](https://doi.org/10.1134/S1995080212020023), Lobachevskii Journal of Mathematics 33 (2012), 109–114. The [author copy](https://www.sch2.ru/images/Metod_materials/Baygushev_paper.pdf) spells the surname Baygoushev and has different pagination. All theorem and page locators here use that copy. Theorem 1 on p. 5 gives \(H=\gcd(a+b,b+c)\). Its remark on p. 6 identifies cycles as complete congruence classes. Corollary 1 on pp. 6–7 gives the fixed-\(h\) asymptotic mass \(1/(h^2\zeta(2))\), with exactly the open triangle of primitive lattice points. Theorems 3–4 on p. 7 state that row lengths differ by at most one and the diagram is determined by height at fixed area.
* As a consequence the cyclic event is exactly \(H\mid n\). Pointwise convergence of the height masses already implies convergence in total variation: truncate at \(M\), use convergence on the finite set and its complement, then send \(M\) to infinity using that the limit sums to one. Therefore the cyclic probability is \(\sum_{h\mid n}h^{-2}/\zeta(2)+o(1)\), even for this moving event. In particular primes and factorials give the two extreme subsequential limits. This consequence is immediate from prior results. I did not find the moving-divisor formula stated explicitly in the listed sources.
* Baygushev's Theorem 5 and Table 1 on pp. 8–9 discuss averages, including the same leading height and longest-row terms. Its displayed step replacing all masses by their fixed-height asymptotics for arbitrary functions requires justification. For example \(f(h)=h^3\) heavily weights the moving tail. The last half of the support contains only the coprime pair \((1,1)\) at each \(n/2<h<n\), giving exact mass \(1/\binom{n-1}{2}\) there. The contribution to the third moment from these heights alone is asymptotic to \(15n^2/32\), greater than the extrapolated \(n^2/(2\zeta(2))\). Theorem 6 on p. 9 describes a union of rescaled diagrams, a different object from a random normalized partition.

## Test of vertical asymmetry

The English manuscript, Theorem 5 and Table 1, and D. A. Baygushev's [Russian appendix](https://sch2.ru/images/Metod_materials/teoria_chisel.pdf#page=225), definition on p. 218 and Theorem 6(4) with table on p. 225, give \(1/\zeta(2)\) for the limiting mean of \(H/W\), where \(W\) is the longest row. I checked those versions visually. I could verify only the [publisher abstract](https://www.pleiades.online/abstract/lobjmat/12/lobjmat0109_abstract.pdf) for the journal edition.

Here is a direct check yielding a different constant. For \(n/(m+1)<h<n/m\) the number of triples at height \(h\) is \(A_m=\sum_{i\le m}\varphi(i)\). Indeed after dividing the two coordinates in the triangle below by \(h\), the primitive pair \((i,j)\) has \(1\le i\le m\) and \(m-i<j\le m\). This interval supplies a complete residue system modulo \(i\). In that range \(W=m+1\), so summing \(h/(m+1)\) over the range and normalizing gives
\[
 \lim_{n\to\infty}\mathbb E(H/W)
 =\sum_{m\ge 1}\frac{A_m}{m+1}
  \left(\frac1{m^2}-\frac1{(m+1)^2}\right).
\]
At each height there are at most \((n/h)^2\) pairs and \(h/W\le h^2/n\), so each height contributes \(O(1/n)\). This removes the finitely many endpoints through \(m=M\) and bounds all remaining heights \(h\le n/(M+1)\) by \(O(1/M)\) in aggregate. The first eleven terms alone, using \(A_m=1,2,4,6,10,12,18,22,28,32,42\), sum to \(6509523245231/10650001824000>0.611>6/\pi^2\).

## Stress test of the finite formulas

Pak and Redlich's Lemma 2 (author PDF p. 3) uses closed triangle boundaries and a finite product over primes. Neither the product nor the normalization is an exact probability here. At \(n=3\) the only triple is \((1,1,1)\), which has gcd 2 and is not transitive. The displayed product over primes below 3 gives \(1-2/12\). Even with the correct probabilities for each prime the events are dependent. At \(n=5\), among six triples exactly three have even gcd, one has gcd 3, and none has gcd divisible by 6, so multiplying complementary marginal probabilities fails.

The authors' [erratum dated 15 February 2010](https://www.math.ucla.edu/~pak/papers/abcfix.pdf), p. 1, uses a Möbius sum instead. Its claim that the error is always positive fails with its own formula at \(n=5,k=3\), since \(2/30-1/9<0\). Also an exact finite truncated rational sum cannot equal the full Euler product for \(1/\zeta(2)\). The limit is sound with the following independent repair. Count
\[
 D_k=\#\{1\le x,y<n:\ x+y>n,\ k\mid x,y\}
 =\binom{\lfloor(n-1)/k\rfloor+1-\mathbf1_{k\mid n}}{2}.
\]
Indeed after division by \(k\) the maximum coordinate is \(m=\lfloor(n-1)/k\rfloor\) and the sum must exceed \(m+\mathbf1_{k\mid n}\). Thus \(D_k=n^2/(2k^2)+O(n/k)\) uniformly for \(1\le k\le n\). Sum \(\mu(k)D_k\) with the usual Möbius sign, divide by \(\binom{n-1}{2}\), and bound the discarded tail by \(\sum_{k>n}k^{-2}\). The result is the claimed limit with absolute error \(O((1+\log n)/n)\).

## Size cutoffs and bands

V. Delecroix, É. Goujard, P. Zograf and A. Zorich, [Square-tiled surfaces of fixed combinatorial type](https://arxiv.org/pdf/1612.08374), Theorem 1.14 and Corollary 1.15, pp. 15–16, especially (1.13), sample lattice points on an increasingly fine grid in a full-dimensional region of lengths. The corollary concerns numbers of bands of periodic orbits. A simplex interior models a cutoff on total size. A simplex face alone has zero ambient volume. The theorem does not justify passage to that face by subtracting adjacent cumulative asymptotics without error control.

A. Zorich, [Lecture 11](https://webusers.imj-prg.fr/~anton.zorich/Lectures2026/2026_M2_11.pdf) (7 April 2026), slides 15, 20 and 22, PDF pp. 28, 33, 35, respectively, uses a cutoff of at most \(N\), identifies one band with cyclicity for CBA, and states the general full-dimensional grid result. [Lecture 12](https://webusers.imj-prg.fr/~anton.zorich/Lectures2026/2026_M2_12.pdf) (9 April 2026), slide 4, attributes a factor \(\zeta(d)\) relating cyclic and transitive asymptotic proportions for irreducible nondegenerate orders on \(d\) blocks to the same authors. For three blocks this agrees with counting triples under a cutoff. If \(T(m)\) counts transitive triples, cyclic triples through size \(N\) number \(\sum_{h\le N}\sum_{m\le N/h}T(m)\) by division by the common height. Since \(T(m)\sim m^2/(2\zeta(2))\) and \(T(m)\le m^2\), division by \(\binom N3\) gives \(\zeta(3)/\zeta(2)\) by dominated convergence. A fixed-total slice instead restricts \(h\) to divisors.

### A consequence for general orders

Here is a candidate obstruction at exact totals for nonidentity orders meeting Corollary 1.15, with positive one-band proportion \(p_1\). For ordinary strata, positivity follows from M. Kontsevich and A. Zorich, [Connected components of the moduli spaces of Abelian differentials](https://arxiv.org/pdf/math/0201292), Lemma 18, p. 30 (existence of a one-cylinder diagram in each component), and Delecroix et al. above, Theorem 1.3, proof pp. 12–13 (strictly positive contribution of a realizable diagram). Use the open simplex with total less than one. Write \(F(N)\) for one-band compositions with total below \(N\). Then \(F(N)\sim p_1N^k/k!\).

A single band gives equal cycle lengths because the interior points have a common period, and for integral lengths the exchange on unit-interval midpoints gives the discrete permutation. Band count is unchanged by scaling. Multiplying all lengths by \(d\) duplicates every cycle \(d\) times, seen by separating positions by their residues modulo \(d\). Consequently the one-band compositions with a common length divisor greater than one are cyclic and intransitive. Their count is
\[
 F(N)-\sum_{d\ge1}\mu(d)F(N/d)\sim
 \frac{p_1N^k}{k!}\big(1-1/\zeta(k)\big)
\]
by inclusion-exclusion on the gcd of the block sizes and domination by a constant times \(N^k d^{-k}\). The exact-total gap between cyclic and transitive probabilities therefore has limsup at least \(p_1(1-1/\zeta(k))\) by weighted averaging. It vanishes on primes since an equal-cycle permutation there is either transitive or the identity. Thus simultaneous convergence fails, without deciding which individual limits fail. This argument uses only the forward implication from one band to equal cycles. For example four singleton blocks in reverse order have two cycles of length two, with the four distinct displacements \(3,1,-1,-3\) forcing separate period-two bands.

## Additional checks of the draft

C. Sanna, [On the closure of the image of the generalized divisor function](https://arxiv.org/pdf/1507.08091), example after Theorem 1.1, p. 1, supplies precisely the three intervals for \(\sigma_{-2}\) used in the draft. Multiplying a fixed argument by successively larger primes coprime to it approximates its value by multiplicativity. Hence taking the closure gives the full set of subsequential limits at unbounded arguments.

For the structural reduction to rank two, compare X. Li and G. Yu, [The skew-rank of oriented graphs](https://cfc.nankai.edu.cn/_upload/article/files/a2/6c/13dd3d364f9ebbcd4a9072ff7912/5d0d05f4-254c-4b56-b790-42dff7a688cf.pdf), manuscript of 23 August 2014, Theorem 3.3. They characterize connected oriented graphs of order at least five with skew rank two via complete bipartite or tripartite underlying graphs and even orientation of all four-cycles. For an inversion graph oriented from earlier to later positions, every part of such a connected graph is consecutive. Otherwise \(i<j<k\) with \(i,k\) in one part and \(j\) outside forces inversions \(ij,jk\) and thus the impossible inversion \(ik\). Each part keeps its internal order, and all parts reverse. This graph precedent covers the structural ingredient for these sizes. Any lifting to random subdivisions at exact total needs its own argument.

Searches in English and Russian covered the names above, long cycles, cyclic versus transitive interval exchanges, Young diagrams, and Arnold permutations. These results delimit the reviewed sources. No priority claim is justified by a search miss. The audit used web search, text extraction and visual inspection of the erratum and book. I cross-checked the small examples by enumerating the pairs in the displayed triangle using Python’s math.gcd and checked the asymmetry lower bound by summing with fractions.Fraction. No computer algebra is required.
