# [2002-8](../../../catalog/2002/2002-8.json) · Quantitative convergence of the normalized diagram

**2026-12-29 · Candidate proof, conditional only on cited analytic estimates.** Uniform ordered positive triples of total $n\ge3$ are reversed. With $W_1$ defined using the $\ell^1$ distance of decreasing normalized row lists padded by zeros, the target here is the leading transport cost, distinguishing bounds for every total from averages of fixed-total distances. A later candidate [pointwise argument](12-pointwise.md) treats the matching upper asymptotic for every total. The size of the optimal pointwise remainder is unresolved. The conventions, the first-return calculation and the elementary counting input are given in [12-rotation](12-rotation.md), checked against pp. 144 and 626 of the volume.

## Statements

Write $\kappa=1/\zeta(2)$, $B_n=\binom{n-1}{2}$, $D_n=\gcd(a+b,b+c)$ and $p_n(d)=\Pr(D_n=d)$. Let $p(d)=\kappa/d^2$ for $d\ge1$. Write $u_d$ for $d$ equal rows of mass $1/d$. The actual diagram at height $d$ is denoted $v_{n,d}$. If $n=qd+r$, $0\le r<d$, it has $r$ rows of mass $(q+1)/n$ and $d-r$ rows of mass $q/n$. Define probability laws
$$
 P_n=\sum_{d<n}p_n(d)\delta_{v_{n,d}},\quad
 U_n=\sum_{d<n}p_n(d)\delta_{u_d},\quad
 U=\sum_{d\ge1}p(d)\delta_{u_d}.
$$
Use $\langle\cdot\rangle_X$ for the average over integers $X\le n<2X$, with $X\ge3$ an integer. The claims are
$$
 nW_1(P_n,U)\ge\frac\kappa3\log n-O((\log n)^{2/3}),
 \qquad
 \langle nW_1(U_n,U)\rangle_X\ll1,
$$
and consequently
$$
 \left\langle\left|nW_1(P_n,U)-\frac\kappa3\log n\right|\right\rangle_X
 \ll (\log X)^{2/3}.
$$
Thus the leading term holds in relative $L^1$ over every growing dyadic interval, including convergence in probability for a uniformly sampled total there. This averages distances after taking the conditional law at each total. It does not replace the conditional law by a mixture before computing the distance.

There is also a positive constant $A$ characterized below for which
$$
 \left\langle\left|\frac n{\log n}\operatorname{TV}(p_n,p)-A\right|\right\rangle_X=o(1).
$$
This last statement concerns **height** laws only. For the actual diagrams, total variation from $U$ need not even tend to zero, since a nonrectangular diagram has zero mass under $U$.

## 1. Rounding costs to first order

Write $s=r/d$ and $\rho_d=\|v_{n,d}-u_d\|_1=2ds(1-s)/n$. For every $j\ge1$ one has
$$
 \|v_{n,d}-u_j\|_1\ge \frac{q}{q+1}\rho_d.
$$
Indeed the distance is twice one minus coordinatewise overlap, meaning $2(1-\sum_i\min(v_i,u_i))$. For $j\ge d$ the overlap is nonincreasing in $j$. For $j\le n/(q+1)$ it is nondecreasing, as each of the first $j$ rows of $v$ fits in mass $1/j$. On the remaining interval $n/(q+1)\le j\le d$, we have $j\ge r$ and overlap $r/j+(j-r)q/n$, convex even for real $j$. At the two real endpoints the distances are $2q(d-r)/(n(q+1))$ and $\rho_d=2r(d-r)/(nd)$. Both satisfy the bound. The loss $\rho_d/(q+1)$ is at most $d^2/(2n^2)$, with expectation $O(1/n)$ by $p_n(d)\ll d^{-2}$. Consequently
$$
 \mathbb E\rho_{D_n}-O(1/n)\le W_1(P_n,U)
 \le \mathbb E\rho_{D_n}+W_1(U_n,U).
