# [1983-5](../../../catalog/1983/1983-5.json) · A limit on lifting thirteen planar maxima

29 December 2026 UTC. Candidate exclusion local in the coefficients of the upper plane, uniform over all affine couplings. [12-flat](12-flat.md) has the right plane count. In the lift below, the second plane would need critical points with incompatible sums and signs. Other plane inputs, quadratic couplings and general quartics remain undecided.

Use $X=(u,v)$, $a=(A,B)=\sqrt{1-\delta}(\sqrt{.98},\sqrt{.02})$, $E=a\cdot X$, $q=u^2+m v^2$, $d=|X|^2-E^2$, $D=1+2E+|X|^2$. Fix $\delta>0$ sufficiently small, then $m$ sufficiently large. Write
$$
 G(X,t)=-q^2+2t(1+E)q-Dt^2 .
$$
There is a neighborhood of $G$ among
$$
 G_1=P(X)+2tQ(X)-D t^2,\qquad \deg P\le4,\quad\deg Q\le3,
$$
such that, for **every** affine $H=L(X)+bt$, the polynomial
$$
 F(X,t,Y)=G_1(X,t)-(Y^2-H(X,t))^2
$$
cannot have 38 strict local maxima. All decimals are exact.

## Two traces

Suppose otherwise along a sequence $G_1\to G$. Put $G_0=G_1-H^2$. We may assume $H$ is not identically zero, since for $H=0$ every strict maximum of $F$ lies at $Y=0$ over a strict maximum of $G_1$, and the plane bound in 12-rational is thirteen. By further arbitrarily small generic perturbations of $P,Q$ use the simple case of the saturation argument in [12-rational](12-rational.md), under “Reflected rank-two inputs”. Strict witnesses persist as boundary gaps. The top part of $G$ is $-(q-Et)^2-dt^2$, strictly negative away from the pure $t$ axis as required. The denominator of $G_0$ is $D+b^2$, so the pole condition holds even for large $b$.

Both $G_1$ and $G_0$ now have 25 simple real critical points. All $G_1$ critical points have $H>0$. On $G_0$ just one, the global maximum $p$, has $H>0$ and the remaining 24 have $H<0$. If $z$ maximizes $G_1$ then $h=H(z)\ge H(p)$ by comparison of the two maxima. Let $c=(-a,Q(-a)/\delta)$, the point over the denominator center. Write $\Sigma_i$ for summation over the 25 critical points of $G_i$. We have
$$
 \Sigma_1 X=\Sigma_0 X,\qquad
 \Sigma_1 t-\Sigma_0 t=\frac{b H(c)}{\delta+b^2}.
$$
Indeed the trace argument of 12-rational uses the common perturbation $-\epsilon^2 t^4$. The sums of every linear coordinate over the 27 complex critical points of each perturbed quartic agree by the same entire-function argument. The two extra points of each have $X\to-a$ and their two $t$ coordinates sum in the limit to minus numerator over denominator at $-a$. The numerator of $G_0$ is $Q-bL$.

In particular $(\Sigma_1-\Sigma_0)H=b^2 H(c)/(\delta+b^2)$ strictly exceeds the sum of $H$ at the 24 critical points of $G_1$ other than $z$. Thus $b\ne0$ and
$$
 H(c)>\sum_{w\ne z,\ \nabla G_1(w)=0} H(w). \tag{1}
$$

## The four critical points away from the cluster

Real critical points of $G_1$ stay bounded, since after eliminating $t$ the height $P+Q^2/D$ has strictly negative homogeneous fourth part on the circle with a uniform negative bound. Its radial derivative at large radius is negative by division of polynomials, uniformly near the limit. The envelope of $G$ is $-q^2d/D$, with unique maximum at zero, so $z\to0$.

Every nonzero limiting critical point has
$$
 3+5E+2|X|^2=0,\qquad t=-2q,\qquad
 (3+2E)(u,mv)+q(3a+2X)=0. \tag{2}
$$
The first identity follows by radial differentiation, the second from $t=(1+E)q/D$, and the last by substitution. Conversely for $X\ne0$ the last vector equation implies the first by pairing with $X$. The stationary system after eliminating $t$ is locally equivalent to this vector equation by invertible row operations. Indeed the radial combination is a nonzero multiple of $3+5E+2|X|^2$. Substitution of $-2q$ for $t$ changes the entries by multiples of that same constraint. Keep the radial equation and a tangential equation to see equivalence also for checking simplicity.

