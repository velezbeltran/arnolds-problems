# [1983-5](../../../catalog/1983/1983-5.json) · A ternary base with a distinguished line

**Candidate improvement** of [11-projective](11-projective.md) in every fixed dimension $n\ge3$. Use its weighted inversion with the ternary base constructed here. Both parities then have leading coefficient at least
$$
 \frac12(3/4)^{n-1}+2^{-n-1}+\frac{2^{3-n}}{96}
$$
for the maximum count with full reality. We use the planar split seed and the regular, pair and triple models of [15-three](15-three.md). The extra requirement on the line, suggested in discussion with reviewer 11, ensures that the third variable of a weighted test does not interfere with the first correction when there is just one free variable.

## The data

Put $e=2m\ge4$. We construct a polynomial $W(v,Y,Z)$ of degree $e$ with top $H$, satisfying

* $W$ has $(e-1)^3$ real Morse points including at least $(17/48)e^3-O(e^2)$ maxima, all selected points with $v\ne0$.
* $W(0,Y,Z)$ has $(e-1)^2$ real Morse points including at least $(3/8)e^2-O(e)$ maxima. All have $W_v\ne0$.
* $W_Z(0,Y,0)=0$ identically. The restriction $W(0,Y,0)$ has $e-1$ real Morse points with leftmost at $Y=0$. Among its maxima all $W_v$ have the same sign.
* $H(v,1,Z)$ has $(e-1)^2$ real Morse points with $v\ne0$; $H(0,1,Z)$ has $e-1$ real Morse points, including $Z=0$, all having $H_v\ne0$. Also $H(v,0,1)$ has $e-1$ real Morse points away from zero, and $H(1,0,0)\ne0$.

## Arrangement

Use $(x,y,z)=(Y,v,Z)$ initially. Take $P(x,y)$ from the split plane construction of degree $e$, with negative coefficient of $x^e$. Prescribe its top $P_e$ so $P_e(x,-1)$ has $e-1$ negative roots of widely separated absolute values and a very small positive root. For example take negative roots $-R^j$, $j=1,\ldots,e-1$, and positive root $1/R$, for $R$ sufficiently large. The stationary points are all negative and their successive absolute values are separated by factors greater than ten. Indeed on the scale $x=R^j u$ the derivative roots in question tend after scaling to $-j/(j+1)$ by taking the log derivative of the product. Also $P_e(0,1)>0$, and $P_e(1,y)$ has $e$ simple real nonzero roots and nonzero derivative at zero (by their reciprocals or the sum of the original roots).

Translate $y$ so $y=0$ is a sufficiently distant negative line. As in the plane seed, rescaling to $P_e(x,-1)$ gives $e-1$ real simple stationary points of $P(x,0)$ with the same spacing and signs. The derivative $P_y$ is strictly positive at each minimum and strictly negative at each maximum by Euler's identity in the limit. This line misses every full critical point. Let $-\lambda_i$ be the abscissae of its $m-1$ minima for $1\le i<m$, and put $\lambda_0=0$.

With sufficiently small positive $t$ take
$$
 \ell_i=z-\lambda_i y-t\lambda_i^2(x+\lambda_i).
$$
In particular $\ell_0=z$. The pair $ij$ projects to
$$
 y=-t(\lambda_i+\lambda_j)(x+B_{ij}),\qquad
 B_{ij}=\frac{\lambda_i^2+\lambda_i\lambda_j+\lambda_j^2}{\lambda_i+\lambda_j}.
$$
Triples occur at $x=-(\lambda_i+\lambda_j+\lambda_k)$, with no quadruples. All pair restrictions of $P$ retain the $e-1$ points of the original line. At each triple $P_x$ tends to a strictly negative number, since the limiting abscissa lies strictly between $-3\lambda_{\max}$ and $-\lambda_{\max}$ for the largest index value in the triple, to the left of a minimum with no intervening stationary point.

