[1983-4](../../../catalog/1983/1983-4.json) · 29 December 2026 · Internal candidate obstruction

# Ten intrusions at 36

For the balanced partition at the affine ceiling with $q=18$, I claim $\mu\ge10$. This improves the estimate in [03-nearseparation](03-nearseparation.md). I use its notation together with [02-four](02-four.md) and [02-level](02-level.md). All arguments here concern a necessary condition. I have no unconditional bound below the ceiling at 36.

It suffices to exclude $\mu=8,9$. Here $D=0$ so **all projective black faces are triangles**. Write $a=k_*-b$, $g$ for the number of worsenings and $b$ for the number of adverse $TT$ crossings. Then $a\ge3$, $\mu=a+b+2g\ge2a+g$ by 03. The old projective defect satisfies $D_L+3h_L=3(a-3)$, and $D_{a,L}=3a-2k$ with $k$ old parallel pairs. Call the old crossings missed by just one new line singles in this proof.

The final inequality of 02-level, retaining $a$ before its substitution by 3, gives
$$
 \mu\ge6+a/2+k+2w+F.
$$
Thus $w=0$, $k\le1$, $F\le1$. In particular no vertex has five or more separators. All $2b$ initial white slots are used. Every adverse crossing uses two loaded supports and all new pairs have oppositely oriented normals.

## Consequences of saturation

Every corner of the projective chamber $B$ is white inside it. Otherwise a triangle inside with that corner requires one old chord meeting no other old chord, impossible since $\mu<q-2$. Off the supporting side of any loaded line, both gaps flanking each adverse crossing are empty of old hits and no two adverse crossings are consecutive. All other off-side gaps on active lines have one hit apiece. This is the equality case in 03. Hence both black sectors at each adverse vertex are pure new triangles. Conversely every pure exterior new triangle has exactly one adverse vertex by the sign-chain observation of [02-hull](02-hull.md). The exterior identity with $z$ old vertices outside $B$ gives
$$
 2z=6b+3P_L,
$$
where $P_L$ counts exterior pure old black faces. In particular $z\ge3b$ and $3$ divides $z$. Since a finite missed vertex has at most four separators it lies outside $B$ even projectively.

For $g=0$ all missed vertices are exposed old white wedges, requiring $2\mu$ bounded edges on old unbounded black pieces by [04-separated](04-separated.md), but $3a\le12$. For $\mu=8$ or $9$ and $g=1$, $b=\mu-2-a$ and $a\le(\mu-1)/2$. At eight this gives $a=b=3$, and at nine $a=3$ would require $b=4$, impossible since $z\le\mu+k$. In the eight case $z\ge9$ forces all misses single. Only one of the seven white vertices can be nonterminal by the incoming count $A_2=0$ since $D_L=0$. Six exposed vertices already exceed $D_{a,L}/2$.

At nine with $g=1$ we are left with $a=4,b=3$. There must be one singly missed black vertex $R$ receiving both outgoing charges or a white triple by $k_*\le 2b+B_2+\alpha-\gamma$. The triple would give $z\le8$. Thus eight white singles accompany $R$. At least six are terminal and $D_{a,L}\le12$, so $k=0$ and exactly two white predecessors charge $R$.

This is the five-swap obstruction in the seven-intrusion argument of 03. For clarity, on the separator of $R$ the two adjacent initial swaps on the four wires $A,F,G,D$ are $AF,GD$. Next comes $AD$, followed by $FD,AG$. The black interval between $F,G$ on the supporting side closes inside $B$ to a triangle. Consequently the incoming old black face at $R$ is a quadrilateral on these four lines. The outgoing face cannot be a second such quadrilateral by the complementary diagonals argument of 03. Since $D_L=3$ it must be a pentagon. The two free rays of $F,G$ after the successors go out to infinity, so this pentagon has one bounded edge on the opposite unbounded piece between the extreme old vertices of $F,G$ at their other ends. Both are retained. Indeed neither can be another local swap and the unique white interval at each old direction is already used by its exposed successor. Thus inside $B$ this edge and its adjacent two old sides occur on one black face which must also have a new side since the rest of the old pentagon is clipped. This contradicts triangularity.

