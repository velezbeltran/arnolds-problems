[1983-4](../../../catalog/1983/1983-4.json) · 2026-12-29 UTC · Candidate strengthening for nearly separated groups

With the [04 separation notation and dilation proof](04-separated.md), a hypothetical 172 witness at 32 must satisfy **$\mu\ge4$ for every balanced partition and affine chamber**. Here $\mu$ counts pairs of a finite old vertex and a new line separating it from the chosen chamber. This excludes three intrusions. It leaves the unrestricted maximum unresolved.

Take even $p=t=q\ge6$ and suppose the original affine $T$ chamber meets each old line. Write $B$ for its projective chamber and use homogeneous signs positive there. Let $b$ be the number of unfavorable $TT$ vertices, so their sweep contribution is $\binom q2-2b$. We will also need the following elementary refinement of the supporting-line observation.

### White intervals at supporting sides

In a convex section of the cone of $B$, consider a supporting line $T_i$ with $b_i$ unfavorable $TT$ vertices, of which $c_i$ are endpoints of its side. Let $h_i$ be the number of old hits in that side. Follow a half-turn lifted from the side. Every other $T$ form changes from positive to negative. Thus the omitted $T$ products alternate along the $q-1$ vertices. In the $q-2$ gaps off the side, the old product must change sign except possibly in gaps with an unfavorable endpoint. There are at most $2b_i-c_i$ such gaps, giving
$$
 h_i\le2+2b_i-c_i.
$$
The $B$-side colors at the two corners are black precisely at the $c_i$ unfavorable endpoints. If $h_i>0$, the number of white intervals along this side strictly between successive old hits, judged from inside $B$, is $(h_i+c_i-2)/2$ by alternation. Thus it is at most $b_i$ in every case. Summing over supporting lines gives at most $2b$ such intervals.

### Intrusions and swaps

Orient as in 04 so the final total is the black excess. In the dilation from large scale back to the given configuration, call an $LLT$ event improving if it adds two to the tracked sum. This is exactly when the disappearing small triangle is white, by the local sign change. Events at any one finite old vertex $P$ alternate between improving and worsening. Indeed on each of the two old lines through $P$ choose a point in the specified affine chamber. Every separating $T_i$ cuts the same two rays from $P$ toward those points. Just before passing $P$ it cuts the two opposite rays. Thus the old sign of the disappearing triangle at $P$ is fixed, and the other $T$ factors there change their product sign with each prior event at $P$. In particular the bound for $\mu$ in 04 can replace it by the number of old vertices separated from the chamber by an odd number of lines.

Call an old finite vertex singly missed when just one $T_i$ separates it from the chamber. Its incident lines $A,B'$ meet $T_i$ inside the supporting side of $B$ by following the segments to their chosen points. All other new forms are strictly positive along those segments. In the final arrangement the old sign of the wedge at this vertex facing $T_i$ is white exactly for improvement. Indeed it has the same old sign as the opposite wedge just used in the dilation, and the remaining $T$ forms were all positive at the flip.

Fix $T_i$ and sweep parallel to it outward from its supporting side in the original affine chart. Use just those old wires incident to vertices singly missed by $T_i$. Every such wire is transverse to $T_i$. List the singly missed vertices by increasing distance, breaking ties arbitrarily. Every earlier crossing on either incident wire between $T_i$ and a listed vertex is itself singly missed by $T_i$, by convexity of all the other positive halfplanes. Consequently this list acts by adjacent swaps on the order of the selected wires starting at $T_i$. More explicitly, just before a listed crossing each participating wire has its true rank among the selected wires, since every earlier swap involving it has been performed. The two ranks are consecutive.

At an improving swap with no earlier swap on either wire, the two wires start at consecutive old endpoints on the supporting side. The affine segment joining the endpoints lies in the supporting side since all remaining new forms are positive there. An unselected endpoint in between would have to cross a bounding segment before the vertex. The intervening interval is white in $B$ by the wedge sign. Such intervals are distinct for different initial swaps.

For every other improving swap take the latest preceding swap touching either of its two incoming ranks. This must have occurred at a neighboring gap, since a preceding swap in the same gap with no intervening change would repeat a pair. The wire entering from that neighboring gap has the two approaching wedges on the same side of it. For example, if it moved up at the preceding swap, both approaching wedges are above it. Exactly one old crossing intervenes along this side, so the preceding swap was worsening. Each worsening swap can receive at most two charges, one per outgoing wire before another swap touches it.

### Counting all intrusions

Write $g$ for the number of worsening events and $k_*$ for the net number improving minus worsening. At the singly missed vertices the preceding argument bounds the improving count by $2b$ plus twice the worsening count. At any multiply missed vertex the net count is at most one by alternation, and at least one of its events is worsening. Adding yields
$$
 k_*\le2b+g,\qquad \mu=k_*+2g.
$$
If the separation bound needs $k_*-b\ge d>0$, then $b+g\ge d$. Consequently **$\mu\ge 2d+g$**.

For $q=16,18,20$ respectively, the 04 inequality with $\mu$ replaced by the net gain $k_*$ gives
$$
 \Delta\le\left\lfloor 2q^2/3+q/12+(k_*-b)/2\right\rfloor-1 .
$$
Attaining the original integer ceilings $172,218,269$ therefore requires $d=2,3,4$ respectively. Hence the necessary thresholds on $\mu$ are **4, 6 and 8**. When the original affine chamber misses a whole old line one already has $\mu\ge q-2$ by the finite vertices on this line. This argument does not require the separate favorable-only rigidity estimate of 04.

## Excluding seven intrusions at 36

This uses the old edge exposure observation and an additional black face argument suggested by reviewer 04. At $q=18$ the preceding bound and [04](04-separated.md) already require $\mu\ge7$. In fact **$\mu\ge8$**.

Assume $\mu=7$. If $g=0$ then $k_*=7$ and $b=4$, since $k_*\le2b$ and $k_*-b\ge3$. If $g=1$ then $k_*=5$ and $b=2$ by the same net bounds. Larger $g$ are excluded by $\mu\ge6+g$. Thus $k_*-b=3$. The exact signed calculation in 04 gives old projective defect $D_L$ and number $h_L$ of old white-flanked doubles satisfying
$$
 D_L+3h_L=3(k_*-b)-q/2+D=0.
$$
In particular all old projective black chambers are triangular and the old affine defect is $D_{a,L}=9-2k_L\le9$.

If the first event at every missed vertex improves, each such vertex is an exposed old white wedge. Indeed sweep each $T_i$ outwards as before, now listing **all** old vertices missed by $T_i$ even if other new lines also separate them from the chamber. The old wedge facing $T_i$ at each is white, since the two rays toward points in the selected chamber are independent of which separating line was first. Every intervening crossing along a wire is on this same list by linearity. The preceding-swap argument rules out any wire repetition, so there can be no further old vertex on either outgoing ray. The opposite white wedge is therefore exposed. Each such vertex charges two distinct bounded edges on unbounded old black chambers as in 04. With $g=0$ all seven missed vertices are distinct. With $g=1$ and all first events improving the only possible repeated vertex has three events. Indeed saturation $k_*=2b+g$ requires net one from each multiply missed vertex, ruling out two events. Thus there are at least five exposed vertices in either case, charging at least ten edges.

The remaining case has one singly missed worsening vertex $P$ and six singly missed improvements. Again this follows by saturation, since a multiply missed vertex starting with a worsening cannot have net gain one. Both available charges at $P$ are required in the supporting-side sweep. In particular the two wires leaving $P$ have their next swaps with their outside neighbors, one on each side, at distinct vertices $S,T$. The gap opening outward from $P$ is old black. Its two boundaries follow those wires up to $S,T$ respectively and then turn onto the two new wires occupying the gap ranks. No further swap can touch either rank. The first such swap would need a worsening predecessor and the only candidate $P$ has spent both its charges. This reasoning also excludes any further swap on the same rank before the other turn, as the gap immediately after a charged neighbor swap can no longer use $P$ as its latest predecessor. The black gap therefore runs to infinity, with bounded sides $PS,PT$. A projective triangle cut by the affine infinity has at most one bounded edge on each unbounded piece. This contradicts $D_L=0$ and completes the exclusion.

## A larger necessary intrusion count in general

For a balanced split with even $q\ge 6$, suppose the union attains the affine integer ceiling at $n=2q$. Use the majority coloring. Write $D$ for its projective defect, equal to $0$ or $2$ by [03-projective](03-projective.md), and set
$$
 d=\left\lceil\frac{q/2-D}{3}\right\rceil,\qquad
 \kappa=3d-q/2+D .
