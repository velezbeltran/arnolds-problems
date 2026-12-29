# [1983-5](../../../catalog/1983/1983-5.json) · Repeating quadrics

**29 December 2026. Candidate proof.** For $d=4k$, $m=2k$, the following count is attainable by ternary polynomials having all $(d-1)^3$ critical points real Morse:
$$
 k(d^2-d+2)+\binom k2(2d+4)+16\binom k3
 =m\frac{(d-1)^2+1}{2}+m\binom m2+2\binom m3+m.
$$
This improves the [plane arrangement](15-three.md) by $m$, giving 14 in degree four, 136 in degree eight and 502 in degree twelve. The leading coefficient remains $17/48$. I use [the hyperboloid construction](13-sextic.md) and the local smoothing mechanism of reviewer 15.

## Quadratic flag

Let $H=z^2-x^2-y^2-1$. We choose a degree-$d$ height $G$ and two quadratics $f,g$ with the following lists of real simple points. On surfaces and curves only smooth neighborhoods of the listed points matter.

* On $H=0$, the height $G$ has $2(d^2-d+1)$ Morse points including $d^2-d+2$ maxima, and $f$ has six Morse points with nonzero values.
* On $C=\{H=f=0\}$, the height $G$ has $4d+4$ Morse points including $2d+4$ maxima, and $g$ has twelve Morse points with nonzero values.
* On $C$, $g$ has eight simple zeroes.

Here and below an empty binomial term requires no corresponding neighborhoods. Take $G$ from the angular construction in [13-sextic](13-sextic.md), ending with the negative step. In the binary coordinate $t=u/v$ take $G_d$ on the cone to restrict via $(z,x,y)=((t^2+1)/2,(t^2-1)/2,t)$ to a negative binary form approaching minus a product of $d$ distinct real linear squares, with centers strictly between 1 and 2. This is permitted by the final step there. Take a homogeneous quadratic $g$ whose restriction in the same parametrization has four distinct real roots between 1 and 2. In particular both tops are nonzero at $(z,x,y)=(1,\pm1,0)$.

Initially take
$$
 f_0=(az-M)^2-y^2,\qquad 0<a\ll1,\quad M\gg1.
$$
On $H=0$, away from $y=0$, it equals $(a^2-1)z^2-2aMz+M^2+x^2+1$ in coordinates $z,x$. This gives two Morse points at $x=0$, $z=-aM/(1-a^2)$ with opposite nonzero $y$. At $y=0$, the two poles $z=\pm1$ are Morse by the coefficients of $x^2,y^2$ there, and the two points $z=M/a$, $x=\pm\sqrt{z^2-1}$ are transverse crossings of the factors. Replace $f_0$ by $f=f_0-\kappa$ for a small positive constant $\kappa$. All six points now have nonzero value.

To check the curve data before smoothing, consider each plane $az\pm y=M$ separately. After division of spatial coordinates by $M$, the section of $H=0$ tends to the cone section $az\pm y=1$. In the displayed $t$ parametrization, normalized heights for a polynomial of degree $n$ tend smoothly, on compact subarcs away from the two poles, to
$$
 B_{2n}(t)/l(t)^n,\qquad l(t)=a(t^2+1)/2\pm t
$$
where the numerator is the binary restriction of the top term. Both roots of $l$ avoid $[1,2]$, which is contained in one component of the projective circle minus these roots. For $G$ each of the $d$ centers forces a peak as in [13-sextic](13-sextic.md) with $d-1$ intervening troughs. There is one further peak on the other component since the limiting height tends to minus infinity at both ends. For $g$, four simple roots on one component give three intervening stationary points. On the other there is one more by equal-sign divergence. In both cases these points exhaust the degree $2n$ of $B_{2n}'l-n B_{2n}l'$ on the projective line, hence are simple. The four roots of $g$ on each section are simple as well. One can fix $a$ small first and then choose the negative form sufficiently close to the limiting product, with comparison points independent of that perturbation. Take $M$ large after these choices.

