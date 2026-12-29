# [1983-5](../../../catalog/1983/1983-5.json) · Repeated quadrics and one plane

**29 December 2026. Candidate proof.** For $d=4k+2$, $m=2k+1$, obtain
$$
 m\frac{(d-1)^2+1}{2}+m\binom m2+2\binom m3+2k
$$
strict maxima with all $(d-1)^3$ critical points real Morse. Together with [13-quadrics](13-quadrics.md) the improvement over the plane arrangement for even $d$ is $2\lfloor d/4\rfloor$. Degree two is immediate and $k=1$ is [13-flag](13-flag.md). Below $k\ge2$. This argument uses the local smoothing and counts in [13-quadrics](13-quadrics.md), specifying all changes for the extra plane.

## Data and height

Write
$$
 H=z^2-x^2-y^2-1,\qquad a=2/5,\quad b=7/10,\quad D=201/200,\quad E=53/50,
$$
$$
 f=(az-M)^2-y^2-\kappa,\qquad g=(y+2M)(z-Dy),\qquad w=y-bM .
$$
The choices are made for large $M$ then small positive $\kappa$. Use $C=\{H=f=0\}$, $C_0=\{H=w=0\}$. We need a degree-$d$ height $G$ and the following data away from further intersections.

* On $H=0$, retain $2(d^2-d+1)$ Morse points of $G$, including $d^2-d+2$ maxima. On $w=0$, retain $(d-1)^2$ Morse points including $((d-1)^2+1)/2$ maxima.
* On $C$, retain $4d+4$ Morse points of $G$ including $2d+4$ maxima, and eight simple zeroes of $g$.
* On $C_0$, retain $2d$ Morse points of $G$ including $d+1$ maxima. At these write $dG=\alpha\,dw+\beta\,dH$. Require $f>0$ and $\operatorname{sign}(\alpha\beta)=-\operatorname{sign}(t)$, where $t=(z+x)/(bM)$.
* On $C\cap C_0$ require four transverse points with $t>0$, $g>0$ and $p_f p_w>0$, where $p_f,p_w$ are the two derivatives of $G$ in coordinates $f,w$ on $H=0$.

Here is the choice of $G$. Apply [13-sextic](13-sextic.md) with the same plane and angular construction in degree $d$, positive normalization of the top after the last angular step, and plane coordinates $(A,B)=((z+x)/y,(z-x)/y)$. In that construction replace the center $(2,2)$ by $(E,E)$ and the three lines by $d/2$ lines through the new center with distinct negative slopes sufficiently close to $-1$. On $AB=1$ these lines give $d$ distinct positive centers in two small clusters around the two roots of $(t+1/t)/2=E$. On the plane, choose the negative top as in that proof by positive quadratic factors approaching these linear squares, then the small rescaled lower terms of the optimal plane example. The top $G_d$ in space can thus be made arbitrarily close to $-(z-Ey)^d$ by the normalization of the line factors. For the hyperboloid construction all the centers lie in one gap between successive roots of the preceding binary form after its allowed projective motion.

The plane and $H$ counts now follow as there. For $C_0$ the limiting height after division by $(bM)^d$ gives $d$ positive-branch peaks, $d-1$ intervening troughs and one negative-branch peak by the same Laurent argument. At every selected point on the positive branch $z/(bM)$ is at most $E+o(1)$ as the clusters shrink, and on the negative branch it tends to $-1$ at the peak by simplicity for the limit $-(z/y-E)^d$ there. More explicitly the positive peaks can first be localized in disjoint neighborhoods of the centers, with all intervening troughs between these neighborhoods. Thus $f>0$ since $E<(1-b)/(ab)=15/14$. The sign of $\alpha\beta$ follows by radial and centered plane homogeneity exactly as in [13-sextic](13-sextic.md), since $2-E(t+1/t)$ is negative for positive $t$ and positive for negative $t$. All these comparisons are made first at the centered homogeneous plane model with positive definite factors and then with sufficiently small lower terms.