$$
Then my candidate strengthening is
$$
 \boxed{\mu\ge\frac52 d-\frac D2-\frac23\kappa}.
$$
This gives $5q/12-O(1)$. Some small cases have stronger estimates above or in [04-separated](04-separated.md). The argument combines the two sweep orientations with the opposite-quadrilateral obstruction suggested by reviewer 04.

If the chamber misses a whole old line then $\mu\ge q-2$ suffices. Otherwise set $a=k_*-b$. The exact signed identities of 04 and the equality conditions on infinity give
$$
 D_L+3h_L=3a-q/2+D,\qquad D_{a,L}=3a+D-2k_L.
$$
In particular $a\ge d$. Classify all missed finite old vertices by the old wedge facing the chosen chamber. The two rays defining this wedge point toward points of the chamber on their respective old lines. Call the vertices white or black according to this wedge, equivalently according to whether their first event improves or worsens. Use the counts
$$
\begin{array}{c|ccc}
 &\text{single}&\text{odd multiple}&\text{even multiple}\\ \hline
 \text{white}&s&\alpha&u\\
 \text{black}&r&\gamma&\beta
\end{array}
$$
where the multiplicity counts separating new lines. Thus
$$
 k_*=s-r+\alpha-\gamma,\qquad g\ge r+\alpha+\beta+\gamma+u.
$$

**Outgoing charges.** In the singly missed sweep assign each noninitial improving swap to its last neighboring worsening predecessor, as above. Let $B_2$ count the singly missed black vertices receiving two such charges. All others receive at most one. Then
$$
 s\le 2b+r+B_2,\qquad k_*\le 2b+B_2+\alpha-\gamma .
$$

**Incoming charges.** A white vertex is terminal if neither of the two opposite rays directed away from the chamber contains another old vertex. These are exposed white wedges, so at most $D_{a,L}/2$ by the two bounded-edge charges above. For every other white vertex choose one separating line and sweep outwards from it through all old crossings it misses. Charge the first subsequent swap touching either outgoing wire of that white vertex. This is necessarily a black vertex. Indeed the swap must be in a neighboring gap, since the original two wires cannot recross. On the touched wire the two incoming wedges lie on the same side with one intervening color change.

Each black vertex receives at most two charges, one on each incident old line from the nearest preceding crossing on the ray toward the chamber. This statement is independent of which separating line defined the sweep. Let $A_2$ count singles receiving two such charges. Thus
$$
 s+\alpha+u\le D_{a,L}/2+r+A_2+2\gamma+2\beta,\quad
 k_*\le (3a+D)/2+A_2+\gamma+2\beta-u.
$$

**Cost of double charges.** At a singly missed black vertex $R$, two incoming charges force its old black face on that side to have at least four sides. Indeed in the sweep the two preceding white swaps are in the two neighboring gaps, with both their original wires untouched thereafter up to $R$. They therefore involve distinct outside partners in the two slots flanking the central pair. The face incident to $R$ on the incoming side meets those two distinct old lines, in addition to the two incident at $R$. Both charges here use the same sweep, since any new line separating a preceding vertex giving a charge also separates $R$. The same four-side assertion holds for two outgoing charges. Each successor must swap at the corresponding neighboring gap, with neither incoming rank touched since $R$, by the last-predecessor rule.

Mark those corners of old black faces that force four sides by these double charges. They are nonadjacent within each face, since the neighboring vertices on both sides of a mark are white in the missed-vertex classification. If both opposite black sectors at $R$ are marked, the outside partners must be the same two on both sides. Indeed their slots at $R$ did not change between each incoming swap and $R$, or between $R$ and each corresponding outgoing swap. Both faces cannot be quadrilaterals. Otherwise they would have the same opposite corner at the intersection of the two partner lines. On the projective line joining this corner to $R$ their disjoint open diagonals are the complementary open arcs. Any other old line would cross one of those arcs, impossible.

Let $H$ count singly missed black vertices marked on both sides. In a quadrilateral each marked corner can be charged $1/2$ against the side excess, and in every larger polygon each can be charged one, since $\lfloor j/2\rfloor\le j-3$ for $j\ge5$. Therefore $3H/2\le D_L$ and
$$
 A_2+2B_2\le 2r+H .
$$

**Combination.** The two bounds for $k_*=a+b$ imply
$$
 \alpha+2\beta+A_2+B_2\ge a/2-D/2+u .
$$
Using $b\ge a-B_2-\alpha+\gamma$ in $\mu=a+b+2g$ now gives
$$
 \mu\ge \tfrac52a-D/2+3u+\gamma+2r-A_2-2B_2
 \ge \tfrac52a-D/2-2D_L/3 .
$$
Since $D_L\le3(a-d)+\kappa$, this proves the boxed estimate, with an additional nonnegative term $(a-d)/2$.

## Direction counts at 32 with four intrusions

Assume $q=16$, $\mu=4$ and the ceiling. I use the [04 consequences](04-separated.md) that $k_L=0$, all four singly missed vertices are exposed old white wedges whose intervals are every second white interval on the old infinity $H$, that $v=0$ and that each internal white interval on a supporting side comes from one of these four vertices. Use affine dual coordinates centered at the chosen primal point $O$ of the affine chamber. The new forms are $1-v_i\cdot x$, so the supporting lines of the projective chamber $B$ correspond to the vertices of the convex hull of the $v_i$.

Call a supporting line active if its side has an old hit. Every active supporting line has either two or four old hits on its side. Four hits designate a loaded line. Indeed, when a line misses a finite old vertex its order of old hits differs from that on $H$ by transposing the two labels of that vertex. More precisely move $H$ to the line along the pencil of homogeneous forms joining the two defining forms. Each old vertex moves across the line at most once and crosses precisely if it is missed by the line. Simultaneous crossings are disjoint, since none of the improvements in a single sweep share wires. Colors of the old intervals travel unchanged except on the short gap of each transposed pair. The old sign between the pair is unchanged as well, since traversing either crossing first changes the sign once. Thus the white gaps remain white. Distinct charged gaps are separated by at least four positions modulo 16. Since two consecutive internal white intervals on one side have separation only two, there can be at most one there. By $v=0$ each active side starts and ends white. Hence exactly four loaded sides each have four hits and the remaining eight active sides have two hits, since all 16 old chords have both endpoints on the boundary. Call the four remaining new lines unused, regardless of whether they support $B$.

Label the twelve active points counterclockwise modulo 12, orienting the convex section compatibly. Each loaded point is incident with exactly one adverse crossing by saturation. These four points therefore come in two matched pairs. Every unused line misses no old vertex. For distinct active points $i,j$ let $n_{ij}$ count the unused points strictly on the right of the directed chord from $v_i$ to $v_j$, and let $m_{ij}$ count the loaded active labels in the cyclic interval $(i,j]$. Set $e_{ij}=0$ if $i$ is unloaded. Otherwise, in order after $i$, put $e_{ij}=2$ if its mate precedes $j$, $1$ if it equals $j$, and $0$ if it follows $j$. Then
$$
 \boxed{n_{ij}=m_{ij}+(e_{ij}-e_{ji})/2 .}
$$
In particular an unused supporting line occurs between consecutive active lines if and only if those two are mates. In that event there is exactly one such line.

### Proof of the direction count

Number the old arcs on $H$ modulo 16 in cyclic order. Each has a unique old sign vector up to global sign since each label changes once over a half-turn. On an active line the numbering is transported by the indicated pencil. Only the internal gap at the single transposition can have a changed vector. It lies strictly inside the active side and contains no $TT$ crossing. All exterior gaps on that line therefore use the old arc number of their sign vector. The orientations are coherent. Indeed the defining forms move from $H$ to the corresponding line with value positive at $O$ throughout. Orient their kernel planes by placing the positive normal last in an oriented basis of three-space. Following their positive half-turns on the supporting lines then amounts to following the boundary of $B$ in consistent orientation. This can also be seen in a convex section, where $O$ points to the interior side of each edge.

Write $r_i$ for the old arc number at the end of active side $i$ in that traversal. Boundaries between sides introduce no old sign change. Thus if $j$ is $d_0$ active steps ahead of $i$,
$$
 r_j-r_i\equiv2d_0+2m_{ij}\pmod {16}.
