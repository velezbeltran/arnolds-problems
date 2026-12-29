# [1983-4](../../../catalog/1983/1983-4.json) · A projective separation obstruction

**Candidate proof, 29 December 2026 UTC.** Take a simple real projective arrangement of even size $n=p+t$ with $p,t\ge3$. Fix one checkerboard class as black and write $D$ for the sum of sides minus three over its faces. Suppose the lines split into $L,T$ of sizes $p,t$ such that **all pair crossings of $L$ lie in one open projective chamber $C$ of $T$**. There is no hypothesis on the affine chart used to count the target excess. In comparison with [04-separated](04-separated.md), the split here includes odd sizes and the assumption covers *all* old projective vertices.

Let $D_i,D_o$ count the defects inside and outside $C$, so $D_i+D_o=D$. Write $d=t-p$. I get
\[
\begin{array}{ll}
D_i\ge p/2+v & (p\text{ even}),\\
D_i\ge (p(p+1)\bmod 3)+v & (p\text{ odd}),\\
(p-t)(t-1)\le 2D_o & (p>t),\\
d(t-3d+2)\le \max(12,3d+3) D_o +v & (t>p).
\end{array}
\]
Here $v$ counts the polygon corners incident to black faces on the inside of $C$. The residue is taken in $\{0,1,2\}$. In particular if $D=0$ then $p$ is odd and either $p=t$ or $t\ge(3p+2)/2$. The gap persists, with explicitly bounded losses, for small defect.

At 32, attaining 172 requires $D=2$ by the [projective identity](03-projective.md). **No such arrangement has a split with $p\ge12$ and $t\ge3$.** Indeed even $p$ is excluded. For $p>t$ the left side of the third bound exceeds four, and for $p=15$ the last bound would give $26\le24$. For $p=13$ the inner bound spends both defects while $d(t-3d+2)=18>0$. These include the two ratios treated for thin replacements in [04-columns](04-columns.md), without a scaling hypothesis. A thin odd replacement there has the required separation since at all old pair vertices the new forms have common sign after choosing consistent lifts. The result leaves open configurations without these splits.

## Interior geometry

Take a chart in which the closed chamber $C$ is a compact convex polygon, using the pointed cone section in [the paper](../paper.tex). All $L$ lines meet it in chords with pairwise crossings inside. Their $2p$ ends occur around its boundary in two repetitions of the same permutation. Indeed the ends of each other chord lie on opposite arcs between the two ends of a chosen chord, and the orders must match by interlacing. Interior signs alternate along the arcs between consecutive ends. All these arcs border distinct interior faces since their $L$ sign vectors are distinct.

For even $p$, the $p$ black arcs come in opposite pairs with the same two labels. If both interior faces in a pair were triangles, their $L$ sides would run from their chord ends to the common $LL$ crossing without other crossings. This exhausts both chords and is impossible for $p\ge3$. In fact each pair costs at least one defect beyond its polygon corners. The number of sides of either face is the two initial chord pieces plus the arc (one side plus its polygon corners) plus the number of extra pieces along the $L$ boundary. Thus if both faces had no extra pieces, their two chord pieces would again exhaust both chords.

For odd $p$, compare with the $p$ old lines together with the auxiliary chart infinity, a simple arrangement on $p+1$ lines. Choose colors to match inside $C$. Every affine face of $L$ meets $C$ since each has at least one finite vertex. Every bounded side survives. An unbounded face retains its two ray portions, replacing the auxiliary infinity side by one polygon side plus one for each corner inside its arc. Thus $D_i-v$ equals the projective defect of these $p+1$ lines, at least $p(p+1)\bmod 3$ by counting edges modulo three.

## The exterior count

Say a $T$ line is a facet if it supports a side of $C$. Write $H$ for the number of facets and $I=t-H$ for the number of other $T$ lines. On each $L$ line there are exactly $t-1$ edges between consecutive $LT$ vertices outside $C$, including the two boundary vertices as the ends of this chain. A black triangle at any such edge uses exactly one $L$ line, and every black triangle with one $L$ line arises this way. Indeed an interior triangle with only one such side would have to use an entire chord, which contains other $LL$ vertices. A black nontriangle with $s$ sides outside $C$ contains at most $\lfloor s/2\rfloor\le2(s-3)$ such edges since two $L$ sides cannot meet outside. So the count $B$ of black triangles with exactly one $L$ line satisfies
\[
 p(t-1)-2D_o\le B\le p(t-1).
\]
Each consumes a black corner at a $TT$ crossing. These supply $t(t-1)$ black corners in total, proving the third inequality.