For $C$, use the two planes $az-M=\pm y$ first. Their denominators $a(t^2+1)/2\pm t$ in the cone chart have no roots in the positive interval containing both clusters, as $E<1/a$. Thus the same peak and derivative count of [13-quadrics](13-quadrics.md) holds. The derivatives at the two crossings in the coordinates $az-M\pm y$ have the same nonzero sign since for the limiting top $|P_y|/|P_z+(z/x)P_x|=E<1/a$ there. Smoothing to $\kappa>0$ gives the stated curve count.

At $C\cap C_0$, $z/M\to(1\pm b)/a$, both strictly greater than $bE$, with either sign of $x$. This gives four transverse points with $t>0$ and $g>0$. View $G$ on $H=0$ in local coordinates $z,y$. At $\kappa=0$ and $az-M=e y$, $e=\pm1$, one has
$$
 p_f=G_z/(2ae y),\qquad p_w=G_y+G_z/(ae).
$$
For the limiting top $G_y/G_z=-E$, so the product is strictly positive. This persists for the chosen top and large $M$, then small $\kappa$. As in [13-quadrics](13-quadrics.md) make a tiny generic linear perturbation of $G$ to avoid incidental coincidences of the selected critical points with further strata or with zeroes of $g$ on $C$, and to give nonzero tangential derivative along $C$ at these zeroes. At the four mixed points the tangential derivatives on both curves are already nonzero.

## Two weighted counts for the extra plane

We check that $w f^k$ on $H=0$ has ten Morse points with nonzero value, and $w g^k$ on $C$ has sixteen with nonzero value. Only local neighborhoods are required.

On $H=0$, $x\ne0$, use $z,y$. Criticality forces $z=M/a$ and
$$
 (2k+1)y^2-2kbM y+\kappa=0.
$$
Both roots give nonzero values and simple critical points at each sign of $x$, by the nonzero $zz$ entry and simple roots in $y$. At $x=0$ use $x,y$ and $z=\pm\sqrt{1+x^2+y^2}$. The transverse $xx$ entry is nonzero wherever $z\ne M/a$ and $wf\ne0$, by differentiation with respect to $z$. In $y$ solve $f+kw f'=0$ for $f$ restricted to $x=0$. On bounded $y$ divide by $M^2$ to get in the smooth limit
$$
 1+2kab\,y/z=0.
$$
This gives two simple roots since $2kab>1$. For $y=M u$, $u\ne0$, use each asymptote $z/M\to e u$, $e=\pm1$. The limit after the same division is
$$
 F_e(u)+k(u-b)F_e'(u),\qquad F_e(u)=(ae u-1)^2-u^2 .
$$
This quadratic has two simple real roots by Rolle between the three distinct roots of $(u-b)F_e^k$. None is zero since $2kab>1$, and none has $e u=1/a$ since substituting there gives $-u^2-2k(u-b)u<0$. These are four more Morse points of nonzero value, for ten in total.

For $C$ at $\kappa=0$ take $az-M=e y$, $u=y/M$, $e=\pm1$. Then $z/M=(1+e u)/a$. The weighted function up to a nonzero constant is
$$
 (u-b)[(u+2)(u-B_e)]^k,\qquad B_e=-1/(e-aD).
$$
The two roots $-2,B_e$ give four simple zeroes of $g$ on each conic after taking both signs of $x$. Indeed the excluded closed interval in the limit where $(1+e u)^2/a^2-u^2\le0$ has endpoints $-5/3,-5/7$ for $e=1$ and $5/7,5/3$ for $e=-1$. We have $-2<B_+<-5/3$ and $b<B_-<5/7$.

Away from the roots the derivative numerator is
$$
 D_e(u)=(u+2)(u-B_e)+k(u-b)(2u+2-B_e).
$$
For $e=1$ it has roots in $(-2,B_+)$ and $(0,b)$, and for $e=-1$ in $(-2,0)$ and $(b,B_-)$. This follows by interlacing and $D_+(0)<0$, $D_-(0)<0$ for $k\ge2$. The roots are simple and in the allowed region, giving four stationary points on each conic. The endpoints at $x=0$ supply two more per conic since there $u$ has a simple turning point and the derivative in $u$ is nonzero. At the two crossings $x\ne0$, $y=0,z=M/a$, the two derivatives of $\log|wg^k|$ in coordinates $az-M\pm y$ have the same nonzero sign by
$$
 |k/2-kaD-1/b|<k .
