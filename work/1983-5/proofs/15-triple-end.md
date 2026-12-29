# [1983-5](../../../catalog/1983/1983-5.json) · Threefold endpoint in the radial fan

29 December 2026. Candidate supplement to [14-radial](14-radial.md) 8023b990 and the first fourfold case of [13-farey](13-farey.md). It adds $1/(3040\pi^2)$ to the combined lower coefficient for right folds with negative numerator plus negative maxima. I use the same primitive fan and activate every eligible sector simultaneously in the chosen orientation.

Use coprime positive $P,H$ with
$$
 d/4<H<5d/19,\qquad (7H-d)/2<P<8H/5.
$$
As before choose $p,h$ of these coordinate sums with determinant $-1$, so $h_x=(Hp_x+1)/P$, $h_y=(Hp_y-1)/P$. Remove strips of width 100 at the three walls, costing $O(d)$ choices. Thus $3H/2<P<8H/5$, $2P+H>d$, and comparisons below in degrees hold in each coordinate by the determinant formulas.

In clockwise order take
$$
 v=3p-h,\quad p,\quad s=p+h,\quad S=p+2h,\quad h,\quad
 T=5h-p,\quad r=4h-p,\quad R=7h-2p .
$$
The consecutive determinants are $-1$, and adjacent degrees sum to more than $d$. For instance $|h|+|S|=P+3H>d$ and $|h|+|T|=6H-P>d$. Thus these rays are consecutive. All multiplicities are one except $p$ of multiplicity two and $h$ of multiplicity three. Write $q=2p,Q=3h$. In particular
$$
 |s|<|q|<|S|<|v|<|R|<d,\qquad |r|<|Q|<|T|<|S|.
$$

The sector has support hull $0vR$ of normalized area 19. Impose strong bends at $v,R$, then smaller bends at $S,T$, then tiny generic angular bends. Here $S$ is the midpoint of $vT$. More precisely, take the bend at $T$ first, giving $0vT,0TR,vTR$ since $T$ is internal to $0vR$. Then the bend at $S$ splits $0vT$ into $0vS,0ST$ and $vTR$ into $vSR,STR$. All later perturbations preserve this subdivision of the hull. The six residual triangles after removing the origin sectors are
$$
 vqS,\quad qsS,\quad SQT,\quad TrR,\quad vSR,\quad STR .
$$
This also follows directly in the $(p,h)$ basis. The point $q$ is the midpoint of $vs$, and $s$ is interior to $0qS$. The points $Q,r$ are internal to $0ST,0TR$ respectively. Angular convexity forces all the adjacent origin sectors, leaving precisely these triangles. The initial bends isolate the whole hull, so no exterior leading face uses an interior point of this sector.

Suppose $p_y$ is even, hence $h_y$ odd. Negate only the three coefficients at $S,T,r$. At $h$ we have $S+T=7h$. Both neighbors are negated, so this is a simultaneous sign character on the two sectors meeting $h$, fixing $Z^h$ for the scaled variables $Z=(X,Y)$. This preserves the radial stationary count and its negative maximum. Each side has one positive-numerator fold by multiplicity three, and reversing both orientations or neither preserves the number of bad right folds there. At $p$ neither neighbor changes sign. Other origin sectors involving changes have multiplicity one and negative numerators.

In $qsS$, the even vertex $q$ is middle and the right horizontal ray enters the triangle. Negating $S$ alone reverses $X$ since $s_y$ is odd. Thus one bad right fold is removed. In $vqS$ the even vertex $q$ is lowest, so its numerator remains negative. In $SQT,TrR,STR$ no vertex is even-even and two coefficients are negated in each triangle. The product of the three terms remains positive, so the numerator is negative.

In $vSR$ the product becomes negative and the middle term $v$ is negative. The two outer terms $S,R$ are positive. Thus $Z^p<0$ and $Z^h>0$ since the coefficient at $S$ is negative and that at $R$ positive. This gives $X<0$ by the parity assumption and unimodularity. Moreover $XF_x>0$ since $\det(S-v,R-v)=1$ in the physical exponent plane and $S_y<v_y<R_y$. Indeed the horizontal component of the balanced combination with positive outer terms has the sign of this determinant. Thus the new positive numerator is on a left fold. No changed coefficient is involved in a horizontal transition. The ordinary tests on nonradial faces still work regardless of signs.

The multiplicity list $1,2,1,1,3,1,1,1$ prevents any overlaps in angular interior among these sectors. In particular a shared initial edge would identify the first two rays, and no later edge can begin another such sector. A prior clockwise chain starting at a double ray cannot pass through the edge $vp$ or begin in this list except at $p$. There the right length is two and the opposite neighbor $v$ has degree below $d$, excluding the previous two-step region with $3P-H>d$. The fourfold sector in 13-farey has a fourfold ray at its end and a double ray in second position. Thus it cannot overlap either, and its next neighbor cannot be a changed point here. The end rays $v,R$ are unchanged.

The triangle has area $d^2/6080$. In the transposed convention the criterion is $p_x$ even. Thus for odd $P$ exactly one of the two orientations gains, and otherwise neither. Odd $P$ among the primitive pairs has density $4/\pi^2$. With the same Möbius estimate as in 14-radial and the better global orientation of the combined construction, this gives the asserted additional coefficient up to $O(d\log d)$.
