# [1983-5](../../../catalog/1983/1983-5.json) · Passing from even to odd degree in three variables

29 December 2026. Candidate proof. Write $d=2m+1\ge5$, $m=2k+\delta$, $\delta\in\{0,1\}$ and $e=2m$. With all $(d-1)^3$ stationary points real Morse, the number of maxima can reach at least
$$
 2m^3+m\binom m2+2\binom m3 +m^2+k-\delta .
$$
This gives **23 in degree five, 74 in degree seven and 178 in degree nine**. The transfer uses [14-axis](14-axis.md); the input is a split variant of [13-quadrics](13-quadrics.md) and [13-mixed](13-mixed.md).

## The even polynomial

Write $h=z^2-x^2-y^2$, $H=h-1$. Use the notation $a,b,D,E,f,g,w,C,C_0$ of [13-mixed](13-mixed.md), also when $\delta=0$. The extra plane $w=0$ is included only for $\delta=1$. The real critical point requirement in degree $e$ is unchanged, but the count of maxima before the transfer will be
$$
 A=k(e^2-2e+2)+2e\binom k2+16\binom k3+
 \delta\left[\binom{e-1}2+k(e-1)+8\binom k2\right].
$$

Choose a fully split planar polynomial $P$ of degree $e$ with $(e-1)^2$ real Morse points and $\binom{e-1}2$ maxima, as in [15-split](15-split.md). Choose axes and normalize with $P_e(1,0)=1$, possible since the top changes sign. Use the homogeneous ternary top
$$
 T=P^{\rm hom}(z-Ey,\sigma x,\rho y)
$$
with $\sigma>0$ small, then $\rho>0$ sufficiently small. At $\rho=0$ each linear factor has the form $z-Ey-\sigma c_i x$ with distinct real $c_i$. Thus on the projective cone it has two distinct real roots near the two directions $z/y=E$, since $E>1$, and all $2e$ roots are distinct. They stay simple and real for small $\rho$. Away from these clusters the sign is positive by the limiting power $(z-Ey)^e$. The $e$ roots of the restriction to the projective line $y=0$ are also simple, all near $z=0$.

Use the split height construction of [13-sextic](13-sextic.md) on $H=0$ through degree $e$ with top $T$. This gives $2(e^2-e+1)$ real Morse points and $e^2-2e+2$ maxima. Only the cone restriction is prescribed by the angular construction, but the exact top can be imposed by positive scaling and adding a multiple of $H$. On the plane $w=0$ the scaled limit for large $M$ has the same stationary points and types as $P$ after an affine change and positive scaling. These points avoid $h=0$ in the scaled limit since $z/y\to E$ and $x/y\to0$ as $\rho\to0$ for fixed $\sigma$.

On the projective cone use the sections $az\pm y=1$ and $y=1$. In each case the two poles lie in a common gap of the roots of $T$. Indeed $z/y=E$ lies on the $y\ne0$ arc between the two poles of either $az\pm y$ which avoids the other side of the conic near $z/y=-E$; equivalently the two cluster centers can be connected along $1\le z/y\le E$ without meeting a pole. The restriction to each section therefore has $2e$ simple real stationary points with $e-1$ positive maxima. In the component containing the $2e$ simple roots the intervening gaps give $2e-1$ points by Rolle, with negative sign in the first and last gaps since the end divergences are positive. The other component gives a minimum. This exhausts the degree-$2e$ derivative numerator. At $y=1$ the $2e-1$ points can be localized in $1\le z/y<15/14$ and the remaining point tends to $z/y=-1$ by simplicity in the limiting power.

On $C$ after scaling by $M$ and smoothing the two crossings, the height gives $4e+4$ points with $2e$ maxima. The same-sign derivative comparison at each crossing uses $aE<1$, as in [13-odd-mixed](13-odd-mixed.md). For the plane case the $2e$ points on $C_0$ have $f>0$ by the strict bounds above. In the limiting section $y=1$, $\rho=0$, write $dT=\alpha\,dy+\beta\,dh$ at a stationary point. Euler gives $\alpha=eT$ and
$$
 eT=(z-E)T_z+xT_x=2\beta(1-Ez).
$$
Thus $\alpha\beta$ has sign $-\operatorname{sign} z$, as required in [13-mixed](13-mixed.md). At the four mixed triples the ratio of the restricted derivatives tends to $-E$ as before. All comparisons are strict and hold for small successive $\sigma,\rho$, then large $M$ and small positive smoothing parameter $\kappa$ in $f$. The weighted tests of [13-mixed](13-mixed.md) are unchanged, with the tests involving $f,g$ omitted when $k=1$.

With these modified counts construct
$$
 F=-Q^2+\tau G