$$
Consequently the same hyperbola smoothing supplies four additional stationary points and all sixteen are real Morse of nonzero value. The eight zeroes of $g$ remain simple, off the plane $w=0$.

## Mixed pairs and triples

Use $\ell_i,L_I,Q,F$ of [13-quadrics](13-quadrics.md) for indices $1,\dots,k$, adding index $0$ with $\ell_0=w$ throughout the products and smoothing sums. In particular $\deg Q\le2k+1$. The coefficients $\Delta_{ij}$ with positive indices are unchanged. Choose a linear $W$ whose restriction to $C_0$ is
$$
 -\nu(t-r_1)(t-r_2)/t ,
$$
possible since $1/t$ is a constant times $z-x$ there. Here $0<r_1<r_2$ are smaller than every positive selected abscissa on $C_0$, including the four zeroes of $f$, and $\nu>0$ will be small. Set
$$
 \Delta_{0i}=s^{-4}(f+2s\lambda_i g+3s^2\lambda_i^2)W .
$$
Its degree is at most three as required. On the pair $\ell_i=w=0$ the $2d$ selected height points of $C_0$ persist. At them $\operatorname{sign}(\Delta_{0i})=-\operatorname{sign}(t)$ matches the sign of the product of the two normal height derivatives. Thus the pair argument gives $4d$ points with $d+1$ maxima after smoothing. The six simple zeroes of $\Delta_{0i}$ on the perturbed pair, near the two zeroes of $W$ and four of $f$, give six additional saddles. For the first two choose the $r_i$ away from restricted critical points. The four others separate from triple positions because on the pair another factor is
$$
 \ell_j=-s(\lambda_j-\lambda_i)
 [f+s(\lambda_i+\lambda_j)g+s^2(\lambda_i^2+\lambda_i\lambda_j+\lambda_j^2)] .
$$
At the limiting four positions $g\ne0$ and the derivatives of $f$ along $C_0$ are nonzero, so distinct coefficients of $s g$ give distinct simple roots at small $s$. The original positive-index pair and triple constructions are unchanged because they are localized away from the new plane.

Each triple $0,i,j$ has four transverse locations near $C\cap C_0$, where the other factors are nonzero. Use coordinates $\ell_i,\ell_j,w$ and call the corresponding derivatives $G_i,G_j,G_0$. At each such location,
$$
 G_i\sim-p_f/[s(\lambda_i-\lambda_j)],\quad
 G_j\sim-G_i,\quad G_0\to p_w.
$$
Indeed one inverts the two equations for $H,f$ at fixed $w$ in coordinates $H,f,w$ with $g$ a smooth function of them. Write $B_*=|p_f g|/s^2$ using limiting values. Then
$$
 \frac{\Delta_{ij}G_i G_j}{B_*^2}\to1,\qquad
 \frac{\Delta_{0i}G_iG_0}{B_*^2},\
 \frac{\Delta_{0j}G_jG_0}{B_*^2}\to A=-\frac{W p_w}{p_f g}>0.
$$
Indeed on the triple $f=-s(\lambda_i+\lambda_j)g+O(s^2)$ and $W<0$. Choose $\nu$ so small that $0<A<1$ at each location. Scale the coordinates by $X=G_i\ell_i/(\epsilon B_*)$, $Y=G_j\ell_j/(\epsilon B_*)$, $Z=G_0w/(\epsilon B_*)$ as in the original triples. Prescribe $\Delta_{0ij}=-c B_*^3/(G_iG_jG_0)$ at each of the four locations, by a polynomial of degree at most three using products of three separating linear factors. Degree five would be allowed. The resulting local model with height $X+Y+Z$ is
$$
 q=XYZ-A(X+Y)-Z+c
$$
with $c$ slightly below $2A$, chosen separately per location.

