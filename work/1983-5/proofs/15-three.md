# [1983-5](../../../catalog/1983/1983-5.json) · Three variables with full reality in even degree

**29 December 2026. Candidate proof.** In degree $d=2m\ge4$ there are polynomials with all $(d-1)^3$ critical points finite real and Morse, having at least
$$
 m\binom{d-1}{2}+m\binom m2+2\binom m3
 =\frac{17}{48}d^3+O(d^2)
$$
strict local maxima. There are also $\binom{m-1}{3}$ minima, so the total extrema count has leading coefficient $3/8$. No optimality is asserted. For comparison [Yomdin, *Smooth rigidity and Remez inequalities via topology of level sets*, p. 452](https://journalofsingularities.org/volume25/yomdin.pdf#page=10) mentions examples with $13/36$ for the combined count, via [Bihan's surface component bound](https://ems.press/journals/cmh/articles/389). [Itenberg and Shustin, §4](https://www.academia.edu/57429509/Critical_Points_of_Real_Polynomials_and_Topology_of_Real_Algebraic_T_Surfaces) study the combined count in a special class of T-polynomials. This comparison is not a priority claim.

We construct
$$
 f(x,y,z)=-Q(x,y,z)^2+\tau P(x,y),\qquad \deg Q=m,\quad\deg P=d,
$$
first smoothing a union of planes to define $Q$, then taking $\tau>0$ sufficiently small. Two kinds of Morse points persist. An ordinary Morse point of $Q$ with nonzero value is a Morse point of $-Q^2$. At a regular point of $Q=0$ where the restriction of $P$ is Morse critical, one gets a critical point of $f$ with the same index plus one. Indeed use $Q$ itself as a normal coordinate, solve the normal equation by the implicit function theorem and divide the reduced function by $\tau$. It tends smoothly to the restriction. The normal second derivative is negative. We only need these statements for finitely many local neighborhoods.

## Planes in nearly the same direction

Take $P$ from the [fully split plane construction](15-split.md), degree $d$, with $(d-1)^2$ real Morse points, $\binom{d-1}{2}$ maxima and no minima. Choose axes with degree-$d$ coefficient of $x^d$ nonzero. For large $c$ the polynomial $P(x,c)$ has $d-1$ distinct real critical points. Indeed $c^{-d}P(cu,c)$ tends to the completely split leading form evaluated at $(u,1)$, with $d$ distinct real roots. Choose $c$ so the line misses all critical points of $P$, hence $P_y$ is nonzero at all these restricted points. Since the leading coefficient of $x^d$ can be made negative by the choice of axes, we require this too. Then $P(x,c)$ has $m$ maxima. Choose $x_0$ away from the restricted critical points, putting $p=P_x(x_0,c)\ne0$.

Choose distinct positive numbers $\lambda_i$, $1\le i\le m$, and a small fixed $t>0$. Set
$$
 \ell_i=z-t\lambda_i(y-c)-t^2\lambda_i^2(x-x_0)-t^3\lambda_i^3.
$$
These are planes in affine general position by the Vandermonde determinant. Each pair intersects in a graph over $x$, with
$$
 y-c=-t(\lambda_i+\lambda_j)(x-x_0)-t^2(\lambda_i^2+\lambda_i\lambda_j+\lambda_j^2).
$$
Each triple meets at $x=x_0-t(\lambda_i+\lambda_j+\lambda_k)$ and $y\to c$ as $t\to0$. Thus none of the selected plane critical points is on a pair line. The line restrictions still have $d-1$ real Morse points, $m$ maxima, and these points avoid the triples.

Write $L_I=\prod_{h\notin I}\ell_h$ and $L=L_\varnothing$. The smoothing is
$$
 Q=L-\epsilon^2\sum_{i<j}\delta_{ij}(x)L_{ij}
     -\epsilon^3\sum_{i<j<k}\delta_{ijk}L_{ijk},
$$
where
$$
 s_{ij}=(x_0-x)/t-\lambda_i-\lambda_j,\qquad
 \delta_{ij}=-(\lambda_i-\lambda_j)^2(s_{ij}-\lambda_i)(s_{ij}-\lambda_j).
$$
The real constants $\delta_{ijk}$ will be chosen below, independently. All terms have degree at most $m$. At the chosen restricted critical points on each pair line $\delta_{ij}<0$, since $x$ stays away from $x_0$. At the triple with index $k$, $s_{ij}=\lambda_k$.

## The regular surface points

Away from intersections, $Q=0$ is locally a small smooth deformation of a single plane, so we retain all $m(d-1)^2$ restricted critical points and $m\binom{d-1}{2}$ maxima.

On an $ij$ line away from triples use coordinates $x,\ell_i,\ell_j$ and scale $(\ell_i,\ell_j)=\epsilon(u,v)$. Dividing $Q$ by $\epsilon^2 L_{ij}$ gives $uv-\delta_{ij}(x)+O(\epsilon)$ smoothly. Near each chosen critical point the restriction of $P$ to this surface, expressed in $x,u$, is
$$
 P_{\rm line}(x)+\epsilon\big(g_i(x)u+g_j(x)\delta_{ij}(x)/u\big)+O(\epsilon^2),
$$
where $g_i,g_j$ are the partial derivatives of $P$ in $\ell_i,\ell_j$ at fixed $x$ along the line. They are nonzero and opposite at the chosen point because $P$ is independent of $z$ and $P_y\ne0$. The first variation in $u$ has exactly two real Morse critical points, one maximum and one minimum, since $g_i g_j\delta_{ij}>0$. The two equations for criticality, dividing the $u$ equation by $\epsilon$, have invertible limiting derivative by triangularity. The signs in the two coordinate directions persist by the Schur complement. This supplies $2\binom m2(d-1)$ points including $m\binom m2$ maxima.

Each of the other two points on the line where $\delta_{ij}=0$ supplies an additional saddle. These roots are simple, avoid triples and tend to $x_0$ as $t\to0$, so $P_{\rm line}'$ does not vanish there. In the coordinates $(x,u,v)=(x,\ell_i,\ell_j)$ write
$$
 Q/L_{ij}=uv-\epsilon^2 C(x,u,v,\epsilon),\qquad C(x,0,0,0)=\delta_{ij}(x).
$$
The smooth equation $C(x,0,0,\epsilon)=0$ gives a shifted root $x_*(\epsilon)$ by the implicit function theorem. Set $x=x_*(\epsilon)+\epsilon^2 X$, $u=\epsilon^2 U$, $v=\epsilon^2 V$. Divide the equation by $\epsilon^4$. In the smooth limit one obtains $UV=C_x X+C_u U+C_v V$ with $C_x\ne0$ at the original root. Thus the limiting surface is a graph over $U,V$. Subtracting the value at the shifted center and dividing by $\epsilon^2$, the restricted height tends to a quadratic with cross coefficient $P_{\rm line}'/C_x\ne0$, no square terms and possible affine terms. Its unique saddle persists. This contributes $2\binom m2$ points.

At a triple let $g_i$ be the partial derivative of $P$ in coordinate $\ell_i$ keeping $\ell_j,\ell_k$ fixed, evaluated at the intersection. With $D_i=(\lambda_i-\lambda_j)(\lambda_i-\lambda_k)$ one has
$$
 g_i=\frac{-P_x/t^2+(\lambda_j+\lambda_k)P_y/t}{D_i},
$$
by interpolation of the quadratic differential $d\ell(\lambda)$. With $G=|p|/t^2$, all $g_i$ are nonzero and $\delta_{ij}g_i g_j/G^2\to1$ as $t\to0$, by cancellation of the factors in $D_iD_j$. Set
$$
 \delta_{ijk}=-G^3/(g_i g_j g_k).
$$
Use coordinates $(X,Y,Z)=(g_i\ell_i,g_j\ell_j,g_k\ell_k)/(\epsilon G)$. After division by $\epsilon^3 L_{ijk}G^3/(g_i g_j g_k)$ the equation of $Q=0$ tends for fixed $t$, as $\epsilon\to0$, to one with cubic term $XYZ$, constant $1$, and three linear coefficients tending to $-1$ as $t\to0$. All neglected terms vanish smoothly on fixed compact sets. The rescaled height $(P-P_{\rm triple})/(\epsilon G)$ tends to $X+Y+Z$. Thus the local model, first choosing $t$ small and then $\epsilon$ sufficiently small, is
$$
 H=XYZ-X-Y-Z+1=0,\qquad h=X+Y+Z.
$$
All six required points are regular for $H=0$. The three permutations of $(1,0,0)$ are saddles since on the plane $dX+dY+dZ=0$ the restricted second variation at the displayed point is $2\,dY\,dZ$. The remaining three are $(r,r,r)$ with $r^3-3r+1=0$, one each in $(-2,-1),(0,1),(1,2)$. The constrained Hessian of $h$ on the same tangent plane is $r/(r^2-1)$ times the Euclidean metric, so exactly the first two are maxima. All persist by nondegeneracy, giving $6\binom m3$ points including $2\binom m3$ maxima. This argument only uses local regularity.

## Critical points off the surface

* The arrangement has $\binom{m-1}{3}$ bounded chambers, by the usual hyperplane region recurrence. In each, $|L|$ attains an interior maximum. Its logarithm has negative-definite Hessian $-\sum_i d\ell_i^2/\ell_i^2$ there because the normals span. These give minima of $-Q^2$ after perturbation. For $m\le3$ the count is zero.
* Away from triples the two normal derivatives of $L$ on the $ij$ line have invertible normal linearization, the off-diagonal Hessian entries being $L_{ij}$. Solve the two corresponding equations for $Q$ to obtain $\ell_i,\ell_j=O(\epsilon^2)$. The reduced function divided by $-\epsilon^2$ tends smoothly to $\delta_{ij}\,L_{ij}$ on the line. This is a degree-$m$ polynomial in $x$ with $m$ distinct real roots, the $m-2$ triples and the two extra simple roots $s_{ij}=\lambda_i,\lambda_j$. Hence its derivative has $m-1$ simple real roots off the zeros. Each yields a critical point of $Q$ with nonzero value and indefinite Hessian. There are $\binom m2(m-1)$ such points.
* At each triple the rescaling used above for the equation also gives the same limiting cubic for the function $Q$ if the divisor uses the **constant** triple value of $L_{ijk}$. The two points $(1,1,1)$ and $(-1,-1,-1)$ are critical with nonsingular indefinite Hessian and nonzero value. They yield $2\binom m3$ further points.

Thus $Q$ contributes $\binom{m-1}{3}+\binom m2(m-1)+2\binom m3=(m-1)^3$ real critical points off the surface. Finally the total for $f$ is
$$
 (m-1)^3 +m(d-1)^2+2\binom m2 d+6\binom m3=(d-1)^3.
$$
Different strata give disjoint neighborhoods by first fixing $t$, then $\epsilon$, then $\tau$, and by the indicated rescalings within each stratum. If desired make a final arbitrarily small generic degree-$d$ perturbation preserving all these Morse points, so the leading form has smooth projective zero locus and Bézout excludes any others. The construction works with rational coefficients by openness.

Taking products of counts by adding independent even-degree planar examples supplies, in odd dimension $n\ge3$, leading coefficient $(17/48)2^{-(n-3)/2}$ with full reality. For odd degree, using degree $d-1$ and adding a tiny term of degree $d$ preserves the maximum count asymptotically but does not in itself guarantee full reality.

## Addendum. Full reality also in odd degree

**Candidate proof, same date.** For $d=2m+1\ge5$ we can achieve all $(d-1)^3$ points real Morse and at least
$$
 m\binom{d-1}2+m\binom m2+2\binom m3
$$
maxima, with the same leading coefficient $17/48$ as above. The construction requires two additional scales.

Choose the fully split polynomial $P$ of the new degree $d$. Choose axes so $P_d(1,0)\ne0$, where $P_d$ denotes its homogeneous degree-$d$ part. Add a constant so $P$ does not vanish at any critical point. In the line restriction $P(x,c)$ there are now exactly $m$ maxima by parity. Require the numbers $\lambda_i+\lambda_j$ for $i<j$ pairwise distinct, for instance take the $\lambda_i$ to be powers of two. All steps through construction of $Q$ and restriction of $P$ apply with no other changes. For $F=-Q^2+\tau P$ they account for
$$
 S=(m-1)^3+m(d-1)^2+2d\binom m2+6\binom m3
$$
real Morse points as $\tau\to0^+$, leaving
$$
 (d-1)^3-S=(m-1)(3m-1)+(d-1)^2.
$$

### First outer scale

Multiplying $F(x/\tau,y/\tau,z/\tau)$ by $\tau^{2m}$ gives the limit $-q^2+P_d$ where $q=Q_m$ is monic in $z$. For fixed $(x,y)\ne(0,0)$ at $\epsilon=0$ the $m$ roots in $z$ of $q$ are
$$
 a_i=t\lambda_i y+t^2\lambda_i^2x.
$$
Only a single pair can coincide at any one projective direction. Hence $q_z$ has $m-1$ distinct real roots at every direction by Rolle, even at a double root of $q$. This persists uniformly for small $\epsilon$ by compactness on the unit circle. One may order these sheets over any interval of directions with continuous chosen unit representatives. They need not return in the same order on traversing the entire projective circle.

Each coincidence of $a_i,a_j$ gives two real zeros of the critical value of $q$ on the associated sheet for sufficiently small positive $\epsilon$. In fact in the chart $x=1$, write $b=y+t(\lambda_i+\lambda_j)$ centered on the coincidence and $w=z-(a_i+a_j)/2$. Divide by the product of the remaining distinct linear factors in $q$ at $\epsilon=0$, nonzero nearby. The equation for $q$ after this division has the form
$$
 w^2-\tfrac14 t^2(\lambda_i-\lambda_j)^2 b^2+
 \epsilon^2(\lambda_i-\lambda_j)^2/t^2+
 O(\epsilon^2(|w|+|b|)).
$$
Here the positive constant term at order $\epsilon^2$ is exactly minus the leading coefficient of $\delta_{ij}$, and the triple terms have degree below $m$. On putting $(w,b)=\epsilon(W,B)$ and dividing by $\epsilon^2$, the limiting equation together with its $W$ derivative has two transverse real solutions, since $W=0$ and $B=\pm 2/t^2$. Vanishing of the original $q,q_z$ is equivalent to vanishing of this divided expression and its vertical derivative. This gives the two zeros, and there are no others by Bézout or the degree $m(m-1)$ of the discriminant of $q$ in $z$. They are distinct directions, each a simple critical-value zero.

The zero directions of $q$ on the polar sheets are thus all in one small interval $I$ free of the roots of $P_d$. Indeed choose $I$ near $[1:0]$ first, then $t$ so all $-t(\lambda_i+\lambda_j)$ lie inside, and only then $\epsilon$ small. Every sheet over $I$ has at least one zero. With $x=1$ the order of the lines $a_i$ at the two endpoints is reversed. For each rank $j$ some exchange must therefore occur between the lines occupying ranks $j$ and $j+1$ (the sets of the first $j$ indices differ). This double root is precisely at the $j$th critical point of the unperturbed monic polynomial, and gives two zeros on the continued sheet.

For a chosen unit representative $v=(x,y)$ of a direction write $z_j(v)$ for a root of $q_z$ and $q_j(v)=q(v,z_j(v))$. Eliminate first the vertical coordinate in $(x,y,z)=r(v,w)$ and then the signed radius $r$, away from $q_jP_d=0$. The equation in $w$ is solved by $z_j(v)$ with nonzero second derivative of the restricted objective, since $q_j q_{zz}\ne0$. The radial equation has simple nonzero solution
$$
 r=\frac{(d-1)q_j(v)^2}{dP_d(v)}
$$
and the reduced value is a positive constant times
$$
 -\frac{q_j(v)^{2d}}{P_d(v)^{d-1}}.
$$
On a sheet with $r_j$ zeros in $I$, each of the $r_j-1$ successive inner gaps forces a negative minimum. On the complementary arc, between the $d$ ordered poles of $P_d$, every sheet has $d-1$ negative maxima by divergence at each endpoint. Counting these separately on the two arcs avoids any monodromy assumption. Thus at least
$$
 m(m-1)-(m-1)+(d-1)(m-1)=(m-1)(3m-1)
$$
critical points occur at this scale. For persistence, choose disjoint compact subintervals with strict value comparisons to the endpoints in each forced gap. The two eliminated equations have invertible derivative on the critical graph over each such subinterval. They continue under all sufficiently small smooth perturbations by the implicit function theorem and compactness. The strict value comparisons still give a stationary point in each. This argument does not require guessing simplicity of the angular extrema.

### Second outer scale

Fix $t,\epsilon,\tau$ successively small as above. In $F$ replace only $P_d(x,y)$ by $P^{\rm hom}(x,y,\eta z)$, with $P^{\rm hom}$ the ordinary degree-$d$ homogenization of $P$. This tends to $P_d$ on compact sets as $\eta\to0^+$, so the previously counted points persist in the stated sense. In coordinates
$$
 z=\eta^{-d}r,\qquad x=\eta z u,\qquad y=\eta z v
$$
multiply by $\eta^{d(d-1)}$. The smooth limit is
$$
 -r^{d-1}+\tau r^d P(u,v).
$$
Indeed $q(0,0,1)=1$ and all retained terms of degree at most $d-1$ from $P(x,y)$ vanish after this scaling. At each of the $(d-1)^2$ critical points of $P$ the solution $r=(d-1)/(d\tau P)$ is simple and nonzero. The angular block is a nonzero multiple of the Hessian of $P$, and the mixed terms vanish. This accounts for the remaining real Morse points at a radius escaping all earlier scales.

A final generic small perturbation can preserve the finitely many Morse points and all strict comparisons in the first outer scale while making the leading form smooth projectively and all critical points Morse. The total is now $(d-1)^3$, so Bézout excludes any other points. The asserted number of maxima already comes from the near-surface part. This supplies the same leading constant with full reality for odd degrees too, and allows the disjoint-variable sum construction in every odd dimension at both parities.

## Better finite counts in this construction

For even $d=2m$, replace the first factor $\binom{d-1}{2}$ in the maxima formula by $((d-1)^2+1)/2$, gaining $m^2$. Use the optimal even polynomial $P=P_{d-1}+\kappa B$ from the [even steps of the article](../paper.tex), where the preceding polynomial has degree $d-1$ and split leading form, and $B$ is negative definite. Choose a direction $x$ avoiding those split roots, and first fix a large $c$ so the derivative of $P_{d-1}(x,c)$ has $d-2$ simple real roots. For small $\kappa>0$ these persist and the derivative of $P$ on that line has degree $d-1$, so the one remaining root is simple and real as well. A small change of $c$ if necessary avoids all affine critical points of $P$. This supplies $m$ maxima on the line since the degree-$d$ coefficient is negative. All remaining arguments for even degree are unchanged. In particular this gives twelve maxima in degree four.

For odd $d$, full splitting of $P_d$ can be replaced by the following three conditions, besides full reality of the affine critical points: $P_d(1,0)\ne0$, and $P_d(x,1)$ has $d-1$ simple real stationary points all at nonzero values. These suffice for the line argument as before. For the complementary arc in the first outer scale, use $y=1$ and $x$ in a compact interval containing all these stationary points in its interior. At $\epsilon=0$,
$$
 t^{-m}q(x,1,tz)=\prod_i(z-\lambda_i-t\lambda_i^2 x).
$$
The polar values divided by $t^m$ therefore tend smoothly on this interval to nonzero constants as $t\to0$. The angular expression divided by $t^{2md}$ tends to a negative constant times $P_d(x,1)^{1-d}$ in neighborhoods of the $d-1$ stationary points. Thus these points persist simply on each sheet, first for small $t$, then small $\epsilon$. Taking the interval $I$ around $[1:0]$ disjoint from these compact neighborhoods is possible before fixing $t$.

In particular for $d=5$ use the eight-maxima polynomial from the [quintic construction](../paper.tex). In the notation of the article its leading part is $Y^5 B(X/Y)$. Make the substitution $(X,Y)=(-23x/10+y,x)$. Then $B(-23/10)>0$, and $(u+23/10)B'(u)-5B(u)$ has signs $-,+,-,+,-$ at $-18,-16,-1,0,2$, respectively, by rational arithmetic. This gives four distinct simple real stationary points in the chart $y=1$ by $u=-23/10+1/x$. None is a zero of $B$: modulo thirteen the coefficient vector in ascending order of $B$ is $(11,3,0,4,2,5)$, and the unnormalized Euclidean remainders with its derivative are $(7,5,10,10),(11,4,10),(3,2),(8)$. These strict tests survive any sufficiently small perturbation needed in the planar construction. Thus in three variables degree five one gets at least $2\cdot8+2=18$ maxima among $64$ distinct real Morse points.