At each crossing on $H=0$ take $u=az-M+y$, $v=az-M-y$ as coordinates. For either height $P=G,g$, the two derivatives in $u,v$ have the same nonzero sign. Indeed they equal
$$
 \tfrac1{2a}(P_z+(z/x)P_x)\ \pm\ \tfrac12 P_y
$$
there. Dividing by $z^{n-1}$, the expression in parentheses tends to $nP_n(1,\pm1,0)\ne0$ by homogeneity. The $P_y$ contribution stays bounded after that normalization. This holds for sufficiently small $a$ and large $M$, uniformly in the negative form near the product if its homogeneous extension is chosen by a fixed linear right inverse of the binary restriction. Thus no selected points on the separate sections coincide at the crossings, and the crossing values are nonzero. On smoothing to $uv=\kappa$, set $u=\sqrt\kappa\,U$. The first variation is $P_u U+P_v/U$, giving two more simple real stationary points of opposite types per crossing. This proves the lists.

By a small generic linear perturbation of $G$ arrange also that its selected surface points miss $C$, its selected curve points have $g\ne0$ and nonzero derivative on the surface transverse to the curve, and its derivative along $C$ is nonzero at each selected zero of $g$. Indeed a Morse critical point on a smooth surface or curve moves submersively under linear perturbation, since the linear differentials span its cotangent space. Equivalently, near the selected neighborhoods first avoid a full surface critical point on the curve, a codimension-one exception in the linear parameters. We take $C$ smooth and the zeroes of $g$ on it isolated. If needed perturb $f,g$ slightly to ensure this by regular value choices before the perturbation of $G$. All previous strict conditions persist.

## Construction and regular strata

For $k\ge2$ choose distinct positive $\lambda_i$ and use successively small $s,\epsilon,\tau>0$. Put
$$
 \ell_i=H-s\lambda_i f-s^2\lambda_i^2g-s^3\lambda_i^3,\qquad
 L_I=\prod_{i\notin I}\ell_i,\qquad L=L_\varnothing.
$$
In formulas for $L_I$ we abbreviate subsets by strings of indices. Set
$$
 Q=L-\epsilon^2\sum_{i<j}\Delta_{ij}L_{ij}
       -\epsilon^3\sum_{i<j<l}\Delta_{ijl}L_{ijl},\qquad
 F=-Q^2+\tau G,
$$
$$
 \Delta_{ij}=-(\lambda_i-\lambda_j)^2
 (-g/s-2\lambda_i-\lambda_j)(-g/s-\lambda_i-2\lambda_j).
$$
The triple terms of degree at most six will be chosen below. Thus $\deg Q\le m$ and $\deg F\le d$. We count Morse points before perturbing generically at the end. For $k=1$ simply use $Q=H$ and the surface count together with the origin.

Each $\ell_i=0$ is close to the original surface on bounded sets. Its selected $G$ critical points persist away from the other factors since $f\ne0$. Each pair intersection is a small smooth perturbation of $C$ on the relevant neighborhoods, since its equations can be taken as $\ell_i=0$ and
$$
 f+s(\lambda_i+\lambda_j)g+s^2(\lambda_i^2+\lambda_i\lambda_j+\lambda_j^2)=0.
$$
On that intersection any third factor $\ell_l$ equals
$$
 -s^2(\lambda_l-\lambda_i)(\lambda_l-\lambda_j)
          (g+s(\lambda_i+\lambda_j+\lambda_l)).
$$
Thus there are eight transverse triple points for each triple near the eight selected zeroes of $g$ on $C$, with no fourth factor vanishing. At pair critical points of $G$ away from the triples we have $g\ne0$, $\Delta_{ij}<0$, and the derivatives $G_i,G_j$ in the two normal coordinates $\ell_i,\ell_j$ have opposite signs. Indeed using $H,f$ and a curve parameter at the limit, the nonzero $f$ derivative gives opposite contributions of order $1/s$ by inversion of the two linearized equations.

