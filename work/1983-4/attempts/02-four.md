[1983-4](../../../catalog/1983/1983-4.json) · 2026-12-29 · Conditional exclusion in the balanced partition method

# Four intrusions at 32

This argument combines the unused-line analysis of 02 and 04 with a direction count suggested by 03. It aims to exclude the affine ceiling at 32 for $\mu=4$. It depends on the earlier bounds in [03-nearseparation](03-nearseparation.md), [04-separated](04-separated.md) and [03-projective](03-projective.md). It leaves larger intrusion counts untreated.

## Starting data

Suppose equality holds with $\mu=4$. Use $H$ for the affine infinity. Orient the sixteen $T$ forms to be positive in the chosen affine part of their projective chamber $B$. We use these consequences of the cited arguments.

* All 32 lines are projectively simple. On $H$ there are nine doubled directions, all with black on both sides. Every single hit has its black interval ending at a double. The only black faces other than triangles are two quadrilaterals cut diagonally by $H$.
* No two old lines $L$ are parallel. All old crossings are inside $B$ except four finite misses. Each miss has just one $T$ form negative, on a distinct loaded support $a$ of $B$. The four pairs of old labels are disjoint by the alternating exposed white gaps of 04. At each miss one black sector makes a triangle back to the loaded side, along the two old lines from the adjacent hits giving the improving swap. These triangles are bounded since the charged hits are finite on the affine side and the swap uses the rays to the missed vertex. Call the triangle in the opposite black sector an **exit**. It too has just two old sides, since an exterior old-only black face is impossible.
* There are twelve active supports with old hits on their sides. The four loaded ones have four hits apiece and the other eight have two. The remaining four $T$ lines are **unused**, including any supports with zero hits. Every active line has at most one old hit in every gap between successive $TT$ crossings off its supporting side. The two adverse $TT$ crossings pair up the loaded supports. These facts follow from the first paragraphs of “Direction counts” in 03 and the saturation argument of 04.
* No corner of $B$ is adverse. There are $Q$ pure $T$ black quadrilaterals and $2-Q$ alternating quadrilaterals (denoted by $M$), all exterior. There are $4-2Q$ exterior pure $T$ black triangles. Each such triangle has one adverse corner and each pure quadrilateral has two opposite adverse corners. Every black sector at an adverse crossing is pure. At a favorable $TT$ crossing the black sectors have opposite signs of the two incident forms, and at an adverse crossing they have equal signs.

## Parallel directions

Write $d$ for the number of $TT$ doubles on $H$. There are $9-d$ mixed doubles and $7+d$ old singles. At least $7-d$ old singles therefore have their black interval ending at a mixed double. Each such interval cuts a distinct black triangle with an old crossing. Indeed the interval comes from a single so cannot be a quadrilateral diagonal. From the mixed vertex the opposite side must be the other old label. At most four are exterior by the bounded triangles at the misses. At most two are interior, since each uses a mixed endpoint of the unique open chord of $H$ in $B$, if present. This gives $d\ge1$.

Parallel new lines with similarly oriented affine normals would give an adverse crossing since nearby points of $H$ have incident forms of equal sign. But both lines at an adverse crossing must be loaded, each separating a different finite miss by itself. This contradicts nesting of the corresponding affine negative half-planes. Thus every new parallel pair has oppositely oriented normals. One pair already prevents $H$ meeting the interior of $B$. The two possible interior triangles drop out, so $d\ge3$.

In particular, at a point of $H$ away from new hits, at least three of the $T$ forms are positive and at least three negative in either lift.

## Gaps on unused lines

All $TT$ crossings on an unused line $U$ are favorable. Its fifteen projective gaps contain sixteen old hits. On a lifted traversal let $s_r$ be the sign of the other incident new form immediately before crossing number $r$. If the following gap has $h$ old hits, then
$$
 s_{r+1}=(-1)^{h+1}s_r.
