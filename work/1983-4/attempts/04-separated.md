[1983-4](../../../catalog/1983/1983-4.json) · 2026-12-29 UTC · Candidate upper bound for separated vertices

## The bound and two sharp sizes

Let $L,T$ be sets of respectively $p,t$ real affine lines, with $p\ge4$ and $t\ge2$ even. Assume their union is projectively simple and **all finite vertices of $L$ lie in one open chamber of $T$**. All kinds of parallels, including mixed pairs, are allowed subject to simplicity. This is a fixed arrangement condition. No common scale, limit, alignment or grid is assumed.

Write $C(b)=\binom b2$, and let $k$ count all parallel pairs, $k_L$ those confined to $L$. Then
$$
 \Delta(L\cup T)\le \Delta(L)+C(t)+k-k_L,
 \qquad
 3\Delta(L\cup T)\le C(p)-3+3C(t)+3k.
$$
The latter follows from the former by the projective bound for $L$ in the [paper](../paper.tex). If $p=t=q$ then combining three parts of the usual affine bound with one part of this one gives
$$
 \boxed{\Delta(L\cup T)\le\lfloor 2q^2/3+q/12\rfloor-1.}
$$
This proves that **171 at 32 lines and 267 at 40 lines are optimal under this separation hypothesis**, including any alterations of the two groups preserving separation and projective simplicity. The 36-line bound in this class is 216. This does not prove the unrestricted answers.

### Auxiliary sweep

Use homogeneous coordinates $(X,Y,Z)$ with the original plane $Y=1$ and infinity $H:Y=0$. Take the origin in the indicated open chamber, off every line. Choose the auxiliary line $Z=0$ through that origin avoiding every projective vertex. Thus we can normalize the factors to
$$
 L_j=X-a_j Z-b_jY,\qquad T_i=Y-u_iX-v_iZ,
$$
with $b_j\ne0$ and all $T_i$ strictly positive at all finite old vertices. Indeed $Z=0$ meets $H$ at a point away from all inputs by generic choice. Use the vertical sweep in the auxiliary plane $Z=1$, in coordinates $X,Y$. There are no vertical lines, and the signed excess is the signed projective count since the auxiliary infinity splits alternatingly. The initial contribution is unchanged by adding the $T_i$, which have positive vertical coefficient. Every finite old vertex in the original chart keeps its sweep contribution since the added product is positive there.

Fix an old line $j$ and use $s=Z$ as parameter in the original chart on it, so $X=a_j s+b_j$. On this line all finite old vertices lie in a common open interval on which all $T_i$ are positive. The finite mixed crossings are divided into $l$ to the left and $r$ to the right of this interval. Those on the left have positive derivative of the restricted $T_i$ and those on the right negative derivative. At any such crossing the signed sweep contribution in the auxiliary chart is
$$
 \operatorname{sgn}(b_j)\cdot
 \operatorname{sgn}\left(\prod_{h\ne j} L_h\prod_{m\ne i} T_m\right)
$$
evaluated at $(a_j s+b_j,1,s)$. This evaluation is valid since the omitted-factor product has even degree. On each side the old-factor sign is constant. The other new factors alternate in product sign, starting with plus nearest the interval. Thus each side contributes zero if its count is even, otherwise $\operatorname{sgn}(b_j)$ times its old-factor sign.

### Parallel cases

For a simple old hit on $H$, let $A=\operatorname{sgn}\prod_{h\ne j}(a_j-a_h)$. The old-factor signs on the left and right are $-A,A$. In the absence of a mixed parallel, $l+r=t$ is even, so the contributions cancel. With a mixed parallel, the corresponding new factor restricts to a positive constant on this line. Now $l+r=t-1$ is odd and the finite sum is $(-1)^l\operatorname{sgn}(b_j)A$. At the mixed parallel vertex $(a_j,0,1)$ the other new factors have product sign $(-1)^r$, from the signs of their derivatives in $s$. Thus the remaining mixed term cancels the finite sum exactly.

