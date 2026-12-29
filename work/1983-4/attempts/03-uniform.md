# [1983-4](../../../catalog/1983/1983-4.json) · Counting levels around a missed triple

Candidate sharpening of [02-uniform](02-uniform.md), with the same notation. For $n=2q$, even $q\ge72$, affine equality at the main ceiling would force
$$
 \mu\ \ge\ \frac{37q}{82}-25D
$$
for every balanced split and every affine chamber. As usual $D\in\{0,2\}$ is the full projective black defect. The argument improves the leading coefficient and gives no unconditional upper improvement. The earlier bound can be better at finite sizes with $D=2$.

Suppose a counterexample exists. Then $\mu<q-2$, so each old line has a retained finite old crossing in the chosen chamber. Use the notation and preliminary estimates in 02-uniform with $a_c=(q/2-D)/3$, $\delta=a-a_c$, $D_L\le3\delta$ and $v\le D$ adverse chamber corners. As there, every old single on infinity must face a new double. Indeed $7q/12-3D/2-9\ge37q/82-30D$ for $q\ge72$. The opposite new pair count $r$ satisfies
$$
 r\ge q/2-D/2-(\mu-5q/12+4D/3)>6.
$$
Consequently every new chamber with at most three negatives in one lift misses infinity even in its closure. Also $k\le D$ where $k$ counts old doubles. In fact every such double needs two black quadrilaterals by the argument at the end of [02-four](02-four.md), valid for $\mu<q$. A triangle with a new third side would cut opposite empty ends from parallel lines each with a retained point. A triangle with three old sides would need two finite old vertices of complementary separator sets at cost $q$. A quadrilateral accounts for at most two such corners.

## Adverse incidences and pure triangles

For a new line $i$ write $I_i$ for its initial singleton count and $b_i$ for its number of adverse crossings. Thus $w=\sum_i(b_i-I_i)$. Call an incidence the choice of an adverse crossing, one of its two new lines, and one of the two gaps immediately flanking it on this line. At most $2w$ such incidences are off the supporting side and have a nonzero number of old hits in the gap. This counts every gap on an unused line if applicable.

Indeed an unused line has only $2b_i$ incidences altogether. On an active support use the $q-2$ off-side gaps with numbers $t$ of hits and $j$ of adverse endpoints. Each $t+j-1$ is nonnegative by the sign rule in [03-nearseparation](03-nearseparation.md) and is at least $j$ when $t>0$. The sum is $2+2b_i-c_i-h_i\le2(b_i-I_i)$ where $c_i$ is the number of adverse endpoints on the supporting side and $h_i$ the number of hits there.

Write $P_T,P_L$ for the numbers of exterior pure new and pure old black faces. Of the $2b$ equal-sign adverse sectors at most $v$ are interior and at most $4D$ belong to quadrilaterals. An exterior sector in a mixed triangle consumes two incidences above. Neither edge toward the old hits can run into a supporting side, because the equal-sign sector next to such a side at a chamber corner points into the chamber. Thus $P_T\ge2b-w-5D$, using uniqueness of the adverse apex in each pure triangle by [02-hull](02-hull.md).

Also $P_L\ge Q-4D$, where $Q$ counts noninitial white singles. At such a single its inward black sector has two old sides, at least one of which encounters another old crossing before its separator, by the singleton sweep. If triangular this gives a pure old triangle. It is counted only once since both edges point toward the separator only at the farthest vertex as measured by that form. A quadrilateral uses at most four such sectors.

Set $W=R+\beta+\gamma$ for all black misses and $Z=a+b+R+\gamma+u$ for the white misses. The exterior old vertex count is at most $z=Z+W+k$. In the identity of 02-hull the alternating quadrilateral count $M$ is at most $D$. Therefore
$$
 3b+\tfrac32(Q-w)-z\le15D.\tag{1}
$$

## Clean triples

