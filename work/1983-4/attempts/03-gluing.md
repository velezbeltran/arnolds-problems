[1983-4](../../../catalog/1983/1983-4.json) · 2026-12-29 UTC · Candidate obstruction for extensions

## How much of a near-optimal arrangement can be retained?

Fix a simple real projective arrangement of m lines, $m\ge4$ even, and extend it to a simple arrangement by adjoining p lines, $p\ge2$ even. Here simple means no three lines concurrent. Choose either checkerboard coloring independently for each arrangement. Write $D_0,D_1$ for the sum over black faces of the number of sides minus three before and after the extension. I obtain
$$
 \begin{array}{ll}
 mp\le 8p(p-1)/3+8D_1+4D_0,&p\ge4,\\
 m\le 4+4D_1+2D_0,&p=2.
 \end{array} \tag{1}
$$

In particular, extending a perfect arrangement ($D_0=0$) on $m\ge6$ lines to another perfect one requires $p\ge 1+m/2$ by the sharper argument below. Even allowing bounded defects, a bounded number of new lines cannot suffice at arbitrarily large sizes. This applies to any realization of a prescribed projective type and any change of affine chart retaining the lines. It obstructs one local approach to a universal recurrence. The first missing step is to construct proportional extensions or to change the original projective type.

For the relation to checkerboard extremality see [the projective count](03-projective.md). For example, adjoining a common line at infinity to simple affine arrangements with distinct directions on $m-1$ and $m+1$ lines gives the projective setup. If both attain the odd upper bound they have $D_i\le2$, so (1) rules out nesting once $m>16$. The [aligned construction](02-alignment.md) uses a proportional increase. My proof of (1) uses only incidence counts.

### A cell cut by old lines

Call the original lines old and the additional p lines new. The ratio of the final and original color signs is the sign of a product of the p new forms, up to a constant factor. Call its negative cells reversed. In such a cell P every final white face is part of an original black face.

For $p\ge4$ the closed P is a convex polygon in a suitable affine chart by the pointed cone description in [the projective count](03-projective.md). The old lines meeting its interior give chords with distinct endpoints, none at a corner of P. For $p=2$ there is just one reversed cell. Choose as infinity a third line through the intersection of the new lines with its direction in the nonreversed sector. Then P is an open strip between the two parallel new lines. Each old line traverses it in one segment. Count its two ends as two corners of P at the same projective point. No old line contains that point.

