# [1983-4](../../../catalog/1983/1983-4.json) · A lower bound on adverse crossings by reflected walks

29 December 2026 UTC. **Candidate proof.** This extends the binary argument of [03-columns](03-columns.md) to arbitrary differences in the group sizes. The additional steps are adaptive two-step excursions in a binary sorting path and smoothing old crossings in an annulus. Only the second step uses the projective geometry.

## Claim

Take a simple projective arrangement with $p\ge 1$ old lines $L$ and $t=p+2h$ new lines $T$, $h\ge1$. Suppose **each old line meets the same open projective chamber $B$ of $T$**. There need be no old intersection in $B$. Normalize the new forms to be positive on one lift of $B$. Choose either checkerboard color as black. Let $b$ be the number of new-new crossings at which the black sectors have the two incident forms of the same sign. Then
$$
                 b\ge hp/2.
$$
More precisely at such a crossing let $i$ count the negative nonincident new forms in one lift, and put $d=\min(i,t-2-i)$. Writing $b_<$ and $b_=$ for the counts among the $b$ crossings with respectively $d<h-1$ and $d=h-1$, I obtain
$$
                 2b-2b_<-b_=\ \ge hp.                 \tag{1}
$$

## From old lines to cuts

Choose a closed disk $K$ inside $B$ meeting each old line in a nontrivial chord, with no crossing on the boundary. For example take a slightly shrunken convex polygon in a chart where the chamber is bounded, choosing the shrinkage small and generic. Such a chart is given by the sum of the normalized new forms equal to one on the positive cone. The sphere covering the projective plane minus the interiors of the two lifted disks is an annulus. Call its two boundary circles positive and negative according to the new signs.

Each old line lifts in the annulus to two properly embedded arcs between opposite boundaries. Orient both from positive to negative. Each new line lifts to an essential circle in the interior. Each new form changes sign exactly once on each oriented old arc, from positive to negative. Indeed the full lifted great circle of the old line meets the new one just twice, and each arc requires a sign change.

In disjoint disks around exterior old-old crossings, away from all new lines, resolve each crossing by the unique disjoint matching of the four ends respecting the two orientations. This operation commutes with the antipodal map, which reverses the orientations of all arcs. It leaves $2p$ disjoint directed arcs from positive to negative and possibly closed curves. Every intersection with a new line still changes the corresponding sign from positive to negative. Hence each arc meets every new line exactly once, and the closed curves meet none. The closed curves are contractible since an essential one would separate the two boundaries and intersect a directed arc. Their disk interiors contain no part of any new circle since these circles are essential. Discard these curves.

The sign of the product of the old forms at the new-new crossings can be read by changing signs across the retained arcs. In fact outside each smoothing disk the old coloring is unchanged, and inside it the alternating boundary signs extend across the two disjoint new segments by changing sign at each. Removing a closed curve reverses just the coloring in its disk, which contains no new crossings. Thus the old product sign on the new crossings is constant between consecutive arcs and alternates between columns.

Cyclically order the $2p$ cuts by their positive endpoints. Successive cuts bound disks, called columns. The antipodal map preserves cyclic order on the columns, since it swaps the two boundary components and reverses orientation on the annulus. It takes every cut to the one $p$ places later since no arc can be its own antipode (an interval map reversing the ends has a fixed point). Each new circle traverses the cuts in cyclic order on choosing its orientation, by the single intersection with each. Take $p$ consecutive columns. They contain exactly one lift of each new-new crossing, and the order of new labels on the final cut from positive to negative is the reverse of the order at the first.

## Sorting within one column

The new wires in a column all run from the first cut to the second. Each pair intersects at most once. Their directed crossings can be processed in an order respecting the wire directions. Indeed, if there is a directed cycle, take a simple one minimal by inclusion of its interior. No wire segment at a cycle vertex can enter the interior. Otherwise follow that wire, forward or backward as needed, until it next meets the cycle, which it must do since both its ends are outside. This directed chord splits off a smaller directed cycle. Thus at every vertex the cycle turns onto a different wire and always turns to the same side. This would strictly increase (or always strictly decrease) the wire rank on the first cut at every turn. Indeed the oriented crossing sign of two wires is determined by their initial order since both join the same two sides of a disk and they cross only once. This contradiction proves acyclicity.