$$
After leaving the side of $i$, the $TT$ crossings on its projective line are in the radial order of the other dual points around $v_i$. Indeed $v_i$ is a hull vertex, so all rays lie in an open semicircle. Restricting to its supporting line gives $(v_j-v_i)\cdot x=0$ at the crossing with $j$ in homogeneous coordinates $(x,Z)$ with $Z=v_i\cdot x$. Thus one encounters the successor hull neighbor first and the predecessor last. The active points before $j$ number $d_0-1$. Among the unused ones exactly $n_{ij}$ precede $j$.

Every exterior gap between consecutive $TT$ vertices on an active line has a single old hit except the two gaps abutting an adverse crossing, which have zero by saturation. For unloaded active lines the same single-hit conclusion follows by summing the fourteen odd lower bounds. The common old arc number of the crossing of $i,j$ is therefore
$$
 r_i+d_0-1+n_{ij}-e_{ij}
 \equiv r_j+11-d_0+n_{ji}-e_{ji}\pmod {16}.
$$
Substitution of the preceding difference and $n_{ij}+n_{ji}=4$ gives $2(n_{ij}-m_{ij})-e_{ij}+e_{ji}\equiv0$. Its magnitude is at most ten, proving exact equality. At an adjacent pair $i,j$ the count is zero unless they are mates, in which case it is one. Any unused point on that side of the chord when it is the only point there must be on the convex hull. This proves the assertion.


## Six intrusions at 32, single misses

No arrangement at the ceiling with $q=16$ and $\mu=6$ can have all six misses single. Indeed $g\le 2$ by the net bound. For $g=2$ one must have $b=0$, impossible by [02-hull](02-hull.md), since every old line meets the chamber. For $g=0$ all six white vertices are exposed and charge twelve bounded edges while $a\le3$ gives $D_{a,L}\le11$.

For $g=1$ we have $k_*=4$, $b=2$, $D_L=h_L=0$ and $D_{a,L}=8-2k_L$. There is one singly missed black vertex $R$. Since both marked counts $A_2,B_2$ vanish, at most one of the five white vertices is nonterminal and at most four are initial. Thus there are four exposed white vertices exhausting the charge on all bounded edges of unbounded old black pieces, $k_L=0$, and one nonterminal white vertex $X$ charging $R$. There is also one white swap $S$ receiving its last worsening predecessor from $R$. All three swaps are in the same sweep. The swaps $X$ and $S$ occur at neighboring gaps of the gap of $R$.

If those two neighboring gaps coincide, the outside wire at that gap stays in its slot between $X$ and $S$ by the charge rules. Thus both triangles in the opposite old black sectors at $R$ use exactly the same three lines. This is impossible. In the arrangement of those three lines each of these triangles is an entire face. Any fourth line cuts three of the four faces, hence cuts at least one of these two.

Otherwise the outside wire leaving $X$ never meets another old vertex on that ray. Indeed the first subsequent swap touching its slot cannot occur in the outer neighboring gap, which has worsening parity and is distinct from $R$. A swap at the gap of $X$ would need a last worsening predecessor and thus would give a second charge to $R$. Since the outgoing old wedge at $X$ is white, the free ray borders an unbounded black piece with a bounded edge along the other wire from $X$ inward, away from $R$. Its next vertex is retained. Indeed $X$ is initial, and on that wire all retained vertices are toward the chamber while any other misses on that side are beyond the chamber. There are at least $14-6$ retained vertices on the wire. Hence neither endpoint is exposed, so this edge cannot have been charged. This contradicts exhaustion.

The outstanding patterns at six have either a triple white miss and three white singles, or a double black miss and four white singles. A double white miss with four white singles would require ten edge charges since all five would be exposed.

## Six intrusions at 32, double black miss

Combining the preceding exclusions with [02-four](02-four.md), including its direction argument for the triple white miss, gives the following candidate strengthening to **$\mu\ge7$**.

Suppose $R$ is doubly missed, black in the incoming old sector, and the four other misses are singly missed white vertices. As above $k_*=4$, $b=2$, $D_L=h_L=0$ and $D_{a,L}=8-2k_L$. All four single swaps are initial in their respective singly missed sweeps, so all four available internal white slots on supporting sides are charged. In particular every line involved in an adverse crossing separates at least one single miss.

Call the two lines separating $R$ from the chosen affine chamber its separators. Along each old ray from $R$ toward the chamber both separators intervene before a chosen chamber point on that line. The first crossing on the ray must be a separator. No other new line can cut this segment, and an old crossing before both separators would be a second multiply missed vertex. The incoming sector remains black after adding the two separators. Both incident edges are finite, so its black piece is bounded by affine sharpness and hence triangular. The first separator must therefore be the same on both rays. Denote this separator by $U$ and the other by $V$.

Every nonterminal white miss $X$ charges $R$ by the incoming rule above, since $R$ is the only missed black vertex. The line separating $X$ also separates $R$. On the segment from $R$ to $X$ the first separator $U$ has already intervened, so $X$ is cut off by $V$. All such charges thus use one sweep, the full outward sweep from $V$. Two charges would force at least four sides in the old incoming black face at $R$ by the same outside-slot argument as above. More explicitly each charged swap has neither of its outgoing slots touched again before $R$. With two such swaps their outside partners would therefore be distinct and both would bound the face. This contradicts $D_L=0$.

There are at least three exposed white vertices. If all four are exposed then $k_L=0$. Otherwise the unique nonterminal $X$ gives an additional bounded edge on an unbounded old black piece. Indeed its partner wire leaving $X$ away from the chamber stays free to infinity. Any first subsequent swap touching either outgoing wire of $X$ has to be the black swap $R$, and no swap after $R$ can touch an outgoing wire of $R$ since it would also be doubly missed. To see the free-wire assertion directly, any swap after $R$ in this sweep would need to be either initial or have $R$ as last predecessor. The latter would use an outgoing wire of $R$, and an initial swap cannot touch the partner already used at $X$. As above, the free ray borders the old black piece along the other wire inward from $X$, away from $R$. The next vertex inward is retained since $X$ is initial in this full sweep and there are at least eight retained vertices on this wire. Neither endpoint of this edge is an exposed white vertex. Thus $8-2k_L\ge7$, again giving $k_L=0$.

Let $d$ count $TT$ doubles on $H$. All have opposite normals since same-facing pairs would be adverse and their nested negative half-planes cannot each separate a single miss. Apply the direction count of [02-four](02-four.md). The incoming triangle at $R$ is bounded so only its other sector can contribute. This yields
$$
 7+d\le 2d+2\mathbf{1}_{d=0}+4\mathbf{1}_{d\le1}+\mathbf{1}_{d\le2}.
$$
Since $2d+(9-d)\le16$ we have $d\le7$. Hence $d=7$ or $d=0$. The former is impossible by the same two remaining mixed doubles argument in 02. The latter requires $H$ to cross $B$ and also to meet the open chamber containing each of the four singleton misses. Starting on $H$ inside $B$ with all signs positive, each new form changes sign once in a half-turn. Thus $H$ meets just two chambers with a single negative form up to overall sign, at the first and last steps.

This is impossible because each of the two distinct adverse crossings needs both incident labels among the singleton separators, requiring at least three such labels. This completes the double-miss exclusion.

## Seven intrusions at 32, one worsening

Suppose $g=1$, so $k_*=5$, $b=2$ or $3$. For $b=3$ we have $D_L=h_L=0$ and $D_{a,L}\le8$. In the all-single case there are six white misses and $A_2=0$, giving at least five exposed. With a multiple miss either all first events improve, again giving at least five exposed, or a double black miss accompanies five white singles. The common first separator and predecessor argument above gives at least four exposed in this last case and an extra charge on the inward edge from $X$ if exactly four. All contradict $D_{a,L}\le8$.

Now $b=2$ forces equality $k_*=2b+g$, with $D_L+3h_L=3$ and $D_{a,L}=11-2k_L$. Four initial single improvements saturate the supporting slots, so there are at least three different singleton separators by the two distinct adverse crossings. Every $TT$ double is oppositely oriented by nesting. Let $d$ count them.

### A triple white miss

The only possible multiple miss is a triple white miss accompanying four single improvements. Five exposed vertices imply $k_L=0$. The direction count in [02-four](02-four.md) gives
$$
 7+d\le 2d +2\mathbf1_{d=0}+4\mathbf1_{d\le1}+\mathbf1_{d\le3}.
