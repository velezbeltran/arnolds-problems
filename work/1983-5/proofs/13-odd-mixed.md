# [1983-5](../../../catalog/1983/1983-5.json) · Odd degree, quadrics and a tilted plane

**29 December 2026. Candidate proof.** For $d=4k+3$, $m=2k+1$, $k\ge1$, put $J=\binom{d-1}2$. The ternary count with full reality is at least
$$
 k(d^2-2d+2)+J+(2d+2)\binom k2+16\binom k3+kd+8\binom k2
 =mJ+m\binom m2+2\binom m3+3k .
$$
Thus the improvement of $3\lfloor d/4\rfloor$ over the plane smoothing in the [paper](../paper.tex) applies in both odd classes, using [13-odd-quadrics](13-odd-quadrics.md). Here are the details for the extra plane, including a different proof for the escaping points.

## Finite data

Use the notation and construction in [13-mixed](13-mixed.md), including $a,b,D,E,f,g,H,C$, except for
$$
 w=y+\theta x-bM,
 \qquad G_d=P^{\rm hom}(z,y,\rho x)
$$
with $\theta>0$ small and $\rho>0$ sufficiently small after $\theta$. Here $P$ is chosen as in [13-odd-quadrics](13-odd-quadrics.md), with monic $B(z,1)$ having all roots sufficiently close to $E=53/50$. The degree-$d$ height $G$ is first chosen with top $B$ by the same lifted planar angular steps there, and then its top is changed to the displayed one. The hyperboloid count of $2(d^2-d+1)$ Morse points with $d^2-2d+2$ maxima persists. On taking $M$ large after these choices, the height on $C$ has $4d+4$ Morse points with $2d+2$ maxima as there. The crossing derivatives have the desired common sign since for $B$ close to $(z-Ey)^d$, at $y=0$ their comparison uses $aE<1$. As before take $\kappa>0$ small after $M$.

On $w=0$, put $z=(\rho bM/\theta) U$, $y=(\rho bM/\theta)V$. Then $\rho x=(\rho bM/\theta)(1-\rho V/\theta)$. The height divided by $(\rho bM/\theta)^d$ tends as $M\to\infty$ to $P^{\rm hom}(U,V,1-\rho V/\theta)$. For sufficiently small $\rho/\theta$ this still gives $(d-1)^2$ Morse points with $J$ maxima. They avoid $H=0$ since $x$ dominates the other coordinates there.

The four mixed triple locations on $C\cap\{w=0\}$ and the data for the off-surface counts are as in [13-mixed](13-mixed.md). We spell out persistence in the order of parameters being used.

* At the limiting crossings $z/M=(1\pm b)/a$ the two derivative signs satisfy $p_fp_w>0$ by the same ratio $G_y/G_z\to -E$ as the roots of $B$ cluster. This is strict before turning on $\theta,\rho$. Likewise $g>0$.
* For $k\ge2$, the weighted $w g^k$ count on $C$ uses strict comparisons and Morse points on the two limiting conics after scaling coordinates by $M$, with equal signs of the two nonzero derivatives at their crossings. They persist for sufficiently small $\theta$, then large $M$ and small $\kappa$.
* In the $wf^k$ count on $H=0$, the two bounded points persist by subtracting the constant and dividing by $M^{2k}$, giving in the limit the height $y+\theta x+2kab z$ up to an additive constant. For the points at distance comparable with $M$, rescale by $M$ and take $\kappa/M^2\to0$. The two points at $x\ne0$, $z/M=1/a$ and $y/M=2kb/(2k+1)$ and the four at $x=0$ remain Morse away from $f=0$ by the checks there. At the two limiting crossings $z/M=1/a$, $y=0$ use the local coordinates $az/M-1\pm y/M$. The weighted function is a nonzero smooth factor times $(UV-\kappa/M^2)^k$. The two equations off the zero set reduce, after division by the nonzero power, to $k(V,U)+(UV-\kappa/M^2)\nabla\log|w|=0$. The mixed matrix at zero is invertible and the continued value of $UV-\kappa/M^2$ is nonzero. All eight persist for small tilt in the stated order.
* For $w H^k$ the tilt is just a rotation in $x,y$ with a harmless constant factor and replacement of $bM$ by $bM/\sqrt{1+\theta^2}$. When $k=1$ neither weighted calculation involving $f$ or $g$ is needed.