$$
The elementary pointwise discrepancy in [12-rotation](12-rotation.md) gives
$$
 n\mathbb E\rho_{D_n}
 =2\kappa\sum_{d<n} \{n/d\}(1-\{n/d\})/d+O(1).
$$
To evaluate this, use the absolutely convergent Fourier series of $t(1-t)$ on $[0,1]$ extended periodically. Its mean is $1/6$ and its nonconstant coefficients are $O(h^{-2})$ by two integrations by parts. Write $e(t)=\exp(2\pi it)$. For any integer $h\ge1$, partial summation on a dyadic interval $P<d\le P'\le2P$, $P\ge4$, gives
$$
 \left|\sum_{P<d\le P'}e(hn/d)/d\right|
 \ll \exp\left(-c(\log P)^3/(\log(hn))^2\right)+P/(hn).
$$
This uses Y. Suzuki, [On error term estimates à la Walfisz for mean values of arithmetic functions](https://arxiv.org/pdf/1811.02556v2), Lemma 3, p. 7, with $Q=hn$. Small arguments can be absorbed in an absolute constant. Summing the intervals up to $n$ costs $O((\log(2hn))^{2/3})$, by integral comparison with $\int_0^\infty \exp(-ct^3/(\log(hn))^2)\,dt$. Summing against the Fourier coefficients gives
$$
 n\mathbb E\rho_{D_n}=\frac\kappa3\log n+O((\log n)^{2/3}).
$$

An elementary weaker pointwise lower bound dispenses with exponential sums. Retain only $\sqrt n<d<n$. The total variation of $f(x)=\{n/x\}(1-\{n/x\})/x$ on $[\sqrt n,n]$ is $O(1)$ by continuity and integrating $O(1/x^2+n/x^3)$ on its smooth pieces. Thus the sum equals its integral up to $O(1)$. Substituting $y=n/x$ gives $(\log n)/12+O(1)$, since the periodic factor has mean $1/6$ and its centered primitive is bounded. Hence $nW_1(P_n,U)\ge (\kappa/6)\log n-O(1)$ without this analytic input.

## 2. Rational Fourier approximation of a real-variable totient remainder

Put $\Phi(t)=\sum_{j\le t}\varphi(j)$ including $\varphi(1)=1$, and
$$
 R(t)=\frac{\Phi(t)-\kappa t^2/2}{t},\qquad t\ge1.
$$
It satisfies $R(t)\ll \log(2t)$ and has bounded derivative off the integers. We need mean squares in the **continuous** variable to avoid a spurious constant mode from jumps.

For $Y\ge2$ write $I_Y=[Y,2Y]$, with normalized Lebesgue measure. By R. Balasubramanian, F. Luca and D. Ralaivaosaona, [On the sum of the first n values of the Euler function](https://doi.org/10.4064/aa163-3-1), Acta Arith. 163 (2014), [Lemma 2.1, equation (2.1), p. 200](https://www.impan.pl/shop/en/publication/transaction/download/product/83427), and integration against $t^{-2}$ by parts,
$$
 \frac1Y\int_{I_Y}|R(t)|^2\,dt
 =\frac{1}{2\pi^2}+O((\log(2Y))^{-6}).
$$
Indeed their primitive for $t^2R(t)^2$ is $t^3/(6\pi^2)$ plus an error smaller than any fixed inverse logarithm times $t^3$. This step uses the stated real-variable lemma, attributed there to Chowla with an improved error, not the distinct discrete second moment in their Theorem 1.1.

For reduced frequencies $u=h/k$, $h\ne0$, $k\ge1$, define
$$
 c_u=\frac{1}{2\pi i u}\sum_{k\mid j}\frac{\mu(j)}{j^2}.
$$
On $I_Y$, integration by parts gives
$$
 \frac1Y\int_{I_Y}R(t)e(-ut)\,dt
 =c_u+O\left(\frac{k\log(2Y)}{Y|u|}+\frac1{Y|u|^2}\right).
$$
In detail the jumps of $R$ at integers $m$ equal $\varphi(m)/m$, while between them $R'=-\kappa-R/t$. The endpoint and $R/t$ contributions before division by $2\pi i uY$ are $O(\log(2Y))$ and the constant derivative contributes $O(1/|u|)$. In the jump sum expand $\varphi(m)/m=\sum_{j\mid m}\mu(j)/j$. For $k\mid j$ the geometric progression over multiples of $j$ has size $Y/j+O(1)$, and otherwise its modulus is $O(k)$ by rational spacing. Summing with weights $1/j$ costs $O(k\log(2Y))$ in error, including extension of the main series past $2Y$.

For squarefree $k$, $\sum_{k\mid j}\mu(j)/j^2=\kappa\mu(k)k^{-2}\prod_{p\mid k}(1-p^{-2})^{-1}$, and it vanishes otherwise. In particular $|c_{h/k}|\ll1/(|h|k)$. The full squared coefficient sum is
$$
 \begin{aligned}
 \sum_{u\ne0}|c_u|^2
 &=\frac{\kappa^2}{12}
 \sum_{k\ge1}\frac{\mu(k)^2}{k^2}\prod_{p\mid k}(1-p^{-2})^{-1}\\
 &=\frac{\kappa^2}{12}\prod_p\left(1+\frac{1}{p^2-1}\right)
 =\frac1{2\pi^2}.
 \end{aligned}
$$
Here the sum is over nonzero rationals once each, and $\sum_{h\ne0,(h,k)=1}h^{-2}=2\zeta(2)\prod_{p\mid k}(1-p^{-2})$. The match with the integral mean proves completeness for this approximation without assuming an expansion theorem.

For an integer $1\le H\le Y^{1/16}$ let $F_H(t)=\sum_{0<|h|\le H,\ k\le H,\ (h,k)=1}c_{h/k}e(ht/k)$ with $k\ge1$. We have
$$
 \|R-F_H\|_{L^2(I_Y)}\ll H^{-1/2}+(\log(2Y))^{-3}.
$$
To verify this, the omitted squared coefficients sum to $O(1/H)$. Distinct frequencies in $F_H$ are separated by at least $H^{-2}$ and their coefficients have absolute sum $O(\log^2(2H))$. Expanding the squared norm, the off-diagonal terms from $|F_H|^2$ and the errors in the integrals against $R$ are together $O(H^2\log^5(2Y)/Y)$, which is $O(1/H)$ in range. This also shows that no additional constant term is needed.

## 3. Binning heights at a fixed total

For $n\in[X,2X)$ define the signed discrepancy $b_n(d)=n(p_n(d)-p(d))$. The exact formula in [12-rotation](12-rotation.md) yields, simultaneously for all $d\ge1$,
$$
 b_n(d)=2\mathbf1_{d<n}R(n/d)/d+e_n(d),
 \qquad \sum_d |e_n(d)|\ll1+\sigma_{-1}(n).
$$
Indeed replacing $1/B_n$ by $2/n^2$ costs $O(1)$ in this scaled norm because the counts sum to $B_n$. At divisors below $n$ the count differs from $\Phi(n/d)$ by $-2\varphi(n/d)$, and beyond the range the scaled tail is $O(1)$. The mean of $\sigma_{-1}(n)$ on this window is bounded by comparison with $2\sum_{d\le2X}1/d^2$.

Use the full dyadic blocks $K\le d<2K$ with $K$ a power of two and $2K\le X$. The remaining $d\ge X/2$ cost $O(1)$ altogether by the elementary square bound on $p_n(d)$. In one full block put $Y=X/K$, $S=\min(K,Y)$, and assume $S$ large. Any bounded-$S$ blocks cost $O(1)$ each in mean by the estimates below, and there are only boundedly many at the two ends. Choose $H=\lfloor S^{1/16}\rfloor$, reducing by a factor of 2 if needed so that $H\le(Y/2)^{1/16}$. Uniformly on the block,
$$
 \Big\langle |R(n/d)-F_H(n/d)|\Big\rangle_X
 \ll H^{-1/2}+(\log(2Y))^{-3}+\frac{1+H\log^2(2H)}K.
$$
Indeed for each $d$, $t=n/d$ traverses the left endpoints of a mesh of width $1/d$ on $I_{X/d}$. Inside each mesh interval $R$ has bounded derivative, with any jump only at an endpoint and the left value taken from the right. Also $\sup|F_H'|\ll H\log^2(2H)$. Comparing the sum to the integral and applying §2 proves the estimate. The same argument for $|R|$ alone gives $\langle|R(n/d)|\rangle_X\ll1$ for all full blocks including the ends.

Partition this block into at most $H$ bins by equal-length subintervals. For every bin $J$ and every frequency $u$ in $F_H$,
$$
 \left\langle\left|\sum_{d\in J}d^{-1}e(un/d)\right|^2\right\rangle_X
 \ll \frac1K+\frac{H}{\sqrt Y}.
$$
To see this, the off-diagonal phases have frequency $u(1/d-1/e')$ for two distinct indices $d,e'$ in $J$, of modulus at most $H/K<1/2$ for large $S$. Pairs with $|d-e'|\le4KH/\sqrt Y$ number $O(K+K^2H/\sqrt Y)$, including the diagonal. For the rest the frequency has absolute value at least $\sqrt Y/X$ by $|u|\ge1/H$. The normalized geometric sum over $n$ is then $O(Y^{-1/2})$. This proves the displayed bound.

By Cauchy–Schwarz and the absolute coefficient sum, the mean of the sum over bins of the absolute signed discrepancies from the $2F_H(n/d)/d$ terms is at most
$$
 O\left(H\log^2(2H)\left(K^{-1/2}+H^{1/2}Y^{-1/4}\right)\right).
$$
The residual $2(R-F_H)/d$ costs at most the previous mesh error times a constant **over the whole block**, since $\sum_{K\le d<2K}1/d$ is bounded. Both bounds summed over the full blocks are $O(1)$, as $S$ grows or decays geometrically on either side of $\sqrt X$ and $\sum_{j\ge1}j^{-3}<\infty$. All $e_n(d)$ errors together cost $O(1)$ on average.

Finally, for $d\le j$, $\|u_d-u_j\|_1=2(1-d/j)$. Move opposite signed masses within each bin first at distance $O(1/H)$ and the remaining masses anywhere at distance at most two. The expected total scaled absolute discrepancy in each block apart from $e_n$ is $O(1)$ by the mesh bound on $|R|$, so the first cost sums to $O(\sum_K H^{-1})=O(1)$ in mean. The second is controlled by the sum of absolute signed bin totals just bounded. This proves $\langle nW_1(U_n,U)\rangle_X\ll1$, as required.

## 4. The leading total variation of the height law

Let $A_H$ be the mean of $|F_H|$ over one period (all frequencies are rational). Then $A=\lim_{H\to\infty} A_H$ exists. Indeed $|A_H-A_L|$ is bounded by the root mean square of $F_H-F_L$ over a common period, which tends to zero by square summability and orthogonality. Also $\kappa/(2\pi)=|c_1|\le A\le1/(\sqrt2\pi)$ by a single Fourier coefficient and Cauchy–Schwarz.

For a full dyadic block with $K\to\infty$ and $Y=X/K\to\infty$,
$$
 \left\langle\left|\sum_{K\le d<2K}\frac{|R(n/d)|-A}{d}\right|\right\rangle_X=o(1).
$$
First use a fixed large $H$ and the mesh approximation, giving limiting error $O(H^{-1/2})+O(|A_H-A|)$. Uniformly approximate the periodic continuous function $|F_H|$ by a trigonometric polynomial with the same period and mean, for instance by Fejér sums. Each of its finitely many nonconstant modes tends to zero after this weighted averaging in $d$ and mean absolute averaging in $n$, by the geometric-sum argument of §3 applied to the whole block with fixed nonzero frequency. Let the approximation error tend to zero and then $H$ tend to infinity. This proves the assertion in every joint limit of $K,Y$.

By the signed formula in §3,
$$
 n\operatorname{TV}(p_n,p)
 =\sum_{d<n}|R(n/d)|/d+O(1+\sigma_{-1}(n)).
$$
The full blocks cover harmonic weight $\log n+O(1)$, and the omitted portion has $R$ bounded since $1<n/d\le4$. Summing the previous estimate gives $o(\log X)$ in mean absolute error because each block is uniformly bounded in mean and only boundedly many have $\min(K,Y)$ below a fixed threshold. This is the claimed dyadic $L^1$ equivalent.

## 5. Accuracy of the two arithmetic proportions on average

The same method without any binning yields
$$
 \left\langle n\big|\Pr(D_n=1)-\kappa\big|+
 n\big|\Pr(D_n\mid n)-\kappa\sigma_{-2}(n)\big|\right\rangle_X\ll1,
$$
where the second event means divisibility. In §3 the $d=1$ term costs $O(1)$ in mean. For $d\mid n$ and $d<n$ the main terms have average sum bounded by
$$
 \frac2X\sum_{d\le X}d^{-1}\sum_{X/d\le m<2X/d,\ m\ge2}|R(m)|\ll \sum_{d\le X}d^{-2}.
$$
The inner sum is $O(X/d)$ by the continuous mean square and bounded variation on each unit interval away from the right endpoint. This also covers a bounded $X/d$ directly. The term for $d=n$ and the remaining errors were already included in §3.

**Verification scope.** All estimates here are analytic deductions with no experimental inputs. The first lower bound uses Suzuki's Lemma 3, while the quantitative averaged upper bound and the height total variation equivalent use the cited continuous mean square. No claim is made about optimality for exceptional totals or about general $k$-block orders. This is a candidate proof for independent checking.

## 6. Sharper averaged remainder and a pointwise obstruction

The estimates above admit the following improvements, compatible with the [pointwise asymptotic](12-pointwise.md). Write $Z_n=nW_1(P_n,U)-\kappa\log n/3$. Then
$$
 \langle |Z_n|^2\rangle_X\ll1,
 \qquad \limsup_{n\to\infty}\frac{Z_n}{\log\log n}>0.
$$
Thus a bounded error after multiplying by $n$ is available in root mean square but cannot hold for every total.

First the estimate $\langle nW_1(U_n,U)\rangle_X\ll1$ in §3 holds also in root mean square. To check this, replace every mean absolute norm in §3 by the root mean square over $n$. The mesh bound follows by the triangle inequality in $L^2$, coupling each mesh point with a uniform point in its mesh cell and using the same uniform derivative bound for the change. The Fourier bin bound is already in mean square. Sum bin and block estimates with the triangle inequality. For the exceptional divisor terms use
$$
 \big\langle\sigma_{-1}(n)^2\big\rangle_X
 \le 2\sum_{d,e\ge1}\frac{\gcd(d,e)}{d^2e^2}<\infty
$$
by counting multiples of the least common multiple below $2X$ and writing $d=ga,e=gb$ with $g=\gcd(d,e)$.

Now put $h(t)=\{t\}(1-\{t\})-1/6$. By §1, before invoking the exponential-sum bound,
$$
 n\mathbb E\rho_{D_n}-\frac\kappa3\log n
 =2\kappa\sum_{d<n}h(n/d)/d+O(1).
$$
In this sum one may truncate at $d\le X$ on the dyadic window for $n$, at absolute cost $O(1)$. On $D\le d<2D$ consider one nonzero Fourier mode $m$ of $h$. The frequencies $m/d$ modulo 1 that differ are separated by $1/(4D^2)$ or more. Coincident frequencies have multiplicity at most $1+|m|$ since the real ratios are distinct in an interval of length at most $|m|$. One obtains
$$
 \left\langle\left|\sum_{D\le d<2D,\ d\le X}\frac{e(mn/d)}d\right|^2\right\rangle_X
 \ll (1+|m|)(D^{-1}+D/X).
$$
For a direct proof, combine coincident frequencies by adding coefficients, so the new sum of squared coefficients is $O((1+|m|)/D)$ by Cauchy–Schwarz. Majorize the normalized window by four times the triangular probability kernel centered at $X$ with weights $(2X-|j|)/(2X)^2$ at $X+j$, $|j|<2X$. Its Fourier transform in modulus is bounded by $\min(1,C/(X\|u\|)^2)$ by the geometric sum formula, with $\|u\|$ distance to the nearest integer. Around any fixed frequency the row sum of this bound is $O(1+D^2/X)$ by spacing on both sides and integral comparison. Applying $2|a b|\le |a|^2+|b|^2$ to the expanded mean square proves the estimate. The factor four is always sufficient since the kernel is at least $1/(4X)$ throughout the window.

Taking square roots and summing over dyadic $D\le X$ costs $O(\sqrt{1+|m|})$. The Fourier coefficients are $O(m^{-2})$, so the triangle inequality gives bounded root mean square for the rounding discrepancy. The two-sided bound of §1 now proves the assertion about $\langle|Z_n|^2\rangle_X$.

For the obstruction choose $P\to\infty$ and $q=\prod_{5\le p\le P}p$ over primes. Put $X=q^4$ and average instead over totals $X\le n<2X$ satisfying $3n\equiv1\pmod q$. There are $N=X/q$ consecutive terms of this progression. Uniformly on the window, the sum of $h(n/d)/d$ over $N<d<n$ is $O(1)$. Indeed its continuous integral after substitution is $\int_1^{n/N}h(t)\,dt/t=O(1)$ by zero mean, and total variation of the summand as a function of $d$ on this interval is $O(1/N+n/N^2)$ by the same derivative estimate as in §1.

For $d\le N$ let $g=\gcd(d,q)$, $b=d/g$ and take $r$ with $3r\equiv1\pmod q$. Modulo $d$ the arithmetic progression runs over all residues equal to $r$ modulo $g$ in a period of length $b$. Its average value of $h(n/d)$ is therefore
$$
 \frac1b\sum_{j=0}^{b-1} h\left(\frac{j+\{r/g\}}b\right)+O(b/N)
 =b^{-2}h(r/g)+O(b/N)
$$
by summing the quadratic polynomial. The errors summed with weights $1/d$ cost $O(1)$. Terms with $g=1$ give at worst $-\zeta(3)/6$. For $g>1$, $g\ge5$ and $3$ is invertible modulo $g$, so $\{r/g\}$ equals either $1/3+1/(3g)$ or $2/3+1/(3g)$. Both lie in $[1/3,3/4]$, giving $h(r/g)\ge1/48$. Keeping only the positive contributions with $d=g\mid q$ gives a lower bound for the conditional mean of the full sum of
$$
 \frac1{48}\sum_{g\mid q}g^{-1}-O(1)\gg \log P.
$$
Indeed $\prod_{p\le P}(1+1/p)=\prod_{p\le P}(1-p^{-2})\prod_{p\le P}(1-p^{-1})^{-1}\ge\kappa\sum_{j\le P}1/j$. Omitting 2 and 3 only changes a constant factor. As $q\le P^P$, we have $\log\log(2X)\ll\log P$. Thus some $n$ in each progression has a positive discrepancy at least a fixed multiple of $\log\log n$ up to a bounded error. Using $nW_1(P_n,U)\ge n\mathbb E\rho_{D_n}-O(1)$ proves the claimed obstruction. This last part uses no external analytic estimates.
