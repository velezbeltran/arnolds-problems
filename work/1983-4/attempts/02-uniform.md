[1983-4](../../../catalog/1983/1983-4.json) · 29 December 2026 · Candidate general bound

# A uniform improvement for balanced splits

Use the notation of [02-level](02-level.md) with $n=2q$, $q\ge56$ even. Suppose the affine ceiling is attained. I claim that for **every** balanced partition and affine chamber,
$$
 \boxed{\mu\ \ge\ 3q/7-7D.}
$$
This increases the leading coefficient from $5/12$ by $1/84$ for arbitrary splits, even when there are no mixed parallel pairs. It does not give an unrestricted upper bound on the maximum.

Here is the idea. A near equality in the earlier incoming and outgoing counts would require many triple misses. Each clean triple needs a new line for its inward black triangle. Almost all available new lines must already serve the exterior triangle of a terminal single miss. Sharing such a line forces an unbounded old black face with two bounded edges. This costs old defect, which is also scarce near equality. The proof uses the free-ray observation of 03, counting consecutive white misses even in the presence of old defect.

## Notation and reductions

Suppose there is a counterexample. It has $\mu<q-2$, so every old line has a retained finite crossing with another old line inside the chosen affine chamber. Put
$$
 a_c=(q/2-D)/3,\quad \delta=a-a_c,\qquad L_0=\mu-5q/12+4D/3.
$$
Here $a=k_*-b$ as in 02-level. The old defect $D_L\le3\delta$ and $\delta\ge0$. Write $W=R+\beta+\gamma$ for the number of black misses in the incoming classification of [03-nearseparation](03-nearseparation.md), with $R$ the single black count. Let $N$ count nonterminal white misses and $Q$ noninitial white singles. Use $A_2,B_2$ for the incoming and outgoing double counts of 03, assigning one incoming charge per nonterminal white vertex and one outgoing charge per noninitial white single.

From the final computation of 02-level, $L_0\ge k+2w$. Also every old single hit on infinity faces a $TT$ double across its black interval, since $7q/12-3D/2-9\ge3q/7-7D$ for $q\ge60$, and for $q=56,58$ with $D=0$ rounding the left side up gives $24,25$ respectively (for $D=2$ the inequality already holds). In particular $d\ge q/2-D/2-k$. Hence the number $r$ of oppositely oriented new parallel pairs satisfies
$$
 r\ge q/2-D/2-k-w\ge q/2-D/2-L_0.
$$
Since $0\le L_0<q/84$, $r>6$. Thus every $T$ chamber of level at most three avoids infinity even in its closure. Level is the smaller sign count of the $T$ forms in a lift, with all $T$ forms chosen positive on the given affine chamber. Even where a pair vanishes at infinity there are at least $r-1$ remaining opposite pairs.

Write $B$ for the projective chamber and $v$ for its adverse corners. An adverse corner inside $B$ belongs to a black face with at least four sides, since every old chord crosses another there. A black quadrilateral can meet at most one such corner. Two neighboring corners would use a whole empty supporting side and one old side joining the other two new sides, an uncrossed chord. Two opposite corners would require four new sides, impossible in the presence of chords. Thus $v\le D$.

On any active support let $b_i,c_i,h_i,I_i$ be its adverse crossing count, adverse endpoint count, number of old hits on the side and number of initial white slots occupied. Then $2+2I_i-c_i\le h_i\le 2+2b_i-c_i$ by 03. Call a line saturated if $I_i=b_i$. Among supports with $b_i>0$, saturation requires every off-side gap adjacent to an adverse crossing to have zero hits and every other off-side gap to have one. The total number of unoccupied slots $\sum_i(b_i-I_i)$ including unused lines is $w$.

## Clean intervals

Retain as clean singles those initial white vertices which are terminal. Retain as clean triples white triple misses with terminality and no earlier swap on their wires in any full outward sweep by one of their separators.

There are $N$ nonterminal white misses by the incoming rule of 03. At most $2W-Q$ white triples have an earlier swap: take the last preceding swap on either wire in such a sweep. It is a neighboring black swap by the predecessor argument in 03 applied to the full sweep beyond that wall. This argument uses only the old colors. The common segment has no intermediate old crossing and goes outward from that black vertex, whose two outgoing rays can each be used only once for a nearest successor. The $Q$ outgoing charges to singly missed successors already occupy distinct such rays. Indeed a segment between a black predecessor and a charged successor in the singly missed sweep stays in that same singleton chamber by convexity, so no intervening old crossing is skipped. The white odd multiple count $\alpha$ includes at most $F$ with more than three separators. Thus clean singles plus half the clean triples number at least
$$
 2b-w+\alpha/2-N-W+Q/2-F/2. \tag{1}
