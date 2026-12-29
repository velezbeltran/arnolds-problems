# [1983-5](../../../catalog/1983/1983-5.json) · A failed reflection extension of the ternary quartic

29 December 2026. Candidate restricted obstruction. This is a supplementary proof concerning one strategy for lifting [the threefold symmetric quartic](00-fourteen.md) to four variables. It does not settle the four-variable maximum.

Use the notation of that example, but write $u$ for its axial variable and $x,y$ for the polar ones. Let $F_1$ be that specific ternary quartic, $r^2=x^2+y^2$, $D=9(u^2+1)$ and $A=u^2+3u+26/3$. For every real quadratic or lower-degree polynomial $R$ and every real $b$, the quartic
$$
 f=F_1-(v^2-H)^2,\qquad H=R(u)+br^2
$$
has at most forty strict local maxima. This rules out the bound forty-one for all threefold-invariant quadratic couplings of this form. The proof requires the particular $F_1$.

## Consequences of saturation

Suppose forty-one strict maxima exist. The leading form is negative definite, since that of $F_1$ is negative off the origin (use the angular maximum to get the bound $-u^4/2000000-r^2(r-4|u|)^2$). We can make tiny generic perturbations of $R,b$ with $b\ne0$ preserving forty-one disjoint strict boundary gaps. In particular we can suppose that $F_0=F_1-H^2$ has smooth complex projective leading form and only simple complex affine critical points. These are nonvanishings of resultants, true already at $H=0$. We avoid $H=0$ on the 27 critical points of $F_1$. The stationary equations then split:
* On $v=0$, the critical points are those of $F_0$, with extra Hessian entry $4H$.
* Off this hyperplane take $v^2=H$ at the critical points of $F_1$. The additional local coordinate $v^2-H$ gives a negative square at the real points.

This gives at most 81 critical points, all Morse. By sublevel components of $-f$ (the general bound of the [paper](../paper.tex)), all 81 must be real, with 41 maxima and 40 index-three saddles. Thus $H>0$ at every stationary point of $F_1$. Off $v=0$ we get 28 maxima, so the other 13 come from $F_0$. The latter itself has 27 real Morse points, only of indices two and three, so has 14 maxima by the Euler characteristic of $\mathbb R^3$ applied to the proper function $-F_0$. Exactly one has $H>0$ and all other critical points have $H<0$. The exceptional point is axial by rotational symmetry.

The radial Hessian of $F_0$ on the axis is a scalar matrix of size two and hence is negative there at every critical point. Thus the quartic $P-R^2$ on the axis has three simple stationary points. Indeed it has at least one by coercivity and if there were only one, all nonaxial stationary points occurring in triples would violate the count 27. Two of the three are maxima of $F_0$. Consequently 12 nonaxial maxima, in four triples, are required.

The cubic $P'$ has all three roots below $-3/4$, by the signs $+,-,+,-$ at $-\infty,-3,-1,-3/4$. At these three roots $R$ is positive. But two stationary points of $P-R^2$ lie where $R<0$. On any unbounded left interval where $R<0$ we have $P'>0,R'\ge0$, so $(P-R^2)'>0$, and analogously on the right the derivative is negative. Thus $R$ is an upward quadratic with a bounded negative interval $I$. Either $I$ is entirely below $-3/4$, or it is to the right of the last root of $P'$, which is greater than $-17/20$ (evaluate there).

## Branch comparisons

At an angular maximum the radial derivatives of $F_1,F_0$, divided by $4r$, are respectively
$$
 q_1=A-(r-\sqrt D)^2,\qquad q_0=q_1-bH.
$$
Use $r_1=\sqrt D+\sqrt A$ and $r_0=(\sqrt D+\sqrt C)/(1+b^2)$, the respective larger roots, where
$$
 C=D+(1+b^2)(A-D-bR).
$$
We can assume by genericity that $C$ has degree two and distinct complex roots. Write $G_i$ for the reduced value on $r_i$ at the angular maximum. All maxima off axis require the larger root with positive discriminant since the angular choice must maximize and the radial second derivative is strictly negative. The derivative $G_1'$ has seven simple real roots by the exact ternary calculation. On the domain $C>0$ the function $G_0$ has four nondegenerate maxima. Every stationary point of $G_0$ has $H(u,r_0)<0$. In particular the reduced functions on unbounded ends have derivative signs $+$ at negative infinity and $-$ at positive infinity by strict negativity of the leading forms and the smooth radial formulas after scaling.

First suppose $b<0$. Wherever $H(u,r_1)>0$, one has $q_0(u,r_1)>0$, so $C>0$, $r_0>r_1$, and $q_1(u,r_0)<0$ gives $H(u,r_0)>0$. Thus $G_0'$ never vanishes there. At a finite endpoint with $H(u,r_1)=0$ the radii agree, since $r_1>\sqrt D$ lies beyond the vertex of both parabolas. The derivatives of the two reduced values then agree and are nonzero. At infinity the signs also agree. Each interval of positivity contains an even number of zeros of $G_1'$, contradicting the total of seven since all seven lie there.

Suppose henceforth $b>0$. All four upper maxima lie in $I$. For $b^2\le9/25$, define
$$
 J=\{u:H(u,r_1)<0\}\subset I.
$$
It is an interval since $\sqrt A,\sqrt D$ are positive convex functions and $R$ convex. Every stationary point of $G_0$ lies in $J$. Indeed $q_1(u,r_0)=bH(u,r_0)<0$ and
$$
 r_0\ge\tfrac{25}{34}\sqrt D>\sqrt D-\sqrt A