For an old double hit at $a_j=a_h=a$, let $A=\operatorname{sgn}\prod_{d\ne j,h}(a-a_d)$ and $P=\operatorname{sgn}\prod_i T_i(a,0,1)$. No mixed parallel occurs there. On line $j$, the two old-factor signs are both $A\operatorname{sgn}(b_j-b_h)$, and $(-1)^r=P$ as before. Hence the mixed sum on this line is
$$
 (1-P)A\operatorname{sgn}(b_j(b_j-b_h)).
$$
The analogous expression on line $h$ combines with this to give $(1-P)A(1-\operatorname{sgn}(b_j b_h))$. At the old double vertex itself, the auxiliary sweep term was $-A\operatorname{sgn}(b_j b_h)$ and is multiplied by $P$. Consequently the net change in this local count is $(1-P)A$. Back in the original affine chart the double hit's contribution from the intervals of $H$ changes from $A$ to $PA$, canceling this change exactly.

All old and mixed sweep terms with their old chart corrections have now been counted. The only remaining terms are the $C(t)$ new pair terms and the new double hits on $H$ counted by $k-k_L$. Each has absolute value one. This proves the first inequality by the triangle inequality.

### Checking applicability

I tested the [32-line integer input](../experiments/00-flips.py) and the [40-line integer input](../experiments/02-forty.py) by cross products. For homogeneous rows in the source convention $(a,b,c)$ defining $ax+by+c=0$, take $v$ to be the cross product of any two old rows. At each $v_3\ne0$ the signs of $(T_i\cdot v)v_3$ are all nonzero and the sign vector is independent of the old pair. In the 32-line input use the first 16 elements of `forms` followed by the last 16, already using this convention. In the 40-line input use `INNER` and `OUTER`. The numbers of finite old vertices tested were respectively 116 and 184. Likewise the [48-line input](../experiments/05-fortyeight.py) and the 80-line input in the same 40-line script have the separation property, with 271 and 766 finite old vertices respectively.

## Quantifying failures of separation

Choose an arbitrary open $T$ chamber $B$. Count by $\mu$ the pairs $(V,T_i)$ in which $V$ is a finite old vertex and $T_i$ separates $V$ from $B$. Suppose that $B$ meets every old line. This is automatic for $\mu<p-2$, because every old line has at least $p-2$ finite old vertices. Then
$$
 \Delta(L\cup T)\le\Delta(L)+C(t)+k-k_L+2\mu.
$$
Thus when $p=t=q$ one has
$$
 \Delta(L\cup T)\le\lfloor 2q^2/3+q/12+\mu/2\rfloor-1.
$$
This last bound holds for arbitrary $B$, since for $\mu\ge q-2$ the unrestricted ceiling is already at least as strong. In particular, **one offending pair still allows only 171 at 32 and 267 at 40**. A ceiling arrangement must have $\mu\ge2,3,4$ respectively for sizes $32,36,40$ in every balanced partition and for every such chamber.

### Dilation proof

Choose a generic origin inside $B$ as before and dilate all $T$ lines about it by $\lambda\ge1$. In the chart $Y=1$ each new form becomes $\lambda-u_iX-v_iZ$. The original parallel relations and the signs along $H$ stay fixed. The expanding chamber keeps its intersection with every old line and eventually contains all finite old vertices.

Track the signed projective sweep terms **except** those at $TT$ crossings. These terms are defined on each simple configuration by signs of the omitted-factor products, even if a crossing passes through the auxiliary infinity. Indeed the products have even degree, one may evaluate them at homogeneous cross products, and the derivative signs in the auxiliary chart remain fixed. At both endpoints take the auxiliary infinity generic. Between triple events the tracked sum stays constant. An $LLT$ event changes the full signed count by two in absolute value by the triangle flip rule, and no $TT$ term changes there. Exactly $\mu$ such events occur. At an $LTT$ event, the only two affected mixed terms cancel on both sides. On the old line their two new factors have a common zero at the event and are both positive at the same fixed chamber point on the line. Their nonzero derivatives along it have the same sign. Thus each evaluated at the other's nearby zero has the opposite sign to the other evaluation. All remaining factors have unchanged signs nearby and the two mixed derivative coefficients agree.

