# [1983-5](../../../catalog/1983/1983-5.json) · A ceiling for squared arrangements of planes

Candidate partial result, 29 December 2026. This shows why changing the relative rates of the two perturbations in [15-three](15-three.md) does not generically improve the leading coefficient. It concerns the construction, leaving the unrestricted question open.

Let $m\ge3$ real planes $\ell_i=0$ be in affine general position in three dimensions. Write $L=\prod\ell_i$, $L_{ij}=\prod_{k\ne i,j}\ell_k$, and take fixed generic real polynomials $\delta_{ij},S,P$ of degrees at most $2,m,2m$, respectively. Set
$$
 Q=L-\epsilon^2\sum_{i<j}\delta_{ij}L_{ij}+\epsilon^3 S,\qquad
 F=-Q^2+\tau P .
$$
For **all** sufficiently small positive $\epsilon,\tau$, with smallness depending on the data, the number of strict maxima satisfies
$$
 M(F)\le m\frac{(2m-1)^2+1}2 +m\binom m2+2\binom m3+2\binom m2+2m+8
       =\frac{17}{48}(2m)^3+O(m^2).
$$
No full reality is needed. If all critical points are real in the full Bézout sense along a sequence, $\tau=O(\epsilon^5)$ is necessary. For $\tau/\epsilon^5\to\infty$ the leading coefficient bound drops to $5/16$.

## The local triple bound

We first give the main local calculation. Let
$$
 q=XYZ-aX-bY-cZ+h,\qquad f=-q^2+\lambda(X+Y+Z)
$$
with real constants and $\lambda>0$. Then $f$ has at most two strict local maxima. Also the linear height has at most two nondegenerate maxima on the regular surface $q=0$. After translations this treats every triaffine cubic with nonzero cubic coefficient and generic linear height, up to separate scalings and overall positive factors in the squared model.

At a stationary point the three partials of $q$ agree, say
$$
 YZ-a=ZX-b=XY-c=D,\qquad 2Dq=\lambda
$$
with the second equation replaced by $q=0$ for the constrained model. In either case $D\ne0$. On the plane $dX+dY+dZ=0$ the required negative Hessian is a positive multiple of $-\nabla^2 q/D$ restricted to that plane. In coordinates $dX,dY$ it has matrix proportional to
$$
 \frac1D\begin{pmatrix}2Y&X+Y-Z\\X+Y-Z&2X\end{pmatrix}.
$$
Thus at any Morse maximum all three coordinates have sign $\sigma=-\operatorname{sgn}D$, and $2(XY+YZ+ZX)-X^2-Y^2-Z^2>0$.

