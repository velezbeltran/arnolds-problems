# [2002-8](../../../catalog/2002/2002-8.json) · Oscillations after removal of the arithmetic main term

**2026-12-29 · Candidate proof for three reversed blocks.** Sample each ordered positive triple of total $n$ equally. Following pp. 144 and 626 of the book, let $T_n$ be the probability of one cycle and $C_n$ the probability of conjugacy to a cyclic translation. Write $\sigma_s(n)=\sum_{d\mid n}d^s$ and $\kappa=1/\zeta(2)$. The sharper claims here are
$$
 n(T_n-\kappa)=\Omega_\pm(\sqrt{\log\log n}),\qquad
 n(C_n-\kappa\sigma_{-2}(n))=\Omega_\pm(\sqrt{\log\log n}).
$$
Each quantity separately attains both signs with the indicated order of magnitude along subsequences. The first unresolved sharpening is the optimal maximal order. The second estimate requires control of contributions from all divisors, beyond the classical oscillations for the summatory totient. These results coexist with bounded dyadic mean absolute scaled errors in [12-transport, §5](12-transport.md).

## Exact inputs

Put $\Phi(t)=\sum_{j\le t}\varphi(j)$, $\varphi(1)=1$ and $R(t)=\Phi(t)/t-\kappa t/2$ for $t\ge1$. The counts in [12-rotation](12-rotation.md) give
$$
 n(T_n-\kappa)=2R(n)+O(1),\qquad
 n(C_n-\kappa\sigma_{-2}(n))=2\sum_{d\mid n}R(n/d)/d+O(1).
$$
Indeed replacing the normalizer $\binom{n-1}2$ by $n^2/2$ in a probability costs $O(1/n)$, and the corrections to the two counts are $-2\varphi(n)$ and $-2n+1$, respectively. This is why a bound for $R(n)$ alone suffices for the transitive case.

## Progression bias