Use $L_I=\prod_{j\notin I}\ell_j$ and
$$
 Q=L_\varnothing-\epsilon^2\sum_{i<j}\delta_{ij} L_{ij}
                 -\epsilon^3\sum_{i<j<k}\delta_{ijk} L_{ijk}
$$
as in 15-three. For $i,j>0$ set
$$
 \delta_{ij}=-(\lambda_i-\lambda_j)^2(x+2\lambda_i+\lambda_j)(x+\lambda_i+2\lambda_j).
$$
For $i=0$ replace the factor $x+\lambda_j$ by $-y/(t\lambda_j)$ so that the coefficient vanishes when $y=0$ but is unchanged along the pair. Every $\delta_{ij}$ is strictly negative at the selected pair stationary points. For positive indices its two zeros lie in the open interval of no stationary points just described. For $0j$ the endpoint $x=-\lambda_j$ needs special care. The continued minimum moves to its right, since its derivative in $t$ at zero is $\lambda_j P_y/P_{xx}>0$ by differentiating the restriction. Thus it too lies outside the closed interval between the roots.

At each triple define $g_i=\partial_{\ell_i}P$ in the three plane coordinates, and put $G=|P_x|/t$ using the actual point. By interpolation,
$$
 g_i=\frac{-P_x/t+(\lambda_j+\lambda_k)P_y}
 {(\lambda_i-\lambda_j)(\lambda_i-\lambda_k)}.
$$
Consequently $\delta_{ij}g_i g_j/G^2\to1$ at each triple as $t\to0$. Prescribe $\delta_{ijk}=-G^3/(g_i g_j g_k)$ there. For positive indices take this constant. If one index is zero multiply the constant by $y/y_{ijk}$ where $y_{ijk}$ is the ordinate of that triple, nonzero since it equals $t\lambda_j\lambda_k$ for the two positive indices. This keeps degree at most $m$ and ensures $Q(x,0,z)=z R(x,z)$.

Vary the positive plane parameters smoothly by $O(\epsilon^2)$ so the roots of $R(x,0)$ remain exactly the original $-\lambda_i$, keeping $P$ fixed. This is possible simultaneously by the implicit function theorem since at zero smoothing the root map is minus the identity. Below $x_i$ denotes the original $-\lambda_i$. The coefficients and their displayed prescriptions are evaluated at the perturbed parameters. For fixed $t>0$ this preserves every limiting inequality used above.

Take
$$
 W=-Q^2+\tau P(x,y)+\kappa z^2
$$
with $\kappa=c\tau$ for successively small positive $t,\epsilon,c,\tau$. At $\kappa=0$ the full three-dimensional count of 15-three applies. For clarity the pair zeros still give the two extra saddles because $\delta_{ij}$ restricted to the pair has two simple zeros away from the triples and the selected stationary points. In the $0j$ case the restricted height derivative at $x_j$ is $-t\lambda_j P_y\ne0$. The off-surface reduced pair polynomial still has $m$ distinct real roots, and the scaled triple models use only the values of the smoothing coefficients at their triple. The distinct slopes, Vandermonde general position and signs verified above supply all the hypotheses of those local arguments. The count persists with $c>0$ since the restricted Morse points persist under adding $cz^2$ to the height after fixing $\epsilon$.

## The plane $y=0$

Here $R$ is a smoothing of the $m-1$ lines $z=t\lambda_i^2(x+\lambda_i)$. The intersections for positive $i,j$ have $z\ne0$ and $x=-B_{ij}$, strictly between $-\lambda_{\max}-\lambda_{\min}$ and $-\lambda_{\max}$. Thus $\delta_{ij}<0$ and $P_x\ne0$. The crossings with $z=0$ are at the designated minima $x_i$. All lines have distinct slopes and no three are concurrent, since the triples of the original planes have positive ordinate $t(\lambda_i\lambda_j+\lambda_j\lambda_k+\lambda_i\lambda_k)$.