No fourfold crossing is necessary. Simplicity of both groups implies that a fourfold crossing would equate an old vertex and a dilated new vertex. Avoid the finitely many joining lines when choosing the center. Each moving new vertex traces a ray that meets any given old line at most once. Distinct triple events at the same parameter occur in disjoint disks, so their bounds add. Both endpoint arrangements have the same signed chart corrections at $H$, since all directions and leading signs there are fixed. At large scale the separated calculation identifies the tracked sum, with the old-hit corrections, with the old affine sum. Returning to scale one costs at most $2\mu$, and adding back the $TT$ terms and new double hits gives the asserted result.

## Stronger rigidity at equality in the crossing budget

This part combines reviewer 03's supporting-line count with a direct accounting of faces inside and outside a projective chamber. Suppose $p=t=q\ge6$ is even. Color the union by either product sign, calling the chosen color black. For any point $O$ off all $T$ lines normalize their forms to be positive there. At a $TT$ vertex call its sweep sign favorable if the negative of the remaining product has the black sign. This definition uses even-degree omitted products on homogeneous representatives. Equivalently the two sectors where the incident $T$ forms have equal signs are white.

**Claim.** If every $L$ line cuts the projective $T$ chamber $B$ containing $O$, and all $TT$ vertices are favorable, then the total projective black side excess $D$ is at least $q/2$.

*Supporting lines.* A $T$ line supporting $B$ has a single side there. Start on that side and follow a lifted half-turn of the projective line. Each other $T$ form changes from positive to negative at its one crossing. Thus the remaining $T$ product alternates in sign at successive $TT$ vertices in this list. Since these vertices are favorable, the $L$ product also alternates there. This forces at least one $L$ crossing in each of the $q-2$ gaps off the side, leaving at most two on the side. The $q$ old chords in $B$ have $2q$ endpoints, so all $q$ lines support $B$, with exactly two hits on each side and one in every other gap.

*Interior.* Let $z$ count $LL$ vertices outside the closed chamber. Simplicity excludes any on its boundary. In $B$ the $q$ chords are cut into $q+2(C(q)-z)$ segments, each bounding exactly one black piece. On each boundary side the two ends are white by favorability, so there is one black segment in the middle. Hence the total sides of black pieces inside $B$ are $2q+2(C(q)-z)$.

Orient the old coloring so it agrees with that of the union on $B$. The old black count is at most $q(q-1)/3$ by edge counting. In $B$ each old chamber gives at most two pieces, by intersecting its two opposite cones with one convex section for $B$. If duplicated, both pieces touch the boundary in intervals: the original chamber is connected and both pieces must connect to its exterior there. A boundary point belonging to the old open chamber gives an interval on $\partial B$. Thus at most $q/2$ old black chambers are duplicated, by the $q$ black boundary segments. Subtracting three times the maximal piece count gives
$$
 D_{\rm inside}\ge 2q+2(C(q)-z)-3\big(q(q-1)/3+q/2\big)=q/2-2z .
$$

*Exterior.* With $O$ as affine origin, write the $T$ forms as $1-u_i\cdot x$. Since each supports $B$, a point in the relative interior of its side, taken in the positive homogeneous cone, gives a linear functional on the $u_i$ with unique maximum at the corresponding index. Thus the $u_i$ form the vertices of a strictly convex polygon. Every nonconstant sign vector of the $T$ arrangement has its negative entries in a cyclic interval, up to complement. This follows by cutting the dual polygon by a line. There are $q(q-1)/2$ nonempty proper intervals modulo complement, precisely the number of chambers other than $B$, so all occur. Adjacent chambers differ by one bit. Consequently each outside chamber is a triangle if represented by a singleton, or a quadrilateral otherwise. Indeed one can grow or shrink the interval at either end, with the two singleton shrinkages identical. One can also see directly that a triangle shares one side with $B$, and a quadrilateral none. Thus every outside chamber has exactly four $L$ hits along its sides, by the supporting-line count.