Order $a\le b\le c$, write $K=(a+D)(b+D)(c+D)$, and work on $D>-a$ where all factors are positive. Then $(X,Y,Z)$ are $\sigma\sqrt K$ times their reciprocal factors in order. Put
$$
 S_1=K'/\sqrt K,\qquad
 \Delta=2KK''-(K')^2,\qquad S_1'=\Delta/(2K^{3/2}).
$$
The Hessian determinant condition becomes $\Delta>0$, since $\Delta/K$ equals the expression above. As $\Delta'=12K>0$ the allowable region is an interval before splitting by the sign of $D$. The required equation is
$$
 h=\frac{\lambda}{2D}+\sigma(2\sqrt K-D S_1)
$$
where $\lambda=0$ works for the constrained problem. The derivative of this right hand side is
$$
 -\lambda/(2D^2)+|D| S_1' .
$$
For $\lambda=0$ this proves the constrained claim. For $\lambda>0$ it must also be positive at a Morse maximum. Indeed along the curve parametrized by $D$ the derivative of $f$ is $(\lambda-2Dq)\sigma S_1'$, and its second derivative at a stationary point is $2D\sigma S_1'$ times the derivative of the right hand side above.

The condition is $|D|^3\Delta/K^{3/2}>\lambda$. The logarithmic derivative of the left side is $3R/(2DK\Delta)$ with
$$
 R=(2K-DK')\Delta+8DK^2 .
$$
Write $u=D+a>0$, $s=b+c-2a$, $p=(b-a)(c-a)$. In increasing degree the coefficients of $R$ in $u$ are
$$
 -ap^3,\quad -p^3-2asp^2,\quad -5ap^2,\quad
 15p^2,\quad 5p(4s+a),\quad 13p+8s^2+2as,\quad 12s+a,\quad 5 .
$$
If $a\ge0$ there is at most one positive zero by Descartes' rule. When both signs of $D$ are present the positive branch starts at zero with increasing left side and the negative branch ends at zero, so the latter has at most one hump and the former is increasing. If only $D>0$ occurs, the left side starts at zero and increases to infinity with at most one derivative zero. For this check, when $a=0$ and $p=0$, $K=u^2(u+s)$ so the left side tends to zero at the origin directly.

If $a<0$, write $t=-a$. The coefficient signs change at most twice. Indeed for $p>0$ the second coefficient can be negative only if $t<p/(2s)\le s/8$, in which case all later ones are positive. Otherwise the only possible extra changes would need signs $-,+,-$ in positions of degrees four through six, impossible since $t>12s$ forces the degree-five coefficient negative by $p\le s^2/4$. For $p=0$ only the last three positions can be nonzero. Now only $D>0$ occurs, so there are at most two intervals satisfying the strict inequality since the left side increases eventually and has at most two turning points. Thus the right hand side of the height equation is strictly increasing on at most two eligible intervals in total. The two-maximum bound follows for Morse points.

For clarity about perturbation, for generic distinct nonzero $a,b,c$ and generic $h$, the critical system at $\lambda>0$ has eight simple complex roots. Indeed $D$ solves
$$
 (2Dh-\lambda)^2 K-4D^2(DK'-2K)^2=0 .
$$
This has degree eight. The three roots of $K$ and zero are excluded. On the smooth two-sheeted curve $w^2=K$, the rational function
$$
 h=\lambda/(2D)+2w-DK'/w
$$
is nonconstant with finitely many critical values. Its two values at a common $D$ agree only when $DK'-2K=0$, so for generic $h$ there is a unique lift for each of eight simple roots. The conditions $YZ=D+a,ZX=D+b,XY=D+c$ give locally invertible coordinates away from zero coordinate products, proving simplicity for the gradient equations. This also proves the bound on strict maxima for arbitrary coefficients by persistence of disjoint strict boundary gaps.

For $\lambda=0$ the regular constrained equations similarly have six complex simple points by deleting the factor $4D^2$ and avoiding the finite exceptional values of $h$ including those over $D=0$. The other two points are the ordinary critical points of $q$ at $D=0$ with $q\ne0$. Their Hessians are invertible with zero diagonal, hence indefinite at real points. They cannot yield maxima for $-q^2$.

## Generic conditions and bookkeeping

Use fixed generic real data. The restrictions of $P$ to each plane and line have full simple complex counts and avoid all deeper strata. At line critical points require both transverse derivatives nonzero in coordinates $(u,v,t)=(\ell_i,\ell_j,t)$ with $t$ affine along the line. At a triple require each derivative in plane coordinates nonzero. On each line require
$$
 R(t)=\delta_{ij}L_{ij}|_{u=v=0}
$$
to have degree $m$, with $R,R'$ simple and disjoint from the line critical points. Require the numbers $[t^m]R$ squared divided by $[t^{2m}]P|_{\rm line}$ to be distinct across pairs. These are generic conditions by varying the restrictions of $P,\delta_{ij}$ and using the distinct triple locations. To check generic simplicity for $R'$ take the two free additional roots real, distinct and away from the triple locations.

At each triple put its three plane coordinates equal to $\epsilon$ times new coordinates, rescaled so the first derivative of $P$ in each new coordinate divided by $\epsilon$ is one. The limit of $Q/\epsilon^3$ is a nonzero multiple $C$ of a local cubic $q$ as above. The linear coefficients are independently adjustable at that triple by the three $\delta_{ij}$ values, and $h$ by $S$. Thus assume the generic conditions above at $\lambda=0$. Require also that for any common $l>0$ at most one triple has a nonsimple degree-eight equation at $\lambda=l/C^2$. For each fixed triple the exceptional $l$ are finite generically, since the discriminant is polynomial and for any fixed nonzero $l$ it is nonzero generically by the preceding argument. At any two different triples the two values of $S$ vary independently even by affine polynomials. Fixing the first generic value excludes only finitely many values at the second. Equivalently this simultaneous exception projects to a lower-dimensional semialgebraic set. Thus the stated generic conditions are compatible for a finite arrangement.

Work along any sequence tending to the two-scale limit, passing to subsequences for the limits of $\tau/\epsilon^j$, $j=3,4,5$, in $[0,+\infty]$. All counts are local in disjoint complex neighborhoods, continued by the implicit function theorem or conservation of local complex multiplicity. One may make arbitrarily small final perturbations after fixing both parameters, preserving prescribed strict boundary gaps and every local obstruction used. Bézout allows $(2m-1)^3$ roots in total. Nonreal roots and real roots with a positive Hessian direction cannot supply maxima. The following groups occur throughout.

* The $m$ smooth plane pieces give $m(2m-1)^2$ roots by normal elimination of $Q$ and then the critical equations of $P$ restricted to the surface. By the planar component bound at most $m((2m-1)^2+1)/2$ can be maxima.
* Each bounded chamber of the original arrangement supplies one nonmaximum, giving $\binom{m-1}3$. Indeed $\log|L|$ has negative definite Hessian and tends to minus infinity at every boundary point of such a chamber. The point persists as a minimum of $-Q^2+\tau P$.

## Pair counts

On an $ij$ line abbreviate $P|_{\rm line}=P_0(t)$, $L_{ij}|_{\rm line}=A(t)$, $\delta_{ij}|_{\rm line}=b(t)$. At a critical argument of $P_0$ write $g=P_u$, $j=P_v$ evaluated there. These constants and $A,b$ are nonzero.

If $\tau/\epsilon^3\to0$, scale $(u,v)=\epsilon(U,V)$. Then $Q/\epsilon^2\to A(UV-b)$ smoothly. Use $Q/\epsilon^2$ itself as local normal coordinate $N$, eliminating $V$ near $U\ne0$. At fixed $N,t$ the expansion of $P$ is $P_0(t)+\epsilon(g(t)U+j(t)(b+N/A)/U)+O(\epsilon^2)$, with $g(t),j(t)$ defined by the line derivatives. Solving the normal equation gives $N=O(\tau/\epsilon^3)$ smoothly. The reduced height divided by $\tau$ is $P_0(t)+\epsilon(g(t)U+j(t)b/U)+o(\epsilon)$. Indeed the squared normal costs $O(\tau/\epsilon^2)=o(\epsilon)$ after division. This gives two simple complex roots per critical argument, with at most one maximum and only at a line maximum.

If instead $\tau/\epsilon^3$ has positive or infinite limit, use $(u,v)=\tau^{1/3}(U,V)$. After division by $\tau$ the first correction to $P_0(t)$ is of order $\tau^{1/3}$ with normal model
$$
 -A^2(UV-b_*)^2+g U+jV,\qquad b_*=b\lim \epsilon^2/\tau^{2/3}.
$$
First eliminate $t$ at its simple stationary value. The product $z=UV$ then solves in the model
$$
 z(z-b_*)^2=gj/(4A^4)
$$
with $U,V$ uniquely and smoothly reconstructed since $z\ne b_*$. There are three roots counted with multiplicity and the normal determinant has sign opposite to the derivative of the cubic. Thus at most one maximum occurs. Even in the double-root case that cluster has local real gradient degree zero by a small perturbation of $gj$, so among the two local roots after perturbation at most one can be a maximum. The other simple root has indefinite normal Hessian. A triple root is impossible. Here as before there are at most $m$ maxima per line by univariate alternation.

### Additional branches when $\tau/\epsilon^3\to0$

For $\tau/\epsilon^4\to l<\infty$, on a line away from $AR=0$ use $u,v$ of order $\epsilon^2$. The two normal equations divided by $\epsilon^4$ have an invertible affine limit with mixed coefficient $2RA$ since $Q/\epsilon^2\to-R$ and $(Q_u,Q_v)/\epsilon^2$ tend to affine expressions with mixed coefficient $A$. The reduced height divided by $\epsilon^4$ tends to $-R^2+lP_0$ smoothly. Its critical points give no maxima because of the indefinite normal block. If $l>0$ the derivative has $2m-1$ roots counted with multiplicity, all away from $AR=0$ by the hypotheses. At most one line can lose degree, for which discard this whole group. Multiple roots are harmless by holomorphic local multiplicity and the open indefinite normal condition.

For $\tau/\epsilon^4\to+\infty$ but $\tau/\epsilon^3\to0$, use the scale $u,v\sim\tau/\epsilon^2=o(\epsilon)$. After division of the two normal equations by $\tau$ the affine limit again has mixed coefficient $2RA$, with the constant terms from $P$. The reduced height divided by $\tau$ tends to $P_0$. This gives $2m-1$ further roots, all nonmaxima. They are distinct in scale from the two earlier roots near each stationary argument.

For $l=0$ the derivative roots away from $R=0$ give $m-1$ nonmaxima, those of $R'$. If also $\tau/\epsilon^5\to\infty$, put $\xi=\tau/\epsilon^4$ so $\epsilon\ll\xi\ll1$. Each of the $m-2$ triple locations along the line supplies one more nonmaximum. Indeed take $t$ equal to the third plane coordinate, $t=\xi T$, and $(u,v)=(\epsilon^2/\xi)(U,V)$. Writing $A(t)=A_1 t+O(t^2)$, $R(t)=R_1t+O(t^2)$ with $A_1 R_1\ne0$, one has
$$
 Q/(\epsilon^2\xi)\to -R_1 T,\qquad
 Q_t/\epsilon^2\to -R_1,\qquad
 (Q_u,Q_v)/\epsilon^2\to A_1 T(V,U)+\text{constant}.
$$
This follows by expansion of $uvw$ times the remaining product and the smooth $\epsilon^2,\epsilon^3$ terms. After division of the gradient of $F$ by $\tau$ the limiting $t$ equation is $-2R_1^2T+P_t(0)=0$, giving nonzero $T$. The remaining two equations have an invertible mixed linear block proportional to $A_1 R_1 T^2$, hence no maximum. The same argument works over the complex numbers. Thus for this rate we have at least $2m-3$ additional roots per line. We do not need the two near the other roots of $R$.

## Triple counts and conclusion

If $\tau/\epsilon^5\to l<\infty$ use the triple coordinates specified above. For $l>0$, after subtracting a constant and dividing by $\epsilon^6 C^2$ the limiting function is the squared triple with $\lambda=l/C^2$. This supplies eight roots and at most two maxima except for the possible single discarded triple. For $l=0$ first continue the two ordinary critical points off $q=0$. For the six constrained points use $Q/(\epsilon^3 C)$ as local normal, eliminate the normal equation and divide the reduced variation by $\tau/(\epsilon^5 C^2)$. The limiting height is $X+Y+Z$ on the regular surface. This again gives eight roots with at most two maxima.

If $\tau/\epsilon^5\to\infty$ replace the triple scale $\epsilon$ by $\tau^{1/5}$. The $\epsilon^2,\epsilon^3$ terms then disappear in the leading cubic and the limiting function is
$$
 -(XYZ)^2+C^{-2}(X+Y+Z).
$$
There are five simple points at $X=Y=Z$, $2X^5=C^{-2}$, since at each such point the three Hessian eigenvalues are $-10 X^4,2X^4,2X^4$. None is a maximum and four are nonreal. In the case with a further scale $\xi$ near the triples, $\xi/\tau^{1/5}=(\tau/\epsilon^5)^{4/5}\to\infty$ so those line locations are disjoint from these. All other separations hold by distinct strata or the specified local scales.

In the bounded-ratio case, ignoring one exceptional triple, the accounted number is
$$
 m(2m-1)^2+\binom{m-1}3
 +[2(2m-1)+m-1]\binom m2+8\binom m3
 =(2m-1)^3-2\binom m2 .
$$
In the unbounded-ratio case the five triple points replace eight. The line count increases by at least $m-2$ per line except for the possible discarded group on one line. This compensates exactly since $(m-2)\binom m2=3\binom m3$. Counting all unaccounted points as maxima proves the bounds. The four nonreal points per triple in the unbounded-ratio case exclude full reality already before the final perturbation. Subsequence extraction proves the asserted uniform statements.

This does not cover nongeneric collisions of the plane data as the parameters shrink, or higher-degree unrestricted deformations of the squared product. It shows in particular that taking the two scales comparable in the local triple cannot extract a third maximum there.

## Generic first-order smoothings

For $Q=L+\epsilon R$ with **generic** polynomial $R$ of degree at most $m$, same fixed planes and generic $P$, we get the stronger bound
$$
 M(-Q^2+\tau P)\le
 m\frac{(2m-1)^2+1}2+m\binom m2+\binom m3+2m+5
 =\tfrac13(2m)^3+O(m^2).
$$
Full reality is impossible here for all sufficiently small positive parameters. We give the changes in the proof, writing $R_0$ for the restriction of $R$ to each line. These restrictions have no zero at any triple. Assume all their roots and their derivative roots are simple, away from line critical points and triples, and the same leading coefficient distinctness condition as before for $R_0,P_0$. These are generic because individual line restrictions are arbitrary, and distinct line directions allow independent highest coefficients on each pair of lines.

At each triple scale the plane coordinates by $\epsilon^{1/3}$ with the same fixed rescaling to make the derivatives of the limiting height equal to one. Then $Q/\epsilon\to C(XYZ+h)$, $h\ne0$. Let $\lambda=\lim\tau/(\epsilon^{5/3} C^2)$.

* For $0<\lambda<\infty$ the local model is $-(XYZ+h)^2+\lambda(X+Y+Z)$. Every stationary point has $X=Y=Z=r$ with $2r^2(r^3+h)=\lambda$. Indeed the equal products are nonzero. The equations are simple wherever the scalar equation is simple by subtracting the three gradient equations. This quintic has at most three real roots by differentiation, since its derivative has roots zero and the one real cube root of $-2h/5$. There is at most one maximum. For this last statement tangential negativity requires $r<0$ as $D=r^2>0$, and the remaining radial condition requires the derivative of $2r^2(r^3+h)$ positive. There is at most one such negative root. The only possible exceptional positive value of $\lambda$ for a multiple root is at the negative derivative zero when $h>0$. Assume the corresponding exceptional ratios $\lambda C^2$ distinct across these triples, generic by varying two values of $R$ independently. Discard one triple if needed.
* For $\lambda=\infty$ use the earlier $\tau^{1/5}$ scale. The constant disappears and we obtain five simple points with four nonreal and no maximum.
* For $\lambda=0$ the regular surface $XYZ+h=0$ gives three constrained points at $X=Y=Z=r$, $r^3=-h$. The two tangential eigenvalues of the constrained Hessian are nonzero since $r\ne0$. Only one point is real. Normal elimination gives their continuations.

Two more roots in the last case occur at a smaller scale. In unscaled plane coordinates write
$$
 Q=A(u,v,w)uvw+\epsilon R(u,v,w),\qquad A(0)R(0)\ne0 .
$$
For $l=\lim\tau/\epsilon^2<\infty$, set $(u,v,w)=\sqrt\epsilon(U,V,W)$. Then $Q/\epsilon\to R(0)$ and the critical equations of $F$ divided by $\epsilon^2$ limit to
$$
 -2R(0)\big[A(0)(VW,WU,UV)+\nabla R(0)\big]+l\nabla P(0)=0.
$$
For $l=\infty$, use the scale $\sqrt{\tau/\epsilon}=o(\epsilon^{1/3})$ instead and divide by $\tau$. The limit replaces $l$ by one and omits $\nabla R(0)$. Thus all three pair products are prescribed nonzero numbers, except possibly at one triple when $l$ is finite. Indeed assume all individual derivative entries of $R$ nonzero there and the possible exceptional ratios $2R(0)R_i(0)/P_i(0)$ distinct across triples. This is generic by independently prescribing first jets at two points using degree at most three (multiply an adjusted affine function by the square of a linear separator). We obtain two simple solutions with indefinite Hessian when real, since the limiting gradient derivative is invertible with zero diagonal. We may discard that one exceptional triple. In all three regimes full reality is impossible since even at the exceptional positive $\lambda$ the quintic still has two simple nonreal roots (one negative double root, one positive simple root and the remaining conjugate pair).

For pair lines apply the previous proof with the former $\epsilon$ replaced by $\sqrt\epsilon$ and $b=-R_0/A$. It works verbatim off zeros of $AR_0$. When $\tau/\epsilon^{3/2}$ has a positive or infinite limit we count three roots per stationary argument. For zero limit we count two, then use the additional branches with $l=\lim\tau/\epsilon^2$. At $0<l<\infty$ the derivative of $-R_0^2+lP_0$ may now have a root at a triple, necessarily one of the exceptional ratios just described. We can require all the ratios within each triple distinct as well and disjoint from the exceptional ratios causing degree loss on lines. The latter follows by varying the constant term of $R$ while holding the top coefficients fixed. Thus in total we still need discard at most one line group of $2m-1$ roots. At $l=\infty$ there is no change in the count.

At $l=0$ take the $m-1$ roots of $R_0'$ away from $AR_0=0$. There are now $m$ further nonmaxima at the simple zeroes of $R_0$. Indeed take $u=\epsilon U,v=\epsilon V$, and introduce $z$ by $\nabla Q=\epsilon z\nabla P$, $2zQ/\epsilon=\tau/\epsilon^2$. The limiting equations are
$$
 (AV+R_u,AU+R_v,R_0')=z\nabla P,\qquad zR_0=0.
$$
They have a simple root over each such zero by solving for $t,z,U,V$ in that order, with $z\ne0$. For small positive parameters both $z,Q$ are then nonzero, so the reduced stationary equations are simple by eliminating $z$. At a real point the Hessian on the tangent kernel of $dQ$ is $-2Q$ times the restriction of $\nabla^2Q-\epsilon z\nabla^2P$. In the limit this restricted matrix in coordinates $u,v$ has zero diagonal and nonzero cross coefficient $A$, since $P_t\ne0$ and the only nonzero entries of $\nabla^2 L$ on the line are the $uv,vu$ entries. This proves the nonmaximum claim.

All told each pair line gives $3(2m-1)$ points with at most $m$ maxima, subject to the stated discarded group. The count ignoring exceptional groups is
$$
 m(2m-1)^2+\binom{m-1}3+3(2m-1)\binom m2+5\binom m3=(2m-1)^3.
$$
This proves the second bound by allowing every missing root to be a maximum.

## Extending the leading barrier to arrangements of nonlinear surfaces

We can replace the planes by smooth algebraic surfaces. Suppose $L=\prod H_i$, with real polynomials $H_i$ of positive degrees $p_i$, $m=\sum p_i$ and $b=\max p_i$. Require the complex projective closures and the plane at infinity jointly to be simple normal crossings, with smooth individual closures. In particular every pair meets transversely, triples have $p_i p_j p_k$ affine complex points, no four meet and at infinity there are no triples of the $H_i$.

For fixed such data take $P$ generic of degree $d=2m$ **or** $2m+1$. Use either
$$
 Q=L-\epsilon^2\sum_{i<j}\delta_{ij}L_{ij}+\epsilon^3 S
 \quad\text{or}\quad
 Q=L+\epsilon R
$$
with generic coefficients and degree bounds $p_i+p_j$ for $\delta_{ij}$ and $m$ for $S,R$. Here $L_{ij}$ omits the indicated factors as before. Then for all sufficiently small positive $\epsilon,\tau$,
$$
 M(-Q^2+\tau P)\le
 \begin{cases}
 (17/48)d^3+O(m^2 b)&\text{in the first family},\\
 (1/3)d^3+O(m^2 b)&\text{in the second}.
 \end{cases}
$$
The first bound improves to $(5/16)d^3+O(m^2b)$ when all triple locations are real and $\tau/\epsilon^5\to\infty$. Constants in the counts are absolute, while smallness may depend on all the fixed data. Thus even degrees of individual surfaces growing as $o(m)$ cannot change the leading barrier. These assertions concern generic regular data, without uniformity as incidence or height degeneracies develop.

### Surface and curve counts

On one surface of degree $p=p_i$ a generic height $P$ gives
$$
 p[(d+p-2)^2-(p-1)(d-1)]=4m^2p+O(mp^2)
$$
simple complex affine stationary points. To check, choose a generic direction $z$ and complementary coordinates $x,y$. The polar $H_z=0$ is transverse on the surface by generic smoothness of the base-point-free system of partial derivatives there, including on the infinity section. Equivalently use the incidence equation in the direction, whose direction differential spans the scalar equation. The two equations $H_zP_x-H_xP_z=H_zP_y-H_yP_z=0$ on the surface have no roots at infinity. Where $H_z\ne0$ this follows from Euler's identity and the simple intersection of the leading height with the curve at infinity. At its finitely many points with $H_z=0$ choose $P_z\ne0$. The extraneous affine points $H_z=P_z=0$ are simple intersections and number $p(p-1)(d-1)$. Indeed on the polar curve a generic $P_z$ cuts simply, and $H_x P_y-H_yP_x$ is nonzero there generically by free first derivatives and dimension count. The polar pair is then an invertible combination of $H_z,P_z$ locally. For $p=1$ choose $H_z$ constant nonzero. The genuine stationary points are simple by generic linear perturbation of the height. Bézout proves the formula.

At most half this count plus $O(p^3+dp)$ can be maxima. Here are the topological details needed for this bound and the chamber estimate below. On the real affine surface a generic squared Euclidean distance is proper Morse and has $O(p^3)$ critical points. Indeed the linear coefficients give arbitrary tangent differentials, and isolated Morse points are bounded by Bézout on the same two polar equations after choosing an axis with $H_z\ne0$ at that finite list. Hence total Betti number is $O(p^3)$ by Morse attachment for this exhaustion. At infinity use the smooth real closure with directions distinguished up to positive scale only, i.e. the radial compactification. Its boundary is the smooth curve of leading directions on the sphere. This curve has $O(p^2)$ components by applying a generic linear height and Bézout to the sphere, leading equation and their gradient determinant with the height. The leading height has at most $2dp$ zeros on the boundary, all simple. For large positive $T$ the sublevel $-P\le -T$ retracts up to homotopy to the positive region of this leading height on that curve. In a smooth collar with coordinate $r=1/|x|$ the height is $r^{-d}f(r,\theta)$. Simple zeros allow a smooth reparametrization of the compact boundary curve depending on $r$ to fix all zeros. Then $f(r,\theta)=f(0,\theta)$ times a smooth positive factor, so each positive fiber has a single truncated interval for $T$ large. Between any two finite regular levels changes are by the ordinary Morse attachments: on the collar within a bounded level range the angular derivative is bounded away from zero in absolute value since one is near a simple zero. The resulting unit-height flow can hold $r$ fixed there and be patched with the standard interior field, precluding escape on bounded ranges. The ultimate Betti numbers are those of the surface by exhaustion. In particular the signed Morse sum has magnitude $O(p^3+dp)$, giving the asserted maximum bound.

On a pair curve of degrees $p,q$ a generic height of degree $D$ has $pq(D+p+q-3)$ simple stationary points. Indeed its gradient determinant with the two defining gradients has degree $D+p+q-3$, with no root on the infinity list by Euler and the nonzero leading height there. Simplicity again follows by variation of the first derivatives. For the curve height $P$ at most half this count plus $O(pq)$ are real maxima by alternation on circles and intervals, since the number of ends is at most $2pq$. For the additional height $R_0=\delta_{ij} L_{ij}$ in the first family or $R_0=R$ in the second, take $D=m$. This works also for the product because it has simple zeros and one can vary the two-jet arbitrarily off these zeros using $\delta_{ij}$. Its derivative misses the zeros and we may arrange that it and $R_0$ both miss all the stationary points of $P$ on the curve. All zero lists of $R_0$ now have size $mpq$, including $(m-p-q)pq$ triple locations in the first family only.

When counting the derivative of $-R_0^2+lP_0$ for $0<l<\infty$, with $P_0$ the restriction to the curve, use $D=d$ and count complex multiplicity. The preceding determinant count applies if the leading term misses the infinity list, with a possible single pair discarded as before. Indeed when $d=2m$ the exceptional values are ratios of leading values taken at the points at infinity. For $d=2m+1$ no degree loss is possible for $l\ne0$. Similarly in the second family at most one pair needs discarding for the derivative exceptions at triples. For completeness, pairwise distinctness of the potentially exceptional ratios follows by varying $P$ independently at any two points at infinity and its first derivatives independently at any two affine points. The same holds across the two lists because the top form and the lower linear terms can be chosen separately. At one triple the three curve tangents are independent. These arguments for genericity can first be made for complex coefficients since real coefficient space is Zariski dense. The exceptional triple conditions on $S$ in the squared arrangement case also hold by independent values at two points: the degree-eight discriminant for nonzero complex $\lambda$ has a proper finite exceptional set in $h$ by the same rational-function argument. In the first-order case the quintic's nonzero discriminant exceptions for distinct triples can similarly be made disjoint by varying the two constant values of $R$.

### Counting bounded chambers

Write $T$ for the total number of complex triple locations and $T_{\mathbb R}$ for the real number. The complement of the real affine arrangement has at least
$$
                 T_{\mathbb R}-O(m^2+mb^2)
$$
bounded components. Indeed the compactly supported Euler characteristic of its union of surfaces is at least $T_{\mathbb R}-O(\sum_i p_i^3)$ by inclusion-exclusion. Each individual contribution is controlled by the surface Betti bound and duality, and each subtracted pair curve contributes a nonnegative amount after subtraction since each component is a circle or an open line. Compactify the union by adjoining infinity in the three-sphere. Its ordinary Euler characteristic is the previous number plus one, and its number of components is $O(1+\sum p_i^3)$. These sets are compact semialgebraic, so ordinary Alexander duality applies by triangulability. Thus the number of complementary regions is at least the stated Euler lower bound up to the component error, by estimating the second Betti number from below. Only $O(m^2)$ regions are unbounded. Indeed they all meet a sufficiently large generic sphere, where the individual smooth curves have $O(p_i^2)$ components by the same linear height estimate and there are at most $2\sum_{i<j}p_i p_j$ crossings. Cutting the sphere along the curves proves the bound.

Each bounded chamber supplies a nonmaximum of the final polynomial after generic perturbation because $-L^2$ has a strict boundary gap for an interior minimum on the chamber closure. This uses no log concavity of $L$. One may choose compact subsets in the chambers with the same gaps to avoid all the neighborhoods tending to the arrangement.

### Final estimates

Use the local plane proofs in smooth charts near each indicated point. The only required property of the plane equations was that they serve as independent local coordinates. For the triple transfer along a pair curve, the third surface coordinate still parametrizes the curve near the triple. All counts are therefore the same with line degrees and numbers of triple locations replaced by the curve counts above. In particular, the discarded pair costs $O(mb^2)$ roots at worst. Nonreal neighborhoods cannot supply real maxima. In applying the local triple estimates one takes complex coordinates at nonreal points and uses only the total number there.

Here is the leading arithmetic, suppressing $O(m^2 b)$ throughout. We have $\sum_{i<j}p_i p_j=m^2/2$ and $T=m^3/6$ up to this error. The smooth pieces account for $4m^3$ points of which at least $2m^3$ are nonmaxima, i.e. complex or real points incapable of supplying a maximum. In the first family with $\tau/\epsilon^5$ bounded, the pair arguments count $5mpq$ points per pair up to $O(pq(p+q))$ errors from the exact curve formulas. At most $mpq$ can supply maxima, since each maximum on the pair curve supplies at most one and only those locations can do so. The nonmaxima from pairs thus number at least $2m^3$ overall. The triples give $8T-2T_{\mathbb R}$ nonmaxima and the chambers give at least $T_{\mathbb R}$ more. Thus there are at least
$$
 4m^3+8T-T_{\mathbb R}\ge 4m^3+7T
$$
nonmaxima to leading order, proving the $17/48$ bound.

For the unbounded-ratio first family and for the second family the pair count instead reaches $6mpq$ to leading order, still with at most $mpq$ maxima per pair. This gives at least $5m^3/2$ nonmaxima from pairs. The five points per triple give at least $5T-T_{\mathbb R}$ nonmaxima, increased to $5T$ for the unbounded-ratio first family. Together with the chamber estimates this gives at least $9m^3/2+5T$ nonmaxima, increased by $T_{\mathbb R}$ in the latter case. This proves the stated bounds by subtracting from $(d-1)^3=8m^3+O(m^2)$. These are construction-specific barriers, not a universal upper bound on ternary maxima.