As in 02-uniform let $N$ count nonterminal white misses, $F=\sum_P(h(P)-3)_+$ with $h(P)$ the number of separators, and $\alpha$ the number of odd white multiple misses. Call a triple clean if terminal and with no earlier swap on either wire in any outward sweep by a separator. At least $\alpha-F-N-2W+Q$ are clean by the predecessor count of 02. We claim
$$
 \alpha\le 3w+N+2W-Q+F+3\delta+30D .\tag{2}
$$

Here are the local details. Retain the inward black sector at each clean triple $P$. At most $4D$ of them are on quadrilaterals. Otherwise the inward triangle has its new side on a separator $V$ since each inward ray reaches its separator before an old crossing. This side is an interval in a gap with at least two old hits. If there is another hit in that gap on either side, the adjacent interval gives a black polygon sharing an old hit on the other side of $V$. It cannot be triangular since another missed crossing would occur on that wire toward the same end, contradicting cleanness. Indeed it would be in the neighboring chamber of depth two across $V$, and both low chambers miss infinity. Such exceptions cost at most $4D$ more triples by the shared vertex of the quadrilateral. Each retained gap thus has two hits and gives at most one retained triangle, since only one side of the interval is black.

Discard a gap if either endpoint is adverse, counting an incidence as above. Otherwise on $V$ the count of negative nonincident forms has a strict local maximum of two in this gap. At either end the black sector adjacent to the gap is on the $V$ positive side, since crossing the first old hit changes to the negative side. By favorability the other incident form is negative inside the gap. Write $A,K$ for these two endpoint labels. A supporting line cannot have this local maximum, since on either half of a support away from its side the count increases monotonically. Thus both neighboring gaps have a local minimum of one, since level zero would give a supporting side. These local comparisons are along finite segments by the bound on $r$.

If a neighboring minimum has just one hit, its other endpoint must be adverse. In fact both incident forms are positive along the minimum, so favorable endpoints would give equal colors there on the same side of $V$, requiring evenly many hits. Discard this case against the incidence at that other endpoint. Each one-hit gap counted this way has only one favorable end, so this charge is unique and disjoint from the earlier two-hit charges. The total discarded against incidences is at most $2w$.

A minimum with two or more hits has an internal interval black on the positive side of $V$ immediately after the first hit from the maximum end. A triangle there gives a singleton under the sole negative label, say $A$, making $A$ an active support. In particular its side contains two hits and a white interval between its extreme hits, by the inward color at the singleton (there may be other hits in between). An empty minimum has two favorable endpoints and its edge is the base of a pure triangle, unless on a quadrilateral. The pure triangle has an adverse apex on the label of the crossing with the maximum. Exceptions to these triangle conclusions cost at most $8D$, since each quadrilateral edge belongs to one gap with at most two neighboring maxima.

Thus we may choose one of $A,K$, say $A$, with a supporting side containing an internal white interval, except possibly when both minima are pure bases. In the latter case both $A,K$ have adverse incidences at the corresponding apices. If neither has an internal white interval, both have zero initial count. At most $w$ adverse incidences exist on labels with zero initial count, counting here just the label and the adverse crossing. Each can be used once for this argument. Indeed its pure triangle is specified by the positive equal-sign sector at that low apex in the affine lift. On its base line the endpoint on the given label determines the adjacent maximum uniquely. Thus we discard at most $w/2$ triples here.

For clarity, any white singleton, even a noninitial one, forces some internal white interval on its separator. Its two wires meet the side. If there are only two hits the swap is initial since no other wire enters that singleton chamber. With three or more hits there is an internal white interval by alternation.

At $Z=A\cap V$ just $K$ is negative among nonincident forms. From the chosen end of the supporting side along $A$, the first two crossings are therefore $K,V$. For each supporting end this specifies at most one triple since the two-hit maximum gap on $V$ is the one incident to $Z$ with $A$ negative. Discard at most $2v$ triples if the corner with $K$ is adverse. Otherwise the gap $K,V$ has odd hit count. Its hit nearest $Z$ belongs to the pair through $P$, with the other wire the next hit toward the supporting side. For this use the clear triangle argument in [03-ten36](03-ten36.md). Briefly, on the two inward axes through $P$ the positive intercepts of $V$ precede those of $A$. Thus $Z$ is outside the positive quadrant. Toward the nearer axis on $A$, $V$ becomes positive. Up to the nearer intercept the segment is clear by the corresponding clear segment on $V$ and the axis segment between the cuts. The segment between the two axis intercepts on $A$ is clear using the segments back to $P$.