$$
Only $d=0,7$ are possible. Seven fails by the remaining mixed doubles argument there. Zero requires a chord of $H$ through $B$ and all four singleton chambers meeting $H$, contradicting the two available depth-one chambers as above.

### Seven single misses

The unique black miss $R$ has two charged successors $S,T$. Of the six white swaps only the possible two predecessors $X,Y$ can be nonterminal. Here we use the full sweep of [04-separated](04-separated.md) at the exceptional separator. All six white swaps except the two successors are initial. Every other separator has only initial swaps and they are terminal as well.

Let $e$ count exposed white vertices. Then $4\le e\le5$ and $k_L\le1$ by $2e\le11-2k_L$. Each of the at least three singleton separators has an exposed vertex, since even the exceptional one carries both $S,T$. The old singles require
$$
 7+d-k_L\le 2d+2k_L+2\mathbf1_{d=0}+e\mathbf1_{d\le1}.
$$
Indeed only exposed white vertices can supply exterior triangles for an old single adjacent to a mixed double. At $R$ both outgoing rays meet successors at finite edges, and both incoming rays meet either old crossings or the separator before reaching the chamber. At a predecessor the outgoing sector runs to $R$ on one edge, so cannot be a triangle with two old sides and one new side. Its incoming sector is bounded. For this argument note that the segments linking the five local swaps are free of other new lines since their endpoints have identical sign vectors.

If $k_L=0$, only $d=7$ or $d=0$ can work. The former fails as before and the latter needs all five exposed exits and a chord through $B$, again impossible. Hence $k_L=1$ and $e=4$, so both predecessors occur.

No black quadrilateral lies inside $B$. This is immediate if $H$ misses its interior. Otherwise $d=0$ and there are six old singles. At most three can use exterior exits because only two of at least three singleton chambers meet $H$. A quadrilateral diagonal inside $B$ would consume two of the four possible remaining slots, namely the two incidences with the old double and one at each of the two chord endpoints. Indeed a doubled point inside $B$ is necessarily old and each mixed double on the boundary can contribute to an interior triangle only along that chord. Thus at most five old singles could be accommodated.

Write the four old wires in order at the exceptional separator as $A,F,G,D$. The crossings in the sweep are
$$
 X=AF,\quad Y=GD,\quad R=AD,\quad S=FD,\quad T=AG.
$$
Here the two predecessors and the two successors may each come in either order. The middle interval between $F,G$ on the supporting side lies in $B$'s boundary and is black on the inside, since $AF$ and $GD$ charge white intervals. It therefore bounds a black triangle inside $B$. Joining along this interval to the old incoming piece at $R$ shows that the old incoming face is the quadrilateral with vertices $X,R,Y,FG$. Indeed the old region from this interval to $R$ has boundary turning at $X,Y$ by the adjacent swaps. No other line can intervene in its interior, since every other old wire stays outside those two central ranks. On the other side the interior triangle closes it along $F,G$.

The outgoing old black face at $R$ has edges to $S,T$ and then two free rays on $F,G$. It cannot be a quadrilateral on those four lines by the complementary diagonals argument above. Hence it is a pentagon by $D_L\le3$, giving $h_L=0$. Each of $F,G$ has a single old direction on $H$ since it borders an exposed white wedge and old doubles are black-flanked. Thus the opposite unbounded part of this pentagon has one finite edge $E$, between the extreme old vertices on $F,G$ opposite $S,T$ respectively.

Both endpoints of $E$ are retained. Neither is among the five local swaps since each old line has many retained vertices inward of those. Neither can be another exposed white vertex since its white interval at infinity would be the unique one at that old direction, already occupied by $S$ or $T$. The retained edge and both adjacent old sides therefore occur in one black face inside $B$. This face must also have a new side since the old pentagon includes missed vertices. This contradicts interior triangularity.

## Seven intrusions at 32, two worsenings

The following completes the candidate exclusion of seven, since zero worsenings would give seven exposed vertices, $b\ge4$, and $D_{a,L}\le11$, while three worsenings leave $k_*<2$. With $g=2$ we have $k_*=3$, $b=1$ by 02-hull, $D_L=h_L=0$ and $D_{a,L}=8-2k_L$.

**Possible misses.** The double-charge argument gives $B_2=0$, so $k_*\le2b+\alpha-\gamma$ requires at least one odd multiple white miss. Counting the remaining events gives the following list, with all misses white except where indicated.
* One quintuple and two singles.
* Two triples and one single.
* One triple, one double of either color and two singles.
* One triple and four singles including a single black miss.

There is no exterior pure old black face. Its vertices would all have to occupy one projective $T$ chamber. Old parallel vertices have even sign parity by black flanks in both colorings. They cannot make such a polygon together with at most one finite even miss since consecutive vertices cannot both lie on $H$. For odd misses, equal chambers require identical separator sets, since the sets have size at most five and cannot be complements. Only the last case could put at least three in one chamber. In that case any one wall has at most one initial white swap as $b=1$, and at most one noninitial white swap by $B_2=0$. A pure triangle would require both white swaps and the black swap in its singly missed sweep. It is bounded since the three affine vertices have identical new signs. Thus the three swaps are those of the three lines of a triangle. The incoming and outgoing old black faces at the middle swap use those same three lines, impossible for $D_L=0$ by the fourth-line argument above.

Use [02-hull](02-hull.md), whose uniqueness condition follows from $16-2>6b$. Equality $D=8-6b$ forces $v=M=0$, $P_T=2$ and $D_o=2z-6$. Thus $z\le4$. Each of the two pure exterior new faces is a triangle at the sole adverse crossing $O$, of labels $a_1,a_2$. Their bases are distinct by the fourth-line argument. Each is on an unused line since an active nonadverse line has two side hits and one in every other gap. As the sixteen chords require 32 endpoints, the bounds $h_i\le2+2b_i$ force precisely two unused lines and four hits on both adverse supports. In particular $O$ has empty adjacent gaps on both lines.

**No old parallels.** If $k_L=0$, write $d$ for the number of new parallel pairs and $r$ for the oppositely oriented ones. By [02-level](02-level.md) there is a mark and $7\ge4+(d-r)+\max(0,r-2)$, so $r\le5$. The adverse crossing cannot serve an old single since its black sectors are pure. At least $7+d-2r\ge7-r$ old singles therefore need mixed doubles. They require distinct finite old vertices. For $r=0$ at most two can be inside $B$, leaving at least five outside, impossible. For $r>0$ each such vertex has at least $r$ negative forms, so $r(7-r)\le7$ and $7-r\le4$. This excludes all $1\le r\le5$.

**Spending the exterior surplus.** Thus $k_L>0$. The last case already has five exterior finite misses. For the third case a white double would give four exposed vertices, hence assume the double is black. The two exterior chambers directly across the loaded sides each have four chords, using four of the six available surplus units in [02-four](02-four.md). The chambers containing the triple and double misses are distinct from these and each other. Each needs at least two chords, but two chords crossing at a finite miss would force two black quadrilaterals with four different boundary points on $H$, impossible as in 02. Each therefore needs at least three chords. Three costs one surplus and one lost deficit since it uses an adverse transition. Thus both chambers together would require at least four additional units, impossible.

The two remaining cases have three exposed white misses, so $k_L=1$. If the old parallel vertex lies in $B$ then $z=3$ and both quadrilaterals are inside. Their diagonals occupy the full chord of $H$ through $B$ with the old double in the middle, as in 02. No opposite new pair is possible, and the sole adverse crossing cannot serve old singles. All six or more old singles must now use exterior marks, impossible with three misses.

Hence the old parallel vertex lies in a separate exterior chamber, distinguished by even sign parity. At least one exterior chamber of depth three or five contains a finite miss. Such a chamber again costs at least two units including any lost deficit. Indeed if it contains both triples, the two misses have disjoint labels by their exposed white gaps, requiring at least four chords. The remaining surplus is thus spent and the old parallel chamber has exactly two chords. As in 02 it uses both quadrilaterals.

There are only four available intervals between old hits in off-side gaps. Indeed the active lines have at most one hit per off-side gap and each unused line has exactly one empty gap, namely its pure triangle base, as in 02. Each miss gives two triangles with two old sides. For a singleton one triangle is on a supporting side, but a depth-three or depth-five chamber is not adjacent to $B$, so both triangles there need off-side intervals. Two triples and one singleton would require five, impossible.