$$
Indeed the product of all forms except the two crossing has the same sign at each favorable crossing, and the just crossed form changes sign. The list of $s_r$ repeats negated after fifteen crossings.

There must be an empty gap. Otherwise one gap has two hits and the others one. Starting just after the two-hit gap all fifteen signs agree, making that gap a side of $B$, contrary to being unused. Every empty gap is a full edge with two favorable endpoints. The black face on it must be a pure triangle with this edge opposite its adverse corner, since an alternating quadrilateral has no $TT$ vertex and a pure quadrilateral has no such edge. Conversely every pure triangle has just one edge with two favorable endpoints. Thus $4\le4-2Q$, proving $Q=0$ and giving a bijection of unused lines with pure triangle bases.

Each unused line has just two hits in excess of one per nonempty gap. Every interval between successive old hits within a gap bounds either an exit or an $M$ on its black side. In detail, an interval on an unused line lies outside $B$ and the two sides turning at its ends are old. The triangle back to the loaded wall uses an active line. Conversely, each exit and each of the four new sides of the two $M$'s needs one such interval on an unused line, since active off-side gaps have at most one hit.

If the unused line supports $B$, the fourteen off-side gaps have odd counts by the sign rule, so there is one triple gap. If it does not support $B$, a triple gap is impossible since the other gaps would force the empty gap to be a side of $B$. Hence a nonsupport has two double gaps.

No unused line has two exits. For a triple gap this follows from disjointness of the missed pairs. For two double gaps suppose they carry exits under $a,b$. Choose lifts of the two intervals with just $a$ and just $b$ negative among the other fifteen forms. On the shorter spherical arc between them only $a,b$ cross, once each, since signs at the ends determine crossings on an arc shorter than a half-turn. They cross in the order $b,a$ as the other order creates a supporting side. The intervening gap has even hit count by the sign rule and must therefore be empty. Its triangle has both $a,b$ negative and $U$ positive by favorability at the two ends. Thus the opposite vertex has every remaining form positive, an adverse corner of $B$, impossible.

Consequently each unused line carries one exit and one $M$ side. A supporting unused line would put these in its triple gap. The two $T$ chambers on this gap have, up to lift, just the loaded form negative among the other fifteen forms by the exit. Thus in the $M$ chamber at most two forms would be negative in that lift, impossible on its diagonal in $H$. Hence **all four unused lines are nonsupports**.

## Pairing at a transition

For an unused $U$, call its exit label $a$. Its three even gaps are the empty, exit and $M$ gaps. Starting at the exit gap with only $a$ negative among the remaining forms, the next fifteen crossing signs are all positive except at $a$. As the initial gap is even, the first and last signs agree by half-turn negation, so the exception is internal. Thus the empty and $M$ gaps flank the crossing with $a$. In particular the pure triangle based on $U$ has adverse vertex $a,b$ with $b$ the mate of $a$. The chamber containing $M$ is obtained from that triangle by changing the sign of $a$ alone, across the edge on $a$. In fact at $U,a$ the sector on the other side of the $a$ edge has a boundary on the $M$ gap. The $M$ polygon is on that same side of $U$ as the pure triangle, since going along $U$ from the empty gap to the interval between its two $M$ hits crosses exactly $a$ and one old line, preserving the color on a fixed side of $U$.

The other pure triangle at $a,b$ has a different unused base $V$ with exit label $b$, since each loaded label occurs once. Its $M$ chamber is the same one, as changing $a$ in the first sector agrees with changing $b$ in the opposite sector. One $T$ chamber cannot contain the interiors of both alternating quadrilaterals. Each would cut $H$ between two new lines, requiring a full open chord of that chamber. Hence $U,V$ are the two new sides of the same $M$.

## Affine contradiction

Choose affine coordinates $U:x=0$, $V:y=0$ and the two old sides $x=1,y=1$. This is possible because the diagonal on $H$ joins mixed vertices. The two affine parts of $M$ are
$$
 x<0,\ y>1 \qquad\text{and}\qquad x>1,\ y<0.