If there are three or more hits in the gap, its first interval from $Z$ between old hits gives a quadrilateral, since a triangle on this interval would require $P$ in one of the adjacent low chambers of depth one or two. Discard at most $4D$ such cases, as the interval's two old labels specify $P$. Otherwise the second hit is the first supporting hit. The next two supporting hits give the first white slot. Its exterior black sector closes at an initial white singleton $X$ unless a quadrilateral uses the slot, costing at most $8D$ triples since a slot may be used at either end of its support.

Now the black old face through the interval between the first and second supporting hits has two bounded edges, one ending at $P$, the other at $X$. Indeed these two segments out to $P,X$ are clear, and there are retained vertices in the opposite directions. This face is unbounded on that side since its other ray at $P$ is free by terminality. The charging argument from 02-uniform therefore bounds the number of such triples by $D_L$. Explicitly, on any old polygon with $j$ sides cut by infinity there are at most $j-2$ bounded edges. The triple charges are distinct since inward rays aiming at one another would have retained vertices between them. At least one more bounded edge comes from a singleton by the same reasoning. Thus at most $j-3$ triples use the polygon. The preceding losses are at most $5w/2+30D$, giving (2) with room to spare.

## Incoming marks and the combination

Assign one incoming charge to each nonterminal white miss, as in 03-nearseparation. Let $I$ count all black misses receiving two charges and $A_2$ the singly missed ones among them. Thus
$$
 N\le W+I,\qquad N\le R+A_2+2\beta+2\gamma .
$$
Any such double charge marks a corner forcing at least four sides in the old incoming black face, **even at a multiple miss**. In fact if triangular the third edge joins its two white neighbors. The two charged edges are finite, so this third edge would be finite and would point inward on both ends, forcing retained vertices between. This is the strong incoming rule from 03-nearseparation applied one face at a time. No quadrilateral has two such marks, since adjacent marks are impossible and opposite ones would require both white neighbors to assign charges twice. In larger polygons nonadjacency gives at most $\lfloor j/2\rfloor\le j-3$ marks. Hence $I\le D_L$.

Retain also the double outgoing marks $B_2$ from the singly missed sweep and their overlap $H$ with $A_2$. The two opposite marked sectors of a doubly marked singleton cannot both be quadrilaterals by 03-nearseparation. The combined marks from $I$ and $B_2$ are still nonadjacent within each face. Charging one half per mark in quadrilaterals and one in larger polygons yields
$$
 A_2+B_2-R\le H,\qquad I+B_2+H\le2D_L.
$$

For the arithmetic put $C=R+B_2-Q$, so $b=a+w-B_2+C-\alpha+\gamma$. Use the following expressions with their upper bounds. The first follows from $\mu=a+b+2g$ as in 02-uniform. The $k$ row uses the old double argument above.

| Weight | Expression | Upper bound |
|---:|---|---:|
|82| $5\delta/2-a/2+w-B_2+C+\alpha+3\gamma+2R+2\beta+2u+F$ | $\mu-5a_c/2$ |
|134| $-C$ | $0$ |
|57| $2B_2-Q$ | $0$ |
|10| $A_2+B_2-R-H$ | $0$ |
|4| $N-R-A_2-2\beta-2\gamma$ | $0$ |
|58| $3b+3(Q-w)/2-z$ | $15D$ |
|34| $\alpha-3w-N-2W+Q-F-3\delta$ | $30D$ |
|30| $N-W-I$ | $0$ |
|58| $k$ | $D$ |
|10| $I+B_2+H-6\delta$ | $0$ |
|20| $I-3\delta$ | $0$ |

Substitution gives
$$
 17a_c+9w+48F+6A_2+106u+140\gamma
 \le 82(\mu-5a_c/2)+1948D.
$$
Thus $82\mu\ge 37q-2022D$, contradicting the assumed counterexample.