These four hits give two chords. At the two base corners of an outside triangle the incident $T$ signs are opposite within the triangle, so both corners there are black. In a quadrilateral the two corners where one end of the sign interval shrinks and the other grows have opposite incident signs, so are also black. If the two chords cross, at each of those black corners the nearest chord endpoints on the two adjacent sides are connected to the crossing. Hence both corner faces are quadrilaterals. They are distinct, since their open pieces cannot connect inside the chamber across the chords. This charges two defects for every exterior $LL$ crossing, one crossing at most per outside chamber. Adding the interior estimate proves the claim.

### Consequence for near separation

Orient the product to give the affine majority, and write $b$ for the number of unfavorable $TT$ vertices in the auxiliary sweep above. In the dilation proof the signed sum of $TT$ terms at the starting configuration is $C(q)-2b$. Thus the combined upper bound improves to
$$
 \Delta\le\lfloor 2q^2/3+q/12+(\mu-b)/2\rfloor-1 .
$$
When $q=16,18,20$, the affine ceiling forces $D=2$, $D=0$, $D=0$ respectively by [03-projective](03-projective.md). All three violate the claim if $b=0$ and $B$ meets every $L$ line. In particular any arrangement attaining the ceiling at $32,36,40$ must have respectively
$$
 \mu\ge 3,\qquad \mu\ge4,\qquad \mu\ge5
$$
in every balanced partition and every chamber. Larger $\mu$ values at which some old line misses $B$ already satisfy these bounds. No classification is claimed beyond these necessary tests.

## The exposed old edges at the minimum intrusion count

Use the [swap refinement](03-nearseparation.md) for $q=16,18,20$, with respective $d=2,3,4$. The numerical bound with $\mu-b$ above is used only when the chosen affine chamber meets all old lines. Assume the affine ceiling and $\mu=2d$. Then the swap refinement forces $b=d$, and every event improves. In particular each missed finite old vertex $P$ is separated by exactly one $T_i$, since improvements alternate with worsenings at one vertex.

Choose old black so it agrees with final black on the chamber. Write $D_L$ for the old black projective defect, $h_L$ for the old double directions flanked by old white on infinity, $D_{a,L}$ for the old affine defect in the [paper](../paper.tex). All these conventions use this choice even if old black is a minority. In the dilation argument the final unsigned upper estimates become an exact signed count. Each new double direction is black-flanked by the equality conditions on the full arrangement. With $J,J_L$ the two signed projective differences and $D$ the full projective defect, this gives
$$
 J=J_L-2h_L+C(q)+2d,\qquad
 D_L+3h_L=3d-q/2+D.
$$
The second expression is respectively $0,0,2$ at the three sizes. Comparing the two identities for the signed old excess gives
$$
 D_{a,L}=q/2-2k_L+3h_L+D_L=3d+D-2k_L.
$$

Each missed $P$ forces **two** bounded edges on unbounded old black regions. Indeed, in the outward sweep from $T_i$ no two listed swaps can touch a common wire, by the predecessor argument of 03 in the absence of any worsening. Neither old line through $P$ can have a further old vertex on its outward ray. Any such vertex would still be cut off by $T_i$ and would therefore be singly missed by the same line. The old sector facing $T_i$ is white by improvement, so its opposite is an unbounded white wedge. The two adjacent black faces are unbounded along the empty rays and each uses a bounded edge from $P$ along the other line inward, since that line has at least $q-2$ finite old vertices. No such edge can be charged from both ends. Both ends would be the two extreme finite vertices on the same line, with no other vertex between, contrary to $q-2>2$.

Consequently $4d=2\mu\le D_{a,L}=3d+D-2k_L$. This **excludes $\mu=6$ at 36 and $\mu=8$ at 40**, since $D=0$ in both cases. At 32, $\mu=4$ requires $k_L=0$ and the old projective black faces are all triangles. On the old projective infinity the eight black intervals all cut triangles, each yielding an affine wedge and an opposite unbounded piece with one bounded side. Every such bounded side is charged. Hence the four exposed white wedges must occupy every other white interval cyclically. Indeed each uses both adjacent black intervals, and none of the eight can be used twice. These are necessary conditions only.

