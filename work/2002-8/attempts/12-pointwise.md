# [2002-8](../../../catalog/2002/2002-8.json) · A pointwise transport asymptotic

**2026-12-29 · Candidate proof.** For the uniform ordered positive three-part composition of each fixed $n$, reverse the three blocks and sort the normalized cycle lengths decreasingly. The target is the exact first-order $W_1$ distance of this law from its limit for **every** sufficiently large $n$. The metric on row lists is $\ell^1$, padding with zeros. This route strengthens the average upper estimate in [12-transport](12-transport.md). I use its elementary §1 geometry and the exact enumeration in [12-rotation](12-rotation.md), following pp. 144 and 626 of the book. The first unresolved strengthening is the optimal pointwise remainder or a pointwise equivalent for height total variation, whose test functions need not have the variation bound below. No estimate for other block orders is asserted.

## Claim

Write $\kappa=1/\zeta(2)$, $L=\log n$ and
$$
 E(L)=L^{2\sqrt2/3}(\log L)^{\sqrt2/3}=o(L).
$$
Let $D_n=\gcd(a+b,b+c)$, $p_n(d)=\Pr(D_n=d)$ and $p(d)=\kappa/d^2$. Denote by $u_d$ the list of $d$ equal entries $1/d$. Set $U=\sum_{d\ge1}p(d)\delta_{u_d}$, $U_n=\sum_dp_n(d)\delta_{u_d}$, and let $P_n$ be the actual normalized diagram law. Then
$$
 nW_1(U_n,U)\ll E(L),\qquad
 nW_1(P_n,U)=\frac{\kappa}3\log n+O(E(L)).
$$
In particular the leading term comes from rounding individual rows even along totals with exceptionally many divisors.

The key is a uniform estimate on signed discrepancies. A real test sequence $f$ on positive integers is admissible here if $|f|\le1$ and on every dyadic interval $[2^j,2^{j+1})$ its total variation over integers is at most 4. We will prove
$$
 \left|\sum_{d\ge1} n\left(p_n(d)-\frac{\kappa}{d^2}\right) f(d)\right|\ll E(L). \tag{1}
$$
The implied constant is independent of $f$, which may depend on $n$. Normalized indicators of arbitrary intervals are among these tests.

## 1. Two external estimates and the totient remainder

Write $\mu$ for the Möbius function, $\Omega$ for the number of prime factors with multiplicity, and $z=1/\sqrt2$. The two elementary-looking bounds from the Selberg–Delange method needed here are
$$
 \sum_{a\le x}\mu(a)z^{\Omega(a)}\ll \frac{x}{\log^{1+z}(2x)},\qquad
 M(x)=\sum_{a\le x}\mu(a)\ll_B \frac{x}{\log^B(2x)}\quad(B>0). \tag{2}