Take any ordering given by this acyclicity. Each crossing swaps adjacent wires. Inductively the relative order of two wires in the current list records on which side of the second the first wire currently runs, since this changes only at their mutual crossing. At a ready crossing both incoming wires run on the same side of each third wire, proving adjacency. The wires on the positive-boundary side of the crossing are precisely those whose forms are negative there. Thus if $i$ wires precede the swapping pair in the list, its slot $i$ equals the count of negative nonincident new forms. In the sectors of equal incident signs, the new product sign is $(-1)^i$. Since the old product alternates by column, the slots counted by $b$ have one parity per column, alternating in consecutive columns. Call them adverse.

## A path must encounter many adverse swaps

Number columns from 0 to $p-1$ and slots from 0 to $t-2$. Consider any walk
$$
 y_0,\ldots,y_p,\qquad |y_{c+1}-y_c|=1,\qquad y_p=t-2-y_0
$$
in the slot interval with $y_0$ of adverse parity in column zero. Every $y_c$ then has adverse parity in its column. Let $w$ count swaps at those sites with multiplicity, summing over $0\le c<p$. I claim $w\ge h$.

Assume $w\le h-1$. Mark the first $r=y_0+1$ initial wires as ones and all others as zeros. Ignore swaps within either class, keeping the relative order of binary tokens in each class. Every mixed swap changes $10$ to $01$ by reducedness. Number ones from the right by $a$, zeros from the left by $b'$. Their swap occurs at slot $r-a+b'-1$ after both predecessor swaps $(a-1,b')$ and $(a,b'-1)$ whenever present. Thus incrementing $a$ or $b'$ gives an ordered chain of swaps making left or right steps in the slot interval. The complete chain runs from $(1,1)$ to $(r,t-r)$ in $t-2$ steps.

Starting at the first swap, proceed through columns $c=0,\ldots,p-1$ maintaining the following property. The current chain swap is at $y_c$ in a column numbered at least $c$. While it is in column $c$, insert a two-step excursion from $y_c$ to a neighbor and back, incrementing each coordinate once. Charge this excursion to that swap. The new chain swap is again at $y_c$ in a column at least $c$. When its column exceeds $c$, advance one step of the prescribed walk to $y_{c+1}$. This maintains the property.

Indeed the excursions use distinct swaps at the counted sites by strict chain order. Even including the excursion just requested there are at most $w$ of them. Both coordinates remain in range because the prescribed walk alone takes $r-1-(h-1)$ left steps and $t-r-1-(h-1)$ right steps, leaving $h-1$ spare steps of each kind. Therefore the procedure ends with a swap in a column numbered at least $p$, impossible.

For (1) take a periodic walk of period $2p$ going from $h-1$ to $h-1+p$ and back in unit steps. After $p$ steps its slot is the reflection of the starting slot. Use the $p$ shifts matching the required initial parity. At each column their sites cover each interior slot of the correct parity in this band twice and each endpoint of the correct parity once. Summing $w\ge h$ proves (1).

## Two consequences

Write $s=t-p=2h$ and $\epsilon=1$ for even $p$, $0$ for odd $p$. Let $D$ denote projective black defect.

* If **all projective** old crossings lie in $B$ and $p\ge3$, take an auxiliary line at infinity disjoint from the closed chamber and avoiding all vertices. The signed sweep identity in [01-size](01-size.md) gives $D-F=3b-s(t-1)/2$ for $F$ the old affine defect. In particular
$$
 D\ge F+\frac{s(p-2s+2)}4+3b_<+\frac32b_=,\qquad F\ge\epsilon p/2.
$$
This estimate does not require the affine ceiling. It applies also when $p$ is odd and the original infinity had passed through the chamber.
* In the affine situation of the last section of [02-uniform](02-uniform.md), suppose the unrestricted ceiling is attained, $p\ge4$ and $t>p$. Count $\mu$ separating incidences between finite old vertices and new walls relative to any chosen affine chamber. If every old line has a retained vertex there, then
$$
 \mu\ge\frac{s(p-2s+2)}{12}+\frac{\epsilon p}{6}-\frac D3+2g+b_<+\frac12 b_=,
$$
where $g$ counts worsening events under contraction to the actual scale. Indeed the signed identity there reads $F=D+3(\mu-2g-b)+s(t-1)/2$, now with $F$ the old affine defect plus twice the number of old parallel pairs. Again $F\ge\epsilon p/2$. The retained-vertex condition holds automatically when $\mu<p-2$. Thus without that condition one can drop the extra nonnegative terms and take the minimum of the bound and $p-2$.

## A quadratic bound on distinct missed vertices