$$
The other possible pair of exterior sectors would have finite corners of types $TT$ and $LL$. No remaining line is vertical or horizontal by simplicity at infinity, and each must have positive slope since it avoids these sectors. The chosen forms of $U,V$ are positive multiples of $x,y$ respectively, because $H$ misses the interior of $B$ and each of $x=1,y=1$ meets $B$.

In the $T$ chamber containing $M$, $a$ and $U$ have the same sign, as the triangle based on $U$ had opposite signs there before the flip. Similarly $b$ and $V$ have the same sign. At the vertex $a,b$ the forms $U,V$ are nonzero and opposite by continuity from this chamber. This vertex is finite since an adverse pair cannot be parallel, as shown above. Exchanging the axes and the pair labels if needed, it has $x<0,y>0$.

It follows that both $a,b$ have positive intercept on $U$, by positive slope. The $M$ gap on $U$ contains infinity and has the crossing with $a$ at one end. This must be the largest of the fifteen intercepts because it is positive and the list also contains zero. But the form $a$ is negative at large positive $y$ on $U$, by the first displayed sector and the sign agreement with $U$. Hence the whole negative ray of $a$ along this affine line lies in the $M$ gap. The exit interval needs $a$ negative in affine coordinates, as it belongs to the chamber with only $a$ negative at the missed vertex. For precision, this chamber cannot cross infinity because every point of $H$ away from new hits has at least three negatives in either lift. The exit therefore needs the same gap as $M$, contradicting their separation on the nonsupport $U$.

Together with the earlier cases, this would force $\mu\ge5$ for every balanced split attaining the ceiling at 32.

## Also excluding five

The same counts exclude $\mu=5$. Let $g$ be the total number of worsening events, $k_*=5-2g$ the net gain and $b$ the number of adverse crossings. By 03 one has $k_*-b\ge2$, $k_*\le2b+g$ and $g\le1$. Thus $(g,k_*,b)$ is $(0,5,3)$ or $(1,3,1)$. In each case $k_*-b=2$, so 04's exact identities give
$$
 D_L+3h_L=0,\qquad D_{a,L}=8-2k_L.
$$
In the first case the five misses are exposed and require ten bounded edges on unbounded old black faces by 04, impossible.

In the second case equality holds in $k_*\le2b+g$. If all misses are single, the unique worsening must receive both charges from its neighbors. This is exactly the last case of “Excluding seven intrusions at 36” in 03, independent of the number of other improvements. The outward old black sector has at least two bounded sides in its unbounded piece, impossible since $D_L=0$.

The only remaining case is a triple miss and two singles. Indeed a double miss would spend the one worsening while contributing zero net gain. Both singles require distinct internal white intervals. Hence the two lines at the sole adverse crossing are supports each separating a different single miss from the affine chamber. The three distinct misses have white inward wedges and are all exposed by the all-vertices sweep of 04, so $6\le8-2k_L$. If $k_L=1$, there is one further old vertex on $H$ to account for in the projective count.

### Forcing the parallel old pair

Write $P$ for the triple miss. The argument in [02-hull](02-hull.md) gives $D_i\ge8-2z$ where $z$ is the number of exterior projective old vertices. Its uniqueness condition holds since with $b=1$ the chord surplus over two per exterior chamber is at most six. Here $z=3$ or $4$. If $z=3$, both black quadrilaterals are interior. Thus $H$ crosses $B$, and there are no $TT$ doubles. Indeed an opposite pair precludes that chord and a similarly oriented pair is impossible by the nesting argument above. The two quadrilateral diagonals must lie on the single chord in $B$. A doubled endpoint strictly inside $B$ can only be old, so there are at most three available doubled points including the two chord ends. Consequently the two diagonals must fill the chord end to end, with an old double between them. Thus no old single can use this old double as its neighbor on a black interval and none can use an interior triangle. All six old singles need exterior triangles at old vertices, each ending at a mixed double. At most one triangle at each singleton and two at $P$ could contribute, since each triangle back to a supporting side is bounded. This excludes $z=3$.