$$
by the proofs in [13-quadrics](13-quadrics.md) and [13-mixed](13-mixed.md). For positive-index triples use interpolants of degree four as in [13-odd-quadrics](13-odd-quadrics.md), for mixed triples degree three suffices. None contributes to the top of $Q$. Choose the numbers $\lambda_i$ with distinct pair sums. The same regularity adjustments of the height by lower-order terms apply. Thus the finite count is $(e-1)^3$ real Morse points with $A$ maxima, using the new single and pair counts above and the unchanged triple contribution.

## The projective chart of the even top

Write $q=Q_m$ and $U=F_e=-q^2+\tau T$. Choose a real linear form $L$ with two distinct zeros on the projective cone lying close together inside one gap of all the roots on that conic of $y$, $f_2=a^2z^2-y^2$, $g_2=y(z-Dy)$ and $T$. Use a gap with $T>0$, for instance near $z/y=2$, on one of the lifts. The intersection of $L=0$ with $y=0$ must also have $T>0$. This is achieved by making the two cone roots close: the limiting tangent line at $z/y=2$ has intersection with $y=0$ at $z/x=x_{\rm tang}/z_{\rm tang}\ne0$, away from the clustered roots near $z=0$. The choices work uniformly for sufficiently small $\sigma,\rho$. On $L=1$ we claim $(e-1)^2$ real Morse points of $U$ with nonzero values, including
$$
 B=k(e-1)+4\binom k2+\delta(m-1+2k)
$$
positive maxima.

Initially, before smoothing, the top of $Q$ is
$$
 q=y^\delta\prod_{i=1}^k (h-s\lambda_i f_2-s^2\lambda_i^2g_2).
$$
The linear factor is omitted for $\delta=0$. For small $s>0$ this gives an arrangement of smooth affine curves. Each pair of conics has four transverse intersections near the four simple roots of $f_2$ on $h=0$, away from $y=0$. All pairs are separated by the distinct sums and $g_2\ne0$ there. The extra line meets each conic in two transverse points near the cone roots of $y$, separated since $f_2\ne0$ there. No other intersections occur by degree. At each crossing $T>0$.

The single conics each give $2e$ stationary points of $T$ with $e-1$ positive maxima by the same Rolle proof at $s=0$. They avoid the crossings: choose the poles of $L$ generically within the indicated gap so these derivative zeros avoid the six specified directions. In fact a fixed direction off $T=0$ is stationary for $T/L^e$ only under a proper linear condition on $L$. For the extra line the restriction has $e$ simple real roots, positive ends and hence $e-1$ Morse points with $m-1$ positive maxima. The two specified directions there are likewise avoided generically.

At each crossing the derivatives of the height in the two corresponding normal coordinates have opposite signs for a conic pair. Indeed the derivative of $T/L^e$ along the cone is nonzero there and inverting the two near-parallel differentials gives opposite leading contributions of order $1/s$. The homogeneous smoothing coefficient is $-(\lambda_i-\lambda_j)^2g_2^2/s^2<0$, so the usual hyperbola smoothing adds one positive maximum and one positive minimum on the curve.

For a mixed crossing take $L=A_0 z+B_0 x+C_0 y$, where in this paragraph $C_0$ denotes a scalar. Near the tangent selected above one has
$$
 |EA_0+C_0|<E|B_0|
$$
by the limiting values $1,\pm\sqrt3/2,-1/2$ of the three coefficients. At $(z,x,y)=(1,\pm1,0)$ with the limiting power for $T$, the differential $dT-eT\,dL/L$ has coefficients
$$
 -E-C_0/(A_0\pm B_0),\qquad
 \pm B_0/(2(A_0\pm B_0))
$$
in $dy,dh$ after division by $eT$. Their product is negative. Both $A_0\pm B_0$ are positive, so passing to $L=1$ preserves this sign. The mixed smoothing top of [13-mixed](13-mixed.md) has sign of $f_2 W_1$, negative at both these representatives since $W_1$ is a negative multiple of $z+x+r_1r_2(bM)^2(z-x)/(1+b^2M^2)$. This sign check persists under the small changes of top and small $s$. Thus every mixed crossing also gives a positive maximum and a positive minimum on the smoothed curve.

To count off the curve, first take $s=0$ and restrict to $L=1$.

* If $\delta=0$, $h^k$ gives a Morse point of nonzero value at the center of the section. If $\delta=1$, write the affine hyperbola after a real affine normalization as $h=Z^2-X^2-1$ up to a nonzero multiple, and $y=c+b_1 Z+a_1 X$. Here $D_1=b_1^2-a_1^2>0$ because $y$ has the same sign at the two $L$ poles in the chart $z=1$, and $c^2>D_1$ because $y=0$ cuts the conic twice transversely. More explicitly the first sign follows by choosing the positive $Z$ direction toward the whole positive-$z$ branch of the asymptotic cone in the subspace $L=0$, so the two null rays have coefficients $b_1\pm a_1$ of the same sign. The stationary equations for $yh^k$ off the divisors give $(Z,X)=u(b_1,-a_1)$ with
$$
 (2k+1)D_1 u^2+2kc u-1=0.
