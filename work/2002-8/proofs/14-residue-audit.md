# [2002-8](../../../catalog/2002/2002-8.json) · Congruence and ordinary-mean audit · 2026-12-29 UTC

**Verdict.** I checked [11-residues](../attempts/11-residues.md) at SHA-256 `e6129f1e128f4267749232e34473e49588f422e9bc6b00744360190fcc9485f6` and [15-radial-comparison](15-radial-comparison.md) at `55d7abf9cb80788a872ac8dcacf1830a1dfdf30f054fb1364268c6eda66b27a0`. Both candidate arguments pass this review for fixed modulus, irreducible order on \(k\ge2\) labels, ordered positive integral inputs and the stated cutoff hypotheses. The first unresolved step is passage from arithmetic means to individual large totals. No claim of a pointwise progression limit follows.

## Independent radial argument

Here is a way to remove the need for unnormalized cone ergodicity while retaining arbitrary irreducible orders. It combines the martingale estimate of [§8 of the paper](../paper.tex) with slot 15's radial comparison. Only projective recurrence is needed. For a fixed initial state write \(f_v\) for jointly extracted ordinary grid densities in its residue classes modulo \(m\), bounded between zero and one. For every inverse loop \(D\) one has \(f_{Dv}(Dx)=f_v(x)\) almost everywhere in the full cone by the exact branch bijection. Write \([x]=x/|x|_1\), and on the unit simplex define
\[
 g_{v,b}(x)=b^{-1}\int_0^b f_v(tx)\,dt
\]
for positive rational \(b\). Fubini justifies all these identities simultaneously for countably many loops, moduli and endpoints.