## Two worsenings

The balanced estimate in [02-hull](02-hull.md) gives $0=D\ge9-6b$, so $b\ge2$. Thus only $\mu=9$, $a=3,b=2,g=2$ remain, with $D_L=0$. Thus $B_2=0$ and $5=k_*\le4+\alpha-\gamma$. There is a white triple $P$. It uses one worsening. A second triple would leave just three singles, fewer than the four initial slots. The possibilities are a black single with five white singles or a double with four white singles. In the former case $z$ is seven or eight, impossible. A white double would give six exposed white vertices, impossible. Thus the double $R$ is black in the old inward wedge.

At $R$ the sector toward the chosen affine chamber is black and the first line on each ray is a separator. In fact before either separator intervenes any old vertex would have exactly the same two separators, since both rays lead to points of the chosen chamber. The black triangle here has the same first separator $U$ on both rays. Call the other separator $A$. Any white miss nonterminal in the old arrangement must charge $R$ by the incoming rule of 03. The triple cannot precede this double, since every separating form stays negative farther along the ray away from the chamber. A charging singleton must be separated by $A$, as $U$ has already intervened from $R$. Two charges are impossible by the same outside-slot argument as in the double black miss at six in 03. Thus at least four of the five white misses are terminal. Their eight charges force $k=0$ and there are exactly four terminals. Write $X$ for the unique nonterminal single. It precedes $R$ in the full sweep at $A$.

We have $z=6$, $P_L=0$. The two corners at each miss are therefore on black triangles with two old sides and one new side. The new lines not active as supports number four by the $36$ old chord ends and the four additional pairs of hits above two per active line. Each of these unused lines has an empty gap by the sign-list argument of 02-four, and the four pure new triangles give exactly one such gap each. Hence each unused line has either two double gaps or one triple gap. The latter case is a support with no hits on its side and conversely. Each unused line has two intervals between old hits within its gaps.

The four singleton exits and the four triangles of $R,P$ need precisely these eight intervals, since the chambers of $R,P$ are not adjacent to $B$. At this stage a singleton exit means the sector away from $B$, whether exposed among the old lines or not.

### Location of infinity

All eighteen new lines are paired in opposite orientations. Indeed write $d$ for their number of pairs. At least $9-d$ old singles must be marked as in 02-level. Each mark uses a different finite old vertex and costs at least $d$ intrusions, so $2\le d\le7$ is impossible. At $d=8$ a mark would require eight separations of one vertex. At $d=1$ removing the opposite pair leaves at most two marks with all remaining signs equal since they must touch the same residual gap. Hence eight marks cost at least fourteen intrusions. At $d=0$ at most two marks are at level zero and four at level one. Indeed there are at most two gaps with one minority sign, since any two are exactly two positions apart in the cyclic order by their sign distance. Each gap supplies at most two marks. Thus nine marks require at least ten intrusions. This proves the assertion. In particular none of the closures of the missed chambers touch infinity, since even at a double there are eight strictly negative forms there in either lift.

### Assigning exits

No two singleton exits use the same unused line. For two double gaps this is the singleton-exit argument of 02-four. If both labels agree, convexity also excludes two separate gaps in the same chamber. In a triple gap the exits would share an old hit. The two triangles using the adjacent intervals lie on opposite sides of the unused line, thus in adjacent new chambers. Singleton chambers are not adjacent. Consequently every unused line carries one singleton exit and one of the four triangles at the two multiple misses.

On the segment from $X$ to $R$ the intervening wall is $U$. This segment has no old crossing and both triangles on its ends therefore use the same wall at the same old hit. Thus $U$ has a triple gap and supports $B$. Its empty supporting side is adjacent to $A$: along $U$ from the supporting side all other forms start positive and change once in a half-turn, so the gap of the singleton chamber with only $A$ negative is the very next gap in one of the two directions.