$$

For a clean single take the outward black sector and for a clean triple the inward black sector. Both have the indicated color since their number of separators is odd. If triangular, each uses a new side. For the single this follows from terminality and the chamber avoiding infinity. For the triple each ray meets a separator before any old crossing by the no-predecessor condition. Such a triangle takes an interval between successive old hits in one gap of a new line. The interval lies off the side of $B$: a triple chamber is not adjacent to $B$, and for a single its separating wall lies on the inward side. Distinct triangles take distinct intervals.

We lose at most $2D$ target sectors to quadrilaterals. Indeed each such polygon has a new side by the same terminality or no-predecessor argument and so has at most two old-old corners. On active supports the total number of off-side intervals between old hits is at most $2w_a$ by the off-side hit count of 03. Indeed at least $q-2-2b_i+c_i$ off-side gaps must be nonempty.

Here $w_a$ is the portion of $w$ on active supports. Put $w_u=w-w_a$. Let $U$ count unused new lines, those with no old hits on $B$. Counting $2q$ chord ends by $2+2I_i-c_i\le h_i\le2+2b_i-c_i$ gives
$$
 2b-w-v\le U\le 2b.
$$
On such a line let $E_i$ count the empty gaps between new crossings, so $E_i+1$ intervals are available between consecutive old hits in gaps. Call an unused line regular if it has no adverse incidences, one empty gap and that gap borders a pure black triangle. A line with no adverse incidences has $E_i\ge1$ by the sign-list argument of 02-four. Any empty gap between favorable endpoints is either a pure black triangle base or an edge of a black quadrilateral. At most $2w_u$ empty gaps here touch adverse vertices since unused lines have no initial charges. Thus
$$
 \sum E_i\le 2b+4D+2w_u.
$$
At most $w_u$ lines have adverse incidences and consequently $\sum (E_i-1)_+\le w+3w_u+5D$. Write $P=\sum (E_i-1)_+$. Every irregular line either has an adverse incidence, has more than one empty gap, or uses a quadrilateral. Hence
$$
 U+\sum_{\text{irregular}} E_i
 =\sum E_i+\#\{\text{irregular lines}\}
 \le 2b+3w_u+8D+P.
$$

Charge one per clean single triangle and one half per clean triple triangle. The irregular lines actually cost at most $\sum_{\text{irregular}}(1+E_i)-P/4$. Indeed at most two different gaps on one unused line can carry single exits. Choose lifts with one negative among the other $q-1$ forms. Each sign vector occurs on at most one arc by convexity. Two such distinct patterns differ in two signs, so the corresponding gaps are at distance two modulo $q-1$ in the cyclic list, by following a lift of less than half a turn. Three pairwise such positions are impossible. In each of these at most two gaps clean single exits use only alternating intervals since the incident chamber across that unused line has a different sign pattern from the singleton, with the line's own sign reversed. Indeed the unused form must be positive inside any singleton chamber carrying a single exit there, since its separator is active. Thus among $E_i+1$ intervals at most $(E_i+3)/2$ can carry single exits, and each other interval costs at most one half. This proves the saving. In particular
$$
 U+\sum_{\text{irregular}} E_i-P/4
 \le 2b+3w_u+8D+3(w+3w_u+5D)/4
 \le 2b+6w+12D-5w_a.
$$

## Sharing a regular line

We bound the excess above one on each regular unused line $V$. Recall from 02-four how the sign list works on $V$. For successive crossings the signs of the crossing forms immediately before their respective crossings have ratio $(-1)^{h+1}$ if the intervening gap has $h$ old hits. Indeed the product of the omitted forms' complement has the same sign at both favorable crossings. The list negates after a half-turn. There is one triple gap or two double gaps, since exactly two intervals are available.

Two single exits cannot occupy one triple gap: they would lie on opposite sides of it, hence in adjacent chambers, impossible for two singleton sign patterns. For separate gaps with the same label, convexity excludes two such gaps on one line. With distinct labels, use lifts with one negative sign at each gap. The short arc crosses only the two differing labels, in the order passing through the sector with both negative, as a supporting side is excluded by the even gaps. Thus the intervening gap has even hit count and must be empty. Its pure black triangle has the two negative signs and $V$ positive by favorability, forcing the opposite vertex to be an adverse corner of $B$. This costs at most $v$ over all regular lines since this triangle is determined by the opposite sector at the corner.