We necessarily have $k_L=1$, with parallel old pair meeting at $R\in H$ outside $B$.

### Spending the chord surplus

Let $S$ be the $T$ chamber containing $P$, with three negative forms in the affine lift. The chamber containing $R$ is distinct from $S$ and from the two singly missed chambers. Indeed the old double is black-flanked in both colorings since $h_L=0$, so the number of negative $T$ forms there is even. Write $a,b$ for the two loaded lines at the sole adverse crossing (using $b$ as a label henceforth). Each loaded side has four hits. Here are details. The two charged internal white intervals saturate the bound in 03. Also $v=0$ by the inequality $D\ge 8-6+3(v+M)$ of 02-hull. Thus each loaded side has four hits, the remaining active sides two. Exactly two lines are unused. On each loaded line the two off-side gaps flanking the adverse crossing are empty, and every other off-side gap has one hit. On each other active line every off-side gap has one hit.

For an exterior chamber let $m$ be the number of old chords crossing it. Recall from 02-hull that the two transition corners are black unless adverse, and each sign chain receives $m$ hits. There are two chambers with exactly one adverse transition corner. Their $m$ is odd. All other $m$ are even. Empty black chambers consume a nontransition adverse sector apiece, so the total deficit $(2-m)_+$ summed over all exterior chambers is at most $4+2=6$, and equals total surplus. If one odd chamber has $m\ge3$, this bound drops by one. Each singly missed chamber has $m=4$ since the single negative side receives four hits, leaving at most two surplus units. Both $S$ and the chamber of $R$ require at least two chords each.

We cannot have $m=2$ in $S$. Two crossing chords and black transition corners give two distinct black faces each with at least four sides. Indeed on the boundary between closest chord ends along opposite chains, the transition corner and the two ends all contribute vertices, in addition to $P$. For equality the two faces are quadrilaterals, and their diagonals in $H$ must each join their two chord ends because $P$ is finite. Four distinct boundary points are impossible on one chord of this chamber.

Consequently $S$ has either four chords or three. In the latter case one deficit unit has been lost, so in both cases the entire available surplus is spent. Thus the chamber of $R$ has exactly two chords and likewise requires both black quadrilaterals. Their diagonals join $R$ to the two different transition vertices, giving two $TT$ doubles. Their lines are oppositely oriented by nesting, so $H$ avoids the interior of $B$.

In fact $H$ misses $S$ and its closure. To see this, write $d$ for the number of $TT$ doubles as before. Of the $6+d$ old singles, at most $2d-2$ can use a $TT$ double as the neighbor on their black interval, since two such slots are used by the quadrilaterals. The others require mixed doubles and hence triangles at finite old vertices. Only the exterior misses can supply them, and at most three do, by the bounded inward triangles above. Thus $8-d\le3$, giving $d\ge5$. At every point of $H$ even at a doubled direction, at least $d-1\ge4$ forms are strictly negative in either lift. This proves the assertion.

### A transition in the triple chamber

Both adverse black sectors must be empty black chambers, by saturation of the deficit bound. They are triangles since the only black quadrilaterals are already accounted for. As in the four-intrusion case every unused line has an empty gap. Its two endpoints are favorable and the gap must be a pure triangle base, since each quadrilateral here has only one $TT$ vertex. Thus each of the two unused lines has exactly one empty gap.

The two exits of the singleton misses and the two triangles at $P$ each require two consecutive hits in one off-side gap. These four charges are on the two unused lines and account for every excess hit beyond one per nonempty gap. The three misses have disjoint old labels. Indeed their exposed white wedges have ordinary single old directions on both sides since the parallel pair is black-flanked. Each single bounds only one white interval, and the three wedges have distinct intervals. Hence a triple gap cannot serve two different misses, nor can two intervals in that gap serve opposite sectors at the same miss. We obtain two double gaps on each unused line. The two singleton exits cannot be on one unused line by the earlier two-exit argument. So each unused line carries a singleton exit and a side of one triangle at $P$.