On $q=0$ constrained criticality requires equal partials. With $Z=0$ this gives $XY=1-A$, $X+Y=c/A$, two distinct real solutions for $c$ close enough to $2A$. Their common partial is $-A$, and on the tangent plane $dZ=-dX-dY$ the second variation is a nonzero multiple of $(dX+dY)(Y\,dX+X\,dY)$, hence indefinite. With $X=Y=r$ one gets $Z=r+(A-1)/r$ and
$$
 (r-1)^2((r+1)^2-A)+(c-2A)r=0 .
$$
For $c$ just below $2A$ this gives two simple roots near 1 on opposite sides and one near each of $-1\pm\sqrt A$. Their common partial is $r^2-1\ne0$. The restricted height Hessian in tangent directions $(1,-1,0),(1,1,-2)$ is diagonal with entries $2Z/(r^2-1)$ and $2(4r-Z)/(r^2-1)$. Thus the root just below 1 and the one near $-1-\sqrt A$ give maxima, the root above 1 a minimum and the remaining one a saddle. The two ordinary stationary points of $q$ itself are $(1,1,A)$ and $(-1,-1,-A)$ with nonzero values and nonsingular indefinite Hessian. This gives the usual six constrained points and two off the surface per location.

## Off-surface and final counts

Near the pair $0,i$, the reduced function for $Q$ after the two normal equations, divided by $-\epsilon^2$, tends to $\Delta_{0i}L_{0i}$. It has $2m$ simple stationary points of nonzero value on the pair. Indeed the conic is close to $C_0$ and has a Laurent parameter close to $t$ on compact subarcs, by affine reduction of the nonsingular hyperbola to standard form. This polynomial of degree at most $m$ restricts to Laurent degree at most $m$. All $2m$ roots are distinct positive by the root separation above. Its derivative has $2m-1$ simple roots between them and one on the negative branch by equal-sign divergence at both ends there, exhausting the degree bound.

Near a pair $i,j>0$, the reduced function now has the extra factor $w$. Up to a constant it is $w P_{k,s}(g)$ with $P_{k,s}$ monic having $k$ distinct real roots $O(s)$ as in [13-quadrics](13-quadrics.md). It gives $8(k-1)$ stationary points near the simple zeroes of $g$ as before, since in the scaled variable $g/s$ the polynomial divided by $s^k$ is independent of $s$ and $w$ tends to a nonzero constant. Away from those zeroes it gives the sixteen Morse points of $w g^k$ on $C$. These all have nonzero values.

For points already Morse for $L$ with all factors nonzero use the four scales of [13-quadrics](13-quadrics.md). At the first scale the limiting function is now $w H^k$. At $x=z=0$ its critical equation away from $H=0$ is
$$
 (2k+1)y^2-2kbM y+1=0,
$$
giving two Morse points with nonzero values and indefinite Hessian. The second scale has $wf^k$ as the surface factor and contributes $10(k-1)$ points. The third has $wg^k$ as the curve factor and contributes $16\binom{k-1}2$. The last scale at $g=0$ simply has a nonzero constant multiplier and contributes $8\binom{k-1}3$.

Thus the off-surface count is
$$
 2+10(k-1)+16\binom{k-1}2+8\binom{k-1}3+
 [8(k-1)+16]\binom k2+2mk+16\binom k3+8\binom k2=(m-1)^3.
$$
The regular surface count is
$$
 2k(d^2-d+1)+(d-1)^2+(8d+24)\binom k2
 +48\binom k3+k(4d+6)+24\binom k2
 =(d-1)^3-(m-1)^3 .
$$
The maxima counted are
$$
 k(d^2-d+2)+\frac{(d-1)^2+1}2+(2d+4)\binom k2+
 16\binom k3+k(d+1)+8\binom k2 ,
$$
which simplifies to the claimed formula. The same local persistence, disjointness by scales, final normal elimination for $F=-Q^2+\tau G$, and generic leading perturbation as in [13-quadrics](13-quadrics.md) give full reality. The upper estimate remains the [component bound](15-higher.md).