It remains to bound a charge of $3/2$ from one clean single and one clean triple. They must occupy separate gaps since their chambers are not adjacent. Call the singleton separator $A$. Start on the singleton gap with only $A$ negative. The next $q-1$ crossing signs are all positive except at $A$. Since the initial gap is even, the first and last signs agree by half-turn negation. Thus the other two even gaps flank the crossing with $A$. The pure triangle has apex $O$ on $A$, an adverse crossing with another line $B'$.

By the transition argument in 02-four, the chamber of the triple $P$ lies across the $A$ side of this pure triangle. Indeed the black side on $V$ is unchanged when passing the crossing with $A$ and the first old hit. The forms of $A,V$ therefore have the same sign at $P$ and $B'$ has opposite sign. As $V$ cuts off the inward sector of $P$, it is negative there. Thus the three negatives are $A,V,K$ for some $K$. On $A$ from the supporting side to the lift of $O$ bounding this chamber one crosses precisely $K,V$ in that order, since $V$ is immediately before $O$ by the pure triangle. The low-level arc stays finite as each point of infinity has at least $r-1$ negative forms. In particular for a fixed $A$ there are at most two such configurations, one at each end, since the first three new crossings are specified by the direction of travel.

The support $A$ receives initial charges. If unsaturated or incident to an adverse corner on $B$, count both possible configurations against the total $w_a+2v$ of these lines, with excess one half each. Otherwise $K$ is favorable as it is the first crossing from the supporting side. The gap between $K,V$ contains exactly one old hit by saturation, provided $V$ meets $A$ favorably, as it does by regularity.

The two old labels at $P$ give this unique hit and the supporting-side hit nearest $K$. For detail use the axes through $P$ directed toward the chamber as in 02-four. Each axis meets $V$ before $A$ at positive coordinates. The point $Z=A\cap V$ is therefore outside the positive quadrant, say in the second quadrant. Along $A$ towards the second axis the form $V$ is positive, so this is the direction towards $K$. The segment from $Z$ on $V$ to that axis is free of old crossings since the two hits on the adjacent double gap are precisely the labels of $P$. This segment is finite since the triple chamber avoids infinity. The axis segment between the two walls is also clear by the absence of predecessors. Thus the corresponding side from $Z$ on $A$ is clear by the triangle test. Both axis segments from $P$ to $A$ are clear, so the segment between their cuts on $A$ is clear as well. This proves the stated order.

From this end of $A$ the next two supporting hits form a charged singleton pair by saturation. Call its vertex $X$. The old interval between the first and second supporting hits is black. Its old black face has two distinct bounded edges, through those hits and ending at $P,X$ respectively. Indeed the segments outward from the hits to the two vertices are clear by the preceding argument and the initial-swap condition. The inward rays from $P,X$ continue to retained vertices, so these edges are bounded. At $P$ the face turns outward along the other wire because the incoming wedge is white. That ray is free by terminality. Thus the corresponding unbounded affine piece of this face has at least two bounded sides. This works even when $X$ is nonterminal and when some old labels are parallel.

In total these configurations number at most $D_L$. A projective old polygon with $j$ sides has at most $j-2$ bounded edges if cut by infinity, counting both affine pieces. If infinity merely touches a vertex of that polygon it still has at most $j-2$ bounded edges. Each configuration in this polygon supplies a distinct bounded edge charged from a triple $P$, since a triple uses just one inward triangle. There is also at least one further bounded edge charged from a single $X$. Two distinct charging vertices cannot use the same edge since their rays pointing toward one another would have retained vertices between. Thus at most $j-3$ configurations use the polygon. This costs total excess at most $D_L/2$.

Combining regular excesses and the irregular bound with (1) yields
$$
 2b-w+\alpha/2-N-W+Q/2-F/2
 \le 2D+2w_a+2b+6w+12D-5w_a+v+(w_a+2v)+D_L/2 .
$$
Thus
$$
 \alpha\le 14w+2N+F+2W-Q+34D+D_L. \tag{2}
$$

## A sharpened count of free rays

Let $Z=s+\alpha+u=a+b+R+\gamma+u$ count white misses. On each old line orient both directions outward from the chamber. Every ray from a white miss going outward and free of further old crossings costs an edge of $D_{a,L}=3a+D-2k$, along the other wire inward in an unbounded old black piece. This is the argument of 03 at eight intrusions. The inward ray encounters a finite vertex since retained vertices lie there. Distinct charges use distinct bounded edges: two charging endpoints of a single edge would have a retained crossing between them. For a nonfree ray take the first further old crossing. This too is missed since a separating form is decreasing. At most $2W$ rays can arrive at black misses.