### Further restrictions at 32 with four intrusions

Maintain $q=16,\mu=4, b=2$ and the ceiling. Write $v$ for the number of adverse $TT$ corners of the central projective chamber $B$. A *pure* face here uses $T$ sides only. Write $Q$ for the number of exterior pure black quadrilaterals and $M$ for the number of exterior black quadrilaterals with alternating $L,T$ sides.

The four singly missed vertices give different charges to the four available white intervals on supporting sides in [03-nearseparation](03-nearseparation.md). Thus both incident lines at each adverse $TT$ vertex support $B$. On each supporting line incident with an adverse crossing the bound $h_i\le 2+2b_i-c_i$ there is saturated. It follows that each gap off the supporting side immediately adjacent to an adverse crossing has zero old hits. Indeed in the alternation proof every one of the $2b_i-c_i$ possible exceptions must save one hit.

Every black sector at an adverse crossing outside $B$ therefore belongs to a pure face. To check the supporting-side endpoint case, the equal-sign sector along the side is the interior of $B$, so the exterior equal-sign sector uses only the two other rays. In all cases the sector has a full edge to another $TT$ crossing on each side. This supplies three $TT$ corners and a polygon of at most four sides with even one $L$ side would have at most two. Conversely each exterior pure black face is an entire $T$ chamber. Its two transition corners between the two sign chains of [02-hull](02-hull.md) have opposite incident signs. All remaining corners are adverse. Thus the number $P_T$ of exterior pure black faces satisfies
$$
 P_T+Q=4-v.
$$

There is no exterior black face entirely on old lines. Indeed the exterior $LL$ vertices are exactly the four misses, since $k_L=0$. Each lies in a chamber with just the corresponding $T_i$ sign reversed. Distinct such sign patterns are projectively different. Within one such chamber these crossings involve disjoint pairs of old lines, precluding a polygon. The interior inequality and exterior identity in 02-hull now give
$$
 D_i\ge v,\qquad 8-v=D_o+3P_T-3M.
$$
Here the only mixed faces with more than one run are exactly the alternating quadrilaterals. Substitution gives $3(M+Q)=4-2v+D_o$. Since $M+Q\le D_o\le 2-v$, equality holds throughout. Thus $D_i=v$, $D_o=M+Q=2-v$, and **neither exterior black quadrilateral type has an $LL$ corner**.

Finally $Q\le1$. Each pure quadrilateral uses both adverse vertices. They cannot be adjacent. The common side would either be a supporting side with old hits, or an off-support gap between two adverse crossings, impossible by saturation since a gap cannot save two hits. Two such quadrilaterals would therefore share the same opposite pair of corners. The two open diagonals would be disjoint complementary arcs on their projective line. Any input line not incident with these corners must meet one open diagonal, an impossibility. This does not rule out all four-intrusion configurations.

Likewise $v\le1$. Each central black corner has an interior polygon containing both adjacent $T$ sides and at least two distinct $L$ sides. Indeed it meets the two nearest old hits on those sides, which belong to different lines since every chord crosses other chords inside $B$. Hence it is a quadrilateral with the opposite corner an $LL$ vertex. The required diagonal on the affine infinity cannot pass through that vertex since $k_L=0$. It must therefore join the two $LT$ hits on the boundary of $B$. The line at infinity cuts this convex projective chamber in at most one chord.

In fact $v=0$ by reviewer 02's observation. An interior black corner as above has a supporting side incident to at least one adverse crossing. Hence $h_i=2+2b_i-c_i\ge3$. On that side, starting from the black corner, the first old hit is on infinity by the diagonal argument. The interval from this first hit to the second is white. By saturation it must be charged by one of the four first swaps, so both bounding lines have a finite crossing with this supporting line. This contradicts the first hit on infinity. Consequently $M+Q=2$ with $Q\le1$ at the four-intrusion minimum, so at least one exterior alternating quadrilateral is necessary.

## One additional intrusion at 40

