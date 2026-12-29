# [1983-5](../../../catalog/1983/1983-5.json) · All radial multiplicities in the angular fan

29 December 2026. Joint strategy with 11. The local wedge selection and its regularity are separate. Here is the sector argument with exact ordinary and polar reality, including horizontal edges, and the leading sign accounting.

## Subdivision and signs

In the plane degree triangle use every primitive nonnegative lattice ray $p$, with $n=n_p=\lfloor d/|p|_1\rfloor$, up to the terminal point $np$. Consecutive primitive vectors have determinant one in positive cyclic order and sum of lengths greater than $d$, by the Farey property or the absence of another lattice point in their closed triangle with zero. At least one ray in each adjacent pair has multiplicity one. Use a strictly angular convex piecewise linear homogeneous height $h$, with a positive bend at every internal primitive ray. Choose it generic among those preserving finitely many specified strict faces. Write $Z^p=x^{p_x}y^{p_y}$. For small $t>0$ put
$$
 F=-1+\sum_p (f_p(t^{h(p)}Z^p)+1).
$$
Use
$$
 f_p(U)=-\prod_{j=1}^{\lfloor n/2\rfloor}
 \frac{(1-U/r_j)^2+\epsilon}{1+\epsilon}
 \;\cdot\;(1-U/r_*)^{n\bmod 2},
 \qquad 0<r_1<\cdots<r_{\lfloor n/2\rfloor}<r_*.
$$
Take $\epsilon>0$ sufficiently small before $t$. All nonconstant coefficients have sign positive at odd multiples and negative at even multiples. The derivative has $n-1$ simple positive roots, by interlacing at $\epsilon=0$ and continuation. The $\lfloor n/2\rfloor$ former double zeros become strictly negative local maxima. A multiplicity-one ray may instead use $f_p=-1-U$ **only** when it is surrounded entirely by the four-triangle motif of 11 described below. Otherwise choose slope positive (taken as one).

The faces at intercept zero are the sectors $O,np,s$ for adjacent $p,s$ with $n_s=1$. Faces at negative intercept use only terminal points. Indeed if the plane $L$ has $L(0)<0$, equality at a nonterminal multiple gives a violation at the terminal point by radial linearity. Every such triangle is unimodular since every lattice point is on the lower surface, and noncollinear terminal triples are generically simplicial there. Similarly, after deleting the origin, faces with positive intercept consist only of primitive first points, are generically triangular and contain no further lattice points, hence are unimodular. For this last assertion all points other than zero remain exposed on the lower surface; the radial line from first to last point lies in the old lower surface. Remaining faces at intercept zero after deletion are the old truncated sectors $p,np,s$ for $n>1$. We can and do exclude every accidental supporting coplanarity by generic choice of ray heights. In particular the consecutive degree-$d$ monomials along the top have strictly convex heights, giving a simply split top by successive binomial balances.

## Ordinary stationary points

On every unimodular triangle off intercept zero after deletion, the stationary equations of the three nonconstant terms have a unique simple real solution in rescaled nonzero coordinates. Indeed no edge is radial, so the barycentrics of zero are all nonzero. They give the ratios of the three term values and an invertible logarithmic Hessian as in [11-signed](11-signed.md). The restored constant does not affect these equations or the Hessian. The critical value stays nonzero, either dominated by the three terms or by the constant.