$$
There are two distinct roots off both divisors. These points are Morse by the simple equation along the line and the nonzero transverse curvature in the direction tangent to $y=\mathrm{const}$.
* Near $h=0$ away from $yf_2=0$, put $h=s f_2 u$. The limiting product after division by $s^k$ is $y^\delta f_2^k\prod_i(u-\lambda_i)$. Its angular factor on the cone has $4+2\delta$ simple stationary points away from the divisors. Indeed as a binary quotient it has $4+2\delta$ distinct zeroes and two poles, both in a common gap. Rolle on all other gaps and absolute divergence in the interval between the two poles not containing zeroes give the count, exhausting the derivative numerator degree after cancelling repeated roots. This gives $(4+2\delta)(k-1)$ points.
* Near each $f_2$ zero use $h=s^2g_2 u$, $f_2=s g_2 v$. The factor $y^\delta$ tends to a nonzero constant. As in [13-quadrics](13-quadrics.md), the arrangement of lines in $u,v$ gives $\binom{k-1}2$ bounded chambers, hence that many Morse points of nonzero value per chart.
* The $4\binom k2+2\delta k$ crossings themselves are Morse points of $q$ before smoothing. They continue with nonzero values, because the quadratic coefficient in the smoothing parameter is the corresponding nonzero pair coefficient times the other nonvanishing factors up to sign.

All off-curve counts sum to $(m-1)^2$. The negative square retains those points for small $\tau$ and adds one negative normal direction at every selected point on the curve. The total is
$$
 (m-1)^2+2ek+\delta(e-1)+8\binom k2+4\delta k=(e-1)^2.
$$
The off-curve values tend to strictly negative values as $\tau\to0$. The on-curve points have values $\tau T+O(\tau^2)$ at the selected constrained points for fixed splitting and smoothing. The limiting $T$ values there are nonzero by the strict comparisons and by positivity at crossings, so all these signs persist. This proves the claim about $B$ positive maxima.

## The binary chart and transfer

On $L=0$ the form $q$ has $m$ simple real roots, since the two cone roots split by $f_2\ne0$ there and the optional line contributes its own distinct root. All have $T>0$. Fix the smoothing first and choose coordinates $(Z,X,Y)$ with $Y=L$, placing the first axis at one of those $q$ roots. Thus $U(1,0,0)>0$. On $X=1,Y=0$, the polynomial $-q^2$ has $m-1$ simple maxima at its roots and $m-2$ simple intervening minima, the latter of negative value. Adding $\tau T$ raises all these maxima to positive values. It also adds two minima at the scale $Z=u/\sqrt\tau$, where multiplication by $\tau^{m-1}$ gives
$$
 -a^2u^{2m-2}+T(1,0,0)u^{2m}
$$
for nonzero $a$. Thus there are $e-1$ real Morse points with nonzero values, $m-1$ positive maxima.

Take $J(Z,X,Y)$ with $J(1,u,v)$ the sharp degree-$d$ plane example from [13-odd-height](13-odd-height.md), translated vertically so all stationary values are strictly negative. In particular $J(0,1,v)$ has degree $d$ with $d-1$ simple real stationary points of positive value, including $m$ minima; arrange the order of the plane coordinates accordingly. Add $\gamma J(\eta^2 Z,\eta X,Y)$ to $F$ with $\eta>0$ small and then $\gamma>0$ sufficiently small. At the spatial scale $\gamma^{-1}$ the limiting function is $U+J_\eta$, writing $J_\eta=J(\eta^2 Z,\eta X,Y)$. At a directional representative the signed stationary radius is $-eU/(dJ_\eta)$, and its radial curvature has sign opposite to $U$. The reduced value is a positive multiple of $U^d/J_\eta^e$.

As in [14-axis](14-axis.md), the three charts $Y=1$, $X=1,Y=\eta v$, and $Z=1,X=\eta u,Y=\eta^2v$ give after constant rescaling the respective angular limits
$$
 U(Z,X,1)^d/J(0,0,1)^e,\qquad
 U(Z,1,0)^d/J(0,1,v)^e,\qquad
 U(1,0,0)^d/J(1,u,v)^e.
$$
Each is used on compact neighborhoods of the selected nonzero values away from poles. The chart limits provide $(e-1)^2$, $(e-1)e$, and $e^2$ simple points, respectively. Positive maxima in the first chart remain maxima after radial elimination. In the second combine positive maxima of $U$ with positive minima of $J$; in the third each negative maximum of $J$ works. The groups are disjoint since the limiting last nonzero coordinate differs, and their number is $e^3-(e-1)^3$. All persist under a final generic perturbation, giving full reality by Bézout. The number of maxima is at least
$$
 A+B+(m-1)m+2m^2 ,
$$
which simplifies to the expression at the start.