In P let k be the number of chords, v their number of crossings, b the number of corners of P incident to final black faces inside, and B and W the numbers of final black and white faces there. Put
$$
 \alpha=\sum_{\rm black}(\#\text{sides}-3),\qquad
 \beta=\sum_{\rm white}(\#\text{old sides}-3)_+ ,
$$
where the sums concern final faces inside P and the positive part truncates at zero. I claim
$$
 k\le4+4\alpha+2\beta . \tag{2}
$$
Assume $k>0$. Inserting chords successively gives $B+W=1+k+v$. Each chord endpoint gives one black corner and each crossing gives two. The white old sides are counted by all chord segments. Thus
$$
 3B+\alpha=2v+2k+b,\qquad k+2v\le3W+\beta.
$$
Elimination gives
$$
 v\le3+\alpha+\beta-b. \tag{3}
$$

Let h count chords without crossings and J the chord segments with both endpoints at crossings. Counting segments on each chord gives $k=2v+h-J$. A crossing-free chord is incident to a black face. If triangular, this face has as its other two sides boundary edges of P and uses a corner counted in b. In a black r-gon with $r\ge4$ at most $\lfloor r/2\rfloor\le2(r-3)$ sides can be such chords, since their endpoints are disjoint. Hence
$$
 h\le b+2\alpha. \tag{4}
$$

### White faces across crossings

Make a graph with one vertex per white face inside P and one edge across each chord crossing between the opposite white sectors. These sectors are distinct because their signs differ on the two old lines within the affine chart. Let c be the number of connected components.

The bipartite adjacency graph of all faces in P across chord segments is connected by following a generic path in P. Around each black r-gon, group its old sides into maximal cyclic runs. The neighboring white faces along one run are already connected in our white graph by the crossings at consecutive old sides. With k positive each black face has at least one old side. If all sides are old there is a single run, and otherwise there are at most $\lfloor r/2\rfloor$ runs. Joining the runs thus requires at most $r-3$ additional edges for this face, including zero for a triangle. Over all black faces this suffices to connect the white graph. Consequently $c\le1+\alpha$.

At a white face of degree d in this graph, the d crossing corners use $2d$ incidences with old sides. A side used twice must have two crossing endpoints. Write j for the number of such sides of this face. Then its old side count is at least $2d-j$, giving
$$
 (d-1)_+\le (\#\text{old sides}-3)_+ + j .
$$
Indeed for $d\ge2$ use $d-1\le2d-3$. Also $\sum j=J$. A connected component with e edges has at most $e+1$ vertices. Thus $v\le c+\sum(d-1)_+$ by summing over the nontrivial components. We conclude
$$
 v\le1+\alpha+\beta+J. \tag{5}
$$
Adding (3) and (5), and then using (4) in $k=2v+h-J$, proves (2).

### Summation

The sum of $\alpha$ over reversed cells is at most $D_1$. For $\beta$, cut each original black polygon successively by the new lines, counting only sides carried by old lines. A cut splits a piece having r old sides into two with counts $r_1,r_2\le r$ and $r_1+r_2\le r+2$. Thus
$$
 (r_1-3)_++(r_2-3)_+\le(r-3)_+ .
$$
This follows immediately if one count is at most three, and otherwise by the sum bound. Iteration gives $\sum\beta\le D_0$, since only some of the pieces are counted.

Each crossing of an old line with a new one gives a chord endpoint in exactly one reversed cell. Therefore $2\sum k=mp$. For $p\ge4$ there are at most $p(p-1)/3$ reversed cells since each of the $p(p-1)$ new-arrangement edges belongs to one reversed polygon. For $p=2$ the single reversed strip has $k=m$. Substituting in (2) proves (1).

### Sharper bound in the perfect case

Suppose $p\ge4$ and $D_0=D_1=0$. Then
$$
 m\le 2(p-1). \tag{6}
$$

Every final white face has at least five sides. Indeed two triangular faces cannot share an edge in a simple projective arrangement of at least four lines. Their other sides would use both arcs of the same two lines up to the opposite vertex, leaving no room for a fourth crossing line. Nor can a white quadrilateral occur with at least five lines. The black triangles adjacent to two opposite edges of the quadrilateral must both end at the intersection of the lines carrying the other two sides. Each of these lines is then covered by the side of the quadrilateral and the two triangle edges, leaving no room for the fifth line. The same exclusion of neighboring triangles shows that the old arrangement has no white triangles.

Suppose a reversed polygon P contains chords. A chord with two crossings would have an intervening segment bounding a final black triangle supported entirely on old lines. This would be an old white triangular face. Thus $J=0$, so (5) gives $v\le1$. Each chord without a crossing cuts off a corner of P by a final black triangle. Conversely every black corner in P is cut off this way, since its two adjacent sides are on new lines and the third must be old when there are chords. Thus $b=h$, $k=2v+b$. If there is a crossing, its two opposite black triangles have bases on the boundary of P, so the two crossing chords join the same two sides. There are then two white patches, one on each side of the crossing, each using the two crossing lines and at most one further old line (a corner clip), since the patch lies in an old black triangle. With no crossing there is a single white patch and it uses at most three old sides. These descriptions follow also by cutting off the corner triangles first.

Mark a white corner O of P when **both** boundary edges issuing from O in P contain chord endpoints in their interiors. Charge $+1$ there if the final white patch at O uses three old sides and $-1$ if it uses two. These are the only possibilities. Indeed both rays reach old lines, and these lines must be distinct or they would cut off a triangle at O. Put $c(P)$ equal to the sum of charges.

The charges sum to at most zero over all reversed cells. To see this, the two black triangles in the neighboring sectors at O must continue from the first chord endpoints along their old lines. Consequently both rays in the opposite reversed sector reach old lines first as well, with the same two contacts in reversed order. Here a contact means the supporting old line. Both white sectors lie in one old black triangle F since no old line goes through O. In a convex chart for F the two new lines through O each join an interior point of one contacted side S to an interior point of the other side T. Each line separates the vertex $S\cap T$ from the entire third side. The sector containing $S\cap T$ is one of the white sectors, since its two rays reach different old sides (the black sectors reach a common side). The white patch there cannot reach the third side. Thus the two opposite corners are marked together with at least one negative charge.

Write l for the number of sides of P. We check $k-l\le c(P)$.

* With no chords this is immediate. With chords and $v=0$ only $k=2$ can give negative charges. Then two corner clips leave only $l-2$ white corners, so the inequality holds.
* With $v=1$ and $l\ge4$, a negative charge is possible only in a white patch without a clip. In such a patch the two old sides meet at the crossing, so there is at most one marked corner. Indeed the remaining boundary is one chain of new sides, and a mark requires the two adjacent sides in the chain to reach the old ones directly. Thus $c(P)\ge-(2-b)\ge k-l$.
* With $v=1$ and $l=3$, let U be the common corner of the two sides joined by the crossing chords. If $b=0$, only U is marked, with charge $-1=k-l$. If a single clip removes U, the third side of P has no hits, hence $c(P)=0=k-l$. If a single clip removes another corner, U has charge $-1$ and the remaining corner has charge $+1$. With two clips there must be one in each white patch, so U and one other corner are clipped, leaving a single mark of charge $+1=k-l$.

Summing gives $mp/2=\sum k\le\sum l=p(p-1)$, as required. The proof of (6) uses no computational evidence.

### Two successive equality cases

I found nested perfect subarrangements of the 16-line certificate in [the team draft](../paper.tex), from Belev, Parpalak and Utkin, [Fig. 41, p. 47](https://parpalak.com/download/arnold.pdf), as documented in [the even-size audit](../proofs/04-even.md). They give equality in (6) for both $6+4=10$ and $10+6=16$. This does not establish sharpness for arbitrarily large p.

Here is the exact check. For lines $ax+by=c$ with positive b apply a common projective change taking $(a,b,c)$ to $(100000a+c,b,c)$, an invertible linear transformation on their homogeneous forms. This removes all parallels. Thus the projective and affine differences agree by the zero interval sum at infinity. For each pair the sweep adds one face at gap index one plus the number of lines below the crossing. The initial signed difference is one. The projective numerical ceiling $m(m-1)/6-1$ is equivalent to perfection by the side count for a simple arrangement.

```python
from itertools import combinations
lines = [
(99,16,-2480),(87,50,-3181),(72,70,-7305),(72,70,-2487),
(53,85,-5738),(26,97,-7300),(0,100,-9872),(0,100,-2227),
(-27,96,-6153),(-49,87,-5756),(-65,76,-3260),(-65,76,-9416),
(-82,57,-4759),(-98,20,-1126),(-100,2,-1149),(-100,2,2550)]
order = [0,2,4,5,6,7,8,9,10,15,1,3,11,12,13,14]
for m in (6,10,16):
    rows = [(100000*a+c,b,c) for i in order[:m] for a,b,c in [lines[i]]]
    value = 1
    for i,j in combinations(range(m),2):
        a,b,c = rows[i]
        e,f,g = rows[j]
        D,X,Y = a*f-b*e,c*f-b*g,a*g-c*e
        signs = [(w*D-u*X-v*Y)*D for u,v,w in rows]
        assert D and signs.count(0)==2
        value -= (-1)**sum(x<0 for x in signs)
    assert abs(value)==m*(m-1)//6-1
    print(m,abs(value))
```

I obtained differences 4, 14 and 39.