If $R,P$ share a label on the same outward ray from the chamber, $R$ would precede $P$, with only one new wall intervening and no old crossing (it would have at least two separators). Their two triangles would then need the same unused line. Thus in particular **no ray from the chamber through $P$ has $R$ as a predecessor**. Any old predecessor of $P$ would have to be a singly missed white vertex, impossible by the predecessor rule in the full sweep of their common separator. In detail, sweep outwards from the shared separator and choose the latest earlier swap touching either wire of $P$. It would be white on a neighboring gap of the improving $P$, whereas these adjacent swaps with no intermediate crossing on the common wire have opposite colors in the old arrangement.

The two unused lines at $P$ have two double gaps, since the chamber of $P$ is not adjacent to a singleton chamber. Use the inward one, say $V$. By the transition argument of 02-four its pure triangle has an adverse apex $O=a\cap b'$ with $a$ the label of the singleton exit on $V$. The chamber at $P$ is adjacent across $a$ to that triangle. Thus $a$ is negative at $P$ because $V$ is, while $b'$ is positive there. No ambiguity of lifts occurs since these triangles are in the finite part or meet at a vertex of low level, and every point at infinity has at least eight negatives. Write $k'$ for the third negative label. On $a$ from the supporting side toward $O$ in the low-level direction the first three new crossings are $k',V,b'$. The first gap off the side carries one old hit. Exactly as at the end of 02-four, the two old labels of $P$ give this hit and the nearest supporting-side hit. The clear-triangle argument there uses only the absence of earlier old crossings on the two segments toward $P$.

The next two supporting hits from this end form a charged singleton pair. We claim it is terminal. This is clear unless $a=A$. In that case $U$ is adjacent to the other end of the supporting side of $A$, since $k'$ and $V$ are not $U$ (the multiple misses use different unused lines, and a common separator $U$ would have to be $k'$). Here the exclusion $k'\ne U$ follows because the empty supporting side on $U$ has its other endpoint on the mate of $A$ at an adverse vertex. Along $A$ immediately after $U$ one then crosses this mate, by the pure triangle, whereas $V$ is unused. Also the singleton exit on $V$ differs from the one at $X$, so $A$ must have six hits charged by two singles.

In the chamber with only $A$ negative the side on $U$ next to $A$ carries three hits. These are the two old pairs at $X,R$ sharing their common label. Starting at $A$, the first two form the base of the inward triangle of $R$ and the last two the exit of $X$. Indeed the transition at $A,U$ is black on the singleton side, so the first internal interval is white there. These three hits connect to the three nearest hits along $A$. To justify this, all chords in this chamber join $A$ to the other chain. Only singleton pairs cross, and those are disjoint. Neither of the labels of $R$ can participate in another such pair under $A$, since this would be a further predecessor of $R$. The pair of $X$ is therefore the first internal white slot along $A$ from $U$. This proves the claim.

The terminal pair just found and the pair at $P$ thus occupy consecutive white gaps, with one black gap between. In sweeping $a$ to infinity each pair transposes without any further swap of either label, by the absence of predecessors and terminality. Thus their two exposed white wedges charge the same old black interval at infinity. This contradicts $D_L=0$, completing the proposed exclusion.

## Two white triples at ten intrusions

This section reduces the remaining case of [03-ten36](03-ten36.md) to 112 sign tables. Assume $a=4,b=2,g=2$, four white singles and two white triples, $k=0$ and nine opposite new pairs.

All six misses are terminal on both old wires. Otherwise sweep outwards from any separator of the miss. The earliest next swap touching either of its two wires must be black by the neighboring-swap rule of 03, whereas every such swap is a white miss. Twelve charges exhaust $D_{a,L}=12$, so every bounded old black face is triangular. The six terminal wedges occupy distinct projective white positions since each pair of bounding directions determines its vertex. The previous saturation argument applies with $z=6$, hence $P_L=0$. Each unused new line takes one singleton exit and one triangle at a triple, so it has two double gaps since these chambers are not adjacent. Thus no unused line supports $B$.