At each positive pair smoothing produces two simple folds of the projection to $x$, and the product has a persisting saddle off its zero set. These are precisely the two-line calculation in [15-planar-lift](15-planar-lift.md). The height $P(x,0)$ gives one maximum per fold pair and gains a negative normal direction. Also, each bounded chamber gives one off-curve point. At the regular points over the $e-1$ stationary $x$ values there are $m$ sheets each, except for two lost sheets for every crossing at $(x_i,0)$. The regular counts persist with small $c>0$ before $\tau$ is chosen.

At $(x_i,0)$ the two factors of $Q=zR$ are transverse with $R_x R_z\ne0$. Both derivatives are nonzero already before smoothing. Center at this point and scale both coordinates by $\sqrt\tau$ times constant nonzero factors. Subtract the central value and divide by $\tau^2$ and a positive constant. The limit is
$$
 -Z^2(X-Z)^2+aX^2+bZ^2,\qquad a,b>0,
$$
since $P_{xx}>0$. The center is a Morse minimum. For $Z\ne0$ put $r=X/Z$. The equations are $Z^2=ar/(r-1)$ and $r=1\pm\sqrt{1+b/a}$. Both choices give positive $Z^2$ and each gives two simple solutions, by elimination with nonzero denominators. Thus we recover five Morse points, replacing two regular points, two folds and one off-curve saddle per crossing.

In all the count is $m(e-1)+3\binom m2+\binom{m-1}2=(e-1)^2$ with at least $m^2+\binom{m-1}2$ maxima. The line restriction at $z=0$ is $\tau P(x,0)$ and the full derivative in $z$ vanishes on that line.

## The top in complementary charts

For the top form $H$ of $W$ use $v=y,Y=x,Z=z$. In $H(v,1,Z)$ the squared factor before smoothing has lines $Z=\lambda_i v+t\lambda_i^2$. They have distinct slopes, and the pair intersections have $v=-t(\lambda_i+\lambda_j)$, without triple intersections. All top pair coefficients are negative there, since they equal $-(\lambda_i-\lambda_j)^2$, including when $i=0$ by the substitution for the first factor. The height $P_e(1,v)$ has $e-1$ simple stationary points away from zero. The same planar lift calculation now gives all $(e-1)^2$ real Morse points. For $H(0,1,Z)$ the squared factor has $m$ simple real roots including zero, since before smoothing these are the distinct $t\lambda_i^2$. Thus it gives $e-1$ simple stationary points with the added constant $\tau P_e(1,0)$.

In $H(v,0,1)$ the squared factor is simply $\prod_{i>0}(1-\lambda_i v)$, since all smoothing terms vanish here in top degree. Thus the negative square gives $2m-3$ simple stationary points away from zero. Adding $\tau P_e(0,1)v^{2m}$, with positive coefficient, gives two further simple real stationary points at scale $v=\tau^{-1/2}u$ by balancing the highest powers. Finally $H(1,0,0)=\tau P_e(0,1)$.

A tiny perturbation by $vY^{e-1}$ ensures $H_v\ne0$ at the selected stationary points of $H(0,1,Z)$, so all selected stationary points of $H(v,1,Z)$ miss $v=0$. Next a tiny linear perturbation in $v$ ensures $W_v\ne0$ at the selected plane stationary points, hence the full stationary points miss that plane. Both perturbations preserve the distinguished line condition and the uniform sign of $W_v$ at the line maxima. These implications use exhaustion by the respective degree bounds, or directly the persistence of the finite Morse lists and their disjointness. Translate $Y$ to put the leftmost stationary abscissa of the line at zero. This proves all the data.

## Weighted tests

In the notation of 11-projective, take
$$
 P_3(x_1,x_2,x_3)=(T_1 x_1)^e
 W\left(\frac1{T_1x_1},\frac{T_2x_2}{T_1x_1},\frac{T_3x_3}{T_1x_1}\right)
$$
by polynomial expansion. Thus $P_3(0)=H(1,0,0)\ne0$. Take $T_3$ large, then $T_2$ large, then $T_1$ large. We suppress positive constant scales of the tests. All smooth limits here are on fixed neighborhoods of selected points in the scaled coordinates. At all uses of a first nonconstant term after regular variables are eliminated we divide the remaining stationary equations by its scale. The limiting Hessian in those directions is the corresponding Schur complement after that division.