**The quintuple miss.** Each charged singleton occupies one of the two adverse supports, so all new parallel pairs are opposite. Both quadrilaterals end at new doubles, leaving at most $2d-2$ incidences there for the $6+d$ old singles. Thus $8-d\le3$, using the three available exits. At $d\ge5$ only the quintuple can contribute, so $d\ge7$, then $d=8$.

Apply the transition argument in 02-four to the two unused lines. It requires only that the third miss has disjoint old labels from both singleton pairs, that its chamber is not adjacent to $B$, and that both its incident black sectors are triangles. The two unused lines each carry one singleton exit and one triangle at the quintuple. The quintuple chamber is therefore a transition chamber at $O$. Exactly four nonincident forms are negative at the affine point $O$. On each adverse support, traveling from the supporting side toward $O$ crosses exactly those four forms before the other adverse label. Indeed the other forms change once over a lifted half-turn and this path cannot reach $H$ with at most four changes as all eight parallel pairs are opposite. From the central white singleton gap on each supporting side up to $O$ one passes two old hits on the side and three off it, the last off-side gap being empty. Thus the two white singleton gaps differ by ten positions modulo sixteen in the old order.

For precision, identify the gap at $O$ with an old gap on $H$ by sweeping each wall outward to infinity. Only disjoint exposed white pairs transpose. Other gap sign vectors survive, and the transposed white gaps retain their ordinal positions. At infinity the two parallel old directions coalesce, swallowing a white gap since both flanks are black. The gap at $O$ is old black by the five-hit count. Hence its sign vector persists and specifies the same projective gap on $H$ in both sweeps, since different intervals of a line arrangement on a projective line have distinct sign vectors up to reversal. The two five-hit counts add in cyclic order. Indeed orient each wall consistently by rotating its inward normal a quarter-turn. At the intersection of the two walls one such tangent increases the other form and the other tangent decreases its counterpart by the opposite determinant. Thus the two approaches from the supporting sides have opposite senses, preserved in the parallel sweeps to $H$.

Finally list the seven white intervals of the old $H$ in order starting just after the old double. The first and last cannot be occupied by exposed wedges. Their neighboring black interval at the double cuts an old triangle from a vertex to the opposite edge, leaving no finite side for a charge. Two successive white intervals cannot both be occupied since their common neighboring black interval has only one finite side available. Hence the three occupied white slots are $2,4,6$. In the sixteen-label counting convention all their differences are multiples of four. This contradicts the separation ten and completes the candidate exclusion of seven intrusions.

## Eight intrusions at 32, up to one worsening

For $g=0$, $b\ge4$ gives $D_{a,L}\le14$, below the sixteen charges. For $g=1$, $k_*=6$, hence $b=3$ or $4$ and $D_{a,L}\le11-2k_L$. A triple or double white miss would still give at least six exposed vertices. Two cases remain.

With seven white singles and one black single $R$, at most two white predecessors are nonterminal. Thus at least five are exposed, forcing $b=3,k_L=0$ and both predecessors. There is at least one charged successor since only six initial slots are available. Thus every wall with any white singles has a terminal one, and at least three different walls occur. Indeed the initial count is at least five and any two labels have at most four incidences in a simple graph of three adverse crossings. The total lost capacity is at most one.

Let $d$ be the number of new parallel pairs, $r$ of them opposite. By [02-level](02-level.md) a same-facing pair cannot serve any old single since this would waste two slots. The $7+d$ old singles therefore need at least $7-r$ mixed neighbors. They require distinct marked old vertices with both rays toward their interval free. So among finite misses only the five terminal whites can serve. At $r\ge2$ none can serve and there is no interior mark, impossible since at least one mark exists by 02-level. At $r=1$ the required six are unavailable. At $r=0$ we need two interior marks and all five terminals. But $H$ then passes through $B$ and can visit only two of the necessary singleton chambers.

With a double black miss $R$ and six white singles, all six are initial. As in the six-intrusion argument $R$ has a common first separator $U$ on its two incoming rays, with second separator $V$. Every nonterminal single charges $R$ from the $V$ sweep, so there are at most two. Each gives one additional free-ray charge inward as before, without needing $D_L=0$. These distinct charges together with the exposed vertices require at least ten edges. Therefore $b=3,k_L=0$. All slots are charged, so $d=r$ and $U$ cannot be a singleton separator. Indeed the finite black triangle at $R$ returning to $U$ uses two old hits within a gap where $V$ is negative and all other nonincident forms positive. This is an off-side gap, and saturation gives at most one hit there on every support charged by singletons.

The old singles again require at least $7-r$ marks. For $r\ge2$ only $R$ could serve, and only if $r=2$, insufficient. For $r=1$ the six required marks must include at least five terminal singles. Each has its separator among the two opposite parallel lines since precisely one of these has negative sign in either lift on $H$. Two labels have capacity at most four, impossible.

For $r=0$ at least seven marks are needed. There must be a chord of $H$ through $B$ since there are at most five terminal singles and only one further possible exterior mark at $R$. The two labels immediately leaving $B$ at the chord ends can serve at most four terminal singletons, so we need all four and $R$. But every exterior chamber met by $H$ has one of these two labels negative in either lift. This follows by traveling a half-turn from the all-positive interval, crossing each label once. Neither label can be $U$, and neither can be $V$ because at least one nonterminal single has already used a slot on $V$. Hence $H$ misses the chamber of $R$, also impossible.

## Eight intrusions at 32, one adverse crossing

At $g=2$ we have $k_*=4$. Suppose first $b=1$. The equalities in 02-hull give $v=M=0$, $P_T=2$ as before, even without knowing $P_L$. Hence the same base count gives exactly two unused lines and two loaded supports at the adverse crossing, each with four hits. Every singly missed vertex occurs in one of the chambers immediately across a support. That chamber has only one negative sign, so all its old chords start on that support. In particular in a singly missed sweep there are at most four participating wires, ordered along the side.

If $R$ counts single black misses and $\alpha$ counts odd multiple white misses, the bounds $4\le2+B_2+\alpha-\gamma$, $B_2\le R$ and $R+\alpha\le2$ force $R+\alpha=2$, $R=B_2$, and both internal white slots occupied. Yet a black single cannot pay two charges. Two charges need a wire on either side of the swapping pair, thus require all four wires and the central gap to be worsening. But with all four present the approaching wedge in that gap is white, by alternation from the white corners. This proves $R=0$. We are left with two triples and two white singles.

All four misses are exposed, so $8\le D_{a,L}=11-2k_L$ and $k_L\le1$. For $k_L=0$ the direction count of 02-four excludes the pattern immediately. Both adverse labels are singleton separators, so $r=d$, and $7+d\le2d+2\mathbf1_{d=0}+2\mathbf1_{d\le1}+2\mathbf1_{d\le3}$ forces $d=7$, excluded by the two remaining mixed doubles.

Suppose $k_L=1$. No pure old face occurs outside. Indeed only the triples could share a chamber among the finite misses. A pure polygon there would thus be a triangle including the parallel vertex and two exposed finite vertices connected by a common old line. These two vertices are extreme on that line. The affine signs of the two finite vertices in the same chamber agree on every new line. Their joining edge must then be the finite segment by convexity in that fixed cone. This is impossible since the segment between the two extremes has many other vertices.

Thus $P_L=0$, $D_o=2z-6$ and $z\le4$. The parallel vertex must be in $B$. In particular its old flanks are black and all exposed pairs have disjoint labels, using different single old directions. Both quadrilaterals are exterior. The two singleton chambers each have four chords. As above a chamber containing one triple requires at least two of the available surplus units counting any lost deficit. Hence both triples lie in the same chamber by the six-unit bound.

The eight black sectors at the finite misses lie in distinct black faces, since the only misses in the same chamber are the two triples and their old labels are disjoint. A quadrilateral using both would have only old sides. At least six of these faces are triangles. Exactly two triangles are the bounded returns at singletons. Each other triangle needs a double hit within an off-side gap. Only four intervals are available on unused lines as in the previous case. Thus both quadrilaterals occur at misses.

Each such quadrilateral has just one old crossing and the side pattern $L,L,T,T$, so its diagonal on $H$ joins mixed corners and fills the chamber chord. At most one can therefore occur in the common triple chamber. But none can occur at either singleton. Indeed since $H$ meets $B$, the chord through a singleton chamber must have one endpoint on that singleton's separating support, by the single sign change at the first or last step of the half-turn. The two old lines at that miss both cross its separator at finite points, so neither can make that mixed endpoint. This contradiction excludes $b=1$ at eight.