The bases pair **within** clusters. Let $V$ be the inward wall at a triple $P$, and $c$ the separator of the singleton exiting on $V$. By the base transition in [02-four](02-four.md) the adverse apex has labels $c,d$. Passing from the pure triangle to the triple chamber changes just the sign of $c$. Since $V$ is negative at $P$, the favorable base endpoints make $c,d$ positive in the pure triangle. Thus $P$ has negative set $V,c,K$ for a third label $K$, and at the apex the nonincident negatives are $V,K$. Along $c$ from its side toward the apex the crossings are $K,V,d$ since the last segment is a pure triangle edge. Hence $K$ is an active support. Each triple therefore has a unique unused negative wall, its inward wall.

The opposite pure triangle has $c,d$ negative. Its base therefore serves the outward triangle of a triple, whose negative set contains $V,K$ and one of $c,d$. By uniqueness its inward wall is $V$. But $V$ has just one available interval, so the triple is $P$ itself. Thus the opposite base $W$ carries the exit with label $d$.

### Angular changes from 03

Use [03-exhaustion](03-exhaustion.md) with two copies of its triple calculation. The nine opposite pairs have negative product at infinity, so full black intervals there are white in the old coloring. Each old white interval contains exactly one new double. Indeed the old endpoints are singles, so the interval needs at least one double by triangularity with black flanks, and there are nine of each.

Number lifted white positions $j$ modulo 18, giving gaps $2j$ modulo 36. Index new lines by clockwise tangent directions in gaps $2i+8$. From minus infinity along line $i$ the initial gap is $2i+26$. Each active line has eight new crossings before its supporting side and eight after. Thus its side starts at white position $i-1-b^-$ and ends at $i+b^+$, with $b^-,b^+$ counting adverse crossings on the respective branches.

For a triple at position $t$ with order $d,K,c$ clockwise, the clear-segment argument above still applies. The first off-side hit and first supporting hit on $c$ are the pair at $P$. The next two hits give a singleton. The slot on $d$ is three white steps earlier than this singleton by counting from the adverse crossing as in 03-exhaustion. The side of $K$ ends at $t$ since its transposition at $P$ occurs in the gap at the crossing of $K,c$. Thus the supporting labels are $t-2,t,t+2$. Allowing either sense $e=\pm1$ gives
$$
 K=t+(1-e)/2,\qquad c=K+2e,\qquad d=K-2e.
$$
The three terminal positions are $t,t+e,t-2e$. As in 03 the bases are in the short arc between the apex labels. For $e=1$ the singleton exit on $V$ has nine preceding crossings since $c$ is forward. Its empty gap with sole negative $K$ cannot have nine preceding crossings too, so $V=K+1$ and $W=K-1$. Reflecting gives $V=K+e,W=K-e$ in general.

### Reproducible reduction

Choose the first triple at $x=0$ modulo nine with positive sense by rotating labels and reflecting. Choose the first unused projective white position $y$ as cut and take $X=9$ in the left half-circle. Both lifts of the other triple are tested. The six terminal positions are
$$
 X,X+1,X-2,P,P+e,P-2e,
$$
now using $P$ for the second lifted position. At position $j$ the left rank is $2((j-y)\bmod9)$ and the right rank complementary to 18. The mask in [02-words36.cpp](../experiments/02-words36.cpp) selects the right occurrences. The old order reverses completely. Removing terminal swaps at both ends leaves the nine initial odd swaps and $(153-6-9)/3=46$ blocks $(i,i-1,i+1)$ at even ranks. The neighboring-turn argument and lexicographic commutations in 03-exhaustion apply unchanged.

In [02-ranks36.py](../experiments/02-ranks36.py) each triple pair transposes on $K,V,c$, each singleton on its separator. At new crossing positions $p=0,\ldots,15$, with $b'$ earlier backward crossings, the count of negative nonincident new forms is $8+p-2b'$ less one for a backward crossing. On active lines the first eight positions are backward, with one old hit in each outer gap except for the empty gaps flanking each adverse crossing. Each adverse crossing has two nonincident negatives, fixing its position at 5 or 10. The supporting gap has the remaining old hits. For $e=1$ the unused lines have the following exceptional gaps, numbered by the count of earlier new crossings.

