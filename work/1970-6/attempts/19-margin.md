# [1970-6](../../../catalog/1970/1970-6.json) · Exterior reserve for a boundary correction

29 December 2026. **Candidate estimate.** Use [20's disk estimate](20-disk.md), [the sharp axis frame](16-axis.md) and the angular convention of [19-exterior](19-exterior.md). Let $L=K_0/\omega$, $dI=2m\,dK/K_0$ and use the angular average. For $.4\le\omega\le.54$, consider all orders $n\equiv1\pmod4$ in one cell, with $h_n=u_n$ on $K\ge L$ and regular resonant zeros. Let $D_{\rm out}$ denote the full exterior Dirichlet energy of these coupled orders. Set $\delta=.04$ for $.425\le\omega\le.54$ and $.02$ below $.425$. The claim is
$$
 D_{\rm out}-\sum_n\int_L^\infty \frac{nL}{nL-K}|u_n|^2\,dI
 +.2|u_{-3}(L)|^2+.12|u_5(L)|^2
 \ge \delta D_{\rm out}+\sum_{n\ne1} b_n |u_n(L)|^2
$$
with $b_{-3}=.04$, $b_n=.1$ for $n\le-7$, $b_5=.025$ (or $.06$ if $\omega\ge.425$), $b_n=.04$ for $n\ge9$. The two credits on the left are precisely the interior estimate of [20-disk](20-disk.md). The argument only concerns this exterior contribution. Use for a correction coupling the two cells needs an independent estimate of the cost of that correction.

Put $c=1/(1-\delta)$. Retain $\delta D_{\rm out}$ and apply the sharp diagonal metric to the rest. For order one the potential is favorable. For the other orders it is enough to dominate $c$ times the potential with the diagonal metric, tracking the boundary term after multiplying back by $1/c$.

## Negative orders

For $n=-j$ complete the square with $F/R$ as in [19-negative](19-negative.md), taking
$$
 F_3=1.12-2.9/K,\qquad F_j=(j/7)(1-6/K)\quad(j\ge7).
$$
The resulting lower multiplier and boundary cost are
$$
 j^2T-F_j^2/R-F_j'-(m'/m)F_j,
 \qquad \frac{2m(L)}{cK_0}F_j(L).
$$
At infinity one may pass to a sequence with $m|u_n|^2\to0$ by integrability. For $j=3,7$ the certificate checks on $2.90\le K\le15$ that the multiplier exceeds both
$$
 \frac{25}{24}\frac{jK_0}{jK_0+.42K},\qquad
 \frac{50}{49}\frac{jK_0}{jK_0+.4K}.
$$
Also $2.90<L<3.93$ and on this range it checks boundary costs below $.16$ and $-.1$, respectively, for the two orders. The case $j>7$ follows by dividing by $j/7$, since the potential after division decreases and $49T-F_7^2/R>0$ by $1/R\le(8+2)/[(1-a^2)K^2]$, $|F_7|<1.07$ using $K\sqrt a\le K_0$ and $E\ge\pi/4$.

On $K\ge15$, use $1/R\le2.01/K^2$, $-m'/m\ge1-1/K$. For $j=3$ the multiplier is at least $.92(1-1/15)$ since $9K_0^2/2>2.01(1.12)^2+2.9$. For $j=7$ it is at least $1-7/K+57/K^2\ge1-49/228$. Both bounds exceed $(25/24)jK_0/(jK_0+6)$.

## Positive orders

Follow [19-exterior](19-exterior.md) with $G=B+2R\lambda-cK$, $Q=n^2T-c-R(\lambda^2+\lambda')-B\lambda$. For $n=5$, use the following intervals $[t,s]$ containing $L$.

* For $\omega\ge.425$, use consecutive points $2.90,3.20,3.40,3.60,3.70$ and $c=25/24$.
* For $\omega<.425$, use consecutive points $3.69,3.84,3.90,3.93$ and $c=50/49$.

For $n\ge9$ use $[2.90,3.93]$ and $c=25/24$ throughout, retaining the slightly larger $.04$ fraction of the diagonal metric if necessary. Equivalently apply this stronger comparison to charge at most $.96$ of those individual diagonal energies, discarding their nonnegative excess over the common restriction.

For $K\le s$ take $\lambda=1/(4K)+.02$ in the first group and $1/(4K)+.032$ in the second. For $n\ge9$ take $\lambda=-.02$. The certificate checks $2<2m(L)R(L)/(cK_0)<2.90$. Thus the lower endpoint costs for order five are below $.058$ and $.0928$, leaving the stated trace terms after the $.12$ credit. For $n\ge9$ the cost is below $-.04$.

For $s<K<14$ use the same Chebyshev coordinate and polynomial convention as [19-exterior](19-exterior.md) with the following coefficients in order, last row for $n\ge9$.

```
-231206 -156226 28366 -49791
-234836 -169307 45317 -48127
-266685 -149571 52879 -52355  9210  -5441
-283470 -140396 59381 -57905 17856 -10406 2767 -726
-279370 -146309 66114 -53126 15004  -6727 1057
-285069 -144519 68196 -53149 15656  -6556  829
-289120 -142031 69071 -53722 16835  -7094 1104
-205906 -249909 -21252 -67138
```

From $K=14$ onward use $\lambda=.5$. The same two affine endpoint tests for $n=5$ and the same monotone test starting at $n=9$ apply, along with the downward jump checks. Beyond 15 the tail argument gives $G/R\ge(2.9-2.01c)/K>0$, $Q/R\ge.25-1.55/K-2.01c/K^2>0$.

**Verification.** Run `python3 work/1970-6/experiments/19-margin.py` from the repository root. The [integer interval certificate](../experiments/19-margin.py) checks 16081 terminal boxes, with the same AGM bounds and interval conventions as [19-exterior](19-exterior.md). Decimal coefficients stand for rationals. Floating point searches produced candidates only. The exterior estimates are strict for nonzero higher orders.
