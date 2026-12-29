# 1983-5 · Independent audit of the flag iteration

29 December 2026. I checked [11-arbitrary](11-arbitrary.md) 6cc5d57f and [15-two-sided](15-two-sided.md) d49b8224. **No blocking defect found.** The lower bound is for fixed dimension followed by a limit in degree. I used the implicit function theorem, the regular-level Hessian formula and the generic complex Bézout count.

## Degree and dimension

The dimension-one reciprocal test is the stationary test for the reversed polynomial up to a locally constant sign. For a general split line and exponent $-s<-d$, each occupied side of zero contributes one critical point in its unbounded outer interval because the weighted polynomial vanishes at infinity. The bounded intervening intervals and these outer intervals total $d$. The numerator $zf'-sf$ has degree $d$, giving simplicity. The positive power instead uses the interval adjacent to zero on each occupied side.

At a degree raise the radial critical equation is $(d+p)H+(d+p+1)bJ_\eta=0$. Both scalar factors are nonzero for $p=0,p>0,p<-(d+1)$. The required old-chart exponent $p/(d+1+p)$ is positive even in the negative case. The projection gives exponent one. The first-coordinate-one chart reaching the last coordinate uses precisely the lower-dimensional borderline exponent. Different pivots $j$ have distinct last nonzero limiting coordinates. The escaped counts simplify to $d^r-(d-1)^r$ and $d^{r-1}+d(d^{r-1}-(d-1)^{r-1})$.

The borderline normal Hessian in $(H,w)$ has determinant $-z^{-2d-2}$ even if the subleading term vanishes. Differentiating in $H$ gives the stated first displacement of $w$. Adding the old top times a linear form to the new top leaves the restrictions to all old zero surfaces unchanged and moves each required derivative by a nonzero multiple of the same small scalar. Finitely many forbidden values can be avoided.

## Squaring and signs

The inner degree $e=2m$ can have negative last-axis coefficient. Its perturbing $P$ is already a finished degree-$e$ polynomial in one fewer variable. The inner polynomial is then raised at least once since $e<d$ strictly. The final-coordinate translation preserves all higher suffix tests since the last variable is unweighted there. The call tree decreases depth or dimension even when degree stays fixed.

On $Q=0$ the limiting factors have exponent $e+p\ne0$ and the first-variable power of $P$ is unchanged. Off the surface the exponent is $p/2$, valid at degree $m$. The normal Hessian is negative and the critical value on the nearby branch is $\tau$ times the selected height to first order. For ordinary maxima $b\,b''$ must be negative definite whenever the $w$ block is nonempty. The affine end chart has no such block. The stationary sum telescopes by $m=(e-1)-(m-1)$. For powers and projections the common count is
$$
 2m(m-1)^{r-1}+e((e-1)^{r-1}-(m-1)^{r-1})=e(e-1)^{r-1}.
$$
The two graph families over old projection centers have opposite numerator signs with the same height Hessian signs. They are distinct from intersection centers since $B>0$ at the old centers. In the intersection chart the added curvature has sign $b/\partial_1P_*$. The first block with negative numerator has exactly that sign. The second block agrees precisely when $\operatorname{sgn}(b b'')=\operatorname{sgn}(\rho\partial_1P_*)$. The new numerator is negative by $R_z/\tau\to1/\alpha$, and the projected sign product has sign $\rho\partial_1P_*$. This costs a half only for $j>1$. The empty Hessian convention works because the line supplies every root and the derivative sign split there has bounded error.

## Limits and numerical base

Products of guarantees of orders $j$ and $r-j$ lose $O(d^{r-1})$ at fixed stage. Bounded degree increments and $m=d/2+O(1)$ preserve that order. Extra finite lists affect the smallness of parameters without decreasing the combinatorial counts. The ordinary stationary count survives generic perturbation. A smooth leading form prevents common gradient zeros at infinity, so Bézout leaves no room for additional critical points. Taking the liminf first and then increasing the fixed depth is legitimate.

I recover $C_r=2^{1-r}C_r^{\rm old}+\sum_{j=1}^{r-1}D_j^{\rm old}c_{r-j}$. The forcing converges inductively in dimension, and $2^{1-r}<1$ for $r>1$. The special first coefficient in $D=z/4+C(z/2)/2$ gives $D'(0)=1/2$. Eliminating $c,C$ gives the duplication law. The positive first two coefficients $1/2,1/8$ force a crossing before 2. The first convergence circle of $1/(1-D)$ has a unique pole by strict triangle inequality, with residue $-1/D'(r)$ and analytic remainder on a strictly larger disk.

At $x=1/.787195$ and $x=1/.787200$ I set $u=x/2^{34}$ and rounded the note's initial lower and upper bounds outward in units $10^{-50}$. For scaled endpoints $a,b$ and $S=10^{50}$ I repeated
$$
 a\gets a+\lfloor aS/(S-a)\rfloor,\qquad
 b\gets b+\lceil bS/(S-b)\rceil
$$
34 times, checking $0<a\le b<S$ before each update. The first lower bound for $D(x)$ exceeds $1.00001020$ and the second upper bound is below $.99999954$. Thus $.787195<1/r<.787200$, confirming the quoted rounding.