Let $G$ be the number of black triangles with three $T$ sides, $b$ the number of $TT$ corners on exterior black nontriangles, and $e$ the number on those same nontriangles of $LT$ corners involving a nonfacet. An interior face at a polygon corner has at least two $L$ sides, since its arc joins distinct chord ends. In particular no black triangle with three $T$ sides lies inside $C$. The count of all black $TT$ corners now gives
\[
 d(t-1)\le t(t-1)-B=3G+b+v .
\]

Write $x$ for the number of arcs between consecutive chord ends on which the outside color is black and which contain no polygon corner. Here the outside color means the opposite of the inside color along each open edge of that arc. Each such arc lies in one polygon side. Its outside face cannot be triangular since the two incident $L$ lines meet inside $C$. These are distinct exterior faces. Indeed the signs on the $T$ lines outside any two different sides are distinct even up to global reversal, as each differs on just that side from the signs of $C$ and $t\ge3$. On one side, convexity forbids repeated edges of a face. Thus $x\le D_o$, and two corners of each of these faces are $LT$ corners involving a facet. Counting at most $4(s-3)$ corners for each exterior nontriangle of $s$ sides gives
\[
 b+e+2x\le4D_o.
\]
At least $p-x$ different polygon sides meet $L$. Indeed a side containing $j\ge1$ ends contains $j-1$ full arcs, alternating in color, so if $x_j$ of them are black on the outside, then $j\le2+2x_j$. Sum over the sides.

There are two bounds on the triangles counted by $G$.

* A triangle using only facets must use an **entire unhit polygon side**. To see this, delete all lines but the facets. A triangular face on three surviving lines remains a triangular face, since its closed boundary on these lines already encloses it in a convex chart and the three supporting signs specify the triangular chamber. In the subarrangement of facets the lines are dual to the vertices of a convex $H$-gon, by taking an interior point as origin and normalizing all right sides to one. Along each facet line the other intersections are in cyclic order of the other labels, up to reversal: in the dual these are the rays through the other vertices from the given vertex. Thus each pair of the three labels must be consecutive after deleting the third. For $H\ge4$ this forces a consecutive triple cyclically, since any cyclic gap containing another label requires that both other gaps be empty. On its middle line only the original polygon side has no further intersections. For $H=3$ the three exterior triangles of the three-line arrangement each share one edge with $C$. Distinct black triangles cannot use the same edge. This accounts for at most $H-p+x$ triangles.
* On a nonfacet $T$ line all $2p$ black corners at $LT$ vertices lie outside $C$. Except for those counted in $e$ they belong to black triangles with one $L$ line. Each such corner uses one edge of this nonfacet line from an $LT$ vertex to a $TT$ vertex. These edges are distinct, since each has just one $LT$ end. The line has $p+t-1$ edges in total. Summing leaves at most $I(d-1)+e$ edges for triangles using a nonfacet.

For $d\ge2$, $I\le d+x$, so
\[
 G\le H-p+x+I(d-1)+e
   =d+x+I(d-2)+e\le d(d-1)+(d-1)x+e.
\]
Consequently
\[
 d(t-3d+2)\le3(d-1)x+3e+b+v
 \le12D_o+3(d-3)x+v,
\]
which proves the claim. The argument is a necessary condition, with no conclusion of realizability.

## An extension to nonseparated chambers at balanced sizes

This part uses the notation of [04-separated](04-separated.md) and is independent of the separation argument above. Suppose $p=t=q\ge4$ is even. Let $C$ be any projective chamber of $T$ meeting all $L$ lines, with no restriction on the locations of $LL$ vertices. Normalize the $T$ forms to be positive at a common lift of $C$. Call a $TT$ vertex adverse if the two sectors with equal incident signs are black and let $b$ count these vertices. The following strengthens the zero-adversity argument there.
\[
                        D\ge q/2-6b .
\]
More precisely, among exterior black faces, let $P_L,P_T$ count those supported entirely on $L,T$ respectively. On each remaining exterior black face count the number of runs of $L$ sides in its cyclic order minus one, and let $M$ be the sum. Let $z$ count the exterior $LL$ vertices and $v$ count the corners of $C$ black on its interior side. When no other $T$ chamber also meets every $L$ line, we have
\[
 2z-v=D_o+3P_L+3P_T-3M,\qquad
 D_i\ge q/2-2z+v+3P_L,\qquad
 P_T\le2b-v.
\]
These give $D\ge q/2-6b+3(v+M)$.

The first identity holds unconditionally. Sum twice the number of $LL$ corners plus the number of $TT$ corners minus the number of $L$ edges over exterior black faces. This gives $4z+q(q-1)-v-(q(q-1)+2z)$ by following the $L$ lines between their two hits on $C$. Each pure face contributes its side count. Each mixed face contributes its side count minus three times the number of runs of $L$ sides.

