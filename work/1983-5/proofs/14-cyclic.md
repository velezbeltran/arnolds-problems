# [1983-5](../../../catalog/1983/1983-5.json) · A partial obstruction for threefold-invariant lifts

29 December 2026. I checked [11-reflection](11-reflection.md) at 65f6ad0c. No substantive issue found. The explicit signs at $-17/20,-3/4,-67/100,0,2,3$ follow with rational inputs in the [sign script](../experiments/00-fourteen.py). The coordinate determinant in the fifth derivative transfer is $\sin\Theta>0$ and the denominator power six keeps its sign across charts. At the threshold $p=2/5$, the tangent bounds at $1/2$ leave the quadratic with negative discriminant stated there. From $z\ge3p/(4(1-p))$ the squared tangent lower bound is $3(4-p)/(16-13p)>3/4$. In particular the lower angular endpoint is finite by $\phi_m>0$ and satisfies $\phi_0<-\omega$ by $\phi_m<\arctan3-\omega$. At that endpoint the positive contribution from $-2HR'$ is strict. Substitution of $s=r/\sqrt D$ gives the two coefficients $6s^2\ge3/2$ and $s^2(32-24s)\ge5$ on the indicated interval. The resulting cubic has derivative with negative discriminant and positive leading term, as required.

## Generalization for definite radial discriminants

For a threefold-invariant ternary quartic with negative definite leading part, normalize the pure fourth radial term to $-r^4$. At the angular maxima write the polynomial as
$$
 F_1=P(u)+2(A-D)r^2+(8/3)\sqrt D\,r^3-r^4 .
$$
Indeed the angular harmonic coefficient before maximizing is a pair of affine functions of $u$, so $D$ is a nonnegative quadratic. Here assume that $A,D$ are positive definite homogeneous quadratics in $(u,1)$, and that the stationary points are simple with the full real count. We consider only lifts $F_1-(v^2-H)^2$ with $H=R(u)+br^2$ as in the cited argument. Set
$$
 C=(1+b^2)(A-bR)-b^2 D,\qquad
 \beta=b^2/(1+b^2).
$$
The supplementary restrictions below concern this family only.

* For $b<0$ saturation at 41 maxima is impossible.
* For $b>0$ and $C$ positive definite, saturation requires
$$
 \max_{\mathbb{RP}^1} A/D\ \ge\ (A/D)(\infty)>\beta>
 \frac{1-\sqrt{3/7}}{2}.
$$
In particular small positive couplings with $b^2\le(1-\sqrt{3/7})/(1+\sqrt{3/7})$ are excluded in this case. Also $\min A/D<\beta^2$. This leaves the indefinite cases and larger couplings unresolved.

As in the cited proof, saturation permits generic parameters within the strict conditions. The same argument forces 14 maxima of each of $F_1$ and $F_0=F_1-H^2$, two axial and four nonaxial triples of maxima. Every critical point of $F_1$ has $H>0$, and every nonaxial critical point of $F_0$ has $H<0$. The quadratic $R$ opens upward and has a bounded negative interval by the axial penalty argument. For a positive definite discriminant the larger-radius reduced height $G_i$ is smooth throughout the real line with positive derivative at the left end and negative derivative at the right end. It has exactly seven critical points, alternating between four maxima and three minima. Indeed a local maximum of that height gives a full nonaxial maximum and conversely, and all its critical points are simple by the Hessian block test. For $b<0$ the comparison at $r_1=\sqrt D+\sqrt A$ in [11-reflection](11-reflection.md) uses only $A,D>0$, even when $C$ is indefinite. On $H(u,r_1)>0$, the new upper radius exists with $r_0>r_1$, $H(u,r_0)>0$. Thus $G_0'$ has no zero there. At finite ends the upper radii and height derivatives agree, and at infinite ends the derivative signs agree by coercivity and the quadratic formula, taking the leading coefficient of $C$ nonzero generically. This would partition the seven simple roots into even sets.

Take now $b>0$ with $C$ positive definite. The set $J$ where $H(u,r_0)<0$ is an interval by convexity of $R$ and $r_0^2=(\sqrt D+\sqrt C)^2/(1+b^2)^2$. It is bounded and contains all seven critical points of $G_0$. Throughout $J$ we have
$$
 A-(r_0-\sqrt D)^2=bH(u,r_0)<0.
$$
If $r_0>r_1$ then this holds throughout $J$ and $H(u,r_1)<0$ there. At its endpoints $r_0=r_1$ and $G_1'=G_0'$ have opposite signs from one end to the other. That would give a forbidden stationary point of $G_1$ in $J$. Hence $r_0<\sqrt D-\sqrt A$ throughout and
$$
 \sqrt{A/D}+(1-\beta)\sqrt{C/D}<\beta.
$$
At the angular point $u=\infty$ one has $A/D>\beta$ by the leading coefficients of $C,R$.

## Angular width for definite quadratics

Change real homogeneous coordinates with positive determinant so $D=1+t^2$ and $C$ is proportional to $a+t^2$ with $0<a\le1$. Use angle $\phi=\arctan t$ modulo $\pi$. This angle is defined by $D$ up to an orthogonal change of coordinates. The case $a=1$ makes $G_0$ a polynomial of degree at most four, impossible. For $a<1$ the fifth derivative has the sign of that of
$$
 g(t)=(a+t^2)^{3/2}\sqrt{1+t^2}.