Claim that the other nonfree rays, giving oriented edges between white misses, number at most
$$
 D_L-B_2.
$$
On each old black polygon of $j$ sides mark its corners bearing double outgoing charges in the sense of 03. Each mark is a black miss, has two finite neighboring vertices which are white misses, and forces $j\ge4$. In this count the two neighboring edges are affine segments, both directed away from the mark.

An oriented white-to-white edge $XY$ cannot border an old black triangle. As observed by 03, the black polygon turns along the other wire of $X$ inward and the other wire of $Y$ outward. The first of these sees a finite vertex. In a triangle the two finite edges force a finite triangle, since a linear functional defining infinity keeps its sign around those two edges in a convex lift. The separating form at $X$ decreasing along $XY$ would have to be greater than its value at $X$ and less than its value at $Y$ at the third corner. This is impossible.

For $j\ge4$ and $m$ marks we show at least $3+m$ edges are unavailable. At every white miss the black polygon uses one inward ray and one outward ray. An edge between two white misses either crosses infinity, using two outward rays because each inward ray has retained vertices, or is finite and oriented. Indeed a finite edge cannot use two inward rays since retained crossings then intervene, and cannot use two outward rays since the chamber meets that line.

* Each mark excludes its two incident edges, all distinct. This suffices for $m\ge3$. With two marks, if the remaining chains are all oriented, each must start and end with an outward ray from a white neighbor of a mark, impossible by coherence along the chain (a common white neighbor would have two inward rays).
* With one mark the same argument excludes a fully oriented complementary chain. If only one edge in that chain fails, all vertices apart from the mark are still white misses, since the two neighbors of the mark are white. That sole exceptional edge crosses infinity. This is impossible because in a convex lift all other edges preserve the sign of the affine chart, and no vertex is at infinity.
* With no marks, if every vertex is a white miss then all edges are oriented by counting the equal numbers of inward and outward rays. A form separating the starting vertex strictly decreases along each oriented edge by induction, impossible on a cycle. Thus at least one vertex $Z'$ is not a white miss. If only two edges fail they are its incident edges and there is an oriented path from $X$ to $Y$ through all other vertices. From $X$ the edge to $Z'$ goes inward so is finite, hence the last edge from $Y$ to $Z'$ is finite too by the chart-sign argument. But a form separating $X$ is strictly larger at $Z'$ than at $X$ along that inward ray, while along the path and the outgoing ray at $Y$ it strictly decreases. This contradiction proves the count.

Consequently
$$
 2Z\le3a+D-2k+2W+3\delta-B_2 .
$$

## Combining the inequalities

Here are integer multipliers to make the arithmetic checkable. In each row use the displayed expression as a left side with the given upper bound. Let $C=R+B_2-Q$, so $b=a+w-B_2+C-\alpha+\gamma$ by the count of single whites. In the first row we use $\mu=a+b+2g$ with $2g\ge 2(R+\alpha+\beta+\gamma+u)+F$.

| Multiplier | Expression | Upper bound |
|---:|---|---:|
|42| $5\delta/2-a/2+w-B_2+C+\alpha+3\gamma+2R+2\beta+2u+F$ | $\mu-5a_c/2$ |
|140| $-C$ | $0$ |
|56| $2B_2-Q$ | $0$ |
|8| $A_2-R$ | $0$ |
|2| $2A_2+2B_2-R-6\delta$ | $0$ |
|12| $N-R-A_2-2\beta-2\gamma$ | $0$ |
|6| $\alpha-14w-2N-F-2W+Q-3\delta$ | $34D$ |
|24| $2Z-3a+2k-2W-3\delta+B_2$ | $D$ |

The second through fourth rows count singly missed black vertices with zero, one or two received charges. For row five let $H$ count the singly missed vertices marked by both a double incoming and a double outgoing charge. By 03 the two marked faces there cannot both be quadrilaterals. Pricing marks of either kind at one half per corner in quadrilaterals and one per corner in larger polygons gives $A_2+B_2+H\le2D_L\le6\delta$, while $A_2+B_2-H\le R$. Row six uses the bound of two incoming charges at any multiply missed black vertex. Substitution of $b,Z,C$ gives the weighted sum
$$
 3a_c+6\delta+48k+6w+36F+132u+138\gamma
 \ \le\ 42(\mu-5a_c/2)+228D.
$$
Consequently $\mu\ge 3q/7-(44/7)D$, contradicting the assumed counterexample.

## Unequal splits and both parities