For the interior estimate, suppose no other $T$ chamber meets every $L$ line. Count $B_i$ black pieces inside $C$. Their sides number $q+2(\binom q2-z)$ from chords and $q+v$ from the boundary. It suffices to prove
\[
 3B_i+3P_L\le q(q-1)+3q/2 .
\]
Color the old arrangement $L$ to agree inside $C$. Assign the first $3B_i$ as three units to each containing old black chamber per piece. Each pure exterior $L$ face is an entire old chamber, since a triangle or polygon bounded by unchanged supporting lines covers that chamber. Charge each of its old edges to the old black chamber incident to the edge. These edges are distinct across pure black faces, since an edge cannot be black on both sides. Their number covers the remaining $3P_L$. An edge charged this way is disjoint from $C$ even at its endpoints. Indeed the full pure exterior face is contained with its closure in one open exterior $T$ chamber by simplicity. This rule also handles pure exterior faces that were **white** in the old coloring.

Consider one old black chamber $U$ with $r$ sides. It contributes at most two interior pieces by intersecting its two opposite cones with one section of $C$. Denote their number by $c$ and the number of black boundary arcs of $C$ in $U$ by $a$. If $c=2$, both pieces touch the boundary in arcs by connectivity of $U$. The charge to $U$ is at most $r+3a/2$:

* If $c=0$ there is only the edge charge. If $c=1$ and $a=0$, then $U$ lies inside $C$ and has no edge charge.
* If $c=1$ and $a\ge1$, at least two old sides are uncharged. Otherwise a connected boundary chain containing all the vertices of $U$ consists of charged edges. In a convex lift of $U$, the chain stays in a single open sign cone of $T$. By convexity all of $U$ stays there, contrary to meeting $C$. So the charge is at most $3+r-2$.
* If $c=2$, the same convex lift of $U$ meets **both opposite lifts** of $C$. Every $T$ form therefore changes sign in $U$, so its line crosses two different sides. Only uncharged sides can be crossed. If there were just two of them, each would be crossed by all $T$ lines. On either of their projective lines the closed complementary arc therefore stays in one open $T$ chamber $A$. All other $L$ lines meet that arc, since an old side has no $LL$ vertex in its relative interior. Thus $A$ meets every $L$ line. As reviewer 04 observed, $A$ cannot be $C$ since at least one endpoint of the chosen side also lies on a charged edge ($r\ge3$) and hence is outside $C$. This contradicts uniqueness. Hence at least three sides are uncharged, giving the bound $6+r-3$.

Summing gives the stated bound since the old black sides total $q(q-1)$ and there are exactly $q$ black boundary arcs.

For the last inequality, an exterior chamber $A$ of $T$ alone has sides forming two chains according to the signs of their defining forms within a fixed lift. To see this, work in the cone over the closed polygon. At a lift $O$ of an interior point of $C$ all $T$ forms are positive. The rays $O,-O$ both lie outside this cone. Project parallel to $O$ onto a two-plane transverse to it. The projected cone is pointed, since otherwise a nonnegative sum of nonzero vectors of the original cone is zero or parallel to $O$. Take a bounded polygon section by a functional zero on $O$ and positive on the projected cone away from its origin. The sides are upper and lower graphs in the direction $O$. No side is parallel to that direction. Thus there are exactly two transition corners and all others have equal incident signs. Each exterior pure black $T$ face is such a chamber and uses at least one equal-sign black sector. There are $2b$ of these, of which $v$ lie inside $C$. This proves the last inequality.

To finish the exceptional case, consider $m_A$, the number of $L$ chords crossing an exterior $T$ chamber $A$. Each chord joins opposite chains. Indeed follow its projective line from inside $C$ through a lifted half-turn to the opposite lift. Each $T$ form changes once from positive to negative. Entry and exit for $A$ consequently have opposite incident signs. Counting visits outside $C$ gives
\[
 \sum_A m_A=q(q-1)=2\#\{A\}.
\]
The two transition corners are black except at adverse vertices. Along a chain the sign changes precisely at chord ends, so $m_A$ is odd only if exactly one transition is adverse. Charge the deficits $2-m_A$ for $m_A<2$ by charging two per empty black chamber to an adverse nontransition sector, one per empty white transition sector, and one per chamber with a single chord to its adverse transition sector. Each adverse vertex has two sectors of each kind. Thus $\sum_A(m_A-2)_+\le6b$.

If another $T$ chamber meets every $L$ line, its surplus alone gives $6b\ge q-2\ge q/2$, proving $D\ge q/2-6b$ also in this case.