H. L. Montgomery, [Fluctuations in the mean of Euler's phi function](https://doi.org/10.1007/BF02837826), Theorem 2, gives the classical two-sided oscillation for the totient error. For both claims I use his progression estimate as reproduced in I. Bárány, G. Martin, E. Naslund and S. Robins, [Primitive points in rational polygons](https://arxiv.org/pdf/1509.02201v2), §3, Definitions 3.1 and 3.3 and Lemma 3.5 (attributed to Montgomery, Lemma 4). Their discussion following that lemma describes the choice of prime residue classes underlying the method.

Define $R_0(y)=\sum_{j\le y}\varphi(j)/j-\kappa y$ and $\psi(x)=\{x\}-1/2$. On nonintegral arguments this $\psi$ agrees with the sawtooth used in their formula. For an integer modulus $Q$, $0<\alpha<Q$ nonintegral, and $Q\le\exp(c\sqrt{\log N})$ for an absolute $c>0$, the cited lemma gives
$$
 \frac1N\sum_{j=1}^N R_0(jQ+\alpha)
 = -K_Q\sum_{g\mid Q}\frac{\mu(g)}g\psi(\alpha/g)+O(1),
 \qquad K_Q=\kappa\prod_{p\mid Q}(1-p^{-2})^{-1}\in[\kappa,1].
$$
Only the weakened bounded error is needed. For a positive integer $m$, $R(m)=R_0(m+1/2)+O(1)$ uniformly. To see this, expand $2\Phi(m)-1=\sum_{j\le m}\mu(j)\lfloor m/j\rfloor^2$ and compare with $\sum_{k\le m}\varphi(k)/k=\sum_{j\le m}\mu(j)\lfloor m/j\rfloor/j$. In the difference the linear fractional-part terms cancel, the tail $m\sum_{j>m}1/j^2$ is bounded, and so is $m^{-1}\sum_{j\le m}\{m/j\}^2$. The half shift changes $R_0$ by a constant.

Let $Q$ be the product of the primes $p\le P$ congruent to 2 modulo 3. Put $X=\lceil\exp((\log Q)^3)\rceil$. For each invertible residue $r\in[1,Q-1]$ and $\sqrt X\le Y\le X$, averaging $R(m)$ over $Y\le m<2Y$, $m\equiv r\pmod Q$ gives
$$
 -K_Q\sum_{g\mid Q}\frac{\mu(g)}g\psi((r+1/2)/g)+O(1). \tag{1}
$$
Indeed subtract two initial progression sums with $\alpha=r+1/2$. Both endpoint indices are comparable to $Y/Q$ and satisfy Montgomery's size condition for large $Q$. The interval contains $Y/Q+O(1)$ terms. In particular this average has absolute value at most $K_Q\sigma_{-1}(Q)/2+O(1)$.

Pick $r$ by $3r\equiv\varepsilon\pmod Q$, $\varepsilon\in\{1,-1\}$. For every divisor $g>1$ of $Q$, write the residue of $r$ modulo $g$ as $(\varepsilon+ag)/3$, $a\in\{1,2\}$. Since $g\equiv\mu(g)\pmod3$ one has $a/3-1/2=\varepsilon\mu(g)/6$. Also $r$ is a unit modulo $g$, so the added half does not cross a multiple of $g$. Hence
$$
 \psi((r+1/2)/g)=\varepsilon\mu(g)/6+O(1/g).
$$
Equation (1) with $Y=X$ now gives mean $-\varepsilon K_Q\sigma_{-1}(Q)/6+O(1)$.

## The other divisors cannot remove this bias

Fix the progression of totals $X\le n<2X$, $n\equiv r\pmod Q$. In the average of $\sum_{d\mid n}R(n/d)/d$ the $d=1$ contribution is the last mean above. For $2\le d\le\sqrt X$ only $d$ coprime to $Q$ can occur. Conditional on occurrence, $m=n/d$ is exactly uniform over $X/d\le m<2X/d$ in the residue $rd^{-1}$ modulo $Q$. Its mean $R(m)$ has the absolute bound following (1). The frequency of occurrence is $1/d+O(Q/X)$ by counting terms. Thus all these contributions together have absolute mean (absolute value **after** averaging) at most
$$
 \frac{K_Q\sigma_{-1}(Q)}2
 \sum_{d>1,\,(d,Q)=1}d^{-2}+O(1).
$$
The endpoint errors here are bounded since $\sigma_{-1}(Q)\le 1+\log Q$ and $(Q/X)\log X\log(2Q)=o(1)$. For $d>\sqrt X$, the bound $R(n/d)\ll\log(2X)$ and $\tau(n)\ll n^{1/4}$ give $o(1)$ even before averaging. The divisor bound follows directly by multiplying $a+1\le p^{a/4}$ for $p\ge16$ and absorbing finite maxima of $(a+1)p^{-a/4}$ for the remaining primes.

Now $2,5\mid Q$ for $P\ge5$, so
$$
 \sum_{d>1,\,(d,Q)=1} d^{-2}
 \le (1-2^{-2})(1-5^{-2})\zeta(2)-1<1/3.
$$
Consequently the combined average retains the sign $-\varepsilon$ and magnitude $\gg\sigma_{-1}(Q)$ as soon as $\sigma_{-1}(Q)\to\infty$.

## Size of the bias

For completeness $\sigma_{-1}(Q)\gg\sqrt{\log P}$ follows elementarily. Let $\chi$ be the nonprincipal character modulo 3, and $s=1+1/\log P$. The series $L(s,\chi)=\sum_{j\ge0}((3j+1)^{-s}-(3j+2)^{-s})$ stays bounded above and bounded away from zero as $s\downarrow1$ by a summable bound on paired differences and the first pair alone. Taking logarithms of its absolutely convergent Euler product and of $\zeta(s)$ yields
$$
 \sum_{p\equiv2\pmod3}p^{-s}=\tfrac12\log\log P+O(1).
$$
For $p>P$ one has $1-p^{1-s}\ge1-e^{-1}$. Thus the entire prime tail $\sum_{p>P}p^{-s}$ is bounded by a constant times $\sum_p(p^{-s}-p^{1-2s})=\log(\zeta(s)/\zeta(2s-1))+O(1)=O(1)$. This proves the lower bound on $\prod_{p\mid Q}(1+1/p)=\sigma_{-1}(Q)$. Finally $Q\le P^P$ gives $\log\log(2X)\ll\log P$. A term reaching the signed average exists on every sufficiently large such progression, separately for each of the two errors. This proves both claims.

**Scope and provenance.** The progression estimate is a literature input. The divisor-tail comparison is the step here for the cyclic count. The argument makes no assertion of novelty and does not require simultaneous extrema of the two quantities at a common total. No computation is used.
