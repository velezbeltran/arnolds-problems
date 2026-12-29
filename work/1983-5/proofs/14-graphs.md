# [1983-5](../../../catalog/1983/1983-5.json) · Checks of the auxiliary graph construction

29 December 2026. Independent check of [15-graphs](15-graphs.md) at 4663bc3f and [15-thirteen](15-thirteen.md) at 6f9405eb. No substantive gap found. In the graph construction selecting the amplitudes first for each coordinate is consistent with the small-scale limit, since all stationary values used to set an amplitude come from later variables. For free positions before the eliminated coordinate the center is zero exactly. This ensures disjointness when the first solved indices differ. When the first nonzero coordinate is solved directly, the inverse branches have nonzero denominators even at the root close to zero, since the later stationary value is nonzero. The sole terminal graph without a denominator after projection is a point and the normal stationary equation suffices there. The weighted off-surface reciprocal polynomial has no zero stationary argument by the nonzero subleading term. The flag transfer gives the claimed full count, including the last one-dimensional space. For the quartic, both transverse sign formulas and both negative-region cases of the scalar penalty bound check. Equality at fourteen would force all four cubic groups full, giving the stated contradiction.

## A stronger base for the weighted induction

The odd-degree result in the graph note can use the same two-dimensional base as the even case, after modifying its translation and directions. For even $e\ge4$ prescribe
$$
 H(X,Y)=-\prod_{i=1}^e(X-r_iY),\qquad
 (r_i)=(1,2,\ldots,e-1,-e(e-1)/2).
$$
Thus $H(1,0)<0$, $H_Y(1,0)=0$, and $H(0,1)H_X(0,1)\ne0$ by the nonzero sum of reciprocals. Choose a fully split example $P$ with this leading form and the sharp split count, as in the even plane construction. Substitute
$$
 P(T^2x+\alpha T,Ty).
$$
For a given finite family choose $\alpha>0$ small, then $T$ large. The ordinary identity is unchanged up to affine substitution and its points approach the origin. The value at zero is nonzero. The weighted identity in the original coordinates is, up to a constant, $P(X,Y)/(1-X/(\alpha T))^e$ and hence preserves all selected Morse points.

For no fixed zeros and no free coordinate write $x=\psi_1$, $y=\psi_2$. Divide by $T^{2e}$. The ordinary limit is $-x^e$, and the weighted expansion is $-1-e\alpha/(Tx)+O(T^{-2})$ smoothly near the parameter origin since $H_Y(1,0)=0$. This gives the same ordinary sign guarantees and one weighted Morse point. With one free coordinate use $x=v/T$. Up to constant factors the limits are $H(v+\alpha,a)$ and $H(v+\alpha,a)/v^e$ at the parameter origin, with $a=\psi_1(0,0)\ne0$. The ordinary proof is unchanged. The reciprocal polynomial for the weighted limit has $e$ distinct nonzero real roots and derivative nonzero at zero by the coefficient $-e\alpha$ of $v^{e-1}$. Thus it gives $e-1$ simple stationary arguments. There $aH_Y=-\alpha H_X\ne0$ by Euler's identity and $vH_X=eH$. The parameter block remains Morse and the mixed derivatives vanish.

Finally if $x=0$ is fixed, the weighted limit up to scaling is $H(\alpha,y)/y^e=H(\alpha/y,1)$. With $y$ free the $e-1$ simple critical arguments of $H(\cdot,1)$ are nonzero, yielding the required points arbitrarily near zero as $\alpha$ decreases. With $y$ a nonzero Morse tail the derivative in $y$ is nonzero there for sufficiently small positive $\alpha$. All prescribed neighborhoods and nonvanishing conditions therefore hold simultaneously.

The resulting lower coefficient for odd degree in dimension $n\ge3$ is
$$
 \frac{T_{n-1}}2=\frac14(3/4)^{n-2}+2^{-n-1}
$$
by the two-dimensional base recurrence of the graph note.

## Corrected flag recurrence and a local sharpness check

I also checked [11-improved](11-improved.md) at 70fdb231, with the final sign correction. The negative choice of $c_1$ gives both $u_1>0$ and $p_0>0$. For higher proper flags $u_k<0,p_k<0$, while $p_1>0$. Take $r_i=-\ell'(\lambda_i)$ both in the product and in the scaled graph charts. This makes $g_i r_i^0=-t(pu_l+O(t))$ with the desired sign. The plane inserted after the other graph data keeps every earlier flag by restriction. At a new maximum originally on that plane the implicit derivative of $u_N$ in $\kappa$ is $-1/(2Q^2)$, so all full-dimensional $u_N$ are strictly negative. The formula includes $m=2$ and the zero-dimensional old flag. The leading coefficients through dimension six agree with the recurrence.

At transverse order three the count of two Morse maxima of the linear height is already optimal even allowing nonsymmetric multiaffine coefficients. Indeed assume the coefficient of $xyz$ is nonzero and the three height coefficients are nonzero. By rescaling coordinates, translating to remove pair terms and dividing the equation by a constant, write the height as $-x-y-z$ on
$$
 H=xyz-a x-b y-c z+h=0.
$$
At a smooth constrained maximum write the common partial derivative as $\lambda\ne0$. The tangent quadratic form is $D^2H/\lambda$ on the plane with coordinate sum zero. Testing pair differences forces $x,y,z$ to have the same sign as $\lambda$. Hence $a+\lambda,b+\lambda,c+\lambda$ are all positive. Put $S=\sqrt{(a+\lambda)(b+\lambda)(c+\lambda)}$ and $\varepsilon=\operatorname{sign}\lambda$. Then $x=\varepsilon S/(a+\lambda)$ with analogous formulas, and
$$
 h=\varepsilon(2S-2\lambda S').
$$
On the tangent plane strict negative definiteness is equivalent to $2(xy+xz+yz)>x^2+y^2+z^2$, by the two-by-two determinant after setting $dz=-dx-dy$. This is precisely $S''>0$. On the domain of positive factors that inequality holds on a single interval. To see it, order $a\le b\le c$. The determinant condition is the strict triangle inequality for the square roots of the absolute coordinates. Only the largest needs testing, giving
$$
 1<\sqrt{(a+\lambda)/(b+\lambda)}+\sqrt{(a+\lambda)/(c+\lambda)} .
$$
Both terms are nondecreasing. For either sign of $\lambda$, the right-hand side of the equation for $h$ therefore has derivative $-2|\lambda|S''<0$ on its admissible interval. There is at most one maximum per sign. The symmetric model attains both.
