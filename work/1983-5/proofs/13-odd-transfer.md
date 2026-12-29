# [1983-5](../../../catalog/1983/1983-5.json) · Odd ternary transfer

29 December 2026. Candidate proof. In degree $d=4k+1$ with $m=2k\ge2$ one can achieve
$$
 k(d^2-d-1)+(2d+2)\binom k2+16\binom k3
 = 2m^3+m\binom m2+2\binom m3+k
$$
maxima with all $(d-1)^3$ critical points real Morse. This gives 19 in degree five and 162 in degree nine. Use [13-odd-cone](13-odd-cone.md) and the repeating quadrics of [13-odd-quadrics](13-odd-quadrics.md) with new leading forms. The projective extension below was suggested by reviewer 11.

## The extension

Write $h=z^2-x^2-y^2$, $H=h-1$. Let $D$ be odd and let $B(t)$ be the degree-$2D$ binary top on $h=0$ in an affine parametrization by the usual quadratic cone chart. Assume $B$ has simple complex roots and $B'$ has $2D-1$ distinct real roots. We can choose a homogeneous extension $U$ of degree $D$ such that $U/|h|^{D/2}$ has at least $D^2-D+1$ real projective Morse directions with $U h\ne0$. This expression uses local representatives, changing only sign on reversal. For $D=1$ the linear form has non-null inverse-metric dual by simplicity of the restriction. At that direction the restricted linear form on $h=\pm1$ has nondegenerate Hessian by the nonsingular restricted metric and nonzero multiplier.

For $D\ge3$ take $V$ of degree $D-2$ by induction with arbitrary completely split restriction $A$ of degree $2D-4$. Rolle supplies its derivative condition. For an arbitrary extension $U_0$ of $B$ put $U=U_0+M h V$. As $M\to\infty$, the old directions persist by division by $M$. Near the cone use $h=u/M$ with a smooth local projective lift agreeing with the chosen parametrization on the cone. After division by $M^{D/2}$ we get $(B+uA)/|u|^{D/2}$. The transverse equation away from the zeroes and poles has simple solution $u=-DB/((D-2)A)$ and the reduced stationary equation is
$$
             D A' B-(D-2) A B'=0 .
$$
It has degree at most $4D-6$. Choose $A=\prod_{i=1}^{2D-4}(1-t/(iL))$ with $L$ large. The $2D-1$ roots of $B'$ persist. Also $|A|^D/|B|^{D-2}$ has a peak between consecutive roots of $A$, giving $2D-5$ more. These exhaust the degree bound so all are simple. Each is off the divisors and has a nonzero critical value. This proves the assertion.

## Repeated quadrics

Apply [13-odd-cone](13-odd-cone.md) with top restriction $B$ in degree $d$. Shrink the finite angular chart by an affine change so all real roots and all derivative roots are close to a point in $(1,2)$, and after scalar normalization the binary form approaches a power with its sole root there. The changes are induced by normalized congruences preserving $H$ as in [13-sextic](13-sextic.md). Choose the homogeneous top of the height $G$ to be $U$ from the extension. Any two choices differ by a multiple of $h$, so this is done by adding to the height a multiple of $H$ with no effect on the hyperboloid.

Use the data from [13-quadrics](13-quadrics.md),
$$
 f=(az-M_0)^2-y^2-\kappa,\qquad
 g\text{ homogeneous quadratic with four distinct cone roots in }(1,2).
$$
Here $0<a\ll1$, then shrink the chart sufficiently, choose the extension, take $M_0\gg1$, and finally $0<\kappa\ll1$. The six stationary points of $f$ on the surface, the twelve of $g$ on the curve $C=\{H=f=0\}$ and the eight simple zeroes of $g$ on $C$ are unchanged.

For the height $G$, each plane $az\pm y=M_0$ in the limit of scaling by $M_0$ gives the height
$$
 B(t)/l(t)^d,\qquad l=a(t^2+1)/2\pm t
