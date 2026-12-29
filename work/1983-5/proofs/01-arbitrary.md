# [1983-5](../../../catalog/1983/1983-5.json) · Outside review of the arbitrary-dimensional iteration

29 December 2026 UTC. I checked [11-arbitrary](11-arbitrary.md) at SHA-256 prefix `6cc5d57f7ccfc17d` and its dependency [15-two-sided](15-two-sided.md) at `d49b822448e4f0be`. **Pass as a lower bound in every fixed dimension**, along the full degree sequence, with all critical points real Morse. No uniformity in dimension or depth is claimed. The argument does not give a matching upper bound or settle the general count.

## Degree raising

* The ordinary univariate count follows by interlacing. At nonzero power the equation is $z f'+p f=0$ off zero, of degree $d$ for the nonborderline powers. Rolle in the bounded intervals and the vanishing limit at the relevant ends give $d$ distinct roots. Reciprocal exponent $d$ is ordinary interlacing on the reciprocal polynomial. In degree one only lines and points need positive counts.
* In the radial sector differentiating $|b|^p b^d(H+bJ_\eta)$ gives the factor $(d+p)H+(d+1+p)bJ_\eta$. Both scalar coefficients are nonzero for the stipulated powers, and the old and new chart values are nonzero. Either sign of $b$ works. In particular the old top need only have **nonzero** axis values in the first raise of the iteration. It can have negative values there. The eventual axis positivity comes from the new top. When $j>1$ the power requested of the old chart is positive even for $p<-(d+1)$. Separating the factors in the anisotropic limit gives block-diagonal Hessians after taking logs of absolute values near the selected nonzero stationary values. Different last nonvanishing coordinate indices distinguish the limiting directions. At fixed small $\eta$, the nonzero radii at these finitely many centers keep all added points clear of the old neighborhoods as $\tau$ decreases.
* For the borderline test the $w,H$ Hessian has determinant $-z^{-2d-2}$. Adding $H\ell$ to the new top leaves the constrained function fixed and changes its normal derivative by $\ell/z^{d+1}$. A single $\ell$ avoiding finitely many evaluation hyperplanes and one small generic scalar coefficient work simultaneously on all suffixes. This moves the selected points off $w=0$, and the first-order value is nonzero. The already selected top and ordinary directional data persist under this perturbation. A new top chart fixing its first coordinate is obtained from the reciprocal test of the new degree on the lower-dimensional affine suffix, so no old reciprocal test of exponent $d$ is needed.

## Iterating the square

For $e=2m$, the charts use only smaller dimension at the same depth for $P$, or smaller depth for $Q$. The final one or two raises use lower-dimensional inputs of their respective target degrees. Lists can be passed backwards from the final raise through the preceding raise if present. At the intermediate square stage these requests avoid $p=-e$, and the powers $p/2$ at $Q$ avoid $-m$. There is no requirement that a single polynomial work for infinitely many powers or that scales be uniform in $d$. The constants in the loss of selected points depend on fixed depth and dimension, since the extra tests affect small scales rather than the finite combinatorial counts.

The special affine chart $l=r$ omits the solved coordinate in $B$. For every other chart the scaled limit uses all earlier variables and the solved coordinate in $P_*$. Any subsequent fixed chart coordinate contributes a vanishing ratio of scales, and if that coordinate is the original last one it does not occur in $B$. Sign choices are unchanged by positive rescaling. Translating the last coordinate after the root splitting preserves the first coordinate on every affine suffix of dimension at least two and does not change top charts. On a line, positive-valued maxima and the projected signs split to within a bounded error by alternating root signs. Negative powers below $-e$ give one outer critical point per occupied half-line in addition to the intervening ones.

The normal square term at a stationary height contributes one negative direction. At the intersection use $(B,Q)=(U^2,\sqrt{\tau}U)$, which parametrizes the nearby surface at fixed $\tau>0$. At $\tau=0$ the extra entry of the restricted Hessian is $2\alpha$. The limiting coefficients of the other blocks are $-b/P_{*,1}$ times the old numerator and $\rho b''$. The first scalar has sign opposite to $\alpha$, the second block has sign $\alpha$ exactly when $\operatorname{sgn}(b b'')=\operatorname{sgn}(\rho P_{*,1})$. Thus $R_z/\tau\to 1/\alpha$ yields negative numerator and the stated projected sign. The affine special chart uses $1/P_{*,1}$ directly. For the doubled sheets, opposite signs of $R_z$ supply both numerator classes while keeping the signed height Hessian, so the split needed in the next step survives.

## Arithmetic and limits

The finite counts telescope because $(e-1)-(m-1)=m$. For the nonzero powers and the projections the sum with $j<r$ equals $e((e-1)^{r-1}-(m-1)^{r-1})$. Adding $2m(m-1)^{r-1}$ gives exactly $e(e-1)^{r-1}$. Degree raising adds $d^r-(d-1)^r$ stationary points, and $(d+1)d^{r-1}-d(d-1)^{r-1}$ polar and nonborderline points. A small generic real perturbation preserves all counted real Morse points. Generic complex finiteness and the Bézout bound leave no room for extra critical points. The iteration applies to odd $d$ by one raise, even $d$ by two.

For fixed $r\ge2$ the self-term of $C_r$ has multiplier $2^{1-r}<1$, so the depth limits exist by dimension induction. In generating functions $C(2z)$ obeys the same relations after rescaling and substitution gives $D(2z)=D(z)+D(z)/(1-D(z))$. The coefficient bound from the polar counts ensures analyticity on the required disk. Positive first and second coefficients exclude any other singularity on the first circle. For the exponential base I checked $0.787195<1/r<0.787205$ with the following outward-rounded integer iteration. Take $x=10^6/p$, $u=x/2^{50}$ and bound the tail after the linear term of $D(u)$ by $u^2/(1-u)$.

```python
B = 10**40
for p in (787195, 787205):
    z = 2**50 * p
    lo = B*10**6 // (2*z)
    hi = lo + 2 + B*10**12 // (z*(z-10**6))
    for _ in range(50):
        assert 0 < lo <= hi < B
        lo += B*lo // (B-lo)
        hi += (B*hi+B-hi-1) // (B-hi)
    assert lo > B if p == 787195 else hi < B
```