$$
since $1156 A>81 D$ on the line. Thus $r_0>r_1$, giving the assertion. Conversely on $J$, $q_0(u,r_1)>0$, so $C>0$. At both endpoints the radii agree and $G_0'=G_1'\ne0$. The interval misses all seven roots of $G_1'$, and also the unique stationary point on the smaller positive radial branch of $F_1$ since $H$ there is positive and increases with $r$. In particular if $C$ has positive leading coefficient and no real root, $G_0'$ has the same sign at both ends of $J$, but no zeros outside it, contradicting its opposite signs at infinity. When $b^2>9/25$, $C$ has negative leading coefficient. Thus in all remaining cases the four maxima lie in one connected interval of $C>0$ and $C$ has two distinct real roots.

## A fifth derivative test

Up to a polynomial of degree at most four and a positive factor, the larger-root height $G_0$ is $C^{3/2}\sqrt D$ by substituting $r_0$. Four maxima in the same interval force the signs $+,-,+,-,+,-,+,-$ of $G_0'$ in order. Repeated mean values force $+,-,+,-$ in order for the fifth derivative, still between the same test points.

With $\phi=\arctan u$ viewed modulo $\pi$, write the arc of $C>0$ as $(\phi_0,\phi_1)$ on a lift, of length $\Theta\in(0,\pi)$. In the increasing coordinate $t=\sin(\phi-\phi_0)/\sin(\phi_1-\phi)$ the fifth derivative signs are those of the fifth derivative of
$$
 t^{3/2}(1+\alpha t+t^2)^{1/2},\qquad \alpha=2\cos\Theta .
$$
Indeed take the vector $(\sin\phi_0,\cos\phi_0)+t(\sin\phi_1,\cos\phi_1)$ and form the ratio of its coordinates. The homogeneous quadratic corresponding to $C$ on this vector is a positive multiple of $t$ and that for $D$ is nine times its squared length. The fifth derivative of $(ct+d)^4 g((at+b)/(ct+d))$ equals $(ad-bc)^5(ct+d)^{-6}g^{(5)}((at+b)/(ct+d))$ by the order-five Taylor coefficient, with $ad-bc>0$ here. We use this only on the finite $u$ segment of interest.

Put $p=2+\alpha$, $z=t+1/t-2$. Direct differentiation gives the sign of
$$
 (t-1)\left[45z^4+180pz^3+(120p+240p^2)z^2-960p(1-p)z+720p^2\right].
$$
For example, multiplying the fifth derivative by $32t^{7/2}(1+\alpha t+t^2)^{9/2}$ gives the displayed bracket times $t^5(t-1/t)$. The bracket is positive for $p\ge 2/5$. As a polynomial in $p$ it increases there since its derivative at $2/5$ is positive for every $z\ge0$. At $2/5$, divide by 15 and bound $z^3,z^4$ below by their tangents at $1/2$ to obtain $5.76z^2-10.26z+5.9175>0$.

Thus $p<2/5$, so $\Theta>2\arctan 3$. There are at most two positive roots in $z$ by Descartes. The required two changes from positive to negative in $t$ must occur one on each side of $t=1$, since that point has upward sign change. At every positive root,
$$
 z\ge\frac{3p}{4(1-p)},\qquad
 \tan^2(\phi-\phi_m)=\frac{4-p}{p}\frac{z}{4+z}>\frac34,\qquad
 \phi_m=(\phi_0+\phi_1)/2.
$$
Hence the two changes straddle $\phi_m$ with respective angular distances greater than $\omega=\arctan(\sqrt3/2)$. In particular the angular width exceeds $2\omega>\pi/3$. This excludes $I$ below $-3/4$, and leaves $I$ to the right of $-17/20$.

## Exclusion of the remaining arc

For $b^2>9/25$, $C$ is concave and
$C(-4/3)<0$ since $R(-4/3)>0$ and $A(-4/3)/D(-4/3)=58/225<9/34$. Then the positive arc containing the maxima is entirely to the right of $-4/3$ and has width at most $\pi/2+\arctan(4/3)=2\arctan 3$, a contradiction.

For $b^2\le9/25$ all the comparisons occur in $J$. The smaller radial stationary point of $F_1$ has abscissa in $(-3/4,-67/100)$ and one of the larger radial stationary points lies in $(0,3)$, by direct signs in the formulas of [00-fourteen](00-fourteen.md). In particular the latter can be located in $(2,3)$, as the derivative of the larger branch there has signs $-,+$. Since $J$ avoids these abscissae and is to the right of $-17/20$, the width requirement forces it between them. Thus $G_1'$ is negative throughout $J$ (use the exact count of seven and the signs at $-3/4,0$ and the intervals of the sign table). At the left endpoint $G_0'=G_1'<0$.

Use the lift containing $J$ in the ordinary $\arctan$ chart. Since $J\subset(-3/4,3)$, the preceding angular separation gives
$$
 0<-\arctan(3/4)+\omega<\phi_m<\arctan 3-\omega.
$$
Consequently $-\pi/2<\phi_0<-\omega$. The arc has a finite left endpoint $u=-v$ with $v>\sqrt3/2>17/20$. There $R>0$ and $R'<0$. The larger root tends to $r=\sqrt D/(1+b^2)$ and the limiting height derivative equals
$$
 P'(-v)+2(3+16v)r^2-24v r^3/\sqrt D-2H R'.
$$
The last term is positive. Writing $s=r/\sqrt D\in[1/2,1]$, we have $s^2(32-24s)\ge5$. Hence this derivative is greater than
$$
 P'(-v)+9(1+v^2)(3/2+5v)>0.
$$
The last polynomial is increasing on the real line by its derivative discriminant and is positive at $v=17/20$. This is impossible because $G_0'$ has no zero from this endpoint up to the start of $J$, where it is negative. This finishes the obstruction.