$$
on the cone section. Both roots of $l$ miss the cluster. Inverting the contraction locally, the $2d-1$ simple zeros of the original derivative persist, since the denominator after that coordinate change tends smoothly to a nonzero constant. On the complementary component of the projective line minus the two poles there is another stationary point by same-sign divergence. These exhaust the degree $2d$ of $lB'-dl'B$ as a projective numerator, so all are simple. Since $d$ is odd and the two poles are simple roots of $l$, the two components have opposite divergence signs. Thus there are $d$ maxima and $d$ minima. At both crossings the two derivatives in $az-M_0\pm y$ have the same nonzero sign, by the argument of [13-quadrics](13-quadrics.md). To apply the uniform estimate there, use a fixed linear right inverse for the top and then adjust by a multiple of $H$, which has no effect on any restricted derivatives. Smoothing therefore gives four more points, two maxima, for a total of $4d+4$ points and $2d+2$ maxima on $C$.

Take $\ell_i,Q,F=-Q^2+\tau G$ and small parameters $s,\epsilon,\tau$ in that order as in [13-quadrics](13-quadrics.md). Use its generic lower-degree perturbations for noncoincidence. As in [13-odd-quadrics](13-odd-quadrics.md), take the triple interpolants of degree at most four, so they do not contribute to $q=Q_m$. The finite scale arguments of those notes give the stated maxima among
$$
 S=(m-1)^3+2k(d^2-d+1)+(8d+24)\binom k2+48\binom k3
$$
real Morse points. It remains to find
$$
 D=(d-1)^3-S=(m-1)(m+d-2)+(d-1)^2
$$
additional points.

## Outer directions

After spatial scaling by $\tau^{-1}$ and multiplication by $\tau^{2m}$, the height tends to $-q^2+U$. Off $qU=0$ the signed radial variable at a projective representative has unique nonzero stationary value $2m q^2/(dU)$, with positive second derivative. The reduced function is a negative constant times $(q/|U|^{m/d})^{2d}$. Thus any nonzero Morse point of the angular function $q/|U|^{m/d}$ gives a nonmaximal Morse point on this scale.

Initially set $\epsilon=0$, so
$$
 q=\prod_{i=1}^k(h-s\lambda_i f_2-s^2\lambda_i^2g),\qquad f_2=a^2 z^2-y^2.
$$

* At $s=0$ off the cone the angular function becomes $h^k/|U|^{m/d}$. The extension proved above gives $d^2-d+1$ nonzero Morse points there. They persist.
* Near the cone away from $f_2 B=0$ put $h=s f_2 u$ in a local lift. The angular limit after division by $s^k$ is
$$
 \frac{f_2^k}{|B|^{m/d}}\prod_i(u-\lambda_i)
$$
with $f_2$ restricted to the cone. The product has $k-1$ stationary points, simple by Rolle. The other factor has stationary equation $d f_2' B-2 f_2 B'=0$, with projective degree at most $2d+2$. The concentrated chart gives $2d-1$ simple roots as before. On the other three gaps between the four distinct cone roots of $f_2$ there is an interior peak of $|f_2|^d/|B|^2$. These account for all roots and prove simplicity. This gives $(k-1)(2d+2)$ more points.
* Near each of the four cone roots of $f_2$, both $g$ and $U$ are nonzero. Use $h=s^2g u, f_2=s g v$ as coordinates. The limit after division by $s^{2k}$ is a nonzero constant times
$$
 \prod_i (u-\lambda_i v-\lambda_i^2).
$$
As in [13-quadrics](13-quadrics.md), the bounded chambers supply $\binom{k-1}2$ nonzero Morse points. There are also $\binom{k}2$ Morse saddles of value zero at the transverse intersections. For fixed small $s$ the product structure keeps each node at value zero at $\epsilon=0$. On turning on $\epsilon$, its continued stationary value has nonzero coefficient of $\epsilon^2$: only the corresponding pair contributes, since all other pair products contain a vanishing factor, and its coefficient uses
$$
 \Delta_{ij,4}=-(\lambda_i-\lambda_j)^2g^2/s^2\ne0 .
$$
The stationary location change does not affect this coefficient because the unperturbed gradient vanishes and the shift is $O(\epsilon^2)$.

For $k=1$ take $Q=H$ and only the off-cone directions. The separate limits and rescaled locations distinguish all the points, and their number is
$$
 d^2-d+1+(k-1)(2d+2)+4(k-1)^2=D.
$$
Taking $\tau$ small gives the required points in the original variables. All constructed points are Morse, so a final small generic perturbation makes the leading form projectively smooth while preserving every point. Bézout gives full reality.