The following strengthens the second consequence. Let $p\ge3$, $t=p+s$ with $s$ positive and even, still assuming projective simplicity. Write
$$
 J(p,s)=s(p-2s+2)+2\epsilon p.
$$
Then
$$
       12M\ge J(p,s)-4D.                         \tag{2}
$$
Here either of these settings is allowed.

1. In the projective plane take **any** open chamber of $T$, and let $M$ count all old vertices outside it. Either color may be called black.
2. In the affine plane take **any** open affine chamber of $T$, and let $M$ count the finite old vertices outside it. Here require that all doubles on infinity have black flanks, as at the unrestricted affine ceiling.

The count gives unit weight per missed vertex, regardless of how many new lines separate it from the chamber. For $s=p/4+O(1)$ the main term of the lower bound is $p^2/96$. The projective statement follows from the affine one by choosing a generic infinity disjoint from the closed chosen chamber and avoiding all vertices.

First suppose that every old line meets the given affine chamber. Use the signed sweep as in the second consequence, with $g$ counting flips worsening the signed excess as one returns from large dilation. The identity
$$
 F=D+3(\mu-2g-b)+s(t-1)/2
$$
requires just this meeting condition, even for an old line with no retained crossing. Indeed the large-scale sweep for separated groups in [01-size](01-size.md) holds with either choice of color. In the [dilation argument](04-separated.md) the mixed terms at a simultaneous crossing of one old and two new lines cancel on each side since the two new forms restricted to the old line have a common positive point, available throughout expansion. At infinity only the black-flank condition enters the identity. At an old vertex the separating new walls cause flips of alternating signs. To see this, choose on each incident old line a fixed point in the original chamber. Immediately before each flip under contraction, the new wall cuts both old lines on the rays pointing away from these two points, since the new form is positive at the vertex but decreasing to zero there and is positive at both chosen points even at the flip. The old wedge is thus the same for every such wall. Its full color toggles once per flip, and the triangular face just before the flip has this color. The signed changes consequently alternate. In particular $\mu-2g\le M$. Together with (1) and $F\ge\epsilon p/2$ this proves (2).

If $r\ge1$ old lines miss the chamber, move all $r$ to the new group. This leaves the open chamber unchanged, since each added line has constant strict sign there. The old vertices lost from consideration were all counted in $M$. Their number is at least
$$
       R=r(p-2)-\binom r2,
$$
since each old line has at least $p-2$ finite old crossings. It is also at least $p-2$.

Here is the arithmetic allowing the transfer. We need only consider $J(p,s)>0$, whence $s<p/2+3$. Always $J(p,s)\le(p+2)^2/8+2p$. For $3\le p\le20$ this is at most $12(p-2)$, so suppose $p>20$. If $r\ge p/10$ then $12R\ge 6r(p-3)\ge 3p(p-3)/5\ge J(p,s)$, which suffices. Otherwise the remaining old group has at least three members and all meet the chamber. Apply the preceding case to these $p-r$ lines, with new difference $s+2r$ and unchanged $D$. Dropping the nonnegative parity term in that bound gives
$$
 12M+4D-J(p,s)\ge
 r(14p-9s-14-16r)-2\epsilon p>0
$$
by $s<p/2+3$, $r<p/10$. This proves (2), without any assumption on the number of retained vertices.

### Other size order and a color correction

For $p\ge t\ge3$ of the same parity, (2) continues to hold with
$$
          J=2(p-t)(t-1)+2\epsilon p.
$$
In this case use $b\ge0$ alone in the signed identity, also after moving $r$ old lines into the new group even if their size order reverses. If $r\ge1$ and $p\le14$, the trivial bound $J\le(p-1)^2/2+2p\le12(p-2)$ suffices. For $p>14$ and $r\ge p/2$ we have $12R\ge3p(p-3)\ge J$. Otherwise $1\le r<p/2$, and the excess over $J$ obtained by transfer is at least
$$
 12R+2(p-t-2r)(t+r-1)-J
     =r(14p-6t-14-10r)-2\epsilon p>0.
$$

In either size order the affine version also holds without requiring black flanks if one adds $12h_{LL}$ on the left of (2), where $h_{LL}$ counts old doubles flanked by white intervals in the **full** coloring. Indeed the signed identity for $F$ acquires $+3h_{LL}$ on the right by [01-size](01-size.md), since the other white-flanked doubles already cancel against their individual correction terms at infinity. The transfer can only lower the number of such old doubles. This last observation is due to reviewer 01.