I claim that reaching 269 at 40 requires $\mu\ge10$, improving the preceding nine. Suppose $q=20$, $D=0$ and $\mu=9$. Use the notation of [03-nearseparation](03-nearseparation.md), with $d=4$. Its inequalities give $g\le1$, $k_*=9-2g$, $4\le k_*-b$, $k_*\le2b+g$. Hence $k_*-b=4$ in both cases. The same signed identities as above give
$$
 D_L=2,\qquad h_L=0,\qquad D_{a,L}=12-2k_L.
$$

If $g=0$, the nine improving vertices give eighteen charges by the exposed-edge argument. If $g=1$ and there is a multiply missed vertex, equality in $k_*\le2b+g$ forces one triple miss with signs improving, worsening, improving, together with six singly missed improvements. All seven vertices are exposed white wedges. This uses the following observation of reviewer 03. For any chosen wall, sweep all the old vertices beyond it, counting a multiply missed vertex just once in that sweep. The approaching old sector at every one is white since the first event there improves and all separating walls cut the same two rays toward the chamber. The adjacent-swap argument of 03 therefore gives no repeated wire within this sweep. Each vertex is extreme on its two outgoing rays, and the fourteen forced charges exceed the available twelve.

It remains to consider eight singly missed improvements and a single singly missed worsening. In the sweep for a wall, all old crossings in its outer half-plane are exactly its singly missed vertices. Every old line meets the central chamber. Thus old lines parallel to the wall are absent from that half-plane, and the other wires have a linear order throughout the sweep except at swaps. Improvement has fixed gap parity in that order, because the old signs alternate along every parallel sweep line and the sign at the first gap is constant.

At all walls except the one with the worsening, no wire can swap twice. At the exceptional wall let the worsening $R$ be at gap $j$ between ranks $j,j+1$. Before $R$ all swaps are at disjoint gaps of parity opposite to $j$, and likewise afterwards. A gap appearing both before and after must be $j-1$ or $j+1$ since otherwise the same pair would cross twice. Thus the only improvements that can have any later swap on their two outward rays are the at most two predecessors at $j-1,j+1$. Every other improvement contributes two charges as above. Twelve available charges force **both** predecessors and also both successors, since each predecessor needs a later swap on each of its two rays. With only the central swap and the two neighboring gaps available, a missing successor would leave at least one predecessor ray empty. Even one empty ray at an improving vertex forces a bounded side of an unbounded black region along its other line inward. That line contains retained old vertices toward the chamber, and the charged edges from different vertices cannot coincide. In fact two endpoints charging the same edge would point inward toward one another along the same line, with retained old vertices between.

The five swaps thus use four fixed wires. In the old projective arrangement consider the two black faces at $R$, in the approaching and departing sectors. The two incoming edges reach the two predecessors, and the two outgoing edges reach the two successors. At the other ends of those edges the faces turn onto the other two wires, one on each. Each face therefore has at least four sides. As $D_L=2$ both are quadrilaterals on precisely these four lines, with the same opposite vertex to $R$. Their disjoint open diagonals again exhaust the projective line through the opposite vertices except at the endpoints, impossible in the presence of a fifth line. This completes the exclusion.

## An affine obstruction to infinity crossing the chamber

Use the hypotheses and notation of [01-size](01-size.md), now with $p\ge5$, $t\ge3$, $n=p+t$ even, at equality in the unrestricted affine bound. If $H$ meets the open projective chamber $B$, then **$p$ is odd and $p-m\le4$**, where $m$ counts mixed parallel pairs. In either case if $p$ is odd then all old vertices lie inside $B$ projectively, so [02-hull](02-hull.md) applies with no old parallel pairs.

Write $D$ for the final black defect and $F=D_a(L)+2\ell$ as in 01-size, where $\ell$ counts old doubles. Thus $D\ge F$, with $F\ge p/2$ for even $p$ and $F\ge3\ell$ for odd $p$. By [03-projective](03-projective.md) all doubles have black flanks. There is at most one black interval between two single hits. If $D\ge3$, then every nontriangular black face is a quadrilateral cut diagonally by $H$.