Fix a strictly positive loop \(P\). At almost every direction \(x_0\) in its cylinder, there are infinitely many disjoint returns to this cylinder by [Viana, Theorem 4.1 and Lemma 4.16, pp. 121, 136](https://w3.impa.br/~viana/out/ietf.pdf#page=136). Along the prefixes ending in these returns, write the inverse products \(D=BP\), taking a subsequence with one residue matrix \(D_0\bmod m\). Normalized columns contract in diameter by a fixed factor at each disjoint occurrence of \(P\). The atom centroids therefore recover the point on the measurable shrinking event. Bounded martingale convergence for \(g_{v,b}\) and its square gives mean square convergence to \(g_{v,b}(x_0)\) on those atoms, simultaneously for every \(v,b\).

For any fixed inverse loop \(U\), the pushforward of uniform simplex measure by \(x\mapsto[DUx]\) is supported on the \(D\)-atom with density bounded above relative to uniform probability there, by a constant depending on \(P,U\). Indeed the column sums of \(D\) have bounded ratio, the Jacobian is \(|DUx|_1^{-k}\), and the atom's volume relative to the simplex is at most the negative \(k\)-th power of the smallest column sum of \(D\). Thus for \(U\equiv I\bmod m\),
\[
 g_{D_0v,b}([DUx])=
 \frac{|DUx|_1}{b}\int_0^{b/|DUx|_1} f_v(tx)\,dt
 \longrightarrow g_{D_0v,b}(x_0)
\]
in mean square over uniform \(x\).

Let \(A=I+N\) be the loop of successive top wins through the entire losing suffix. The winner adds each suffix coordinate once, so \(N\ge0\), \(N\ne0\), \(N^2=0\). Choose arbitrary positive integers \(p,q\) and put \(U=A^{jmp},V=A^{jmq}\). Both are identity modulo \(m\). For every interior \(x\),
\[
 \frac{|DUx|_1}{|DVx|_1}
 =\frac{|Dx|_1+jmp|DNx|_1}{|Dx|_1+jmq|DNx|_1}
 \longrightarrow p/q
\]
as \(j\to\infty\), uniformly in the return prefixes \(D\) since \(|DNx|_1/|Dx|_1\) is bounded below by a positive constant depending on \(x,P\). Compare the last integral averages for \((U,b)\) and \((V,bq/p)\). Their interval endpoints have ratio tending to one. The absolute difference is bounded by twice one minus the smaller-to-larger length ratio, uniformly in \(D\). Integration and dominated convergence give an error tending to zero with \(j\). First take the return-prefix limit with \(j\) fixed, then let \(j\to\infty\). No uniformity of the earlier Jacobian estimate in \(j\) is required. This gives
\[
 g_{D_0v,b}(x_0)=g_{D_0v,bq/p}(x_0).
\]
All rational endpoints give the same average, so by continuity of the indefinite integral and differentiation the density is constant along almost every such ray. The loop \(P\) maps the full cone onto the cylinder cone and permutes residue classes, extending radial constancy to almost every direction. The variance argument of §8 now gives constancy on the simplex and invariance under every loop. This reasoning involves no entropy assumption.

The alternative input in slot 11 is valid as stated. [Miernowski and Nogueira, §6 and Theorem 6.3, pp. 12–14](https://arxiv.org/pdf/1104.3980#page=14) explicitly use the *unnormalized* cone, \(k\ge2\), and Lebesgue ergodicity. The sorted densities and squared dilation difference descend to the reduced class by relabelling. The squared difference for each dilation is almost surely constant, taking values in a fixed finite set. Integrating over a box gives a continuous representative as a function of the dilation, forcing it to vanish. No common exceptional set for uncountably many dilations is needed because Fubini suffices.

## Orbit checks

The insertion and deletion of a zero-length winner at a tie are legitimate. Inverse induction maps the new zero coordinate to a positive one, and the two old tied intervals are disjoint since they occupy the distinct final labels. The shorter active pattern must be irreducible during a transitive reduction. The transvections for its principal submatrix act on the subspace with the deleted coordinate zero. For \(B=I+e_w e_l^t\), \(B^t\Omega B=\Omega'\), and conjugation sends the loser direction to \(e_l+e_w\), in the unit orbit. Every label can become an endpoint by the terminal-segment argument. A path up to its first appearance fixes its unit vector, so conjugating a full suffix loop supplies the corresponding shear. Inverses of loops act by nonnegative words on a finite residue set. Positivity of a real loop follows from the monoid span and connectivity argument in slot 11.

The minimal-support argument at odd primes works even at 3. If two neighbors have to be cleared after one insertion, the second translation has nonzero slope in the inserted value, excluding at most one of at least two nonzero field elements. An isolated supported entry with an available neighbor can be replaced by any nonzero value, so cancellation at a distance-two common neighbor cannot obstruct the reduction. The shortest-path lifting directions have one coefficient paired nontrivially with the starting unit and span by successive differences. At \(p=2\) the square of the first-order lifting increment vanishes modulo \(2^a\) for \(a\ge2\), as required. The argument does not incorrectly identify the binary orbit with the whole complement of the kernel.

**Finite adversarial checks.** Run `python3 work/2002-8/experiments/14-orbits.py` with Python 3.10 or later. It enumerates shear orbits, compares cardinalities and necessary local restrictions, then constructs literal permutations through total 12 and tests residue membership for every transitive example. All irreducible orders were included. The output columns are labels, orders, compositions tested and transitive cases.

```
2 1 66 45
3 3 660 416
4 13 6435 3154
5 71 56232 20750
```

The moduli were 2 through 9 at two to four labels and 2 through 6 at five labels. No counterexample appeared. These checks do not establish the asymptotics.

## Ordinary means and normalization

The denominator for slot 11's progression contribution is \(X\), whereas slot 15 uses \(X/d\). The formulas agree. Partial summation of the weighted count against the reciprocal binomial gives endpoint and integral contributions in ratio \(1:(k-1)\). If one only has an extracted limit at scales \(X_j\), use convergence on each scaled simplex of radius \(t\) for \(tX_j\), and truncate \(t\) away from zero before applying dominated convergence. Knowing one scalar cumulative limit just along a sparse sequence would not suffice without the full-region conclusion. For cyclic lifts, \(bm\equiv a\pmod d\) requires \(g=\gcd(b,d)\mid a\); the remaining progression has modulus \(d/g\), giving the factor \(g/b\) before the composition weight. Domination by \(d b^{-k}\) works even at \(k=2\). The reversal local factors at odd primes distinguish the alternating kernel line of odd size from the zero radical of even size.

## Removing the cutoff hypothesis by reducing regular marked points

**Candidate strengthening.** For every irreducible pattern the total transitive density \(\alpha\) exists and is positive, using the ordinary unmarked stratum input of §8 and the constancy argument above. Take simultaneous subsequential limits for all orders at a given alphabet size. The unrestricted transitive densities are constant on the full cone by summing the residue result. They agree across any Rauzy move by the open-branch identity. They also agree under interchanging rows, reflecting both rows together, and renaming labels. These operations take inverses, conjugate by order reversal, or permute coordinates.

Use induction on the number of labels, starting at two where transitivity means coprime block lengths and the cutoff probability tends to \(1/\zeta(2)\). If consecutive input blocks remain consecutive in the same order, merge them. Irreducibility persists, and at merged length \(w\) there are \(w-1\) original choices. Testing on the simplex of total less than one therefore integrates the merged coordinate against the lower-dimensional constant density, as follows by scaling the weight by \(1/X\) and neglecting the \(-1/X\) term. The integral of that coordinate is \(1/k!\) in dimension \(k-1\). Thus the original density agrees with the lower-dimensional one.

To see which orders reduce to this case, write \(\pi(i)\) for output position. In the suspension polygon, top vertices \(T_i\) and bottom vertices \(B_i\) record prefixes through the \(i\)-th block in each order. Set \(L=T_0=B_0\), \(R=T_k=B_k\). The edge identifications join \(T_{i-1}\) to \(B_{\pi(i)-1}\) and \(T_i\) to \(B_{\pi(i)}\). This graph has degree two. A class with angle \(2\pi\) has exactly two nonextreme vertices. See [Viana, §2.4, pp. 50–53](https://w3.impa.br/~viana/out/ietf.pdf#page=51). Directly, choose imaginary increments \(\varepsilon(\pi(i)-i)\). Proper top prefix heights are positive and bottom ones negative by irreducibility, so the polygon is simple. As \(\varepsilon\) decreases to zero every nonextreme vertex contributes angle \(\pi\) in the limit and both extremes contribute zero. Each total class angle is a constant integer multiple of \(2\pi\).

A regular class has one interior top vertex \(T_j\) and one interior bottom vertex, since each extreme is adjacent to one of each and the two extremes are never adjacent. Its possibilities are the following, also compare [Kontsevich–Zorich, Appendix A.3, pp. 36–37](https://arxiv.org/pdf/math/0201292#page=36).

* With no extreme, the two parallel identifications give a preserved consecutive pair.
* With \(R\) alone, \(\pi(j)=k\) and \(\pi(j+1)=\pi(k)+1\). One top win moves \(j\) just after \(k\) in the output, immediately before \(j+1\). This creates the required pair.
* With \(L\) alone, \(\pi(j+1)=1\) and \(\pi(1)=\pi(j)+1\). Reflect both rows to obtain the previous case.
* With both extremes, \(\pi(j)=k\), \(\pi(j+1)=1\) and \(\pi(1)=\pi(k)+1\). When \(j>1\), a top win inserts \(j\) just before 1 in the output and keeps the first output label \(j+1\). This gives the left-end equations and hence a reduction. When \(j=1\), first swap rows and relabel in input order, replacing \(\pi\) by its inverse and \(j\) by \(k-1>1\).

The prescribed top win here relates limiting constants on an open branch. It need not act on every original integer vector.

When no regular class exists, the suspension has only genuine singularities. [Delecroix, Theorem 3.19](https://www.numdam.org/article/AIF_2013__63_5_1651_0.pdf#page=26) identifies its component. Every internal cut is a genuine discontinuity since a preserved pair would have provided a regular class. More explicitly, the images of adjacent input blocks meet in their original order only for such a pair. The band identification in §8 therefore applies. [Delecroix et al., Theorem 1.14 and Corollary 1.15](https://arxiv.org/pdf/1612.08374#page=16) give the cumulative one-band proportion. Its positivity follows from [Kontsevich–Zorich, Lemma 18](https://arxiv.org/pdf/math/0201292#page=30) and [Delecroix et al., Theorem 1.3](https://arxiv.org/pdf/1612.08374#page=12). Dividing the one-band asymptotic by \(\zeta(k)\) via Möbius inversion gives the transitive density at this stage. Thus every possible subsequential constant is fixed and positive, including in the presence of regular markings after the reductions above.

The simplified cyclic factors appended in slot 15's SHA-256 `dc356594eec8070d2460d79305263047d8761a8edc6abf7b42d4549e8bbffc32` also check out. At even \(k\) and odd prime \(p\), the nonterminal local summands are \((1-z)z^j\) with \(z=p^{1-k}\) and the terminal summand is \(z^v\), so cancellation is exact.

The second part of `14-orbits.py` computes the vertex graph directly and checks that the stated moves yield an irreducible order with a preserved consecutive pair for every regular class at 3–8 labels. The additional output gives the alphabet size, irreducible orders and orders with at least one regular class. Two labels are counted separately as the base case.

```
suspensions 2 1 1
suspensions 3 3 3
suspensions 4 13 6
suspensions 5 71 56
suspensions 6 461 296
suspensions 7 3447 2320
suspensions 8 29093 19253
```
