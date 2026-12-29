[1983-4](../../../catalog/1983/1983-4.json) · 2026-12-29 UTC · Candidate obstruction for an even bundle

## A uniform obstruction, including 32 and 36

Fix $p\ge4$ even old lines $L$ forming a simple projective arrangement, including $z=0$. Let $A:y=0$ meet them in $p$ distinct points away from all old vertices. In $z=1$ add $t\ge2$ even lines $T$ of the form
$$
 y=\delta(\alpha_i x+\beta_i),
$$
where the unscaled graphs have distinct slopes, no three concur, and their pair abscissas avoid all finite $L$ hits on $A$. Then for all sufficiently small positive $\delta$, **no affine chart retaining all $N=p+t$ lines attains the ceiling $U(N)$** in the [team paper](../paper.tex). The fixed disjoint hit assumption matters. In particular the common-axis construction with inherited double hits in [04-shared-axis](04-shared-axis.md) need not satisfy it.

This combines a face count with a limiting-transversal argument, in the spirit of [02-thin](02-thin.md) and [04-columns](04-columns.md). The new feature is that the limiting axis is not an old line, and the even bundle preserves both colors across it. It does not rule out other projective types or nonuniform perturbations with mixed limiting hits.

### Geometry forced by equality

For small scale the combined projective arrangement is simple. Assume equality along a sequence tending to zero, with affine infinity $H$ allowed to vary. Color by the affine majority black. Let $D$ be the total side excess over three of black projective faces, $g,h$ the numbers of double hits of $H$ flanked by black and white intervals respectively, and $a,z_0$ the counts of black intervals with two and zero double endpoints. A double-ended interval cuts a polygon along a diagonal, with distinct such intervals in distinct faces. In particular $a\le D$. We recall the elementary equalities of [03-projective](03-projective.md). With $C=\binom N2$,
$$
 3\Delta=C-3-2D+3(g-h),\qquad
 a-z_0=g-(N-2g-2h)/2 .
$$
They follow by projective edge counting and counting interval ends on $H$. Write $d=N(N-1)\bmod 3\in\{0,2\}$. Then $D=d+3j$, $j\ge0$, by the first identity. Substitution at $\Delta=U(N)$ gives
$$
 j+z_0+(D-a)+3h=(N/2)\bmod2.
$$
In particular $h=0$. When $j=1$, every nontriangular black face is a quadrilateral cut diagonally and $z_0=0$. When $j=0$ we have $D\le2$ and at most one defect is not used for a diagonal.

### What remains of an old face

Off $A$ the new factors have product of fixed positive sign locally for small $\delta$. Pass to a subsequence fixing the choice of old black color. The $p$ simple hits on $A$ give $p/2$ black intervals in distinct old black polygons. Consider one such polygon with $b\ge3$ sides in a compact convex chart. A chord on $A$ with endpoints in interiors of distinct sides divides it into two pieces. The counts of old side portions on the two pieces sum to $b+2$, so one piece has at least three. That piece gives a new black face with at least three old sides and at least one new side.

Indeed keep an interior point and short subsegments of the chosen old side portions away from $A$. Paths inside the piece from that point toward each segment avoid all new lines for sufficiently small scale, by compactness and separation from $A$. Thus those old sides persist. A path across the chord inside the old polygon reaches a new line, and one can choose the crossing away from vertices, giving a new side. The resulting faces for different old polygons are distinct, since adding lines refines the old decomposition. Each line supports at most one side per projective polygon by the convex chart. Consequently $D\ge p/2$.

If $j=1$, all $p/2$ selected faces must be quadrilaterals cut diagonally. If $j=0$, then $p=4$ and $D=d=2$, so both selected faces are quadrilaterals and at least one is cut diagonally. In particular **one cut necessarily uses a quadrilateral with three old sides and one new side**. Each of its diagonals joins an $LL$ vertex to an $LT$ vertex.

### The limiting chart

Pass to a subsequence where these two hit labels are fixed and $H$ tends to $H_0$. The $LL$ vertex is fixed off $A$, so $H_0\ne A$. The $LT$ hit tends to one of the $p$ old hits on $A$, necessarily $H_0\cap A$. No $TT$ hit can coexist for arbitrarily small scale, since all such vertices limit to points of $A$ disjoint from the old hits. Two $LT$ hits are also impossible since their old labels must be distinct and limit to distinct points. Therefore $g\le1+\lfloor(p-1)/2\rfloor=p/2$.

On the other hand $a-z_0\ge p/2-1$, and if $j=1$ this improves to $p/2$. Hence
$$
 g=N/4+(a-z_0)/2\ge p/2+(t-2)/4 .
$$
This is strict over $p/2$ if $t>2$ or $j=1$. The only leftover case $t=2$, $j=0$ would give $p=4$, $N=6$, contradicting $d=2$. This proves the claim.
