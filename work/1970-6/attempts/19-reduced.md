# [1970-6](../../../catalog/1970/1970-6.json) · Reduced diagonal estimates for high angular orders

29 December 2026. **Candidate comparison.** In the equal first-mode temporal form of [16-axis](16-axis.md), take $0<\omega\le37/50$. Use
$$
 R^{-1}=\frac{2a^2}{(1-a^2)E^2}+\frac2{K^2},\quad
 T=\frac{K_0^2}{2(1-a^2)K^2},\quad m=Ka/E,\quad E=-aK_a,\quad K_0=\pi/2 .
$$
I rechecked the sharp frame argument of that note (SHA-256 prefix f0f14fd18755), in particular the comparison at both endpoints of the concave inequality in $\delta$. In its last algebraic inequality the derivative at fixed $Q$ is
$-(Q^2+1)Q/P^2-2Q+2P/\sqrt{1+Q^2-P^2}<0$ for $1\le P\le Q$. I found no gap.

With $u=h_n$ the output coefficient, a prime denoting $K$ derivative and $K_n=nK_0/\omega$, the strict comparison for nonzero $u$ is
$$
 \int_{K_0}^\infty (R|u'|^2+n^2T|u|^2)m\,dK
 >
 c\int_{K_0}^\infty \frac{K_n}{K_n-K}|u|^2m\,dK
$$
for either of the following choices.

* $c=1$ and $n\ge4$ or $n\le-3$.
* $c=5/3$ and $n\ge6$ or $n\le-5$.

Thus three fifths of the diagonal energy suffice in the second case. This applies to $H^1$ outputs with zero trace at each regular resonance. It leaves the remaining orders and their coupling for a separate estimate.

For $n=-j$ use the constant flux $.39j$ from [19-negative](19-negative.md), valid also here as the radial coefficient has only increased. The resulting lower multiplier is at least $.39 j-.39^2/(4\cdot.24336)$, strictly larger than $c$ at $j=3,5$ respectively. For general finite-energy coefficients the nonnegative boundary term at infinity can simply be dropped.

For positive orders ignore $K>K_n$ where the potential has favorable sign. Put $B=(mR)'/m$, and complete the radial square with
$w=(K_n-K)\exp(\int^K\lambda)$. The excess multiplier is $Q+G/(K_n-K)$ where
$$
 Q=n^2T-c-R(\lambda^2+\lambda')-B\lambda,
 \qquad G=B+2R\lambda-cK.
$$
It suffices to have $Q>0$ and
$G+Q\max(0,50nK_0/37-K)>0$
for $n=4,6$ respectively, as increasing $n$ preserves both comparisons and $K_n\ge50nK_0/37$.

For $K<15$ set
$$
 x=2(K_0+10)/(K+10)-1,\qquad
 \lambda=1/2+F(x)/(K-K_0),\qquad
 1000 F=d_0+d_1 x+d_2(2x^2-1)
$$
with rows $(3077,-4054,2815)$ and $(2916,-3047,2705)$ respectively. The [rational verification](../experiments/19-reduced.py) checks the two comparisons by the endpoint AGM bounds of [16-diagonal](16-diagonal.md). Specifically, $e=1-a$, $P=e/R$, $U=(K-K_0)/e$ give
$e\lambda=e/2+F/U$ and $e^2\lambda'=e F_K/U-F/U^2$. Multiplying the two comparisons by $e$ removes the singularities. Run `python3 work/1970-6/experiments/19-reduced.py` from the repository root. It verifies 2298 leaves over $2^{-22}\le a\le1$ and $K(2^{-22})>15$. The coefficient search used floating point ellipsoid optimization. The verification uses integer enclosures only.

For $K\ge15$ use $\lambda=.525$. The tail bound in [16-axis](16-axis.md) gives $B/R\ge-1+2.9/K$ and $B/R\le-1+3.1/K$, $1/R\le2.01/K^2$. Hence
$$
 G/R\ge .05+(2.9-2.01c)/K>0,\qquad
 Q/R\ge .525(1-3.1/K-.525)-2.01c/K^2>0.
$$
At 15 one has $x<-.074$ and $F>.43$ for each row. Thus $\lambda$ jumps downward, producing a nonnegative interface term $mR(\lambda_- -\lambda_+)|u|^2$ when the resonance is further out.

Finally at the center $mR w'/w$ stays bounded and $\int |u|^2/(K-K_0)\,dK$ is finite locally from the angular energy. Thus one may take endpoints tending to the center on which $u\to0$, also for the negative-order square. At $K_n$ on the adverse side, $|u(K)|^2/(K_n-K)\to0$ by the zero trace, Cauchy–Schwarz and local absolute continuity of the derivative square integral. This justifies the endpoint passage and proves the stated strict comparisons.