On $Q=0$, the one-factor points persist with the same types. On a pair near one of the $4d+4$ selected points take $\ell_i=\epsilon U$, $\ell_j=\epsilon V$, keeping the curve parameter $t$. Then $V=\Delta_{ij}(t)/U+O(\epsilon)$ smoothly near nonzero $U$, where the coefficient is evaluated on the pair. The first variation of $G$ is $G_i U+G_j\Delta_{ij}/U$ with two simple real stationary points of opposite type. Divide the $U$ equation by $\epsilon$ and use the original $t$ equation. The limiting derivative matrix is triangular and nonsingular. Each pair supplies $2(4d+4)$ points with $2d+4$ maxima.

There are sixteen further saddles on each pair, at the two simple root values of $\Delta_{ij}$ in $g$, each achieved near every selected zero of $g$ on $C$. These are not triples by the third-factor identity. The derivative of the height along the pair is nonzero there. In local coordinates $t=g,u=\ell_i,v=\ell_j$ write $Q/L_{ij}=uv-\epsilon^2 D(t,u,v,\epsilon)$ with $D(t,0,0,0)=\Delta_{ij}(t)$. Center $t$ at the continued root of $D(t,0,0,\epsilon)$ and scale all three coordinates by $\epsilon^2$. The limiting equation after division by $\epsilon^4$ is $UV=D_t T+D_u U+D_v V$, $D_t\ne0$. Solving for $T$ gives a restricted height, after subtracting the center value and dividing by $\epsilon^2$, with nonzero mixed coefficient $G_t/D_t$ and no square terms. Its saddle persists.

## Triples

Use coordinates $\ell_i,\ell_j,\ell_l$ and denote the derivatives at the given triple by $G_i,G_j,G_l$. Let $p$ be the derivative of $G$ in coordinate $g$ at the limiting point with $H,f$ fixed. Then $p\ne0$ and
$$
 G_i\sim-\frac{p}{s^2 D_i},\qquad
 D_i=(\lambda_i-\lambda_j)(\lambda_i-\lambda_l)
$$
by the leading coefficient of the three-point interpolation polynomial. Write $B=|p|/s^2$. At this triple $\Delta_{ij}=D_iD_j$, so $\Delta_{ij}G_iG_j/B^2\to1$. Require the value of $\Delta_{ijl}$ here to be $-B^3/(G_iG_jG_l)$. These eight independent values are achievable with degree at most six. The eight points cannot be collinear since three quadrics vanishing on a line would not meet transversely there. For each target point choose two of the other seven spanning a line missing that target. One plane through those two avoiding the target, and one plane per remaining point, give a product vanishing on all seven and nonzero at the target. Use normalized products as interpolation functions.

Use $X_i=G_i\ell_i/(\epsilon B)$ and cyclically. Divide $Q$ by $\epsilon^3 B^3/(G_iG_jG_l)$ times the **constant** triple value of $L_{ijl}$. For fixed $s$ let $\epsilon\to0$ and then $s\to0$. The smooth local model in coordinates $X,Y,Z$ is
$$
 q=XYZ-X-Y-Z+1,\qquad (G-G_{\rm center})/(\epsilon B)\ \longrightarrow\ X+Y+Z .
$$
On $q=0$ the three permutations of $(1,0,0)$ give saddles of the height, as the constrained second variation is a nonzero multiple of $dY\,dZ$ at the displayed point. At $(r,r,r)$ with $r^3-3r+1=0$ it is $r/(r^2-1)$ times the metric on the tangent plane. The three roots lie one each in $(-2,-1),(0,1),(1,2)$, giving two maxima. Thus the six Morse points per triple location persist. Also $q$ itself has two Morse critical points at $(\pm1,\pm1,\pm1)$ with equal signs and nonzero critical values, giving two off-surface points of $Q$ per location.

