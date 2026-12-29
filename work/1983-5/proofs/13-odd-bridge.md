# [1983-5](../../../catalog/1983/1983-5.json) · Compatible odd plane and hyperboloid heights

29 December 2026. Candidate extension of [13-odd-transfer](13-odd-transfer.md) to $d=4k+3$, $m=2k+1$, $k\ge1$. The claimed number of maxima is
$$
 k(d^2-d-1)+2m^2+(2d+2)\binom k2+16\binom k3+kd+8\binom k2
 =2m^3+m\binom m2+2\binom m3+k
$$
with all $(d-1)^3$ critical points real Morse. The first case is 66 maxima in degree seven. I use [13-odd-cone](13-odd-cone.md), [13-odd-mixed](13-odd-mixed.md) and [13-mixed](13-mixed.md). The new issue is making a single homogeneous ternary top usable simultaneously on the cone and in a plane chart.

## A flexible cubic

In the last first-layer model $F_d$ in [the paper](../paper.tex), one can take the cubic
$$
 B_3(t)=(t^2+\zeta^2)(1-t),\qquad A(t)=\sqrt c\,(t+u)
$$
where $c$ is just below $4/(d-2)$, $u>0$ small, then $\zeta>0$ sufficiently small. This gives two maxima. Indeed the equation after eliminating $z=1/y=-B_3'/\sqrt c$ is
$$
 W=(B_3')^2-(d-1)c(t+u)B_3'+dc B_3=0 .
$$
At $\zeta=u=0$ this is $t^2(9t^2+((2d-3)c-12)t+4-(d-2)c)$. The smaller positive quadratic root has $B_3'>0$, $W'<0$ and $2z+(d-1)A>0$ since $(d-1)c>4$. Thus it gives a maximum by the Hessian test of the paper. At $\zeta=0$ and fixed small positive $u$, the root at zero becomes simple with negative derivative. It continues for small $\zeta>0$, with $B_3>0$ and $z\sim-d\zeta^2/((d-1)\sqrt c\,u)$ by the radial equation. This gives the second maximum by the same test.

By affine changes and positive scaling this allows the cubic
$$
 C(t)=-((t+b-\delta)^2+\xi^2)(t+b/2)
$$
for $b>0$, $0<\delta\ll b$ and $\xi>0$ sufficiently small after $\delta$. We require only the first layer at the terminal degree. Both derivative roots are simple with nonzero values, and the unique real root is to the right of the near-real pair.

## Choosing both angular forms

Use the last transition $n=d-2\to d$ in [13-odd-cone](13-odd-cone.md), changing its central cubic $C_3$ to $C$ above. Choose the preceding bottom sign $s=+1$, available by choosing the sign in degree three appropriately since each intermediate step reverses it. The step from the split cubic can use either leading sign by moving the projective chart pole into a gap of the chosen sign.

The large radial profile retains its two positive peaks, since the comparison at $-b-\delta$ still has order $\delta^{-n}$ for $\xi\ll\delta$. For the two negative stationary points formerly supplied by gaps of the three roots, use $(-b,-b/2)$. The profile is zero at the left endpoint, arbitrarily negative at $-b+\delta$ as $\xi\to0$, bounded at a fixed interior point to its right and tends to negative infinity at the right endpoint. This forces a negative trough and a negative peak. The remaining small, central and far comparisons use only the nonzero signs at zero and infinity or the strict comparisons away from the pair. The degree count still gives simplicity. Thus no maxima are lost, and the old second insertion uses the same sign $C(0)<0$.

Choose the planar polynomial $P$ of degree $d$ with $2m^2$ maxima and full reality by the joined terminal step of the paper. In its final frame, after a positive scaling and dilation, write
$$
 B(t)=P_d(t,1)= C(t)\prod_{i=1}^{(d-3)/2} P_{\rho_i}(t/R_i),
 \qquad P_\rho(u)=(1+u)^2+\rho u^2,
$$
where $0<\rho_i\ll1$, $1\ll R_1\ll\cdots\ll R_{(d-3)/2}$. This is permitted by the flexible cubic and the first-layer growth in the paper, with the two outer pairs supplied by the joining step. Equivalently one may multiply the displayed $B$ by any positive scalar. Each new pair adds two simple real derivative roots of nonzero value at its scale, by the comparison for $-t^rP_\rho(t)$ in [13-odd-height](13-odd-height.md). We take the affine critical values of $P$ nonzero.

Consider the cone $h=XZ-\epsilon Y^2=0$ and the homogeneous height
$$
 U=P^{\rm hom}(Y,X+MZ,Z),
$$
where $M>0$ is large and $\epsilon>0$ sufficiently small afterwards. In the binary chart $(X,Y,Z)=(t^2,t,\epsilon)$ its limiting form at fixed $t\ne0$ is
$$
 t^{2d}B(1/t)
 = t^3 C(1/t)\, t^d\prod_i\left((t+1/R_i)^2+\rho_i/R_i^2\right)
$$
up to positive scale. In particular the power multiplying the reversed pairs and reversed cubic is $t^d$. In the inner chart $t=M\epsilon u$, division by $(M\epsilon)^d$ gives the limit $P^{\rm hom}(u,1,1/M)$, arbitrarily close to $B(u)$. Thus the binary top is the central reversed cubic $t^3C(1/t)$ followed, from innermost to outermost, by the ordinary cubic and pairs of $B$, then the reciprocal pairs in reversed order. More precisely the innermost ordinary polynomial is an arbitrarily small perturbation at large $M$. In that chart all the outer factors have limiting constant signs agreeing with the negative leading coefficient of $B$.

Here are details of simultaneous parameter choices. For a first-layer chain of degree $r$ beginning with a negative-leading cubic, each new pair at scale $D$ multiplies the polynomial by $P_\rho(t/D)$. With old leading coefficient $-K$ and old degree $j$ odd, add to the middle coefficient the term
$$
 \sqrt K\,\eta_j D^{-1/2} t^{(j+1)/2},
$$
where $\eta_j$ is the one-pair coefficient for degree $j$ in the paper. At that new scale divide the top by $KD^j$ and the middle by $\sqrt{KD^j}$. The old top tends to the negative monomial and the old middle tends to zero. Indeed on the preceding scale the normalized middle has bounded coefficients and degree at most $(j-1)/2$, so the decay is at least the square root of the ratio of consecutive scales. On every earlier scale the newly added middle term decays by the same estimate, since the intermediate leading-coefficient factors come from quadratics with fixed $\rho$ and exponent two. This proves compatibility by taking *all* consecutive ratios small, for any finite number of steps. Constant normalizations for the first and last radial coefficients simply multiply the middle by a fixed positive factor. This is the same argument as for the two simultaneous first steps in the paper and applies also beyond $r=d$ by [13-odd-cone](13-odd-cone.md). The reciprocal factor $(t+1/R)^2+\rho/R^2$ is a positive multiple of $P_\rho(tR/(1+\rho))$. Each $\rho_i$ can be made small for both appearances before fixing the separations.

In particular fix the central model first, including the old insertion, and take the $R_i$ sufficiently separated and large. This is consistent with the planar joining step, where after normalization the two outer scale ratios can be arbitrarily small. Next take $M$ large, then $\epsilon$ small so $M\epsilon R_{(d-3)/2}$ is arbitrarily small compared with $1/R_{(d-3)/2}$. The exact top has $d$ roots approaching those of $P^{\rm hom}(u,1,1/M)$ in the inner chart and $d$ approaching the reciprocal roots of $B$ in the fixed chart, all simple. Hence it can equivalently be factored with the outer cubic and reciprocal pairs arbitrarily close to those displayed, and inner factors arbitrarily close to the rescaled $B$. For fixed separated $R_i$ and then large $M$, the one-pair comparisons are strict on compact scaled neighborhoods, so these perturbations preserve them. The correction terms in the middle coefficient have order at most $(2d-4)/2=d-2$ in the new chart and no effect on the old insertion, precisely as in [13-odd-cone](13-odd-cone.md). The residual central middle has order at least $d-1$ at the new center, higher than $(2d-3)/2$, and is negligible there. The reciprocal outermost scale can be made as small as necessary before proceeding inward. This implements the actual $U$ as binary top in the final step. We identify positive radial directions in this last chart with the positive cone parametrization, reversing all ambient coordinates if needed.

Consequently we have $2(d^2-d+1)$ real Morse points on $H=h-1=0$, with $d^2-d-1$ maxima. The prescribed homogeneous top $U$ itself can be used by adding a multiple of $H$ as in [13-odd-transfer](13-odd-transfer.md). The binary top has $2d-1$ simple real derivative roots. Indeed the $d-1$ inner derivative roots persist from $B'$. For the outer roots write $u=1/t$. On $u<0$ from $-\infty$ to the unique real zero of $B$, the function
$$
 |B(u)|/|u|^p
$$
has at least $d$ stationary points for any of the finitely many exponents $p>d$ used below, in particular $p=2d$. To see this first let the pair imaginary parts tend to zero at fixed centers. Each double zero supplies a trough and each gap from $-\infty$ to the first zero and then between consecutive zeroes up to the simple one gives a peak. These persist by strict comparisons. The same argument holds for arbitrarily separated centers at fixed sufficiently small widths: at each rescaled pair center the profile, after positive normalization, tends to $|u|^{j-p} P_\rho(u)$ with $j+2\le d$ (or the analogous shifted quadratic for the initial cubic). A trough remains near that center because the normalized values on both nearby sides stay higher. Each intervening peak follows, including the first by decay at infinity. The degree-$d$ numerator $uB'-pB$ proves simplicity. These give $d$ outer derivative roots and exhaust the count. All derivatives selected here are evaluated away from roots of the respective forms.

## A nontangent section

Use $v=Z-\eta X$, $\eta>0$ sufficiently small last. In the chart $v=1$ the height $U$ has $(d-1)^2$ real Morse points including $2m^2$ maxima. At $\eta=0$ this is the translated planar polynomial, with $X$ near $-M$ and $Y$ bounded independently of $M$. Thus the points are off $h=0$. The projective cone section $h=0,v=1$ at $\eta=0$ is the parabola
$$
 X=t^2/\epsilon,\qquad Y=t/\epsilon .
$$
The binary derivative gives $2d-1$ simple points there. In $dU=\alpha\,dv+\beta\,dh$ Euler gives $\alpha=dU$ where the right hand side denotes degree times value. Here $\beta=U_X$. At the inner stationary points $\beta$ has sign of $U$, by $M U_X/U\to d$ as first $\epsilon\to0$ and then $M\to\infty$, using $B'=0$. At the outer points $X U_X/U\to-d$ since $Y U_Y=-2X U_X$ by stationarity and $Z U_Z/U\to0$. These signs persist with small tilt.

Put
$$
 z=(Z+\eta X)/(2\sqrt\eta),\qquad y=v/(2\sqrt\eta),\qquad x=\sqrt\epsilon Y .
$$
Then $h=z^2-x^2-y^2$. In these coordinates after multiplication by $(\sqrt\eta)^d$, the top tends to $B(0)(z-y)^d$ as $\eta\to0$. On the section $y=1$ the preceding points lie near $t'=(z+x)/y=1$, by
$$
 t'=(1+\sqrt{\eta/\epsilon}\,t)/(1-\sqrt{\eta/\epsilon}\,t).
$$
There is another simple point near $t'=-1$ from the limiting power, with $\alpha\beta>0$ by $\beta=U_z/(2z)$ at the limit. Positive radial rescaling and changing $v$ to $y$ preserve the signs. This gives $2d$ points, $d$ maxima, since the two components have opposite equal-end divergences. The inner cluster can be enclosed in a small interval of positive $t'$ missing all outer points. In particular the signs agree with those of
$$
 W=-\nu(t'-r_1)(t'-r_2)/t'
$$
for positive endpoints of this interval and $\nu>0$.

## Finite scales

Use exactly $a,b,D,f,g,w$ of [13-mixed](13-mixed.md), writing $M_0$ for the large translation parameter of that note, taken after all choices above. Thus $w=y-bM_0$. On this plane the scaled height tends to the height on $y=1$ from the preceding construction, retaining the stated stationary points, and on $C_0=\{w=H=0\}$ it gives the $2d$ points with signs just checked. All have $f>0$ since $z/(bM_0)$ is close to $\pm1$. Use the affine extension of $W$ there, with $t'=(z+x)/(bM_0)$ and reciprocal replaced by $bM_0(z-x)/(1+b^2M_0^2)$.

On the two sections $az\pm y=1$ of the cone, the same $2d-1$ derivative points persist near $t'=1$. In the original binary chart the additional denominator compared to $v=1$ tends after normalization to the nonzero constant $a\pm1$ on every fixed compact set, with derivatives converging. Each section has two distinct poles away from the cluster, and an additional stationary point on the complementary component by same-sign divergence. The projective derivative bound gives simplicity as in [13-odd-transfer](13-odd-transfer.md). As there, each section contributes $d$ maxima among $2d$ points. The crossing derivatives match because the limit top is proportional to $(z-y)^d$ and $a<1$. This gives $2d+2$ maxima among $4d+4$ real points on $C$ after smoothing.

At the four mixed triples the limiting ratio $G_y/G_z$ on the surface equals $-1$ in coordinates $z,y$, since the limiting power has no zero there. Thus the strict product condition follows as in [13-mixed](13-mixed.md) with $E=1$ in the height comparison. The signs of $g$ are unchanged and $W<0$ at these four locations since none lies near $t'=1$. Both roots of $W$ are on the positive branch off the triple positions and height stationary points. For $k=1$ omit both weighted tests involving $f,g$ as in [13-odd-mixed](13-odd-mixed.md). The relevant weighted and off-surface proofs in that note are unchanged, since they require only these signs and distinct roots there. Likewise the homogeneous part $W_1$ is nonzero at both $y=0$ cone directions. Use the same noncoincidence adjustments as in that note and degree-four positive-index triple interpolants as in [13-odd-mixed](13-odd-mixed.md). All conditions are strict. We obtain the claimed maxima and the finite count
$$
 S=(m-1)^3+2k(d^2-d+1)+(d-1)^2
 +(8d+24)\binom k2+48\binom k3+k(4d+6)+24\binom k2 .
$$

## Outer directions

Use the projective angular function $q/|U|^{m/d}$ of [13-odd-mixed](13-odd-mixed.md), where $q$ is the leading form of $Q$. Each nonzero Morse point gives an additional critical point with positive radial second derivative. First turn off splitting and smoothing so $q$ is proportional to $v h^k$.

1. Put $Z=1$, $\eta=0$ and initially $\epsilon=0$. At $X=-M+O(1)$, $Y=O(1)$ the angular function, after a constant rescaling, tends to $|P(Y,X+M)|^{-m/d}$ in translated coordinates. Thus there are $(d-1)^2$ simple points for large $M$.
2. At $X=M x_0$, $Y=M y_0$ the limit after constant scaling is
$$
 x_0^k/|(x_0+1)^d B(y_0/(x_0+1))|^{m/d} .
$$
In coordinates $x_0,y_0/(x_0+1)$ the first factor has a simple stationary point at $x_0=k/(m-k)$, and $B'$ gives $d-1$ points in the other variable. Both groups persist for small $\epsilon>0$.
3. Now use $X=x_0/\epsilon$, $Y=x_0 u/\epsilon$, with $M$ fixed. Apart from constant scaling the limiting angular function is
$$
 \frac{[x_0(1-x_0u^2)]^k}{|x_0^d B(u)|^{m/d}} .
$$
The first equation has the simple root $x_0u^2=(m-k)/(m-2k)=k+1$. Substitution gives the angular stationary equation $u B'-p B=0$, $p=2d(k+1)/m>d$. The preceding trough and peak count gives $d$ real simple solutions away from the divisors. These points are off $h=0$ and all groups so far persist under small tilt.
4. Finally near the former tangency use $X=1$, $Y=\sqrt{\eta/\epsilon}\,u$, $Z=\eta z_0$. Here $U$ tends to $B(0)\ne0$. The numerator divided by $\eta^{k+1}$ is $(z_0-1)(z_0-u^2)^k$, giving a simple point with nonzero value at $u=0,z_0=k/(k+1)$.

This gives $2d+(d-1)^2$ off-cone directions. On the repeated cone we need the angular stationary points of
$$
 y f_2^k/|U|^{m/d},\qquad f_2=a^2z^2-y^2 .
$$
In the old $t$ chart both $y$ and $f_2$ tend after constant normalizations to nonzero constants on fixed compact sets as $\eta\downarrow0$. The binary numerator $U$ has $2d-1$ real simple derivative roots, so these stationary points persist. In the $t'$ chart the six distinct numerator roots (two from $y$, four from $f_2$) stay away from the coalescing peak region near 1. All real denominator roots lie in the same gap near 1. The remaining five gaps supply interior absolute peaks. After clearing denominators and repeated factors, the projective derivative numerator has degree at most $2d+4$, since there are six distinct numerator roots and $2d$ simple denominator roots and the total homogeneity cancels. Hence all these points are simple.

As in [13-odd-mixed](13-odd-mixed.md), splitting supplies $(k-1)(2d+4)$ points over these directions, then $4(k-1)^2$ near the four $f_2$ roots counting both chambers and nodes, and $2k$ nodes over the two $y$ roots. The required nonvanishing of $g_2=y(z-Dy)$ at the four $f_2$ roots holds since $D\ne\pm1/a$. At all the indicated roots $U\ne0$ by the limiting power. The same order-two node opening proof works because $W_1\ne0$ at both $y$ roots. These counts total $(d-1)^3-S$ together with the off-cone directions. As before a final small generic perturbation preserves all selected Morse points and gives full reality by Bézout.