## Mixed pair signs

Write $T(v)=v+\sqrt{v^2-1}$ for $v>1$. In the definition of $W$ in [13-mixed](13-mixed.md), choose
$$
 1<r_1<T(E)<r_2<T(15/14)
$$
with the roots of $B$ sufficiently close to $E$ for these inequalities to hold also with each such root in place of $E$. Take the same affine $W$ as for zero tilt, i.e.
$$
 W=-\nu\left[\frac{z+x}{bM}-(r_1+r_2)+r_1r_2\frac{bM(z-x)}{1+b^2M^2}\right] .
$$
Its two zeroes on $C_0=\{H=w=0\}$ remain simple and on the positive branch for small tilt. It is still negative at all four mixed triples, since these lie on the positive branch either before $t=1$ or beyond $t=T(15/14)$ at zero tilt in the limit, including equality at that upper threshold. Here $t=(z+x)/(bM)$.

At zero tilt and $\rho=0$ on the limit cone with $y=bM$, the top height is a polynomial in $z$ with $d$ roots near $E bM$. Its $d-1$ stationary points lift twice. The two branch points contribute one maximum and one minimum. Thus the count on $C_0$ is $2d$ including $d$ maxima, persisting after perturbation. All have $f>0$ since $E<15/14$. To apply the mixed pair argument, at these points write $dG=\alpha\,dw+\beta\,dH$. At either branch point in the cone limit $\beta=B_z/(2z)$, $\alpha=dB/y$ by Euler homogeneity. Thus $\alpha\beta$ has sign negative at $z=y$, positive at $z=-y$, matching $W$. At interior lifts, $\alpha\ne0$ by the same Euler identity. For small positive tilt and $\rho=0$ the differential in $x$ gives exactly $2x\beta=\theta\alpha$. The sign of $\alpha\beta$ therefore agrees with $W$, positive for $x>0$ near $t=T(E)$ and negative for $x<0$ near $t=1/T(E)$. All matches persist for small $\rho$ and then large $M$ by the smooth cone limit.

Hence choose the coefficients $\Delta$ as in [13-mixed](13-mixed.md), with the positive-index triple interpolants of degree at most four as in [13-odd-quadrics](13-odd-quadrics.md). Take the usual generic small linear adjustment of $G$ to avoid incidental coincidences. Everything in the finite-scale argument now works with $s$ sufficiently small and then $\epsilon$ sufficiently small. In particular the $2m$ roots on the mixed pair of the reduced product $\Delta_{0i}L_{0i}$ are still all simple and on the same hyperbola branch. The count there uses only this condition. This gives the stated maxima and
$$
 S=(m-1)^3+2k(d^2-d+1)+(d-1)^2
 +(8d+24)\binom k2+48\binom k3+k(4d+6)+24\binom k2
$$
Morse points as $\tau\to0$. The deficit is $(m-1)(m+d-2)+(d-1)^2$.

## Projective angular count

Write $h=z^2-y^2-x^2$, $v=y+\theta x$, $f_2=a^2z^2-y^2$, $g_2=y(z-Dy)$, and $B_*=G_d$. At $\epsilon=0$ the leading form of $Q$ is
$$
 q=v\prod_{i=1}^k (h-s\lambda_i f_2-s^2\lambda_i^2g_2) .
$$
At $\epsilon>0$ use $q$ for the continued leading form. On the $\tau^{-1}$ scale the limit is $-q^2+B_*$. Eliminate signed radius as in [13-odd-quadrics](13-odd-quadrics.md). Off $q B_*=0$, we may equivalently count critical points of
$$
 q/|B_*|^{m/d}
$$
on local projective charts. Change of chart only changes an overall sign. The radial equation is simple and supplies a positive Hessian direction. All the angular points below will be simple.

### Off the repeated cone

First take $s=\epsilon=0$ so $q=v h^k$.