$$
This follows from the same positive determinant and sixth denominator power as above. In the new chart $g^{(5)}$ has the sign of
$$
 t(-3a^2+4a^2t^2+14at^4+4t^6-3t^8).
$$
Indeed the numerator after multiplying by $32(a+t^2)^{7/2}(1+t^2)^{9/2}$ is this expression times $480(1-a)^3$. The bracket as a function of $w=t^2$ has exactly two positive roots. It is negative at zero, positive at $4/3$ and negative at $3$ since the value there is $9a^2+126a-135$. Descartes excludes more. The downward sign changes in increasing angle occur at $0,\pm\arctan\sqrt{w_2}$ with $4/3<w_2<3$ the larger root. The point at infinity is an upward change. The three distances around the projective circle between successive downward changes are all greater than $\arctan\sqrt{4/3}$, since $\pi-2\arctan\sqrt{w_2}>\pi/3$.

Four maxima of $G_0$ in $J$ force two downward changes there by repeated mean values. Therefore $J$ has angular length greater than $\arctan\sqrt{4/3}$. In an orthonormal eigenbasis for $A$ relative to $D$ the ratio $A/D$ is at least $\lambda_{\max}\sin^2\phi$ with $\lambda_{\max}>\beta$. The interval where $A/D<\beta^2$ thus has length at most $2\arcsin\sqrt\beta$, proving the displayed numerical bound. Strict lower thresholds persist at equality by perturbing $b$ down slightly while preserving any strict witnesses and definiteness.

## Excluding the angular minimum on any saturated target

This part does not need definiteness of $A$. Consider any saturated ternary quartic of the indicated threefold type, with $D>0$ on the real line, negative definite leading form and 27 real Morse points of indices two and three. Normalize the radial fourth power to $-r^4$ and write $T=A-D$. All nonaxis critical points must use the angular **maximum**, even those that are saddles in three dimensions.

Indeed on the plane with signed coordinate $r$ put
$$
 V(u,r)=P(u)+2T(u)r^2-(8/3)\sqrt{D(u)}\,|r|^3-r^4 .
$$
This is $C^2$ and tends to negative infinity by the bound from the original leading form. At $r=0$ its three stationary points are those of $P$. There are exactly three by the count modulo three and coercivity. At those points $T<0$ because the transverse Hessian is scalar in two dimensions and the index is at least two. Thus on this plane they give two maxima and one saddle. Any stationary point at nonzero $r$ uses the angular minimum in the original quartic. Its remaining Hessian is the two-dimensional Schur complement after eliminating a positive angular direction. Hence it is negative definite, and every such stationary point is a maximum of $V$. But the sublevel filtration of the proper Morse function $-V$ has Euler characteristic one after the last stationary value. The axis already contributes one, leaving no further maxima. This proves the assertion. In particular any smaller-radius stationary branch that occurs has positive signed radius and $T<0$.

The same argument applies separately to both $F_1$ and $F_0$ under saturation of the reflected lift, after a positive rescaling if needed. For $F_0$ the signed coefficient is $T_0=A-D-bR$. Thus the eight projected nonaxis orbits of either ternary target are all on the angular-maximum side, independently of the discriminant sign pattern.

## Zero radial coupling and the octic

For $b=0$ one gets a different obstruction without assuming $A$ definite. Assume $D$ positive definite, negative definite leading form and saturation as above. Then generically $A$ must have two distinct real roots in the negative interval $I$ of $R$ and positive leading coefficient. In particular no target with $A$ positive definite or strictly concave is possible in this subcase. We use generic perturbations of $F_1$ and $R$ keeping $b=0$. Strict witnesses persist, the stationarity counts force the same signs, and the incidence of a critical point with $A=0$ is avoided by a tiny linear perturbation of $P$.

Normalize the axial coordinate so $I=(-1,1)$ and $R=\lambda(u^2-1)$, $\lambda>0$. Put
$$
 Q=2RR',\qquad J=P'+2A'(A+D)+2D'(A-D/3),\qquad
 K=4DA'+4D'A/3.
$$
The two signed radial derivatives are $J\pm K\sqrt{A/D}$ where $A>0$. For $F_0$ replace $J$ by $J-Q$. Thus
$$
 N_1=DJ^2-AK^2,\qquad N_0=D(J-Q)^2-AK^2
$$
are octics. Each has eight real zeros counted with multiplicity by the eight triples on its corresponding ternary target. At a common abscissa of two critical branches the orders add. The leading coefficients are nonzero generically, by varying the top term of $P$. All roots of $N_0$ lie in $I$ and all of $N_1$ outside its closure, by the signs of $H=R$. They agree at $-1,0,1$.

The roots of $N_0$ cannot lie all on one side of zero. Indeed if all lie in $(0,1)$ then
$$
 \left|N_0(-1)/N_0(0)\right|>2^8>\left|N_1(-1)/N_1(0)\right|
$$
by taking products over roots. Use $+1$ for the opposite side. In addition, $N_0$ has positive leading coefficient. This follows for positive leading $A$ from the opposite end signs of both reduced derivatives by negative definite leading form, and for negative leading $A$ from the sum of squares. Consequently $N_1>0$ throughout $I$ by equality at the endpoints. On each component of $I\cap\{A>0\}$ the signed derivatives for $F_1$ have the same constant sign. At a zero of $N_0$ one of them equals $Q$, which is positive on the negative half of $I$ and negative on the positive half. There must therefore be two components, with $A$ negative between its two roots.
