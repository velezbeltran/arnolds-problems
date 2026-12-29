# [1970-6](../../../catalog/1970/1970-6.json) · Exterior of the first disk, positive higher orders

29 December 2026. **Candidate comparison.** Use the sharp axis notation of [19-reduced](19-reduced.md), $2/5\le\omega\le37/50$ and $L=K_1=K_0/\omega$, so $2.12<L<3.93$. The exterior contribution in angular order $n=5$ or any $n\ge9$ with coefficient $u=h_n$ satisfies
$$
 \int_L^\infty\left(R|u'|^2+
 \left(n^2 T-\frac{nL}{nL-K}\right)|u|^2\right)\frac{2m}{K_0}\,dK
 \ge -D|u(L)|^2.
$$
Here $D=0$ except for $n=5$ and $L>3.6$, when $D=.105$. The normalization is $dI=2m\,dK/K_0$ in action and angular average. This estimate is strict for nonzero coefficients of finite energy with zero trace at $nL$. It is meant to complement [the projection in the first disk](20-inverse.md), which must separately supply any required boundary cost and the negative orders.

Use the same square on $L<K<nL$ as in [19-reduced](19-reduced.md), with $c=1$, $w=(nL-K)\exp(\int^K\lambda)$ and
$$
 B=(mR)'/m,\quad Q=n^2 T-1-R(\lambda^2+\lambda')-B\lambda,
 \qquad G=B+2R\lambda-K.
$$
The lower boundary costs at most
$$
 \frac{2m(L) R(L)}{K_0}\left(\lambda(L+)-\frac1{(n-1)L}\right)|u(L)|^2.
$$
At any downward jump of $\lambda$ inside the interval the interface term is nonnegative. The resonance endpoint term vanishes by the zero trace and local $H^1$ control. Beyond it the potential is favorable.

For $n=5$, take $[t,s]$ containing $L$ among intervals cut by
$2.12,3,3.45,3.6,3.8,3.93$, preferring the preceding interval at equality. For $n\ge9$ take $[t,s]=[2.12,3.93]$. Use these functions.

* Up to $s$, take $\lambda=0$ for $n\ge9$. For $n=5$ use $\lambda=1/(4K)+b$ with $b=0$ when $t<3.6$, $b=.035$ otherwise. This yields the stated charge, since $2mR/K_0<3$ on $[3.6,3.93]$ by the certificate.
* Between $s$ and 14, put $x=1-34(K-s)/((K+3)(14-s))$ and $\lambda=.5+10^{-6}\sum_j d_j T_j(x)$ with $T_j$ the Chebyshev polynomials and the following rows in order, the last for $n\ge9$.

```
-73394  -318831   88406 -125333 18437 -20236
-254720 -156472   35675  -52103  5507  -5853
-271850 -163860   55050  -55443 10143  -5217
-280613 -146981   62031  -53253 14432  -6638 728
-280603 -149250   69149  -50466 13213  -4614
-205906 -249909  -21252  -67138
```

* From 14 onward use $\lambda=.5$. For $K\ge15$ the tail estimate of [16-axis](16-axis.md) gives $G/R\ge(2.9-2.01)/K>0$ and $Q/R\ge .25-1.55/K-2.01/K^2>0$.

The [integer certificate](../experiments/19-exterior.py) verifies the downward jumps at $s,14$ and checks
$$
 G+Q\max(0,nt-K)>0
$$
for $n=5,9$ and all $K\ge t$ up through 15. For $n=5$ it also checks this inequality with $t$ replaced by $s$, keeping the original $K$ range. For $n=9$ it checks $Q>0$ instead. Thus $G+Q(nL-K)>0$ by affinity on the relevant interval for $n=5$, and by monotonicity for $n\ge9$. The strict inequality follows from integration.

**Verification.** Run `python3 work/1970-6/experiments/19-exterior.py` from the repository root. The code checks 11269 leaves over $2^{-22}\le a\le1$, using the same AGM endpoint intervals as [19-reduced](19-reduced.md) and differentiating the Chebyshev recurrence. All pieces meeting a box are checked. Polynomial choices were informed by numerical ellipsoid optimization. No floating point input enters the verification.