## Eight intrusions at 32, two adverse crossings and no old parallel pair

At $g=2$ the remaining possibility has $b=2$, $k_*=4$, $D_L=h_L=0$. Assume $k_L=0$. There are at most two multiple misses, of multiplicity at most five. The number $w$ of unused slots in [02-level](02-level.md) is at most the number of odd multiple white misses since $B_2=0$. Thus $w\le2$, and equality requires two triples and two white singles.

Write $d=r+e$ with $r$ opposite new parallel pairs. By 02-level at least one mark exists, and each mark uses a finite old vertex with at least $r$ negative forms. At most one same-facing pair can be next to any old single on a black interval, since it would cost two slots. Let $j$ count such pairs, so $j\le1$ and $j=1$ forces $e=1,w=2$. The number $X$ of marks satisfies
$$
 X\ge7-r+e-2j.
$$
If $r\ge2$ only multiple misses can serve. For $j=1$ we must have $r\le3$ and need at least three marks, impossible. For $j=0$ we have $r\le5$, and at least two marks are required, with $r=5$ necessary. Two misses of multiplicity at least five cost too many worsenings.

For $r=1$ a singleton chamber meeting $H$ must be negative on one of the opposite pair. The arc on which all other forms are positive in a fixed lift is connected by convexity. It can only split at that opposite double, which cannot be used for a mixed endpoint. Thus at most two singleton marks occur, one at each end of this arc. Together with at most two multiple misses this falls short of $X\ge5$.

For $r=0$ at most two singleton chambers meet $H$. Indeed any two singleton sign vectors differ in two positions, so their intervals in the cyclic order of sixteen new directions have distance two modulo reversal, impossible for three intervals pairwise. Each chamber chord can serve at most two marks through its endpoints. If $H$ misses $B$ this gives $X\le6$, requiring $j=1$, impossible since there are then only four finite misses. If $H$ meets $B$, one endpoint of each singleton chamber chord is on its separator, which intersects both old lines of its miss at finite points. Thus at most one mark per singleton chamber, two interior marks and two multiple marks are possible.

Again $X=6$, $j=1$. Both slots at the unique new double serve old singles, and both chord ends of $B$ serve interior marks. Every finite miss is marked and exposed, giving a bounded black triangle inward and the marked triangle outward. Thus both quadrilaterals are exterior and have diagonals joining mixed points. They must alternate old and new sides since an exterior old corner is impossible. The same markings exclude pure old exterior faces. Now [02-hull](02-hull.md) gives $8-v=2+3P_T-6$ with $P_T\le4-v$, forcing $v=0,P_T=4$. But both black sectors of the adverse double on $H$ have been used for triangles with an old side, impossible.

## Eight intrusions at 32, two adverse crossings and old parallels

Retain $g=b=2$, $D_L=h_L=0$ but assume $k_L>0$. We first record a stronger incoming rule at zero old defect. Orient rays on each old line outward from the chosen affine chamber. Write $W,N$ for the numbers of distinct white and black finite missed vertices according to the old incoming wedge.

* A white miss $X$ whose outgoing ray reaches another old crossing $Y$ next must have $Y$ black. Take a separating form of $X$, strictly decreasing from $X$ toward $Y$. If both were white, the old black triangle on $XY$ turns inward on the other wire of $X$ and outward on the other wire of $Y$. The inward ray necessarily encounters another finite old crossing because there are retained vertices there. Thus the triangle has two finite edges and is bounded. Its third vertex would have separating-form value strictly larger than at $X$ and strictly smaller than at $Y$, impossible.
* No black vertex $R$ can have two such incoming neighbors $X,Y$. Its old incoming triangle has finite edges $XR,YR$, hence a finite third edge $XY$. At either end that edge points inward because the outgoing old wedge is white. The chosen chamber intersects that line between $X,Y$, so all its retained vertices also lie between, impossible.
* Each free outgoing ray at a white miss charges a bounded edge in an unbounded old black piece, along the other line inward. These charges are distinct since two endpoints charging the same edge would point inward toward one another and have retained vertices between them.

Therefore $2W-N\le8-2k_L\le6$. There are at least four white vertices because $k_*=4$ and at most two black ones by $g=2$. Equality forces precisely four white and two black vertices, $k_L=1$, with the four white vertices of odd multiplicity and both black vertices of even multiplicity. Thus all four whites are single and both blacks are double. Each black has one white predecessor.

Neither double can be followed by another old vertex on an outgoing ray. Otherwise the other double must follow, with both separators still negative. The old black triangle on the joining edge turns inward at the second double, hence is bounded as before. At the first double its other side points outward, forcing a third multiply missed vertex.

At each double $R$ the old inward sector stays black. The first crossings on both rays must be separators since no other double precedes it. Thus as before there is a common first separator $U$ and a second one $V$, with the white predecessor $X$ cut off by $V$ alone. All four initial slots are charged. The cap at $R$ on $U$ needs two off-side hits in one gap, so $U$ is unused by saturation. No adverse corner lies on $B$, by the diagonal argument in 04. More explicitly, at a black corner both incident supports have at least three hits by saturation, so the central polygon would have to be a quadrilateral cut on the diagonal joining the first mixed hits on those sides, since neither nearest hit can use an old chord without interior crossings. Each such hit would be part of a charged white interval, impossible at infinity.

Write $d$ for the number of new pairs, all opposite. If the old double belongs to $B$, then $d=0$. In this case $z=6$, $v=P_L=0$ since no exterior chamber has three old vertices. As pointed out by 02, the exterior identity of 02-hull gives $12=D_o+3P_T-3M$, forcing $D_o=0$. Both diagonals then lie inside and fill the chord on either side of the old double. This leaves all six old singles needing exterior marks, impossible since only the two terminal singles and the two doubles have free outgoing rays on both wires.

Otherwise the old double on $H$ cannot serve any old single, as that would give a triangle with two finite old vertices in the same new chamber as this double. Its sign parity is even, so both would be the black doubles, requiring an edge between them. They cannot lie consecutively on the same outward ray. Opposite rays have retained vertices between, and their new signs agree, so their edge in the shared chamber would have to use the finite segment. Thus $6-d$ or more marks are needed.

Only the two terminal singles and the two doubles can give exterior marks, since both outgoing rays must be free. For $d=1,2$ there is no interior mark, and at $d=2$ no single can serve either. For $d>2$ no finite miss can serve, so $d\ge6$. The old double then has two nontriangles by the parallel ray argument of [01-size](01-size.md). Indeed its lines meet a new line before any finite old crossing from infinity by depth and have retained points. These are both quadrilaterals of type $LLTT$, with opposite vertices new pairs. Consequently at least two slots of new pairs are lost, giving $6+d\le2d-2$, or $d=8$.

At $d=0$ all four exterior candidates and two interior marks are needed. Thus $H$ meets $B$ and only two singleton chambers meet $H$, by the half-turn argument. In each, one end on the separator is unavailable to singleton marks since both missed lines meet it at finite points. Hence both first labels leaving $B$ must carry terminal singletons. Both doubles must also be marked, so each has one of those first labels among its two separators. This label can only be $V$ since $U$ is unused. Thus the two first labels together must carry all four initial slots. Two distinct adverse pairs cannot have all four incidences among just two lines.

### Eight opposite pairs

The old double accounts for both quadrilaterals. All four adverse incidences are on loaded supports, each with exactly $2+2b_i$ side hits, and off the side one hit per gap except for empty gaps flanking each adverse crossing. This follows by equality in the supporting-side count, also for active nonadverse lines. Hence there are twelve active and four unused lines. Each adverse crossing is the apex of two pure black triangles since the nearest hits in both directions are new and neither quadrilateral has this apex. Apply the sign-list argument of [02-four](02-four.md). On each unused line at least one gap must be empty, and each empty gap there is the base of such a triangle since the quadrilaterals have no edge with two new endpoints. Thus each unused line has one empty gap and either a triple gap on a support or two double gaps on a nonsupport.

Each finite miss has two black triangles with two old sides. Indeed no chamber has three such vertices, and the old double lies at depth eight. The four singleton exits and both triangles at each double require eight intervals between successive old hits off the supporting sides. All eight are therefore on unused lines. No unused line carries two singleton exits by the two-exit proof of 02-four. In particular the triple gap cannot support both because the singleton pairs have disjoint labels in one singleton chamber, and two different singleton chambers cannot share this gap. Thus each unused line carries one singleton exit and one triangle at a double.

