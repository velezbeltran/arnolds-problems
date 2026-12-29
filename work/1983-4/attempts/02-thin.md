[1983-4](../../../catalog/1983/1983-4.json) · 2026-12-29 UTC · Candidate obstruction for a restricted family

## Why changing the chart alone can fail

Suppose $6\mid m$, $m\ge12$, and take either version of the construction in [02-signed](02-signed.md), starting with a fixed simple seed with $\eta=4/3$. Fix a sufficiently small positive $\lambda$ and then let $\delta$ be sufficiently small depending on the seed and $\lambda$. The two successive small parameters are allowed in the proof of (1) there. Include the former line at infinity, so that $N=2m+2$ projective lines are present. Then the maximum absolute imbalance **over all affine charts of this particular projective arrangement** equals

$$
 U-1,\qquad U=\left\lfloor N(2N+1)/12\right\rfloor-1
$$

for the aligned version. For the regular version we prove the upper bound $U-1$ only. This concerns charts retaining all $N$ lines. The unresolved step is allowing realizations with different relative scales or combinatorics. In particular this statement does not rule out attaining $U$ by other constructions.

Write $L$ for the $m$ old nonhorizontal lines and the old infinity, $T$ for the old axis $A$ and the $m$ new graphs. Thus $|L|=|T|=m+1$. In the unscaled coordinates the $T$ lines all converge to $A$, while no $L$ line moves. Color the projective majority black. The seed consists of $L$ and $A$. Its black sign agrees with the sign of black in the double, by the signed recurrence, since the extra factors tend locally off $A$ to $y^m$ after a positive normalization. This holds in homogeneous coordinates with the old infinity factor included.

### Black faces

For a simple projective arrangement of $n$ even lines, the black side excess $D$, the sum of the numbers of sides minus three over black faces, satisfies
$J=n(n-1)/6-1-2D/3$ for the signed projective imbalance $J$, by Euler and edge counting. Thus $D=2$ in both the seed and the double.

Each old black face gives a distinct new black face having at least its old sides in the following sense. Choose an interior point and a witness in the relative interior of every side. Off $A$, any fixed compact subsegment of an old side persists, locally retaining its adjacent colors. Its adjacency to the face of the chosen interior point persists as well. To see this join that point to a point just inside the side by a compact path in the open old face. All new graphs avoid that path for small $\delta$. Distinct old faces stay distinct because all old lines remain. For an old side on $A$, a short transverse arc at a witness away from the $L$ lines meets only $T$ lines, including $A$. From the chosen side the first of these crossings gives a boundary edge on a $T$ line, varying the arc a little if necessary to avoid vertices.

Since $D$ cannot increase, every old black face retains exactly this number of sides, with exactly one $T$ side if it met $A$ along an edge, and none otherwise. Every additional black face is triangular. Here each supporting line gives at most one side, by the convex cone description of a projective chamber. In particular every nontriangular black face has at most one $T$ side.

Each $L$ line has a short interval about its crossing with $A$ containing precisely its $m+1$ crossings with $T$ lines and no other crossing. The $m$ edges internal to this interval each border a black face having at least two distinct $T$ sides, hence a triangle of type $LTT$. Different such edges give different triangles, as each has just one $L$ side. This gives $m(m+1)=2\binom{m+1}2$ black triangles each incident with a vertex of type $TT$. These account for both black sectors at every $TT$ vertex. Thus every such sector belongs to an $LTT$ triangle.

### Forced chart and contradiction

Assume for arbitrarily small $\delta$ that a chart with infinity line $H$ attains $U$. The projective excess $J=N(N-1)/6-1-4/3$ exceeds $N/2$ for these sizes. Since there are at most $N/2$ double hits, the affine majority stays black. Mark all hits of $H$ with the arrangement. Let $g,b$ count double hits flanked by black and white intervals respectively, and let $o$ count single hits. Counting ends gives affine imbalance $J+g-b$, so $g-b=m/2+1$.

Write $a,z$ for the numbers of black intervals with respectively two and zero double endpoints. Counting ends again,

$$
 a-z=g-o/2=2g+b-(m+1)=1+3b.
$$

Each interval counted by $a$ cuts a black face along a diagonal, since $H$ cannot contain its side. It cuts any given face at most once by convexity of its pointed cone section. Thus $a\le D=2$, forcing $b=0$, $a\ge1$, $z\le1$. This is also the defect count in [03-projective](03-projective.md).

Some black diagonal therefore lies on $H$. Its endpoints cannot both be on the unique possible $T$ side, so at least one endpoint is an $LL$ vertex. After passing to a subsequence as $\delta$ tends to zero, this is the same fixed $LL$ vertex and the chart lines converge to a projective line $H_0$ containing it. No $LL$ vertex lies on $A$, so $H_0\ne A$. Hence every $T$ hit tends to $P=H_0\cap A$. At most one $L$ line passes through $P$. In a small disk around $P$ avoiding all the other $L$ lines, the hits on $H$ thus include all $T$ lines and at most one $L$ line, in a single interval of $H$.

The hits involving only $T$ form at most two runs inside this interval, split by the possible single hit involving an $L$ line (possibly an $LT$ double). A $TT$ hit is flanked on both sides by black triangles of type $LTT$. From their $TT$ vertex a transversal exits each through its opposite $L$ edge. Thus both neighbors must be $L$ singletons. In particular any run containing a $TT$ hit has length one. There are at most two such hits. At least $(m+1)-1-2=m-2$ hits involve only $T$, since the possible $LT$ double removes one $T$ and each $TT$ double reduces the count by one.

In each run of length $r\ge2$ all hits are singletons and the $r-1$ internal intervals alternate colors. They contribute at least $(r-2)/2$ to $z$. This bound holds trivially at length one as well. Summing over at most two runs yields $z\ge(m-6)/2>1$, a contradiction.

The aligned chart in [02-signed](02-signed.md) realizes $U-1$. This proves the restricted maximum, including, for instance, the aligned thin doubles with $m=12,18,24$.