Let $m\to\infty$ at fixed small positive $\delta$. Divide the last two scalar equations of (2) by $m$. On $v\ne0$ the limiting system is
$$
 u=-3A/2,\qquad 2v^2+5Bv+3-3A^2=0.
$$
These roots are simple and tend to $-B,-3B/2$ in the $v$ coordinate as $\delta\downarrow0$ (with $B$ evaluated at the limit). For limits on $v=0$, use the radial equation and the second scalar equation divided by $m$. The two candidates solve $2u^2+5Au+3=0$. They are simple and $3+2Au\ne0$ since $A^2\ne1$, giving an invertible Jacobian.

The radial equation confines every candidate to a fixed compact set away from zero. Hence the implicit function theorem gives exactly four simple nonzero real critical points $w_j$ of $G$ for our choices. They span the three-dimensional space. Indeed use coordinates $u,v,t/m$ and take both off-axis limits and one axial limit. The former have $(v,t/m)=(v,-2v^2)$ with distinct nonzero $v$, while the latter is nonzero on the $u$ axis. Furthermore $t_c\to q(-a)>0$ as $G_1\to G$, and one of the four limiting points has $t<-q(-a)$ by the two parameter limits. Of the 25 real critical points of $G_1$, one tends to each $w_j$ and all other 21 tend to the origin.

## The tilt cannot degenerate

Normalize $H$ by its positive Euclidean coefficient norm $N$. Pass to a subsequence with $H/N\to K$ and $b^2/(\delta+b^2)\to\rho$. The signs at $0,w_j$ for $K$ are nonnegative. The trace inequality before (1) gives
$$
 \rho K(-a,q(-a))\ \ge\ 20K(0)+\sum_{j=1}^4 K(w_j).
$$
The right side is strictly positive by spanning, so $\rho>0$ and $N$ stays bounded away from zero. The linear part of $K$ in $X$ cannot vanish. Otherwise $K=\alpha+\beta t$, $\alpha\ge0$, and $\alpha+\beta q(-a)\ge20\alpha$ implies $\beta>0$ since the left side is positive. At the $w_j$ with $t<-q(-a)$ nonnegativity now fails.

## A nonreal pair at infinity

Homogenize $G_0$ to degree four with coordinate $Z$. In the complex chart $v=1$ set $Z=s/N$ and denote the resulting polynomial by $J$. Pass to a subsequence with $1/N$ convergent, possibly to zero. If a hat denotes homogenization (to degree one for $H$), then
$$
 J=\widehat G_1(u,1,t,s/N)-s^2\widehat{(H/N)}(u,1,t,s/N)^2 .
$$
The critical equations are
$$
 J_u=J_t=4J-sJ_s=0.
$$
Indeed Euler's identity supplies the missing $v$ derivative when the first two vanish. These are the homogenized affine gradient equations even at $s=0$.

In the limit consider $u_*=i\sqrt m$, $t=s=0$, and take $q=u^2+m$ as a local coordinate. The limiting quadratic part of $J$ there is
$$
 -q^2+2E_*t q-(1+u_*^2)t^2-s^2 K_{\rm lin}(u_*,1,0)^2 .
$$
The first block is nonsingular since $d(u_*,1)$ has nonzero imaginary part. The last coefficient is nonzero since the two real $X$ coefficients of $K$ do not both vanish. Thus the first two equations have a unique local analytic solution $q(s),t(s)$ starting at order at least two in the limit. The last equation on it has leading term $-2s^2 K_{\rm lin}(u_*,1,0)^2$. Analytic implicit solution with parameters and the argument principle on a small circle now give two roots counted with multiplicity for every sufficiently close system.

Our generic perturbation excludes leading-form singularities away from the pure $t$ point, as in 12-rational. Hence these nearby solutions have $s\ne0$. They give nonreal affine stationary points since $u$ stays nonreal and equals the ratio of the two affine $X$ coordinates. This contradicts full reality. Rescaling $Z$ before taking the limit is what allows unbounded couplings.
