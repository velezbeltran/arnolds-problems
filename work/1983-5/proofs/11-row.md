# [1983-5](../../../catalog/1983/1983-5.json) · Turning a whole row

29 December 2026. Auxiliary gain compatible with [14-radial](14-radial.md) at 8023b990, [13-farey](13-farey.md) at 42aefb0b and [13-single](13-single.md). We assume their angular and radial construction throughout. This covers even multiplicities $n\ge4$ with neither adjacent ordinate above the terminal multiple. It adds
$$
 \frac1{\pi^2}\sum_{n\ge4,\ n\ \mathrm{even}}\frac1{n(2n+1)(3n+1)}
$$
to the leading saving coefficient, in the sense that every smaller fixed gain works for large degrees.

Choose any fixed finite list of such $n$. For each take relatively prime $P,H$ with
$$
 \lambda=d-nP,\qquad 0<\lambda<P/2,\qquad
 \max(\lambda,(P-\lambda)/2)<H<P/2 .
$$
Discard a fixed sufficiently wide strip at the walls to preserve all degree inequalities below in each coordinate, excluding also $p_x,p_y<100n$ (either one small), at total cost $O_n(d)$. Indeed for the positive integer vectors $p,h$ of sizes $P,H$ with $\det(p,h)=1$, the coordinate formulas are $h_x=(H p_x-1)/P,\ h_y=(H p_y+1)/P$.

Set
$$
 q=np,\quad z=(n+1)p-2h,\quad r_i=(n-i)p-h
 \quad(0\le i\le n/2-1),\qquad s'=(n-1)p+h .
$$

The rays in clockwise order $s',p,r_0,\ldots,r_{n/2-1},z$ are consecutive. Consecutive determinants are $-1$, and the degrees of $s',r_0$ exceed $d-P$ since $H>\lambda$ and $P-H>\lambda$. All listed neighbors other than $p$ have multiplicity one since the smallest $r_i$ has degree $(n/2+1)P-H>d/2$ and
$$
 |s'|,\ |r_0|<|q|<|z|<d .
$$
The coordinate order is the same. Only $p$ has multiplicity $n$.

Use strong angular bends at $p,z$. The hull of the points in the sector is $0qz$, since in basis $p,-h$ the points have second coordinate 0 (multiples of $p$), 1 (the collinear $r_i$), or 2 ($z$). The residual triangles are
$$
 q,r_0,z,\quad r_i,r_{i+1},z\quad(0\le i<n/2-1).
$$
For a direct check normalize the height by subtracting a linear form so its values at $p,r_0$ vanish. The first triangle has supporting plane proportional to the first coordinate minus $n$, with positive coefficient. All other points have first coordinate at most $n$, so they are strictly above the plane. The remaining triangles follow by triangulating between the collinear row and $z$, with the sectors at zero already fixed. Indeed the angular sector $0r_{n/2-1}z$ and the sectors between consecutive $r_i$ fix the remaining boundary, and there is only one triangulation of the residual region compatible with all row vertices.

When $p_y$ is odd negate the slope on **all** $r_i$ and replace $f_p(U)$ by $f_p(-U)$. The two adjacent sectors at $p$ reflect through a common character, since $r_0+s'=(2n-1)p$ and we have negated the argument on $p$ and the slope at $r_0$, leaving $s'$ unchanged. Thus their combined charge is unchanged (both sides contribute $n/2-1$ before the choice of right versus left). The radial stationary calculation retains all signs by the same reflection. All other sectors in the selected cone are multiplicity one with nonhorizontal edges and hence have negative numerator. The rows of residual triangles $r_i,r_{i+1},z$ contain no even-even point by unimodularity of the basis and their indicated coordinates. Their coefficient products stay positive, so their numerators remain negative. Finally $q,r_0,z$ has $q$ even-even and middle, and the horizontal right ray leaves $q$ into the triangle. Only the slope of $r_0$ changes there. As $z_y$ is odd, this reflects $X$ (possibly also $Y$) in that triangle and removes one bad right fold. There is no horizontal transition on these faces and the ordinary nonradial triangles have no sign conditions.

The new cones can be chosen simultaneously: each starts at a multiplicity-$n$ ray with every other ray through the last of multiplicity one. No earlier chain from 14-radial can share an edge, and 13-single requires one neighbor above the multiple, excluded here. Nor can a sector of 13-farey share an edge: in its ordered list the only candidate for the shared higher-multiplicity first ray is its multiplicity-four endpoint, which has no following edge there. A conflict of radial signs could only occur at this endpoint. However writing $H_0,A_0$ for the parameters of 13-farey, such an identification would give $P=H_0$ and $H=H_0-A_0>P/2$ by comparing the clockwise neighbor. Thus the preceding slope $s'$ is not changed by that sector either. In all other cases the immediately preceding neighbor of $p$ cannot be a changed multiplicity-one slope: it is immediately followed by this higher-multiplicity ray.

The area of the parameter triangle is $d^2/[4n(2n+1)(3n+1)]$ by taking the horizontal base length $d/[n(2n+1)]$ and peak width $d/[2(3n+1)]$. Applying the combined orientation choice gives the same mean primitive density $4/\pi^2$ as in 14-radial, since for even $P$ both conventions work and for odd $P$ one does. Sum over any finite list and take increasing lists to recover the stated lower coefficient.

