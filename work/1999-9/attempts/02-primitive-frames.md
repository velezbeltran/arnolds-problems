# 1999-9 · Elementary positive proportion via primitive frames

**Candidate proof, 2026-12-29 UTC.** [Catalog record](../../../catalog/1999/1999-9.json). [Statement p. 129](../../../book/arnolds-problems.pdf#page=144), [joint comment pp. 614–616](../../../book/arnolds-problems.pdf#page=628). Fix \(n=d+1\ge3\). Sample ordered primitive tuples uniformly in \([M,2M)^n\cap\mathbb Z^n\) for integer \(M\to\infty\). This is one expanding-domain interpretation, consistent with the neighboring comment on p. 616. Let \(K\) be the least conductor and \(R\) the fraction of integers in \(0,\ldots,K-1\) admitting at least one nonnegative integral representation. The first issue beyond this claim is identifying the whole limiting law. No assertion is made for arbitrarily shrinking sampling windows.

## Claim

For every fixed \(0<\epsilon<1/2\), put \(\eta=\epsilon/(100d)\), \(D=d(d+1)\). Then
\[
 \liminf_{M\to\infty}\Pr\{R>1/2-\epsilon\}
 \ \ge\ (3/2)^{d+1}(2\eta/d)^D\prod_{j=2}^{d}\zeta(j)^{-1}>0.
\]
In particular \(n=4,\epsilon=1/5\) gives the requested threshold 0.30. The bound is deliberately small. The point is that it is independent of \(M\). At the other extreme \(R\le 1/2\) follows by pairing every represented integer with its complement to \(K-1\), which must be absent.

## Primitive frame count

For a bounded Jordan measurable region \(U\subset\mathbb R^{d\times(d+1)}\), the integer matrices in \(TU\) with coprime maximal minors number
\[
 (\operatorname{vol}U)T^D\prod_{j=2}^{d+1}\zeta(j)^{-1}+o(T^D).
\]
The factor is classical, see G. Maze, J. Rosenthal and U. Wagner, [Natural density of rectangular unimodular integer matrices](https://arxiv.org/pdf/1005.3967), Proposition 1 and Lemmas 2–3. Here is a direct tail argument also covering translated boxes and continuous weights.

At a fixed prime \(p\), choosing independent rows successively gives the full rank fraction \(\prod_{j=2}^{d+1}(1-p^{-j})\) over the finite field. The Chinese remainder theorem and Riemann sums give the product for any finite set of primes. For \(P<p\le T\), put the region in a cube of side \(O(T)\). Each residue matrix has \(O((T/p)^D)\) lifts. The bad fraction is at most \(\sum_{j=2}^{d+1}p^{-j}\le 2p^{-2}\), so these primes together cost \(O(T^D/P)\).

The union over \(p>T\) costs \(O(T^{D-1})\), by induction on \(d\). Write the matrix as \([B\mid b]\) with \(B\) square. Singular \(B\) over the rationals can be discarded at that cost by the polynomial zero bound on boxes (induct on the variables, separating the zeros of a nonzero leading coefficient). If \(B\) has rank at most \(d-2\) modulo some such prime, its first \(d-1\) rows form a bad rectangular matrix, covered by induction with all other entries free. This case is empty for \(d=1\). Otherwise any offending prime divides \(0\ne\det B=O(T^d)\), giving \(O_d(1)\) candidates for each fixed \(B\) as \(T\to\infty\). For each, \(b\) must belong modulo \(p\) to a hyperplane, giving \(O(T^{d-1})\) choices by fixing all but one coordinate. This proves the claimed tail without an interchange of uncontrolled infinite sums. Let \(P\to\infty\). Continuous compactly supported weights follow by step function approximation. Ordinary Möbius inversion gives \(M^n/\zeta(n)+o(M^n)\) primitive tuples in the sampling box.

## From frames to distinct tuples

Take \(T=(3M/2)^{1/d}\). Choose the frame \([B\mid-b]\) within entrywise distance \(T\eta/d\) of \(T[I\mid-\mathbf1]\), with coprime maximal minors. Write \(B/T=I+E\), \(b/T=\mathbf1+e\). Both row and column sum norms of \(E\) are at most \(\eta\), and \(\|e\|_\infty\le\eta\). Set
\[
 q=\det B,\qquad w=B^{-1}b,\qquad a=(qw,q).
\]
These are the signed maximal minors by Cramer's rule, hence integral and primitive. The determinant lies between \(T^d(1-\eta)^d\) and \(T^d(1+\eta)^d\), by the eigenvalue bounds and positivity along \(I+tE\) for \(0\le t\le1\). Also \(\|w-\mathbf1\|_\infty\le 2\eta/(1-\eta)\le 3\eta\). Thus all entries lie strictly between \(M\) and \(2M\).

With row coefficients, the lattice \(\Lambda=\{x\in\mathbb Z^d:xw\in\mathbb Z\}\) equals \(\mathbb Z^d B\). Indeed the inclusion follows from \(Bw=b\), and both indices are \(q\) since \(x\mapsto qxw\pmod q\) is onto by primitivity. Equal tuples arising from two frames therefore force \(B'B^{-1}\) integral. Its row sum distance to \(I\) is at most \(2\eta/(1-\eta)<1\), hence it is \(I\), and \(b'=b\). This proves injectivity. In particular the frame count gives precisely the lower bound claimed after division by the number of sampled tuples. It remains to check the represented fraction for every chosen frame.

## Uniform control of mean and extremum

For each residue \(r\pmod q\), denote the least representable member by \(A_r\). It is the minimum of \(qxw\) on the corresponding coset of \(\Lambda\) with \(x\in\mathbb Z_{\ge0}^d\). Adding copies of \(q\) then fills the progression. Counting absent terms in each progression gives
\[
 K=\max_r A_r-q+1,\qquad
 (1-R)K=q^{-1}\sum_r A_r-(q-1)/2.
\]
Thus repeated representations never increase the count.

The rows \(u\in[0,1)^d\) with \(uB\in\mathbb Z^d\) form a finite subgroup modulo one of order \(q\), and \(uB\) runs over coset representatives. Each \(u_i\) is uniform on a finite cyclic subgroup, so its mean is at most \(1/2\). Translate all representatives by the integer row \(\lceil T\eta\rceil\mathbf1^t\), merely permuting residues. Each resulting \(x_i/T\) lies between zero and \(u_i+2\eta+1/T\), since \(|(uE)_i|\le\eta\). Consequently
\[
 \frac{q^{-1}\sum A_r}{qTd}\le (1+3\eta)(1/2+2\eta+1/T).
\]

For the maximum, take \(x_*=\lfloor T(1-5d\eta)\rfloor\mathbf1^t\). Any competing nonnegative representative \(y=x_*+zB\) with \(yw\le x_*w\) has \(\|y\|_1/T\le d(1+3\eta)/(1-3\eta)<2d\). Thus
\[
 \|z\|_1\le(\|y\|_1+\|x_*\|_1)/(T(1-\eta))<4d.
\]
If any \(z_i\le-1\), then \(y_i/T\le1-5d\eta-1+4d\eta<0\), impossible. But for \(z\ge0\), \(z\ne0\) one has \(zBw=zb>0\). Hence \(x_*\) realizes its residue minimum and
\[
 \frac{K}{qTd}\ge (1-3\eta)(1-5d\eta-1/T)-1/(Td).
\]
Uniformly, the limsup of the gap fraction on these frames is at most
\[
 \frac{1/2+5\eta}{1-7d\eta}<1/2+\epsilon.
\]
This proves the claim. Distinctness or sorting of generators does not change the asymptotic statement because ties cost \(O(M^{n-1})\) tuples and the event is symmetric.

**Verification status.** Hand derivation, no numerical estimates used as evidence. This route avoids probabilistic independence of semigroup statistics and the interpretation of a ratio of totals in [Fel, §5.2](https://arxiv.org/pdf/math/0512637v1). Independent audit of the new argument remains appropriate.