1. At $\rho=\theta=0$ use $x=0$. In the transverse coordinate $x$ the first derivative vanishes simply wherever $h y B\ne0$. On the projective line $[z:y]$ the numerator $q_0=y(z^2-y^2)^k$ has three distinct roots, and the $d$ poles are clustered between $t=1$ and infinity for $t=z/y$. Two gaps between roots and $d-1$ between poles force $d+1$ stationary points. These are simple since the homogeneous angular derivative numerator $dB\,dq_0-mq_0\,dB$ has degree $m+d-2$ and already has $2(k-1)$ roots counted with multiplicity at $t=\pm1$.
2. For $\rho=0$, set $y=1$, $x=X/\theta$. After multiplication of $q$ by $\theta^{2k}$ the limit as $\theta\to0$ is $(-1)^k(1+X)X^{2k}$. It has a simple stationary point at $X=-2k/(2k+1)$ with nonzero value. The other coordinate gives the $d-1$ simple stationary points of $B(z,1)$, producing $d-1$ more.
3. With $\theta$ fixed and $\rho\to0$ use $x=1$, $(z,y)=\rho(U,V)$. Now $q\to(-1)^k\theta$ and $\rho^{-d}B_*=P(U,V)$, yielding $(d-1)^2$ simple points disjoint from the earlier groups.

All these persist with small successive parameters. They stay off $h=0$ in projective space.

### On the cone away from crossings

Work first at $\epsilon=0$. Away from $v f_2=0$ on $h=0$ set $h=s f_2 U$. After division by $s^k$ the angular function tends to
$$
 \frac{v f_2^k}{|B_*|^{m/d}}\prod_i(U-\lambda_i),
$$
with the first factor restricted to the projective cone. The second factor has $k-1$ simple stationary points with nonzero value. The first has $2d+4$ such points, as seen initially for $\theta=\rho=0$.

Indeed on $[z:y]$ its numerator is $y f_2^k$, with roots $1/a,\infty,-1/a$ in that cyclic order. Two pole-free gaps between those roots through the large-$|t|$ region and $d-1$ gaps between consecutive poles near $E$ give $d+1$ simple points by the same derivative bound as above. They lie at $|t|>1$, since the poles are all between $1$ and $1/a$. Each lifts twice. The derivative is nonzero at $t=\pm1$ by exhaustion, so the two fold points give two more simple angular points. These comparisons persist for small tilt and small $\rho$, then small $s$. We obtain $(k-1)(2d+4)$ points.

### Crossings and smoothing

Near each of the four simple zeroes of $f_2$ on the cone, $v g_2 B_*\ne0$. Use $h=s^2g_2 U$, $f_2=s g_2 V$. The angular function divided by $s^{2k}$ tends to a fixed nonzero multiple of
$$
 \prod_i(U-\lambda_i V-\lambda_i^2).
$$
As in [13-quadrics](13-quadrics.md), each of the $\binom{k-1}2$ bounded chambers supplies a simple critical point of nonzero value. Each of the $\binom k2$ transverse double intersections continues to a simple node of $q=0$ for small fixed $s$ before smoothing. These four charts account for $4\binom{k-1}2$ off-node points and $4\binom k2$ nodes.

There are also $2k$ nodes near the two simple zeroes of $v$ on the cone, one per positive-index factor at either end. Indeed $f_2\ne0$ there and at fixed small tilt the intersections split by the distinct $\lambda_i$. Here $B_*\ne0$ since for zero tilt at $y=0$ we had $B=z^d$.

Each indicated node is a simple saddle of the angular function before smoothing. Its value after continuation has nonzero quadratic coefficient in $\epsilon$: at the node the only contributing term in $q$ of order two is the negative top of $\Delta_{ij}$ times the product of the remaining leading factors. For positive indices the top is $-(\lambda_i-\lambda_j)^2 g_2^2/s^2$, nonzero at the nodes in question. For mixed indices it is $s^{-4}(f_2+2s\lambda_i g_2) W_1$, where $W_1$ is the linear part of $W$. This is nonzero because $W_1$ is nonzero at both $y=0$, $z=\pm x$ directions with a strict margin after multiplication by $M$, persisting at small tilt and large $M$. Thus the continued points now have $q\ne0$.

These groups are separated by the successive scales, with the simple nodes continued last. Their total is
$$
 2d+(d-1)^2+(k-1)(2d+4)+4(k-1)^2+2k
 =(m-1)(m+d-2)+(d-1)^2 .
$$
Together with the finite-scale count this exhausts Bézout after the usual arbitrarily small generic perturbation. The choices for the angular count hold for small $\theta$, then small $\rho$, then any sufficiently large $M$ and small $\kappa$, then small $s$ and finally small $\epsilon$, compatible with the finite-scale proof.