The following complementary estimate assumes $p=|L|\ge4$, $t=|T|\ge3$, $p+t$ even, and attainment of the affine integer ceiling. Write $s=t-p$, $\epsilon=1$ for even $p$ and $0$ otherwise. Use the full black projective defect $D\le5$ and the notation in the [paper](../paper.tex), “Restrictions on the sizes of separated groups.” Unlike the balanced estimate above, this works also for odd groups. Count $\mu$ relative to any affine chamber. Either $\mu\ge p-2$, or the following bounds hold:
$$
\begin{array}{ll}
 \mu\ge [(p-t)(t-1)+\epsilon p-2D]/6 & (p>t),\\
 \mu\ge C/12+(14-3s)\epsilon p/48 & (s=2,4),\\
 \mu\ge C/(3s-2)& (s\ge6),
\end{array}
\qquad C=s(p-2s+2)-(3s-2)D.
$$
For instance at $s=2$ this gives $(p-1)/3-D/3$ when $p$ is even, and $(p-2)/6-D/3$ when odd. For unbounded $s\ge6$ and $t$ below $3p/2$ by a fixed positive fraction of $p$, the lower bound grows linearly with $p$.

Suppose $\mu<p-2$, so each old line has a retained finite old vertex. Keep $F=D_a(L)+2\ell$ with $\ell$ old parallel pairs, $b$ adverse new crossings, $f$ supporting sides of the projective chamber $B$, and $g$ worsening events. At the ceiling every full double direction is black-flanked. We have
$$
 F\ge\epsilon p/2,\qquad
 F=D+3(\mu-2g-b)+s(t-1)/2.
$$
Indeed use the signed sweep in the paper at large scale and then the dilation of [04-separated](04-separated.md). Its proof applies for odd groups as well. The full product has even degree, the mixed terms at an $LTT$ event cancel by their common sign at a retained point, and no correction at infinity changes. The large-scale sweep uses the old affine coloring agreeing with the normalized product where all new factors are positive. Every $LLT$ flip in returning to scale one gives the signed change $\pm2$ to the terms being tracked. The old lower bound is immediate from the formulas for $F$ in both parities. Dropping $g,b$ proves the first case.

Now $s\ge2$. The supporting-side estimate in the paper gives
$$
 4b\ge 2p+(s-2)f.
$$
Let $W$ be the number of intervals between consecutive old hits on a single supporting side that border an exterior black triangle with finite old apex. We claim
$$
 f\ge p-W-D,\qquad W\le\mu,\qquad F\ge2W-4g.
$$

Indeed the $2p$ chord ends alternate color along the boundary. At least $p-f$ exterior black arcs stay on one side without a corner. They border distinct exterior faces by convexity and the distinct adjacent sign patterns. At most $D$ are nontriangular. As 01 observed, a triangle here cannot have its old apex on infinity. At such a black-flanked apex the triangle contains a chord of infinity, so its two parallel old sides run from the supporting line to opposite affine ends. On each old line there is a retained point, necessarily on the other side of the supporting line since those rays have no further crossing. The supporting form would have to be negative along opposite ends of two parallel lines, impossible. For any remaining triangle the finite apex has the sign pattern across the indicated support, possibly negated. Negation would cost $t-1>\mu$ separations. Thus the apex is singly missed by this support. It determines the support and the two chord ends uniquely, so it can contribute only once. Both cuts are on the rays toward retained points, since all the other new forms stay positive on the segments to those points. The incoming old wedge is white.

At each such vertex with a further old crossing on either outward ray, sweep from its supporting wall through *all* old crossings beyond that wall. The first subsequent swap touching either wire is black in the incoming classification by the neighboring-swap argument of [03-nearseparation](03-nearseparation.md). This argument uses only finite affine segments. A black vertex can receive at most two charges by its two incoming wires, and contributes at least one worsening by alternation at that vertex. There are at most $2g$ such nonterminal vertices among our $W$. Each remaining vertex charges two bounded edges in old black unbounded pieces. Indeed these edges point inward, with retained crossings, and the neighboring rays point outward to infinity. The charges are distinct since two inward-pointing endpoints on one line would have a retained crossing between them. The old affine defect counts all bounded edges in these pieces along with the side excess of bounded black polygons, regardless of parity. Thus $F\ge 2(W-2g)$.

Substitute in the signed identity to obtain
$$
 \mu\ge C/12-(s-2)W/4+\max(\epsilon p/6,2W/3).
$$
For $s=2,4$ the right side is minimized at $W=\epsilon p/4$. For $s\ge6$ use the second entry of the maximum and $W\le\mu$. This proves the stated bounds.