The exit at $X$ and the inward triangle at $R$ share the hit on $XR$ at $U$. This forces a triple gap on $U$. In particular $U$ supports $B$, and its empty side is the base of a pure triangle. The two doubles have distinct $U$ and distinct $X$, since a common $X$ would require its exit to share a hit with both inward triangles. Each other unused line $W$ carries an outward triangle at $R$ together with the exit of a terminal singleton $Y$. It cannot have a triple gap since the shared hit would join two terminal rays with no old crossing between them and without crossing $H$ by depth. Hence $W$ is a nonsupport.

Let $a$ be the separator of that $Y$. By the transition argument of 02-four the empty gap of $W$ carries a pure triangle at an adverse pair $a,a'$, and the chamber of $R$ is obtained from this triangle by flipping $a$ alone. The sign of $W$ at $R$ is positive, so by favorability at the base endpoints both $a,a'$ are negative inside that pure triangle. Hence $a'=V$, since $U$ is unused. At $O=a\cap V$ just $U$ among all nonincident forms is negative. From its supporting side toward $O$, $V$ therefore crosses only $U$ before reaching $a$, with no intervening infinity by depth. The pure triangle based on the empty side of $U$ now has apex $O$ as well, since at its endpoint on $V$ the next crossing off the supporting side is $a$. Each adverse pair is thus used once. If two such contacts use the same support they lie at opposite ends, since each is reached from its end after crossing only its own $U$.

Write $X=A\cap J$, $R=C\cap J$ for old lines $A,J,C$. From the end near $O$ on $V$ the first three hits on the side have order $C,A,J$. Indeed along the triple gap from $V$ the order is $C,J,A$. The first internal interval serves $R$ since the singleton chamber is black at $V\cap U$ and the first internal interval is white there. The next serves $X$. The old arcs of the singleton chamber attach to the side on $V$ in this order up to the disjoint singleton transpositions. No other such transposition touches $C$ since $R$ has only one white predecessor. Thus outward parallel sweep on $V$ gives $C,A,J$ then $C,J,A$ then $J,C,A$. On $a$ the first internal white slot at this end belongs to a terminal singleton. Indeed any nonterminal attached to the other adverse crossing occupies its slot from that other end by the same argument. If both terminals use this support, simply assign the nearer one here.

Index the old gaps on $H$ cyclically modulo sixteen, the collapsed white gap at the old double being zero. The unchanged white gap of $O$ has the same index $o$ in sweeps of $V$ and $a$. Indeed it is unchanged by the swaps just described. If $O$ lies in the old parallel strip its gap collapses in both sweeps. Otherwise the limiting sign vector specifies the same noncollapsed gap. As in the seven-intrusion argument the two directions into the supporting sides count with opposite senses, say $\epsilon=\pm1$ on $V$ and $-\epsilon$ on $a$. The terminal slot at $o-2\epsilon$ charges both $o-\epsilon,o-3\epsilon$. The free outgoing ray on $A$ at $X$ charges $o+3\epsilon$, the black gap beyond $A$ away from $C$ in the final order $J,C,A$. The six charges cover exactly $3,5,7,9,11,13$, since the two black gaps adjacent to the old double cannot be charged. Checking the eight even indices and both senses gives only $(6,+1),(10,-1)$ up to exchange. Thus the same gap 8 lies between $C,A$ and, in reverse order, $C',A'$ for the other cluster. Neither bounding direction is the collapsed double. Hence $A=C'$ and $C=A'$.

The old black incoming triangle at $R$ follows $RX$ and turns inward on $A$ to a finite vertex, necessarily $A\cap C$. Its counterpart at $R'$ has the same third vertex. This puts $X,A\cap C,R'$ consecutively on $A$ with free outward rays at both ends, impossible given the other finite vertices. This completes the candidate exclusion of eight.

## Nine intrusions at 32, at most one worsening

For $g=0$ nine initial swaps force $b\ge5$ and $D_{a,L}\le14$, below eighteen. For $g=1$ there are four possibilities according to the unique vertex contributing the worsening.

* A double white miss gives eight terminal whites and $b\ge4$, impossible. A triple white gives seven terminal whites, six of them initial, forcing $b=3,k_L=0$.
* A double black gives seven initial whites, forcing $b\ge4$, so $D_{a,L}\le11$. At most two whites are nonterminal, each still giving one free-ray charge as they cannot both follow the same line to the double. This requires at least twelve.
* A black single gives eight white singles with at least six initial. Again at most two are nonterminal. Each still gives at least one inward charge as follows (correction suggested by 05). A nonterminal white $X$ is a neighboring predecessor of $R$. On its wire other than $XR$ the outgoing ray is free unless the same neighboring gap swaps again at $S$ after $R$. In this latter case the black face along $XS$ turns inward at $X$ on the line $XR$, and outward at $S$ on the other wire of $R$. That last ray is free since all post-$R$ swaps are disjoint. Thus this unbounded piece still charges the inward bounded edge at $X$. It is distinct from the charges at terminals and any other predecessor by the retained-vertex argument. Hence $D_{a,L}\ge14$, forcing $b=3,k_L=0$.

In both survivors all slots are filled, so $d=r$ by 02-level, and $X\ge7-r$ marks are needed with $X\ge1$. If $r\ge2$ only a triple can serve, requiring $r\ge6$ and thus missing even that chamber. For $r=1$ the singleton marks have at most two mixed endpoints by the arc argument above. For $r=0$ the interior and singleton marks together number at most four. Indeed at most two singleton chambers occur on $H$, each with at most two usable ends, reduced to one if $H$ meets $B$ since the end on the separator cannot serve. Thus even allowing a triple there are too few marks.

## Nine intrusions at 32, one adverse crossing

Here $a=2,g=3,D_L=h_L=0$, so $B_2=0$ and $\alpha\ge1+\gamma$. In particular at most two even misses are possible. No pure old exterior black face occurs. Indeed in one projective chamber all finite misses have identical separator sets, since all multiplicities are at most seven. No such face with an infinite old vertex can have its two neighbors finite: the two old rays toward that vertex in a convex lift of the face start from points with opposite affine chart signs, impossible for identical separator sets. Nor can two neighbors both lie at infinity. For odd multiplicity the desired face would be an old white polygon. Each corner turns along two inward or two outward edges at a white miss and one of each at a black miss. A bounded old white polygon has white misses at the two extremes in a generic sweep parallel to a common separator (perturb the direction slightly if needed). White-to-white edges are impossible by the zero-defect incoming rule. Indeed on every finite polygon edge the common separator is strictly decreasing in the outward direction since each wire has a retained point. Thus there must be a black miss on each of the two chains, requiring both remaining worsenings. The polygon would be a quadrilateral with the two black misses opposite. But an old white quadrilateral with four neighboring black triangles is impossible. In the subarrangement on its four walls the four triangles are the only triangles and each is incident to the quadrilateral. Each adjacent old triangle must still use the two neighboring walls since it turns at both ends of the shared edge. Thus all four triangles survive. Every edge in the four-line arrangement belongs to a triangle, leaving nowhere for another old line to cross.

As at seven intrusions we get $v=M=0$, $P_T=2$, $D_o=2z-6$, $z\le4$, with the same two loaded walls and four spare intervals off the supporting sides. If $k_L=0$ the old singles require at least $7-r$ marks and at least one. At $r=0$ there are at most six marks including interior ones. At $r>0$ both defects are exterior so $z=4$. We need $7-r\le4$ and $r(7-r)\le9$, hence $r\ge6$. Among four finite misses of total multiplicity nine the maximum possible is six, and six would leave three white singles since all three worsenings are spent. This violates the two initial slots.

For $k_L>0$ at most four finite misses remain. There are at least three white misses, so no black single is possible. Four white misses are impossible by the exposed charges. With three whites and one black, the black must be even. The odd multiple white and the even black give distinct higher chambers besides the two loaded ones. As in the seven-intrusion surplus argument, those higher chambers cost at least two units each, exceeding the two remaining units. This leaves three white misses, all odd, and $k_L=1$. Again the old double must be exterior since otherwise both diagonals fill the interior chord and at least six marks must occur outside. The old double then takes both quadrilaterals as at seven, since the higher chamber costs at least two units. Thus two or more odd multiple misses are impossible by the same four-interval count. The remaining septuple and two singles have exactly the quintuple geometry of the earlier argument. In particular both loaded walls receive one singleton, all new pairs are opposite and $8-d\le3$. For $d\ge5$ only the septuple can be marked, so $d\ge7$.