## Off-surface census

Near a pair away from triples, solve the two normal critical equations of $Q$ by the invertible mixed normal Hessian of $L$. The normal coordinates are $O(\epsilon^2)$ and the reduced $Q/(-\epsilon^2)$ tends smoothly to $\Delta_{ij}L_{ij}$ along the pair. This is a constant times a polynomial of degree $k$ in $g$ with $k$ distinct real roots of size $O(s)$ by the third-factor formula. Its derivative has $k-1$ simple real roots between them, each attained near the eight simple zeroes of $g$ on $C$. The twelve simple stationary points of $g$ with nonzero values also persist on the pair and give twelve more stationary points of the composition. All these $8(k-1)+12$ reduced stationary points have nonzero critical value.

It remains to count points away from all the factors, already Morse critical for $L$ with nonzero values before smoothing.

* The limit $H^k$ has a Morse point at the origin.
* Near each of the six critical points of $f$ on $H=0$ with $f\ne0$, use $H=s f Z$ and two surface coordinates. This is legitimate by local inversion in $H$. Then $L/s^k$ tends to $f^k\prod_i(Z-\lambda_i)$ with $f$ evaluated on the limit surface. Each of the $k-1$ simple roots of the derivative in $Z$ gives one Morse point.
* Near each of the twelve critical points of $g$ on $C$ with $g\ne0$, set $H=s^2g Z$, $f=sg Y$. The limit of $L/s^{2k}$ is $g^k\prod_i(Z-\lambda_iY-\lambda_i^2)$ with $g$ evaluated on $C$. There are $\binom{k-1}2$ bounded chambers of this line arrangement.
* Near each of the eight selected zeroes of $g$ on $C$ put $H=s^3 Z$, $f=s^2Y$, $g=sX$. The exact expression for $L/s^{3k}$ becomes $\prod_i(Z-\lambda_i Y-\lambda_i^2 X-\lambda_i^3)$ with $\binom{k-1}3$ bounded chambers.

The two arrangements are in affine general position by Vandermonde interpolation, with bounded chamber counts by the hyperplane insertion recurrence. Each bounded chamber gives a Morse critical point with nonzero value, since the absolute product vanishes at the boundary and the Hessian of its logarithm is negative definite by spanning of the normals. In the third bullet the remaining factor $g^k$ contributes a nondegenerate tangential block at its selected critical points. All the above smooth limits on fixed neighborhoods yield genuine points for small $s$ and subsequently small $\epsilon$. The lists separate first by the limiting strata and rescaled chamber locations, then by the pair and triple neighborhoods for fixed $s$, then by their local scaled coordinates.

The total off-surface count is
$$
 1+6(k-1)+12\binom{k-1}2+8\binom{k-1}3
 +[8(k-1)+12]\binom k2+16\binom k3=(2k-1)^3.
$$
Here $\binom ab=0$ if $0\le a<b$. The selected surface count is
$$
 2k(d^2-d+1)+(8d+24)\binom k2+48\binom k3
 =(d-1)^3-(2k-1)^3 .
$$
The last equality uses $d=4k$. Each off-surface Morse point persists in $F$ since $Q\ne0$. Each surface point gains a negative direction, by using $Q$ as local coordinate, solving the normal equation and dividing the reduced height by $\tau$ as in [13-sextic](13-sextic.md). This proves the stated lower count and the $(d-1)^3$ real Morse count. A final arbitrarily small generic perturbation making the leading projective hypersurface smooth excludes any other complex points by Bézout. The off-surface group contributes no additional maxima. Near pairs or triple locations the normal Hessian is indefinite. The origin at the first limiting scale gives the indefinite Hessian of $-H^{2k}$. In each of the other three bullets the absolute product is locally maximized in at least one normal direction, giving a positive direction of $-L^2$ that persists.