The same sign-list argument now places the double gap serving $P$ and the pure triangle base on opposite sides of the crossing with the singleton exit label. As before the triangle at $P$ lies on the same side of the unused line as the pure triangle in a local lift, by crossing a new line and one old hit. Thus $S$ is a transition chamber at $a,b$, and $m=3$ there.

### The incompatible old order

Relabel so $a$ is negative and $b$ positive in $S$. Let $U$ be the unused line carrying the exit under $a$. Then $U$ is negative in $S$ by the sign agreement with $a$ at the transition. Call the third negative label $k$.

Travel on $a$ from its supporting side in the direction reaching the lift of $a,b$ incident to $S$. Only $k,U$ are negative there among the nonincident forms. Thus the first three crossings are $k,U,b$ in that order: $U$ immediately precedes $b$ by the pure triangle on $U$. This whole arc is affine, as $H$ would require at least four negatives. The gap $k,U$ carries one old hit and the gap $U,b$ none.

We check carefully where the two old lines through $P$ cut $a$. Take coordinates along their rays from $P$ toward the chosen affine chamber, with $P$ the origin. On each axis $U$ cuts before $a$, at strictly positive coordinates, since the triangle at $P$ on $U$ is on the inward side. (An outward side would have no crossing of $U$, a line separating $P$.) Write $Z=a\cap U$. On $U$ the two cuts of these axes are the two old hits in the gap next to $Z$ in $S$, with no intervening old label between $Z$ and the nearer hit. All these segments are finite since $H$ misses the closure of $S$.

The point $Z$ is outside the positive quadrant since both intercepts on $a$ are farther than those on $U$. Suppose, exchanging axes if necessary, that $Z$ has negative first and positive second coordinate. From $Z$ toward the positive second axis, both lines $U,a$ head in the direction of increasing first coordinate. On $a$ this makes the form $U$ positive, so this is precisely the direction toward the crossing with $k$. The segment on $a$ to the second axis meets no other old line. Indeed the corresponding segment on $U$ is clear, and so is the segment of the axis between the two cuts, by the no-repeated-wire sweep at $a$. Any old line cutting the remaining side of this triangle would have to leave through one of these two clear sides. The segment on $a$ between its two axis intercepts is clear by the same argument using $P$ and the two axis segments.

Thus the unique hit between $U$ and $k$ on $a$ belongs to the missed pair at $P$, and its mate is the first hit on the supporting side encountered after $k$. The next two hits there are the singleton pair, because the middle two of the four supporting hits are charged. This puts the two exposed white gaps at distance two in old cyclic order. To compare with $H$, move $a$ outwards in a parallel sweep. Only the swaps of the two missed pairs occur, since $a$ separates precisely these two vertices. At infinity the parallel old pair coalesces, disjoint from all four labels. So the two white gaps share one black interval on $H$. Each charges a bounded edge there and these edges are distinct, impossible in a projective old black triangle cut by infinity.

Subject to verification, this strengthens the conclusion to $\mu\ge6$ at 32.

## Six intrusions with one triple miss

The same incidence argument also excludes the pattern of three improving single misses and one triple white miss $P$ in [03-nearseparation](03-nearseparation.md). Here $k_*=4$, there are two adverse crossings, and $D_L=0$. The four misses are exposed by the all-vertices sweep, hence $k_L=0$. Every old line meets $B$ and has crossings with other old lines inside $B$. Write $d$ for the total number of $TT$ doubles and $r$ for the number with oppositely oriented normals.