| Line | Empty | Double | Backward positions |
|---|---:|---|---|
| $V$ | 7 | 8, 9 | 0 through 6 and 8 |
| $W$ | 10 | 7, 11 | 0 through 6 and 10 |

Indeed the singleton exits have nine and seven preceding crossings respectively. The empty gap of $W$ has four negatives with only $d$ backward, giving $8+4-2=10$ preceding crossings. The adjacent double toward the triple follows $d$, just as the double on $V$ follows $c$. Reflect gap $g$ to $16-g$ and position $p$ to $15-p$ for the other sense and interchange backward and forward. These data recover unique mutual positions on each nonparallel pair by comparing old masks, negative counts, senses and fixed adverse positions. The assertions also verify that every position is used and recorded signs agree. The signs are in lexicographic order of triples with labels 1 through 18 old, 19 through 36 new and 37 for $H$.

Run from the experiments directory with assertions enabled.

    c++ -std=c++17 -O3 02-words36.cpp -o /tmp/words36
    /tmp/words36 | python3 02-ranks36.py > /tmp/signs36
    shasum -a 256 /tmp/signs36

Verified length 112 lines, SHA-256 `f5ea95d184abfeef14f6bed75ad621fd83c6af8227e42ad8ece915dc0c93ddd5`. This is a necessary list only. A separate exact obstruction would be needed to exclude these tables.

## A second perfect projective type

Dropping $H$ changes the realization problem. Row 20 of the preceding list, restricted to the first 36 labels, has an integer realization in [02-projective36.py](../experiments/02-projective36.py). I found it by freeing the nine opposite angle constraints in the nonlinear model of [02-thirtytwo](02-thirtytwo.md), imposing only the signs of triples among the 36 projective lines and choosing positive orientations for the new forms around the origin. Starting from that solution I reimposed six opposite pairs with zero-based indices $(18+i,27+i)$ for $i=0,1,3,4,5,7$. After multiplying the unit-normal rows by 2,000 and rounding, the minimum signed determinant against the target signs is 2,412,933. This chart also gives affine counts 438 and 223, tying the imbalance 215 of 04.

Independently of that enumeration, this script verifies 420 triangular faces of one color and 211 of the other. For each pair its cross product gives a lift of a vertex, with no other vanishing form. Each of the four incident sign patterns and its antipode acquires one corner. A sign pattern defines a convex cone, so every nonempty chamber has a single pattern on the sphere, with opposite patterns identified projectively. Keeping just the patterns positive on the first line counts every projective face once. Parity is invariant under antipodes and changes at every side. The 420 triangles exhaust the $36\cdot35$ edges in their color, the maximum possible. Equivalently deconing any line gives a perfect 35-line affine arrangement.

As suggested by reviewer 01, compare face sizes with [04-thirtysix](../experiments/04-thirtysix.py).

| Type | 3 | 5 | 6 | 7 | 8 | 9 |
|---|---:|---:|---:|---:|---:|---:|
| Restricted row 20 | 420 | 30 | 162 | 15 | 3 | 1 |
| 04 witness | 420 | 30 | 161 | 17 | 2 | 1 |

This distinguishes the two projective arrangements combinatorially. The restricted row 20 is an independent rediscovery of the type in [gallery 35-9r8ildpjgkof](https://github.com/ud1/kobon-solutions/blob/d19e98cd63662601aa81de1ca0bce9d875c36460/gallery/data/35/35-9r8ildpjgkof.json). I ran [00-gallery](../experiments/00-gallery.py) on that file and verified agreement of all triple signs after normalization and relabeling. Its infinity maps to row 5 in zero-based indexing. The [seven-pair chart of 03](../experiments/03-thirtysix.py) realizes the same type and improves the affine count, without attaining the ceiling at 36.

    python3 -B work/1983-4/experiments/02-projective36.py