For an internal ray of multiplicity $n>1$, use an intermediate slope between the two angular sectors, halfway between their supporting gradients. Let $s,s'$ be the neighboring rays, both multiplicity one and of positive coefficient. They have equal positive slack $\nu$ and are the only lowest terms off the ray. Indeed on each side every slack increases from the corresponding adjacent sector by the absolute transverse integer exponent times the slope displacement; the neighbors have transverse exponent of absolute value one. In unimodular coordinates $U=Z^p,V=Z^s$ of the rescaled variables the model is
$$
 f_p(U)+t^\nu(cV+c'U^k/V)+o(t^\nu),\qquad s+s'=kp,\quad c,c'>0.
$$
All errors are smooth on compact subsets off the coordinate axes. Solve the $U$ equation first, and divide the logarithmic $V$ equation by $t^\nu$. At each of the $n-1$ derivative roots two simple real angular solutions result. At each radial maximum the negative choice of $V$ gives negative curvature also in the transverse direction, hence a true negative maximum. The radial test contributes $2(n-1)$ points, exactly the area of its two truncated sectors. An axis ray has only one adjacent sector; its missing area is $d-1$. The missing corner triangle has area one. Thus in normalized area the count is $d^2-2(d-1)-1=(d-1)^2$. In particular the number $W$ of negative maxima satisfies
$$
 W\ge\sum_{p\text{ internal}}\lfloor n_p/2\rfloor .
$$
Physical slopes distinguish all these finite solution groups. Only the rays of multiplicity above one need the positivity of both neighbors, so changing the sign of a primitive point between two multiplicity-one rays does not affect this argument.

## Polar sectors

Project onto $x$. For $p_y,s_y>0$ set $\kappa=s_y/p_y$. In a sector with support $O,np,s$, in unimodular variables $U=Z^p,V=Z^s$, the limiting polynomial is $f_p(U)+cV$ and $c\ne0$. The polar equation after eliminating $V$ is
$$
 g(U)=Uf_p'(U)-\kappa f_p(U)=0.
$$
At $\epsilon=0$ it has a simple zero at each former double root and a zero between every pair of consecutive distinct roots by Rolle applied to $f_p(U)/U^\kappa$. This supplies $n-1$ positive zeros. If $\kappa=n$ this exhausts the degree. If $\kappa>n$, a final positive root lies beyond the last root by the limit zero at infinity. If $\kappa<n$, a negative root exists because $g(0)>0$ and $g(-\infty)<0$. These account for the degree and prove simplicity. They persist for small $\epsilon>0$ and then $f_p(U)$ never vanishes at a root of $g$, so $V$ is nonzero. The sign of the polar numerator $F_{yy}$ is that of $U g'(U)$ since the logarithmic second derivative at the solution is $p_y^2 U g'(U)$. The first-coordinate derivative does not vanish since
$$
 x F_x=\det(p,s) U f_p'(U)/s_y
$$
in the limiting chart. Hence all these solutions persist as regular simple folds.

The positive-numerator roots are precisely the even-numbered positive roots in increasing order, since $g(0)>0$ and the possible negative root has positive derivative. Thus their number is $\lfloor n/2\rfloor$ minus one if $n$ is even and $\kappa\le n$, with no subtraction otherwise. All these roots have $f_p(U)<0$ because for odd $n$ only the extra last positive root can lie beyond $r_*$ and its numerator is negative. For $n\ge2$ we have $c>0$, so $U,V>0$ implies $x>0$. Consequently all the positive numerators are at right folds ($F_x>0$) exactly on the side $\det(p,s)<0$. Multiplicity-one sectors contribute no positive numerators, whatever the allowed slope sign. The sole sector with a horizontal axis is $p=(1,0), s=(d-1,1)$ for $d\ge2$. No polar points are claimed there, costing area $d$.

## Horizontal transitions and residual triangles

For a nonhorizontal residual triangle the usual three-term argument of 11-signed applies. If it contains no even-even vertex the product of the three term signs is positive for unmodified coefficients, so its numerator is negative. If it contains an even-even vertex $q$, this vertex has negative term and the numerator is positive precisely when $q$ is middle in vertical coordinate. In that event both other terms are positive, hence $x,y>0$ by unimodularity. The sign of $F_x$ is positive exactly when the horizontal ray to the right from $q$ enters the triangle, by the first moment of the two positive terms relative to $q$.

A horizontal edge of positive height is a unit segment between terminal points. For sectors this is precisely $\kappa=n$, so $p_y=1$ by the determinant, and the sector count was short by one. Each neighboring residual triangle also loses one. Both sides have a unique nearest off-edge term at vertical distance one. In a sector the term is the $(n-1)$st multiple, possibly the constant. The halfway slope gives the two off-edge terms equal least positive slack by the same integer argument as for radial edges. In rescaled variables divide by $y^j$ for edge height $j$, solve the edge binomial in $x$ and balance the two off-edge terms in the logarithmic $y$ equation after dividing by their common slack power. For the original signs the edge root $x$ is positive for even $j$ and negative for odd $j$. After evaluation at this root the two off-edge coefficients are both positive for even $j$ and both negative for odd $j$. Hence there are two simple real solutions, with opposite $y$. At odd $j$ both numerators are negative since both off-edge exponents in the original polynomial are even. At even $j$ exactly one is positive, and its $F_x$ is positive precisely if the rightward horizontal segment starts at the even-even endpoint. This accounts for both missing areas, also when one neighbor is a sector.

Accordingly the total polar count is $d(d-1)$. For each internal $p$ with terminal point $q=np$ even-even, take the adjacent $s$ on the side $\det(p,s)<0$. The horizontal right ray from $q$ points into that sector if $s_y>q_y$, along the shared edge if equal, and into the residual region if smaller, unless it leaves the domain at its boundary. Thus the possible residual or transition charge at $q$ is at most one and only when the sector subtraction already occurred. For terminal points on the vertical axis allow $O(d)$ total error including that entire sector. Therefore the number of positive-numerator right folds is at most $\sum_{p\text{ internal}}\lfloor n_p/2\rfloor+O(d)$.

## Local saving

Use the selected wedges of 11, oriented so the two residual triangles lie on the right of $q=2p$. In the basis $p,h=s-p$, their other vertices are $s=p+h,r=p+2h,v=p+3h$, with $s_y<r_y<q_y<v_y$ and $s,v$ of even first coordinate. The other two triangles through $r$ are $O,s,r$ and $O,r,v$. Here $r$ has odd first coordinate by unimodularity. Negating just its slope is the effect of $x\mapsto-x$ on each of these four triangles. No horizontal edge occurs there. The only positive numerator, at $q,r,v$, was a right fold and becomes a left fold. All other numerator signs are unchanged, and no other leading polar system sees $r$ except possibly as an off-edge term, which would require a horizontal edge of one of these four faces. Hence each disjoint wedge improves the upper bound by one while preserving $W$. Since total right folds number $d^2/2+O(d)$ by alternation up to the simply split top, the sum of $W$ and the negative-numerator right folds is at least $d^2/2$ plus the number of such wedges, up to $O(d)$.

## Both orientations and longer chains

The baseline is equally valid with left and right interchanged. Replace the tested side by $\det(p,s)>0$, reverse the horizontal ray at each negative even-even vertex, and count positive numerators with $F_x<0$. The number of left folds also differs by $O(d)$ from half the total. A global reflection in $x$ then identifies left gains with right gains.

Here is an extension of [11-wedge](11-wedge.md). For each integer $m\ge3$ take coprime positive integers $P,H$ in the triangle
$$
 \frac{m-1}{2m-1}d<P<d/2,\qquad
 \max(d-2P,P/m)<H<(d-P)/m.
$$
Choose lattice vectors $p,h$ with coordinate sums $P,H$ and $\det(p,h)=-1$ as in that note. Set $q=2p$ and $s_i=p+i h$ for $1\le i\le m$. The ordered rays $p,s_1,\ldots,s_m$ are consecutive in the primitive fan by unimodularity and $2P+H>d$. Every $s_i$ has multiplicity one. Also
$$
 |s_{m-1}|<2P<|s_m|<d
$$
because $(m-1)H<d-P-H<P$. Both coordinates satisfy the same strict ordering after discarding pairs within scaled distance $m$ in either inequality $(m-1)H<P<mH$, meaning that we require $P-(m-1)H>m$ and $mH-P>m$. Indeed $h_x=(H p_x+1)/P$ and $h_y=(H p_y-1)/P$, and we can exclude $H=1$.

The cone through these rays has lattice points only $O,p,q,s_1,\ldots,s_m$, with hull $O q s_m$ and $s_i$ collinear. As in 11-wedge, impose strong angular bends at $p,s_m$ followed by generic tiny angular bends everywhere. The interior sectors at the origin and residual triangles $q,s_i,s_{i+1}$ exhaust the hull by normalized area $2m$. These are forced faces, since the lifted $s_i$ are strictly convex along their line. Distinct chains for all $m$ have disjoint interiors. Their first rays have multiplicity two, no later ray of a chain can start another, and for a given first ray the next ray fixes $h$ and $m=\lfloor(d-P)/H\rfloor$.

If $(s_m)_y$ is odd, negate the slope at $s_{m-1}$. This acts on the four triangles through it by $(X,Y)\mapsto(-X,(-1)^{(s_m)_x}Y)$ because $s_{m-2}\equiv s_m$ modulo two and $s_{m-1},s_m$ are unimodular. Hence the same saving holds even when both coordinates of $s_m$ are odd. The opposite orientation uses $(s_m)_x$ odd by interchanging coordinates throughout, then negating the horizontal coordinate.

The triangle has area $d^2/[4m(4m^2-1)]$. For each fixed $m$, primitive pairs with $P+mH$ even have density $2/\pi^2$, those with it odd $4/\pi^2$, by counting the three nonzero parity classes with Möbius inversion over odd divisors. Each even sum works in both orientations and each odd sum in one. Choosing the better global orientation gives at least $4/\pi^2$ times the area up to lower-order error. One may truncate at any fixed $m$, or take $3\le m\le\sqrt d$. Indeed the perimeter of each triangle is $O(d/m)$, so lattice counting errors in the Möbius sum over odd divisors $j\le d/m$ are bounded by $O((d/m)\log d)$ per triangle (use area, perimeter and a constant for each scaled lattice, $H<d/m$, and the area times $O(m/d)$ for the omitted Euler-product tail). The coordinate-order exclusions cost $O(d/m)$ per triangle by fixing $P$, and the tail beyond $\sqrt d$ has total area $O(d)$. Hence the combined saving is at least
$$
 \frac{2\log 2-1-1/3-1/30}{\pi^2}d^2-O(d\log^2 d).
$$
Here $1/[m(4m^2-1)]=1/(2m-1)+1/(2m+1)-1/m$. For a fixed strict reduction of this leading coefficient a finite cutoff absorbs all the lower-order losses for large degree.

## An extra gain with a two-step chain

This is 15's radial argument reversal, improving upon the smaller two-sided arrangement also found by 13 and me. Take $m=2$ with
$$
 2d/5<P<d/2,\qquad P/2<H<\min((d-P)/2,3P-d).
$$
The area is $d^2/280$ by the three vertices $(2/5,1/5),(3/7,2/7),(1/2,1/4)$ in scaled units. As above, discard bounded-width strips at the walls. This gives $2P+H>d$ and the two-step chain $s_1=p+h,s_2=p+2h$ with both coordinates of $q$ strictly between those of $s_1,s_2$. The neighboring primitive ray on the other side of $p$ is $s'=2p-h$. Indeed $d-P<2P-H<2P$ and $|\det(p,s')|=1$. Its coordinates are positive by $H<P$ and the determinant formulas, and strictly below those of $q$. Since $s'$ is adjacent to a ray of multiplicity two it is never the flipped interior ray of any of the other clockwise chains. The same angular support, residual triangulation and disjointness arguments apply.