Apply the same transition on each unused line. Six nonincident forms are negative at the lift of the adverse crossing adjacent to the septuple chamber. In fact neither lifted path to that crossing along the loaded walls can reach infinity. At infinity on such a path at least six other forms are negative, and equality requires the vanishing of one opposite pair. It would have to include the loaded wall itself, so crossing that point introduces a seventh negative form, impossible. The endpoint cannot itself be such a double since it is adverse. Thus the same orientation calculation applies. There are two side hits and five off-side hits from each singleton gap to the adverse crossing. The two occupied white slots differ by fourteen modulo sixteen, so are adjacent and charge a common black interval, impossible with zero old defect.

## Nine intrusions at 32, two worsenings

Here $k_*=5$, $b\le3$. For $b=3$ the old defect vanishes. There are at least five white misses and at most two black ones. The stronger incoming rule at eight gives $10-2\le8-2k_L$, forcing $k_L=0$ and precisely five whites, two blacks and equality throughout. The blacks must be even, the whites odd. This uses both worsenings on two doubles and leaves five initial singles, hence $w=1$. For $b=2$ also $w\le1$ since $5\le4-w+B_2+\alpha$ and $B_2+\alpha\le2$.

Write $r$ for opposite new pairs. No same-facing pair can serve an old single by 02-level. At $k_L=0$ at least $7-r$ marks are needed and at least one. For $r=0,1$ the interior and singleton chambers can supply at most four and two, respectively, by the earlier endpoint argument. This applies also to any marked singly missed black vertex, since both old labels meet the separator at finite points. At most two multiple misses exist, excluding these cases. For $r\ge2$ the marks require multiple misses, hence $r\ge5$. Two such vertices at depth five cost at least ten, and a vertex of depth six already requires three worsenings.

Suppose $k_L>0$, so $b=2$. Every exterior old double needs two black quadrilaterals. A triangle with two mixed corners is impossible because the two rays from the double use opposite affine ends of the parallel lines, each having a retained point, so the same new line cannot be first on both. A triangle with three old sides would have contradictory affine signs at its two finite vertices, since these would have identical separator sets of size at most five. Moreover such a quadrilateral cannot contain a second old double. They could not be adjacent, and if opposite then all four sides would be old. The other two vertices would again need opposite affine signs in this lift. Thus there is at most one exterior old double.

The case $r=0$ is excluded in the final section of [02-four](02-four.md), including interior old doubles. If $r>0$ then $k_L=1$ and $X\ge6-r$. For $1\le r\le3$ this contradicts the preceding capacities. For $r\ge4$ each of the two quadrilaterals has opposite vertex of new-new type. Indeed otherwise there would be a finite old crossing in the chamber of the old double. The only possible depth at least four is a depth four or five consuming both worsenings. Depth four leaves five initial white singles, impossible. Depth five leaves five exposed white vertices costing ten edges, above $D_{a,L}\le9$. Thus both opposite vertices consume new-pair slots. In fact they are opposite-normal pairs: a same-facing one would be adverse with both incident sides to mixed hits, so each adverse label must have an unoccupied initial slot by the off-side argument of 02-level (the quadrilateral is exterior). Hence $X\ge8-r$, so $r=8$.

### Structure when all eight new pairs are opposite

Here $H$ misses $B$ and both quadrilaterals have type $LLTT$, each with the old double as one diagonal endpoint. The old double lies at level eight, so $h_L=0$. All finite misses have level at most three. Write $z$ for all exterior old vertices, including the old double. We have $v=M=0$, so $2z=2+3P_L+3P_T$ by 02-hull. Hence the number of distinct finite misses is a multiple of three. It lies between five and nine. Nine would require seven white singles and two black singles, with at least three noninitial white singles. Each noninitial white single supplies a pure old triangle. Indeed its old incoming wedge is black in the full arrangement and cannot meet either quadrilateral because those lie at level eight. On at least one incoming wire the first vertex is an old predecessor, since the entire intervening segment lies in that singleton chamber. Thus the third side is old. Such a triangle can be used only at its furthest vertex in the sweep by the common separator, since both incident rays there point back toward this separator. Hence $P_L\ge3$.

But $w\le1$ implies every adverse crossing has at least one saturated incident line. That support has empty gaps adjacent to the adverse point, so each black sector there gives a pure new triangle. The quadrilaterals have only a favorable new vertex at infinity. Every pure new triangle has one adverse vertex by the sign-chain argument, so $P_T=4$. This gives $2z\ge2+3(3+4)=23$ whereas $z=10$. Thus nine distinct finite misses are impossible.

With six finite misses, the excess multiplicity of three must consist of a triple and a double. The triple is white and the four singles white, by counting worsenings. A white double would force twelve charges, so it is black. The four singleton walls are counted with repetition and saturate the four available slots. The old misses have the same combinatorial roles as in the final section of [02-thirtysix](02-thirtysix.md). The old defect now equals three, so the two charges to a common old black face do not immediately contradict triangularity. This is the pattern used in the construction below.

## A pseudoline test at nine intrusions

The [sign generator](../experiments/03-chirotopes.py) produces 25 candidate sign tables for the six-vertex pattern. The separate [candidate exhaustion argument](03-exhaustion.md) concerns this specific case. These yield explicit affine wiring diagrams with the target excess 172. The distinction from the straight-line question matters here. For these particular rows the [exact obstruction of 01](../proofs/01-nine.md) rules out every straight realization.

Each input row gives two white gap positions $x,t$ out of eight, a sense $e$, an endpoint mask, a cut and 35 indices. To describe the search that produced them, take gap zero as the collapsed old white gap. In the double-miss cluster, an initial white $X$ precedes the double $R$ in the outward sweep. In the location model used here $x$ is the old white gap between their two unshared labels. Put a terminal white at $x-2$, and let the triple occupy $t$, with its two adjacent terminal partners at $t+e,t-2e$, all modulo eight. The cut is a white gap used by none of these positions. Place the double cluster on the left of the wiring diagram, choosing left or right for the four terminal white gaps by the mask. After stripping the terminal swaps and the double cluster, perform all eight odd swaps. The remaining blocks have ranks $(i,i-1,i+1)$, with $i$ even, following the triangular bounded-face rule in the eleven-line sweep of the paper. These choices generate the old signs. The new triples are cyclic with six specified exceptions. Mixed signs are built by transposing the affected pairs on the old order and counting hits up to each new crossing as in the supporting-side argument. All these construction choices are independently checked by the final sweep, so validity of the pseudoline examples does not depend on completeness or necessity of the search restrictions.

To reproduce, run from the repository root

    python3 work/1983-4/experiments/03-chirotopes.py --verify > /tmp/arrangements32.txt

The 25 rows list the signs of the determinants in increasing lexicographic order of triples of 33 labels. The first sixteen are old, the next sixteen new, and 33 denotes $H$. The output SHA-256 is `a7dafeaf15876e1091a356d42a340fb7db5a582c7a37eab13877bd3df7a11d53`. The optional flag checks the three-term Grassmann–Plücker signs directly.

Here is a self-contained certificate for the affine pseudoline conclusion, independent of representation theorems. Start with the displayed angular order reduced modulo a half-turn, reversing signs of labels in the other half. Within a parallel direction choose the two-wire order according to the sign of the parallel pair against a transverse label. Take the affine sign of a line to be positive above that line after reorientation. At each finite crossing $i,j$ the required set of lines below it consists precisely of those $k$ with
$$
 \chi(i,j,k)\chi(i,j,33)\,\mathrm{flip}(k)>0 .
$$
For each row the code succeeds in removing all 487 required crossings one by one. Each removal interchanges two adjacent wires with exactly the prescribed lower set. Every pair crosses once except the nine parallel pairs which never cross. This gives actual polygonal wires by linear interpolation between successive integer abscissas. At the ends extend by rays with common slopes within each parallel pair and distinct slopes between different pairs, ordered to avoid any further crossing.

The initial 33 gaps contribute signed sum one in alternating colors from the bottom up. An interchange at positions $j,j+1$ numbered from one starts a single new region of sign $(-1)^j$, since all other gaps continue. Indeed a gap which closes cannot later have the same set of lines below it, as the closing pair has permanently reversed. The final sweep checks absolute sum 172 for every row. Hence the 520 regions split into 346 and 174. This is only a pseudoline construction for the 32-line target.