Assume $H$ meets $B$. Any $TT$ double has similarly oriented affine normals, since the two forms admit simultaneous strictly positive values on $H$. We first show $\ell=0$.

* If $D\le2$ the lower bounds on $F$ suffice. Even $p\ge6$ is impossible.
* Otherwise suppose an $LL$ double lies outside $B$. Each incident black face there has adjacent mixed corners, since along the two old lines all finite old crossings lie inside $B$. The empty rays from these mixed corners point to opposite affine ends because $H$ enters the black sector. No one new line can provide both ends, since every new form is positive at all finite old vertices and cuts off empty rays on two parallel lines only in the same direction. Thus the face is a quadrilateral. Its opposite corner is a $TT$ double on $H$. The two new lines have oppositely oriented normals by the same ray argument, impossible.
* Consequently all $\ell$ doubles are inside $B$ in this latter case. The interior estimate of 01-size gives $D_i\ge F\ge2\ell$. Every interior black quadrilateral consumes a diagonal on the open chord $H\cap B$. It can only use the chord ends and the $\ell$ interior doubles as endpoints, so $D_i\le\ell+1$. Hence $\ell\le1$ and $D_i\le2$, again excluding even $p\ge6$ and forcing $\ell=0$ for odd $p$.

Now no single old hit on $H$ can border a black interval ending in a $TT$ double in a triangle. For a triangle its opposite old side runs through infinity, so the two new parallels meet this old line at its opposite extreme finite crossings. Both new forms are positive between these extremes at the finite old crossings, forcing opposite normals. An old single bordering a black interval ending at a mixed double, if the face is triangular, uses an interior triangle since the other corner is an $LL$ crossing. This consumes a chord endpoint of $H\cap B$, giving at most two such old singles in all. Every remaining old single uses either a black interval between two singles, or an exceptional nondiagonal black nontriangle. These alternatives together account for at most two old singles since the sum of the single-single count and defect unused by diagonals is at most one by 03-projective. Since the number of old singles is $p-m$ for $m$ mixed pairs, this gives $p-m\le 2+2\eta$, where $\eta=1$ if $n/2$ is odd and $D\le2$ and $\eta=0$ otherwise.

If instead $H$ misses the interior and $p$ is odd, the only case requiring attention is $D\ge3$. As all defects are then diagonals, $D_i=0$ while $D_i\ge F-2\ell\ge\ell$. Thus $\ell=0$ as stated.

### A size consequence

When $H$ misses the interior, the exterior gap argument of 01-size gives $f\ge p-\eta$ for the number of supporting sides. Indeed an exterior black face abutting an entire interval between two consecutive old ends on one side is nontriangular. It cannot be a quadrilateral cut diagonally by $H$. Its cyclic sides would start $L,T,L$ and the fourth must be $T$ since three consecutive old sides would place two adjacent old vertices on $H$. Now either diagonal places an endpoint on this supporting side at a mixed crossing. There $H$ is transverse to the side and would enter $B$. Thus only exceptional defect units can pay for these intervals. Replacing $f$ in the supporting count of 01-size yields, for $s=t-p\ge2$,
$$
 s(p-2s+2)\le4(D-F)+(s-2)\eta .
$$

For example, if $p\ge13$ and $p\ge 2s$ with $s\ge2$, $H$ must miss $B$. Indeed if it met $B$, the diagonal count gives $2k=n/2+D-\eta$ and
$$
 p\le k+2+2\eta = (2p+s)/4+D/2+2+3\eta/2\le5p/8+9/2 ,
$$
since $D+3\eta\le5$. This would give $p\le12$. In the resulting inequality with $f\ge p-\eta$, taking $D\le5$ shows that $s\le10$ if $p\ge2s$ (when $\eta=1$ already $s\le6$). Thus $p\le 2s-2+20/s\le20$ by convexity on $[2,10]$ for $\eta=0$, and $p\le 2s-1+6/s\le12$ on $[2,6]$ for $\eta=1$. In particular for $p\ge21$ the case $s\ge2$ requires $p<2s$.