If $p_y$ is odd, negate the slope at $s_1$ and replace $f_p(U)$ by $f_p(-U)$, leaving the coefficient at $q$ unchanged. On both sectors at $p$ we have $n=2$ and $\kappa<2$. Reflections in the unimodular variables preserve the two negative numerator signs on each such sector. The radial stationary equation now has $U<0$ and $s_1+s'=3p$. Thus $cc'U^3>0$ and both angular solutions persist. The radial curvature remains negative and one choice gives negative angular curvature as well, retaining the negative maximum. No other radial sector is affected. The multiplicity-one sector through $s_1,s_2$ still has negative numerator. The residual triangle $q,s_1,s_2$ switches its positive numerator from right to left by the character argument since $(s_2)_y$ is odd. None of the faces involving a changed coefficient has a horizontal edge. After deleting the constant the primitive triangles still require no sign condition.

In the coordinate-interchanged version the corresponding test is $p_x$ odd. Primitive pairs with $P$ even therefore count in both versions and those with $P$ odd in one, supplying the same average density $4/\pi^2$. Apply the choice between the two versions to the **combined** collection, always retaining at least its mean. This gives an additional $d^2/(70\pi^2)$ up to lower-order error. In particular the combined improvement coefficient is
$$
 \frac{2\log 2-41/30+1/70}{\pi^2}>0.0034 .
$$