$$
For both use R. de la Bretèche and G. Tenenbaum, [Remarks on the Selberg–Delange method](https://doi.org/10.4064/aa201024-26-5), [corrected text, Theorem 1.2, (1.11)–(1.12) and (1.10)](https://arxiv.org/pdf/2010.12929), p. 3. Choose $\varrho=-z$ and $-1$ respectively. In both cases $f(p)-\varrho=0$, so (1.2) holds for arbitrary $A$. The class $\mathcal F(1,3/4)$ follows from the prime harmonic sum estimate, square summability of $p^{-3/4}$ and vanishing on proper prime powers. For $\varrho=-1$ all displayed expansion coefficients vanish by the reciprocal Gamma factor. Taking $A$ large proves (2). The implied constants below need only fixed powers.

The second input, used in §3, is Y. Suzuki, [On error term estimates à la Walfisz for mean values of arithmetic functions](https://arxiv.org/pdf/1811.02556v2), Lemma 14, p. 25, and hypotheses (V1)–(V3) on p. 3. With $\psi(t)=\{t\}-1/2$, $A=6$, $C=2$, and $v=1$ or $\mu$, it gives
$$
 \sum_{P<j\le P'}v(j)\psi(Q/j)\ll P(\log Q)^{-6}
 \tag{3}
$$
for $4\le P<P'\le2P$ and
$$
 \exp(B_0(\log Q)^{2/3}(\log\log Q)^{1/3})
 \le P\le Q/(\log Q)^{50}
$$
when $Q$ is sufficiently large. Indeed $2A+12C+14=50$, the absolute values are at most one, and each function is constant on the primes. This proof invokes the estimate as stated in the cited manuscript.

Put $\Phi(t)=\sum_{j\le t}\varphi(j)$ and $R(t)=(\Phi(t)-\kappa t^2/2)/t$ for $t\ge1$. We need
$$
 R(t)=-\sum_{j\le t}\frac{\mu(j)}j\psi(t/j)+O(\log^{-2}(2t)). \tag{4}
$$
For clarity, $2\Phi(t)-1=\sum_{j\le t}\mu(j)\lfloor t/j\rfloor^2$ by counting coprime points. Expanding the square gives the claimed main term. The residual terms, up to factors of $1/2$, are $1/t$, $t\sum_{j>t}\mu(j)/j^2$, $\sum_{j\le t}\mu(j)/j$ and $t^{-1}\sum_{j\le t}\mu(j)\{t/j\}^2$. The two unweighted-by-fractional-part sums have the desired bounds by (2) and partial summation, using $\sum_{j\ge1}\mu(j)/j=0$ by continuity from $1/\zeta(s)$ as $s\downarrow1$ with (2). In the last sum discard $j\le t/\log^3 t$ at cost $O(\log^{-3}t)$ after scaling. On the rest $\{t/j\}^2$ has variation $O(\log^3 t)$ by splitting at integer values of $t/j$. Partial summation with (2) proves (4), enlarging constants on bounded intervals.

The count in [12-rotation](12-rotation.md) gives
$$
 \sum_d n(p_n(d)-p(d))f(d)
 =2\sum_{d\le n}\frac{f(d)}d R(n/d)+O(1+\sigma_{-1}(n)).
$$
Indeed the count is $\Phi(n/d)-2\mathbf1_{d\mid n}\varphi(n/d)+\mathbf1_{d=n}$ for $1\le d\le n$, and the omitted tail, normalizer change and divisor corrections give the stated error. Here $\sigma_{-1}(n)\ll\log(2L)$ by bounding the Euler factors for $p\le L$ by Mertens' product and using at most $L/\log 2$ additional prime factors, each with reciprocal below $1/L$. The accumulated error in (4) is bounded since $\sum_{d\le n}d^{-1}\log^{-2}(2n/d)\ll1$ by dyadic subdivision. Thus it suffices to bound
$$
 \sum_{dj\le n}\frac{f(d)\mu(j)}{dj}\psi(n/(dj)). \tag{5}
$$

## 2. Cancellation before taking absolute values

The crucial small-product estimate is, for $X\ge3$,
$$
 \sum_{m\le X}\frac{|(f*\mu)(m)|}{m}\ll(\log X)^{\sqrt2}. \tag{6}
$$
The convolution is Dirichlet convolution. We prove it for all admissible $f$ with the same constant. Put $s=1+1/\log X$, $w(a)=z^{\Omega(a)}/a^s$, and $V(t)=\prod_{p\mid t}(1-z/p^s)^{-1}$. First, uniformly for positive integers $v,t$,
$$
 \left|\sum_{(a,t)=1}\mu(a)w(a)f(va)\right|\ll V(t). \tag{7}
$$
For $t=1$ sum dyadically. On $D\le a<2D$ the variation of $f(va)$ is bounded by an absolute constant, since $[vD,2vD)$ meets at most two consecutive dyadic intervals and there is at most one intervening jump. By (2) and summation by parts the block costs $O((\log(2D))^{-1-z})$, summable over dyadic $D$. To exclude primes dividing $t$, convolve $\mu(a)w(a)$ with $w(b)$ supported on integers $b$ having all prime factors in $t$. On a prime dividing $t$ the local factors cancel. The sum of the positive convolving weights is $V(t)$ and the inner sums are the unrestricted ones with $v$ replaced by $vb$. This proves (7).

Now expand
$$
 S=\sum_m w(m)|(f*\mu)(m)|^2 .
$$
All sums converge absolutely for $s>1$, including the insertion of the common-divisor sum below, by the Euler product majorant with local terms $(a+1)^3z^a/p^{as}$ on $p^a$. For each pair of divisors supporting the two Möbius factors write them as $ia,ib$ with $i$ their gcd and write $m=iabv$. Then $(a,b)=1$, $(ab,i)=1$. The nonzero products of Möbius factors are $\mu(i)^2\mu(a)\mu(b)$. Thus
$$
 S=\sum_{i,v}\mu(i)^2w(i)w(v)
 \sum_{(a,b)=1,\,(ab,i)=1}
 \mu(a)w(a)\mu(b)w(b) f(vb) f(va).
$$
Expand the coprimality indicator by $\sum_{k\mid a,\ k\mid b}\mu(k)$, put $a=ka',b=kb'$ and use multiplicativity. For squarefree $k$ coprime to $i$ the remaining inner sum factors as the square of (7) with $t=ik$, $v$ replaced by $vk$, times $\mu(k)^3w(k)^2$. Taking absolute values at this stage gives
$$
 S\ll\left(\sum_i w(i)V(i)^2\right)
       \left(\sum_v w(v)\right)
       \left(\sum_k w(k)^2V(k)^2\right)
 \ll(\log X)^{2z}.
$$
Indeed $V(ik)\le V(i)V(k)$. In the first two Euler products the local factors are $1+z/p^s+O(p^{-2s})$ and in the third $1+O(p^{-2s})$, uniformly for the stated $s$. Comparing with powers of $\zeta(s)$ gives the bound. Finally Cauchy–Schwarz and $m^{s-1}\le e$ for $m\le X$ give
$$
 \sum_{m\le X}\frac{|(f*\mu)(m)|}{m}
 \le e S^{1/2}\left(\sum_m\frac{z^{-\Omega(m)}}{m^s}\right)^{1/2}
 \ll(\log X)^{z+1/(2z)} .
$$
The last Euler product compares to $\zeta(s)^{1/z}$ because $1/z=\sqrt2<2$. The exponent is $\sqrt2$, as required.

## 3. Completing the estimate for each total

Choose $T=\exp(B L^{2/3}(\log L)^{1/3})$ with $B$ a fixed constant larger than $B_0+1$ from (3). Assume $n$ sufficiently large so $T^2<n/L^{60}$. Separate (5) into three ranges.

1. **Small products $dj\le T^2$.** Group by $m=dj$ before estimating. Since $|\psi|\le1/2$, (6) bounds the contribution by $O((\log T)^{\sqrt2})=O(E(L))$.
2. **Middle products $T^2<dj\le n/L^{60}$.** When $d>T$, fix $j$ and apply (3) with $Q=n/j$, $v=1$ to intervals of the variable $d$. Otherwise $j>T$, so fix $d$ and apply (3) with $Q=n/d$, $v=\mu$ to intervals of $j$. In both cases the summation variable lies in an interval contained in $(T,Q/L^{60}]$. Decompose from its lower endpoint into intervals $(P,P']$ with $P'\le 2P$. This ensures both bounds in (3) since $T<Q\le n$. Partial summation against the reciprocal weight and the bounded variation of $f$ (when summing in $d$) bounds each interval by $O((\log T)^{-6})$. There are $O(L)$ intervals per fixed variable and the harmonic weights of the fixed variables sum to $O(L)$. Hence the combined cost is $O(L^2(\log T)^{-6})=O(1)$.
3. **Large products $n/L^{60}<dj\le n$.** When $d\le n/T$, put $Q=n/d\ge T$. On $Q/L^{60}<j\le Q$ the function $\psi(Q/j)/j$ has supremum plus variation $O(L^{120}/Q)$ by counting the jumps and monotone pieces. The bound (2) with exponent 300 and partial summation therefore cost $O(L^{120}/(\log T)^{300})$ for the inner sum, uniformly in $d$. This remains bounded after summing the outer harmonic weights. When $d>n/T$, we have $j<T$. For each such $j$ the harmonic sum in $d$ over the product strip costs $O(\log L)$, giving $O(\log T\log L)=O(E(L))$ without cancellation.

These estimates prove (1) with no exceptional values of $n$.

## 4. From test sequences to the transport statement

Put $b(d)=n(p_n(d)-p(d))$. For each dyadic $K$ let
$$
 A_K=\max_{K\le t<2K}\left|\sum_{K\le d\le t} b(d)\right|.
$$
Take $f$ on each block to be the signed indicator of a maximizing prefix, with sign chosen to make its sum nonnegative. This is admissible, so (1) gives $\sum_K A_K\ll E(L)$. To transport the signed discrepancy on a block, sweep from its left end to its right end, passing the net prefix excess along each consecutive edge, with negative excess meaning flow in the reverse direction. The edge length is $\|u_{d+1}-u_d\|_1=2/(d+1)$. This costs at most $2A_K$ on the entire block. The remaining signed mass at each block end is bounded by $A_K$. It can be matched across blocks at cost at most $2\sum_K A_K$. For a finite family of blocks this flow gives an upper bound on transport cost by decomposing it into source-to-sink paths and using the triangle inequality. Equivalently, match surplus and deficit in sorted order within each block after adding the balancing mass at its right endpoint. To justify passage to infinitely many blocks, collapse the tail after a full block onto one point and then take the cutoff to infinity. The tail mass under both scaled measures tends to zero for fixed $n$ and the metric has diameter two. Thus $nW_1(U_n,U)\ll E(L)$.

Finally [12-transport, §1](12-transport.md) gives
$$
 \frac{\kappa}3\log n-O(L^{2/3})
 \le nW_1(P_n,U)
 \le \frac{\kappa}3\log n+O(L^{2/3})+nW_1(U_n,U).
$$
This proves the claimed pointwise equivalent. The earlier averaged $O(1)$ for $nW_1(U_n,U)$ is still stronger on average and relies on different analytic information.

**Verification status.** This is an analytic argument relying on the two precisely identified external estimates and Suzuki's Lemma 3 for the rounding term. No computation is used. The cancellation in §2 depends on bounded variation per dyadic interval. Taking an arbitrary sign at every height would invalidate (7), so this proof does not give a pointwise equivalent for height total variation.