There are $7+d$ old single hits. Count the triangles they require on their adjacent black intervals in $H$. An old single next to a mixed double uses a triangle with an old crossing. At most two can lie in $B$, since each uses a chord endpoint, and none when $r>0$. Outside, at most one can occur at each missed vertex. Indeed a triangle in the inward sector of a white miss would be bounded. Along either ray toward a chosen affine point of the chamber a separating new line intervenes before that point. Such a triangle cannot have a further old crossing since it has a mixed double. If $r\ge2$, $H$ avoids the singleton chambers, leaving at most one contribution from $P$. If $r\ge4$, it also avoids the triple chamber. In these statements it suffices that $H$ misses the open chamber, since the counted black interval is open.

An old single next to a $TT$ double requires a triangle with one old side whose other two sides meet at that double. A similarly oriented parallel pair cannot give such a triangle here. Indeed the crossing is adverse and one line cannot separate a singleton miss by nesting. Three distinct internal white intervals are charged across the two adverse crossings, out of the total capacity four. In terms of the incidences of adverse vertices with their lines, each line can receive at most its incidence count. Thus the other line of this parallel pair must be a support with all its slots charged. Every off-side gap there flanking this adverse crossing is empty of old hits by saturation, as in 04. This precludes an exterior triangle with one old side. If this is a corner of $B$, the interior sector cannot give one either, since every old chord is crossed in the interior.

We have therefore proved
$$
 7+d\le 2r+2\mathbf{1}_{r=0}+3\mathbf{1}_{r\le1}+\mathbf{1}_{r\le3}.
$$
Since $r\le d\le 7$, this forces $r=d=7$. All fourteen old singles then use all fourteen slots beside $TT$ doubles. There are no new singles, and the two remaining mixed doubles must each have the other as neighbor on both sides in the cyclic word, impossible.

## Nine intrusions with two worsenings, old parallels and no opposite new pair

Use the notation and preliminary bounds of [03-nearseparation](03-nearseparation.md) at 32 for $\mu=9,g=2,k_L>0,r=0$. Thus $b=2$, $w\le1$, $D_{a,L}=11-2k_L$. Write $d$ for the number of new doubles, all same-facing. None can serve an old single by the slot inequality of 02-level.

Every old double consumes two black quadrilaterals even when inside $B$. Indeed its two black faces use opposite affine ends on the two old lines, since infinity crosses both sectors. A triangle with a new third side would cut off opposite empty rays on the parallel lines. Each line has a retained finite vertex, necessarily on the other side of that cut, so the same new form would be negative in opposite parallel directions. A triangle with an old third side has two finite old vertices of opposite affine chart signs in a common lifted new chamber. Their affine separator sets would have to be complementary, costing at least sixteen intrusions. The same argument rules out two old doubles on one quadrilateral. They cannot be adjacent, and if opposite the four sides are old and the other two corners finite on opposite chart sides.

Thus $k_L=1$, with both quadrilaterals spent. Every one of the $6+d$ old singles must be marked since neither the old double nor any new double can serve it. Marks use distinct finite old vertices. Multiplicity at least two costs a worsening, allowing at most two marks of this kind. If $H$ misses $B$, only two singleton chambers can meet $H$, with at most two marks each. If $H$ meets $B$, the chord permits at most two interior marks, and each of the two possible singleton chambers permits at most one mark. Indeed its chord end on the separator cannot serve a singleton vertex since both old wires there meet that separator at finite points. This is the same half-turn count as in 03. Hence $d=0$ and every stated capacity is attained. In particular both possible singleton chambers must carry marks, and every multiply missed old vertex must supply a mark.

The diagonals from the old double must end at mixed doubles since $d=0$. Thus they fill the whole chord of $H$ in the new chamber containing that old double. No mark lies there. But each quadrilateral with an old double opposite a mixed vertex necessarily has another old crossing by its cyclic labels. This finite old crossing lies in the same chamber. If that chamber is $B$, its missing interior marks contradict saturation. If a singleton chamber, it must carry marks as above. In every other case the finite old crossing there is multiply missed and must itself supply a mark. This contradiction rules out the pattern.