The three no-tail tests are exactly $W(v,Y,Z)$, $H(v,1,Z)$ and $H(v,0,1)$ in projective coordinates with $v\ne0$. For example in the second test $v=1/(T_2x_2)$ and $Z=T_3x_3/(T_2x_2)$. Thus their points approach zero with nonvanishing denominators.

For $k=0$ write $a(u)=\psi_1(0,u)$, where $u$ denotes the auxiliary parameters. In the cases $s=0,1,2$ respectively the three limiting center functions are the constants $W(0,0,0)$, $H(0,1,0)$, $H(0,0,1)$. In each case the next term is the nonzero $v$ derivative there divided by $T_{s+1}a(u)$. The remaining partial derivatives in the varying directions vanish by the line conditions. The remainder is of lower order with the later scales fixed. For $s=0$ this supplies one sign for a maximum, giving $S_0=1$.

For $s=0,k=1$ use $Y$ near a nonzero stationary abscissa of $W(0,Y,0)$. In the first limit $T_1\to\infty$ one has $v=Y/(T_2a(u))$ and $Z=T_3v\psi_2(0,u)$ by local inversion since $x_1=1/(T_1v)$. The expression is therefore
$$
 W(0,Y,0)+\frac{Y W_v(0,Y,0)}{T_2 a(u)}+O(T_2^{-2})
$$
for fixed $T_3$, since $W_Z$ vanishes on the whole line. The correction is nonzero at all these points, and of matching sign at all the maxima since every nonzero abscissa is positive. At the remaining point put $Y=V/T_2$. After subtracting the center and multiplying by $T_2^2$, the limit is $cV^2+bV/a(u)$ with $c=W_{YY}/2$ and $b=W_v$ at the center both nonzero. This gives a nonzero critical $V$ and a Morse point in $u$ via the reduced term $-b^2/(4ca(u)^2)$. Thus $S_1=1/2$ suffices.

For $s=0,k=2$ use $Y,Z$ near each selected critical point of $W(0,Y,Z)$ with $Z\ne0$. After $T_1,T_2$ tend to infinity one has $v=Z/(T_3a(u))$ by the implicit equation $Z=T_3v\psi_1(1/(T_1v),Y/(T_2v),u)$, so the first correction is
$$
 \frac{Z W_v(0,Y,Z)}{T_3a(u)}.
$$
At the points with $Z=0$ put $Z=V/T_3$. The corresponding expansion is $W(0,Y,0)+T_3^{-2}(c(Y)V^2+b(Y)V/a(u))+O(T_3^{-3})$ where $c=W_{ZZ}/2$, $b=W_v$ on the line. Both are nonzero at the designated $Y$ since the mixed $YZ$ block vanishes and the plane points are Morse. Thus the same nonzero $V$ argument works after eliminating $Y$. The points on the line cost at most $e-1$ in the maximum count. Each remaining plane maximum yields a maximum for one of the signs, determined solely by the sign of $Z W_v$ at that point, hence $S_2=3/8$ suffices.

Finally for $s=1,k=1$ the same $Z$ argument applies to $H(v,1,Z)$ without $Y$ as a free variable. This supplies the remaining $e-1$ points. All prescribed test neighborhoods work by the successive choices in reverse order to the limits. The same choices handle any finite family. In particular the signs used for $S_k$ are uniform on the prescribed positive-center tests. If the split between signs for $k=2$ depends on $e$, one can retain the two actual counts through the graph recurrence since it uses only their sum.

Apply the weighted graph induction of 11-projective starting at dimension three. The sums $S_0,S_1,S_2$ agree with its recurrence and the only change in the identity count is $T_3=17/48$ in place of $11/32$, a gain of $1/96$. Each step halves this gain. The same inversion and flag transfer prove the stated claim.
