# [1983-4](../../../catalog/1983/1983-4.json) · Incoming and outgoing rays on the same old face

Candidate sharpening of [05-uniform](05-uniform.md) (effee607197f), using its notation throughout. Under affine ceiling equality for $2q$ lines with even $q\ge108$, every balanced split and every affine chamber of the new lines satisfy
$$
                  6\mu\ge3q-220D .
$$
This is a necessary condition, without an unconditional improvement of the main ceiling.

Assume failure. The reductions in 05-uniform still apply since $7q/12-9\ge q/2$ and the opposite pair lower bound still exceeds six. In particular each old line has retained finite crossings, and each separator of a missed vertex decreases strictly outwards along either incident wire. Recall $D_L\le 3\delta$, $a=\delta+q/6-D/3$ and four counts in 05-uniform.

* $J$ counts black misses assigned two outgoing neighbors. Each such white neighbor is either a noninitial singleton or a terminal triple.
* $E$ counts oriented finite old edges from a white miss to another outward along the wire.
* $C$ counts surviving local constructions on clean white triples.
* $W=R+\beta+\gamma$ counts all black misses, of which $R$ have exactly one separator.

Mark also the incoming sector of each black miss whose two inward rays have white misses as their first old crossings, reached along finite edges with those white misses pointing outwards toward the mark. Write $I$ for this count. Include both arrivals even when one white miss sends its other ray to a different black miss. The free-ray proof of 05-uniform now gives
$$
          2Z\le 3a+D-2k+W+I+E. \tag{1}
$$
Indeed at most $W+I$ rays end at black misses. Each such arrival is along an inward ray at the black endpoint by the presence of the chamber on the old line. This bound makes no assignment of a preferred successor.

## Joint bound

We claim
$$
                 E+I+J+C\le D_L+R. \tag{2}
$$
In one old black polygon let $m$ now count both kinds of marks. Each mark has two incident finite edges to white misses in the polygon, so marks are nonadjacent. The edges counted by $E$ are disjoint from these edges. When a construction counted by $C$ uses the polygon, the proof in 05-uniform still gives $c+1+e+2m\le j-2$ for its $j$ sides. Indeed every edge counted at an incoming mark also has both endpoints missed. Hence assume $c=0$.

With no marks the proof there is unchanged. For $m\ge3$ the $2m$ edges at marks suffice. For one mark, or two marks of the same kind, use the same chain argument. At a white neighbor of an incoming mark the ray toward the mark points outward, so the other ray points inward. At a white neighbor of an outgoing mark these roles are exchanged. Thus the chain between equal types of marks cannot be completely oriented, including the case when there is just one common neighbor, since a white miss uses opposite senses on its two incident rays in an old black face. With one mark and exactly one break on the complementary chain, the two endpoints of the broken edge would both be white misses, so it would cross infinity. All other edges would be finite, contradicting the boundary signs of the affine chart in a convex lift. These cases give $e+m\le j-3$.

Only one incoming and one outgoing mark on the same polygon can give a loss. If $e+m>j-3$ then all edges except the four at marks are oriented. Each neighbor of the outgoing mark uses its inward ray toward the mark and has a **finite** edge on the other ray, either an oriented edge or an edge directly to the incoming mark. Therefore neither assigned successor is a terminal triple. Both are noninitial white singletons. Their predecessor is singly missed by the singleton sweep, so this outgoing mark is counted by $R$. It belongs to only one polygon in its outgoing sector. As the loss is at most one per such polygon, this proves (2).

## Arithmetic

Keep $T_0\ge0$ and $A\ge0$ from 05-uniform and put $L=L_0-W$. Explicitly,
$$
\begin{aligned}
 T_0&=Z+W+k-3b-3(Q-w)/2+15D,\\
 A&=5w/2+U+W-Q+3\delta-\alpha+30D,\\
 L&=3a+D-2k+W+3\delta-2Z.
\end{aligned}
$$
The surviving construction estimate gives $A\ge3\delta-J-C$. By (1), $L\ge3\delta-I-E$. Thus (2) implies $A+L-3\delta+R\ge0$. Substituting
$b=a+w+R-Q-\alpha+\gamma$, $Z=a+b+R+\gamma+u$ and
$\mu=a+b+2(R+\alpha+\beta+\gamma+u)+U$ gives the identity
$$
\begin{aligned}
6\mu={}&3q-220D +2A+2T_0+4(A+L-3\delta+R)\\
 &+9(2R-Q)+2R+6k+24\gamma+18u.
\end{aligned}
$$
This contradicts failure since $Q\le2R$.

## Stability at the half bound

Here additionally use [05-half](05-half.md) (83b03003) and [03-half](03-half.md). For even $q>108$ write
$$
                H=\mu-q/2+51D .
$$
I get the following necessary estimates at affine ceiling equality whenever $\mu<7q/12-3D/2-9$:
$$
 0\le w\le H,\quad E+I\le H,\quad U\le4H,\quad W\le14H,\quad
                  -13H\le q-10\alpha\le149H .
$$
Moreover at most $18H$ of the odd multiple white misses fail to be clean triples.

Indeed the preliminary reductions used above still apply, including the opposite pair bound since $\mu<7q/12-3D/2-9$. Replace $A$ by $A'=A-w+4D$. The improved incidence count in 05-half gives $A'\ge3\delta-J-C\ge E$, so $A'+L-3\delta+R\ge0$. Hence
$$
 H= (2A'+2T_0+4(A'+L-3\delta+R)+9(2R-Q)+2R+6k+24\gamma+18u)/6
           +w+31D/3.
$$
In particular $D\le3H/31$. The separate identity of 05-half gives
$$
 H=A'+T_0+D-k+2R-Q/2+u+2\gamma
 \ge A'+T_0+R+u+2\gamma.
$$
By (2), $I+E\le A'+R\le H$.

The original clean count excluded up to $U$ odd high white vertices and nonterminal triples together. In fact $U/2+I$ suffices. Each odd white vertex deeper than three and each black vertex at depth at least three costs at least one unit in $U/2$. Each nonterminal white triple charges a black vertex at depth at least three by the first-subsequent-swap rule. Two charges there require an incoming mark as counted by $I$. Thus in the estimate for $C$ in 05-half replace $U$ by $U/2+I$ while keeping the same outgoing assignments. This gives $A'\ge3\delta-J-C+U/2-I$, hence $U\le2(A'+I)\le4H$.

Alternatively, keep $U$ but count the assignments from terminal triples directly. Each predecessor is a black miss with a nonempty subset of the three separators, by linearity along the shared old wire toward a retained vertex. Depth-one predecessors give at most $2R-Q$ assignments, depth-three ones at most $2\gamma$. The number from depth two is at most $\lambda\le2R+8w+18D$ by 03-half. Denote their combined upper bound by $M=2R-Q+\lambda+2\gamma$. Consequently
$$
  C\ge\alpha-U-M-3w/2-34D,\qquad
  W\le A'+Q+M\le A'+4R+2\gamma+8w+18D\le14H,
$$
using $C\le3\delta$. Also $U+M\le18H$ counts all failures of cleanness.

Finally expand $T_0$ and $A'$ to obtain
$$
\begin{aligned}
 a-2\alpha&=-w/2-R+Q/2-\gamma+u+W+k+15D-T_0\in[-1.5H,17H],\\
 \alpha-3\delta&=1.5w+U+W-Q+34D-A'\in[-2H,23H].
\end{aligned}
$$
Use $q-10\alpha=6(a-2\alpha)+2(\alpha-3\delta)+2D$ for the claimed bounds.

In particular if $D=0$ and $\mu=q/2$, then $q=10\alpha$, $a=2\alpha$, $b=\alpha$, $D_L=3\delta=\alpha$, and the only misses are $\alpha$ clean triples and $2\alpha$ initial terminal white singletons. For $D_L$ use $C\ge\alpha$ and $C\le D_L$. Terminality of singletons follows from $W=E=0$. The hypotheses for this deduction hold for $q>108$ since $q/2<7q/12-9$.

In this equality case the cluster pairing argument of [02-thirtysix](02-thirtysix.md) applies without change of local geometry. Indeed all $q$ old directions are single and need new doubles as neighbors along black intervals, forcing all new directions paired. The pairs are opposite by $w=0$. The active supports exhaust their slots and have $2+2b_i$ old hits each, leaving exactly $2b$ unused lines. Both equal-sign sectors at each adverse crossing are pure triangles and there are no pure old exterior triangles by the exterior identity. Each unused line has one empty gap and two internal intervals in its nonempty gaps by the equality counts of 02-uniform. Thus each receives one singleton exit and one interval at a triple, since no unused line can take two singleton exits, and active lines have no spare off-side intervals. These two chambers cannot be adjacent, so the intervals are in separate double gaps. In particular there is no unused support, since the crossing signs on such a support would be constant along the lifted half-turn from the supporting side, forcing one triple gap instead. The argument pairing the two unused bases across an adverse apex in the section on two white triples needs only these facts, independently of the total number of triples. I do not rule out this arrangement of clusters.

## Extending the zero-defect conclusion to all even $q\ge20$

I claim that when $D=0$, **$\mu\ge q/2$ for every even $q\ge20$**, with the same equality conditions as above. These include the cyclic pattern derived in [03-half](03-half.md). Here is a replacement for the only large-size reduction, producing the needed opposite pairs. This does not extend the quantitative stability interval to small $q$.

Let $m=q/2\ge10$ and suppose $\mu\le m$. Every old line still has a retained finite vertex. Use the unrestricted bound of [02-level](02-level.md) before invoking any large-size estimate, with $r$ opposite new pairs, $e$ similarly oriented new pairs and $k$ old pairs at infinity. Write $d=r+e$ and $F=\sum_P(h(P)-3)_+$ over finite old vertices. We have
$$
                         k+2e+F\le m/6.
$$
A single old hit on infinity cannot face an old double across a black interval. Such a triangle has two finite old vertices joined by an old edge through infinity. No new line meets this edge. Consequently the two vertices in the affine chart have **opposite** new sign vectors, requiring a sum of depths $q>\mu$.

There are $m-k+d$ old singles. At most $2d$ face new doubles. The remaining $X$ face mixed doubles and are called marks as in 02-level. If $X>0$, take an interior point of each marked interval on the lift to the circle at infinity which agrees in new signs with its associated finite old vertex $P$. Recall that all these $P$ are distinct. The new line at the mixed endpoint of the interval is positive at $P$, since it is parallel to the old line through that endpoint and $P$, which has a retained vertex. Call this new line the label of the mark.

We have
$$
 X\ge m-k-d\ge 5m/6-r,\qquad
                  \mu\ge rX+\lfloor (X-1)^2/4\rfloor .             \tag{3}
$$
To see the second bound, any two lifted marks differ in at most $m$ signs by the depth sum bound. On a half-turn or shorter arc each form flips at most once, so the shorter arc between any two contains at most $m$ zeros counted with multiplicities. Take the first mark as reference and place all the others on either side by these shorter arcs. The interval of this ordering between its two extreme marks contains at most $2m$ zeros. Either this interval or its complement is a shorter arc between the extremes with at most $m$ zeros, and the complement contains at least $4m-2m=2m$. Thus the interval itself contains at most $m$. Extend the interval to include all the assigned endpoints. This adds at most two zeros, so the whole interval still contains fewer than $2m$ zeros and cannot include two zeros of any one form.

Each label now occurs once at most. Two marks would have to use the two sides of the same zero, where the label cannot be positive on both sides. At mark $i$ in this order its label flips immediately before or immediately after the mark. There is no intervening mark on that open interval. It is negative at all preceding marks or all following marks, giving at least $\min(i-1,X-i)$ negatives. Summing over distinct labels gives the floor in (3). The $r$ opposite pairs contribute separately at every mark.

At a mark $r\le h(P)\le 3+m/6$. Set $z=5m/6-r$, so $X\ge z\ge 2m/3-3>1$. The lower bound (3) is at least
$$
                         rz+z^2/4-z/2 .
$$
This is concave in $r$. At zero it is $25m^2/144-5m/12>m$, and at $r=3+m/6$ even $rz=m^2/9+3m/2-9>m$. Thus there are no marks.

It follows that $r\ge m-k-e\ge5m/6>6$, and every old single faces a new double. These are the two large-size inputs used in the reductions of 02-uniform, 03-uniform, 05-uniform and 05-half. In particular every new chamber of depth at most three avoids infinity even in its closure, and the charge arguments on finite old wires still have a retained crossing there. The same nonnegative identity for $H$ in the stability section gives $H=\mu-m\ge0$. The estimates following that identity at $H=0$ give the claimed equality conditions and hence the five-position argument of 03-half applies.

## A unique direction partition

For $D=0,q=2m,m\ge10$, suppose $\mu<q-2$. I claim at most one mixed pair, with $\mu\ge q-5$ if one exists. Thus below $q-5$ the new lines are exactly those in parallel pairs.

First $k=0$ by the old-apex argument of [03-uniform](03-uniform.md). Write $x=m-r-e$. At least $x$ marks occur by counting $q-x$ old singles against $2(m-x)$ slots on new doubles. Use the lifts of (3). A shorter arc between two marks contains at most their depth sum in zeros. All the lifts lie in some open semicircle. Otherwise three surround the center by planar convex hulls, and their three shorter arcs count $2q$ zeros, exceeding twice the depth sum. Antipodal marks are impossible by the same bound. Thus the span contains at most $\mu\le q-3$ zeros by comparing its ends.

Extend the ends by one zero each as in (3). Mixed labels are still distinct, giving exactly $x$ marks. Every new double has both places taken by old singles, so $w\ge2e$ by 02-level. Each mixed label is paired with a further new label at the single hit on the opposite black interval at this mixed double. These are distinct. Each assigned zero is the first or second in one direction from its mark and both occur before any next mark on that side. If a zero is outside the span no copy enters the span, since extending one end by two zeros still gives at most $q-1$. Thus for each label the signs at preceding marks and succeeding marks are opposite. Both contribute at least $\min(i-1,x-i)$ negatives each.

By 02-level, with $z=2\lfloor(x-1)^2/4\rfloor$,
$$
 \mu\ge \max\{5m/6+4e,\ 2\lceil m/3\rceil+2e+(r-2)x+z,\ rx+z\}.
$$
For $x\ge2$ this exceeds $2m-3$. For $m\ge20$ use $e\le 7m/24-3/4$ and $r=m-x-e$. On $2\le x\le17m/24+3/4$ insert the upper bound on $e$ into the second bound, using $z\ge x^2/2-x$. The resulting expression is concave. At $x=2$ it gives at least $8m/3-8$, and at the other end even $x^2/2-x$ alone exceeds $2m-3$. The latter estimate covers all larger $x$ too. Here are the small cases.

    for m in range(10,20):
        for x in range(2,m+1):
            for e in range(m-x+1):
                r,z=m-x-e,2*((x-1)**2//4)
                assert max(5*m+24*e,6*(2*((m+2)//3)+2*e+(r-2)*x+z),
                           6*(r*x+z))>6*(2*m-3)

Now suppose $x=1$. Its marked vertex $P$ has depth $h\ge r=m-1-e$. Since $F\ge h-3$,
$$
 2m-3\ge\mu\ge5m/6+4e+h-3\ge11m/6+3e-4.
$$
Thus $e\le m/18+1/3$ and $r>6$. All local counting arguments in the stability section still apply. Indeed the only geometric role of removing marks there was ensuring these low chambers miss infinity and that $k\le D$. Both hold. Both outward rays of $P$ are free to infinity by the marked triangle and retained crossings inward. Its outgoing sector is black in the full coloring.

In the 05-half estimate for $C$, save $h-4$ from the losses $U+W$. If $h$ is odd, $P$ is white in the incoming classification. It costs $h-3$ units in $U$ but only one exclusion of a high white vertex. If $h$ is even, $P$ is black. It costs $h-2$ units in $U$ but receives at most two nonterminal triple charges there. It is also counted in $W$ yet cannot be a predecessor of any white singleton or terminal white triple because both outward rays are free. Thus we save at least $h-4+1$ in this case too. This gives
$$
 A'\ge 3\delta-J-C+h-4.
$$
Hence both $A'$ and $A'+L-3\delta+R$ are at least $h-4$ by the joint bound. The first identity for $H$ yields
$$
 \mu\ge m+w+h-4\ge 2m+e-5 ,
$$
proving the claim.

## Two diagonal quadrilaterals

Under the same affine ceiling hypothesis suppose $D=2$, $q=2m$ with $m\ge11$. Thus $m\equiv2\bmod3$. I obtain
$$
       \mu\ge m-2,\qquad
       \mu\ge 2m-10\quad\text{if there is a mixed direction}.
$$
Below the second threshold one old pair and all $m$ new pairs are parallel within their respective pairs. These are necessary conditions only.

### Forcing opposite pairs

Assume $\mu<2m-10$. Write $x$ for mixed doubles, so $k+r+e+x=m+1$. As in 03-uniform each old double needs both its black intervals to be quadrilateral diagonals. Thus $k\le1$, since two old doubles would need each other on both sides. Counting old singles gives $X\ge2m-2k-x-2(r+e)=x-2$. The semicircle argument above still gives $X\le x$ and
$$
                 \mu\ge rX+\lfloor(X-1)^2/4\rfloor.
$$
From 02-level,
$$
  \mu\ge 5m/6-8/3+k+2w+F,\qquad
  w\ge\max(e,2e-1).
$$
Indeed at most $2-x+X\le2$ places on new doubles do not face old singles, since none of the latter can face an old double. Thus at most one similarly oriented pair can escape the second waste in 02-level.

These bounds force $r>6$. For $m\ge32$, use $X\le1+2\sqrt{2m-11}$ and $e\le7m/24-19/12$, obtaining
$$
 r\ge m-X-2-e\ge 17m/24-17/12-2\sqrt{2m-11}>6
$$
by monotonicity. For smaller $m$ here is the complete integer check, using $F\ge(r-3)X+\lfloor(X-1)^2/4\rfloor$.

    for m in range(11,32,3):
        for k in range(2):
            for r in range(7):
                for e in range(m+2-k-r):
                    x=m+1-k-r-e
                    for X in range(max(0,x-2),x+1):
                        z=(X-1)**2//4
                        w=max(e,2*e-1)
                        assert max(6*(r*X+z),5*m-16+6*(k+2*w+
                            max(0,(r-3)*X+z)))>6*(2*m-11)

There cannot be two or more marks. Indeed $F\ge2(r-3)+4(X-2)$ for $X\ge2$. Substituting $r=m+1-k-x-e$ and $x\le X+2$ gives $\mu\ge17m/6-56/3-k+2X>2m-11$.

### High quadrilaterals and the ledger

Every chamber of at most three negatives misses infinity even in its closure. All quadrilaterals are cut by infinity and thus outside the distinguished chamber, with $v=0$. In fact each lies in the closure of a projective new chamber having at least $r$ negatives in either lift, by the interior of its diagonal. Hence $P_L\ge Q$ and in 05-half all quadrilateral losses disappear. To specify this use of locality, the inward sector at a clean triple and the neighboring interval across its wall use depths three and two. An adverse endpoint sector charged on the wall uses just two nonincident negatives and the positive sides of both forms. The adjacent minima and their pure bases or singleton intervals use at most two negatives. The first off-side interval between old hits and the supporting white slot in 03-uniform likewise use only chambers of depth at most two. None of these tests can encounter a quadrilateral. In particular
$$
 \widetilde A=3w/2+U+W-Q+3\delta-\alpha\ge3\delta-J-C.
$$

Write $M$ for the number of alternating quadrilaterals as in 02-hull. Let $j$ count quadrilaterals other than alternating ones and ones having just one new-new corner. Then
$$
 P_T\ge2b-w-j.
$$
Indeed in counting equal-sign adverse sectors a mixed triangle or a quadrilateral with just one new-new corner consumes two nonempty off-side flanks if that corner is adverse. A mixed quadrilateral with two such corners consumes at least one flank per adverse sector, costing at most one extra unit in total. An all-new quadrilateral has exactly two equal-sign corners by the two chains of 02-hull and contributes one pure face, again costing one. Other cases cannot increase this loss. The flanks used here are disjoint by black incidence and number at most $2w$ as in 03-uniform.

The unconditional exterior identity $2z=2+3P_L+3P_T-3M$ of 02-hull with $z\le Z+W+k$ gives
$$
 \widetilde T=Z+W+k-3b-3(Q-w)/2-1+3(j+M)/2\ge0.
$$
The first arithmetic identity above, with $A=\widetilde A+w+60$ and $T_0=\widetilde T+31-3(j+M)/2$, gives
$$
\begin{aligned}
 6\mu={}&6(m-3+k+w)-3(j+M)+2\widetilde A+2\widetilde T\\
 &+4(\widetilde A+L-3\delta+R)+9(2R-Q)+2R+24\gamma+18u.
\end{aligned}
$$
All terms on the right after the first two are nonnegative.

### Direction conclusion

Suppose $x>0$. If $X=1$, its marked finite vertex $P$ has two free outward rays and full black outward sector as before. If $X=0$ we have $x\le2$. Here $k=0$ is impossible by 02-level since it would force $x=2$ with both mixed doubles facing each other on both sides. So $k=1$. At least one diagonal from the old double ends at a mixed double since only $2-x$ new double places remain. The quadrilateral has a finite old vertex $P$ between the old side at the mixed end and one of the two old sides at the old double. Both edges at $P$ end at infinity without interruption, hence both are outward by retention. The outward sector is black and $h(P)\ge r$ by the diagonal.

In either case the saving in the last paragraph of the preceding section applies to $\widetilde A$: both $\widetilde A$ and $\widetilde A+L-3\delta+R$ are at least $h(P)-4$. Since $x\le3$ and $j+M\le2$, we get
$$
 \mu\ge m-4+k+w+r-4
     =2m-7-x+w-e\ge 2m-10,
$$
a contradiction.

Thus $x=0$, forcing $k=1$ and $r+e=m$. Both quadrilaterals have opposite old-old and new-new corners, so $j=M=0$. The same identity gives $\mu\ge m-2$ as claimed.

### Equality restriction with two quadrilaterals

In fact $\mu\ge m-1$ unless $m\equiv2\bmod30$. Suppose $\mu=m-2$, which is below $2m-10$. In the last identity the nonnegative remainders vanish, so
$$
 \widetilde A=\widetilde T=w=R=Q=\gamma=u=0.
$$
The joint estimate gives $E+I=0$. As in the stability section, the alternative $U/2+I$ clean count forces $U=0$.

The edge estimate of 03-half gives $\lambda=0$ here without its quadrilateral losses. Indeed the only two quadrilaterals each have one new-new corner, so no edge of either joins new-new crossings. Thus no empty gap on an unused line can border a quadrilateral. By 02-uniform the $2b$ unused lines are regular, since each has at least one empty gap and each such gap uses a different pure triangle among at most $2b$. All $2b$ initial singletons require an outward triangle on a new side by $R=0$ and the high depth of both quadrilaterals. Active lines have no off-side interval. No regular unused line takes two singleton exits by $v=0$. So all unused lines receive one, and none can carry the pair of depth-two intervals required by an edge counted by $\lambda$. This also covers $b=0$.

Consequently the predecessor bound $2R-Q+\lambda+2\gamma$ vanishes, so $C\ge\alpha$. From $C\le D_L\le3\delta$ and $\widetilde A=0$ we get $W=0$ and $D_L=3\delta=\alpha$. Now $\widetilde T=0$ gives $b=\alpha$ since $k=1$ and $Z=2b+\alpha$. Thus $a=2\alpha$ and $m=5\alpha+2$.

Finally $D_L+3h_L=3\delta$ in 04-separated gives $h_L=0$, so the old double is black-flanked already in the old coloring. All new pairs have opposite normals by $e\le w=0$. The product of their signs on infinity off the crossings is $(-1)^m$. Since the old double stays black-flanked in the full coloring, $m$ is even. Together with $m\equiv2\bmod3$ this gives $6\mid\alpha$, proving the restriction.

### Odd half-size

If $m$ is odd then $\mu\ge m$. Indeed assume $\mu\le m-1$. As before $x=0,k=1,j=M=0$. Put $K=\mu-m+2$ and $G=\widetilde A+L-3\delta+R$. In the preceding identity for $6\mu$ we may subtract twice the identity
$$
 K=\widetilde A+\widetilde T+2R-Q/2+u+2\gamma
$$
from 05-half. This yields
$$
 4K=6w+4G+8(2R-Q)+20\gamma+16u.
$$
In particular $w=0$, so all pairs are opposite. Also $3h_L=3\delta-D_L\le\widetilde A\le K\le1$ by the old defect estimate and $J+C\le D_L$. Thus $h_L=0$, contradicting odd $m$ by the sign comparison above.

### A stronger mixed bound for two quadrilaterals

Still with $D=2$ and $m\ge11$, I claim $x>0$ implies **$\mu\ge2m-8$**. Suppose instead $\mu\le2m-9$. The argument through the ledger above works with the following numerical adjustment. To see $r>6$, for $m\ge35$ replace $19/12$ by $13/12$ in the upper bound on $e$, and use
$$
 r\ge 17m/24-23/12-2\sqrt{2m-9}>6.
$$
For smaller cases use the same loop with the following three substitutions.

    for m in range(11,35,3):
        # same k,r,e,x,X,z
        # use the exact spare slot count
        w=max(e,2*e-(2-x+X)//2)
        # replace the last assertion by
        if max(6*(r*X+z),5*m-16+6*(k+2*w+
                max(0,(r-3)*X+z)))<=6*(2*m-9):
            assert (m,k,r,e,x,X)==(11,1,0,1,10,8)

In this exception both diagonals join the old double to mixed doubles by the lack of spare new-double slots. Either provides an extra mark, using the finite old vertex and its two outward edges as in the direction conclusion. Its label at the mixed endpoint is positive at the vertex by retention. The lifted arc proof still works for these nine marks, since the quadrilateral diagonal has constant new signs inside and its assigned endpoint is the next zero on that side. The vertex cannot already appear, since its outward sector is unique. Thus $\mu\ge\lfloor8^2/4\rfloor>13$.

The bound excluding $X\ge2$ still exceeds $2m-9$. With $X\le1$, $x\le3$, the direction argument and the ledger give
$$
 \mu\ge 2m-6-x+w-e-(j+M)/2.
$$
If $k=1$, note that $j$ could count an old-double to mixed-double diagonal, which has **no** new-new corner. Such a quadrilateral costs nothing in the proof of $P_T\ge2b-w-j$, so omit it from $j$. Thus $k=1$ gives $j=M=0$ and only $x=3$ could be problematic. But then $X=1$ and both diagonals join to mixed doubles. There is an extra mark as above, contradicting the two-mark bound. More generally a quadrilateral between mixed doubles with a finite old corner supplies the same extra mark by either endpoint.

With $k=0$ we have $X=1$, $x=2$ or $3$. Hence $w\ge2e$ by the exact spare slot count. For $x=2$, failure requires $j+M=2$ and $w=e=0$. One diagonal uses the only spare new-double slot and ends at a mixed double. Its quadrilateral has two new-new corners. Neither can be adverse as each would consume a nonempty off-side flank. Hence this quadrilateral can be dropped from $j$, a contradiction.

Take $x=3$. There are no spare new-double slots, so both quadrilaterals have mixed ends and, by the extra mark argument, are alternating. They form a chain along infinity, since they use four ends among three positions, and the same two positions cannot be consecutive in both directions. One end of the chain adjoins the marked triangle. Let $P$ be its marked vertex, $h=h(P)$ and $S=h-4$. Put
$$
 K=\mu-m+4,\qquad G=\widetilde A+L-3\delta+R.
$$
Both $G$ and $\widetilde A$ are at least $S$. The two identities used for odd half-size remain valid for this $K$, since $k=0$, $M=2$, $j=0$. Thus $K\ge S+3w/2$, while $S\ge m-6-e$ and $K\le m-5$. Since $w\ge2e$, this forces $e=w=0$. We have $K-S\le1$, hence $Q=2R$ and $R\le1$. If $R=1$ then $\widetilde A=S$, giving $J+C=3\delta=D_L$.

Here again no quadrilateral edge joins two new-new corners, so every unused new line is regular. The first two mixed doubles in the chain, going from the marked triangle, each have their new line carrying three successive old hits in one gap. Indeed on that line the old hit at infinity is flanked by the other old hit of each adjacent black face. These faces are the marked triangle and first alternating quadrilateral at the first double, and the two alternating quadrilaterals at the second. These are off-side gaps at high depth, so the two lines must be unused by saturation. Neither can receive a singleton exit since both available intervals are in this high gap. Thus at least two initial singletons have pure old outward triangles by the interval argument of 03-half. Both must charge the sole singly missed black vertex. This gives an incoming mark there.

Finally $J+C=D_L$ leaves no room for this mark in the joint bound (2), applied with just this one incoming mark. The sole possible loss requires the outgoing mark of the same singly missed black vertex in the same polygon as its incoming mark. The two opposite sectors belong to different faces. This contradiction proves the stronger mixed bound.

### Removing the cost of similarly oriented pairs

Keep $x=0$, $k=1$, $r>6$ as above, with $K=\mu-m+2$ and $G=\widetilde A+L-3\delta+R$. We get
$$
                 K\ge3h_L+6e.
$$
Indeed each new pair diagonally opposite the old double is oppositely oriented. In a lift of that quadrilateral the two edges ending at the old double approach opposite affine ends of the parallel old lines, since infinity crosses the sector at their vertex. At the two mixed corners each new form cuts the corresponding old line before its retained crossing, so must be negative toward the indicated end. The two parallel new forms therefore have opposite normals.

Thus each similarly oriented pair meets old singles across both black intervals on infinity. The two black triangles there use all four nonempty flanks at this adverse vertex, off the supporting sides, at high depth. Each of the two labels wastes at least one unit of its own capacity by the argument of 02-level. In particular $w\ge2e$. In the 05-half estimate discard these $4e$ flanks from the $2w$ available, since every flank payment there has low depth. Also discard the $2e$ incidences with these apices from the bound $w$ for incidences available on labels with no initial singleton. Indeed such a label uses its entire $b_i$ as waste, from which the incidence at infinity is excluded, while a label with initial singletons contributes nothing to that count and still wastes at least one unit if in such a pair. Thus the loss $3w/2$ in the clean construction can be replaced by $3(w-2e)/2$. Consequently
$$
 \widetilde A\ge3\delta-J-C+3e,\qquad G\ge3h_L+3e
$$
by (2) and $3\delta-D_L=3h_L$. The identity for $4K$ proves the estimate.

For odd $m$ it follows that $\mu\ge m+1$, with equality only if $m\equiv29\bmod30$. Indeed assume $\mu\le m+1$, so the mixed bound $2m-8$ excludes mixed directions. Then $e=0$, forcing $h_L=1$ by the old double's color. Thus $K=3$, with $w=0$, $Q=2R$ and $\gamma=u=0$. Since $\widetilde A\ge3$, the identity for $K$ gives $\widetilde A=3$ and $\widetilde T=R=0$. The equality argument above applies with $\widetilde A-3$ and $D_L=3\delta-3$ in place of $\widetilde A$ and $3\delta$ in the clean and joint counts. Specifically $J+C\ge D_L$ forces $E+I=0$, the $U/2+I$ bound forces $U=0$, and $\lambda=0$ by regular unused lines. Hence $C\ge\alpha$ and $\widetilde A-3=W+D_L-\alpha=0$, giving $W=0$ and $D_L=\alpha$. Again $b=\alpha$, $a=2\alpha$. Now $\alpha=6\alpha-m-1$, giving $m=5\alpha-1$ with $6\mid\alpha$, as claimed.

## One additional intrusion

The following refinement covers both defects for $m=q/2\ge10$. Put
$$
 t=\begin{cases}1&D=2\text{ and }m\text{ odd},\\0&\text{otherwise},\end{cases}
 \qquad n_0=m-D+3t .
$$
Then $\mu\ge n_0$ and equality requires $n_0\equiv0\bmod5$. I claim
$$
 \mu=n_0+1\quad\Longrightarrow\quad
               n_0\equiv4,3,\text{ or }1\pmod5 .
$$
In particular $\mu\ge12$ for 40 lines when combined with [02-ten40](02-ten40.md), $\mu\ge14$ for 44 lines and $\mu\ge14$ for 48 lines, always conditional on attaining the affine ceiling.

Indeed suppose $\mu=n_0+1$. Both mixed bounds apply to force $x=0$. The opposite-pair hypotheses hold since $e\le(\mu-5m/6+4D/3)/2$ and $r=m-e$. For $D=2$, the last section gives $K\le4$, so $e=0$ and $h_L=t$. For $D=0$ we use the stability identities directly and have $k=h_L=0$. Write
$$
 A_0=3w/2+U+W-Q+D_L-\alpha,\qquad
 T=Z+W-3b-3(Q-w)/2,\qquad
 G_0=A_0+L-3\delta+R .
$$
These are nonnegative by the same clean and joint estimates since $D_L=3\delta-3t$ and $k=D/2$. Both substitutions above give
$$
 1=A_0+T+2R-Q/2+u+2\gamma,\qquad
 4=6w+4G_0+8(2R-Q)+20\gamma+16u .
$$
Thus $w=u=\gamma=0$, $e=0$, $Q=2R$ and $R\le1$. Every missed vertex is exterior since opposite pairs exclude the all-negative lift. Then $2(Z+W)=3(P_L+P_T)$ by the exterior identity, subtracting $2k=D$. Consequently $T$ is divisible by three, forcing $T=0$.

Apply the observation of [05-mixed-even](05-mixed-even.md) to all white singletons. Every unused line is regular as above and receives at most one singleton exit. The $2b+2R$ white singletons thus require at least $2R$ pure old outward triangles. Each lies entirely in a singleton chamber. In sweep order its first vertex is the charging singleton, the middle one black by the next-swap rule, and the last one white since its incoming old sector is that triangle. The first-to-last edges are distinct and counted by $E$. So $2R\le E\le A_0+R\le1$ by the joint bound. Hence $R=0$, all unused lines receive exits and $\lambda=0$.

Now $A_0=1$, $b=\alpha+\beta$ and $a=2\alpha+\beta$. The predecessor estimate and the $U/2+I$ clean count give $C\ge\alpha-U/2-I$. Since $C+I\le D_L$, we get
$$
  \alpha-U/2\le D_L=\alpha+1-U-\beta,\qquad
  n_0=5\alpha+4\beta+U-1 .
$$
The nonnegative even integer $U$ and the integer $\beta\ge0$ satisfy $U/2+\beta\le1$, proving the claim.

## Two additional intrusions at zero defect

Continue with $\mu=n_0+2$, now assuming $D=0$ or $m\ge14$ to ensure $\mu<2m-8$ when $D=2$. Again $x=0$, $r>6$ by the preliminary estimates (one can use $w\ge2e$, $2w\le\mu-5m/6+8/3$ at $D=2$). In particular $K\le5$ if $D=2$ so $e=0$ there. Use the identities of the previous section with left sides $2,8$ instead of $1,4$. Thus $w\le1$, forcing $e=0$ also when $D=0$. In fact $w=0$ as observed in [05-mixed-last](05-mixed-last.md). Any low nonempty adverse flank used in 05-half requires another such flank on its partner label by triangularity. This would require waste on both labels. So these payments are absent and $G_0\ge w$ by saving $w$ in the clean count. Hence $8\ge10w$.

We have $u=\gamma=0$ and $2R-Q\le1$. If $Q$ is odd then $T\ge3/2$ by divisibility of $Z+W$ by three, while $2R-Q/2\ge3/2$ too. Thus $Q=2R$, $T=0$. As before at least $2R$ pure old outward triangles arise, now giving also $I\ge R$ since each singly black middle vertex must receive two of them. Therefore $3R\le E+I\le A_0+R\le2$ and $R=0$. As in the previous section,
$$
       b=\alpha+\beta,\quad a=2\alpha+\beta,\quad
       n_0=5\alpha+4\beta+U-2,\qquad \beta+U/2\le2.
$$

I get the following exclusion at $D=0$, covering **every** $m\ge10$ divisible by five. In this case $\mu=m+1$ and $\mu=m+2$ are both impossible. In particular **at 40 lines $\mu\ge13$** by the separate computation in 02-ten40.

Indeed for $\mu=m+2$ we need $\beta=0,U=2$. All misses are white, initial in every separating sweep and terminal by the nearest-swap rule. There is one quintuple, $\alpha-1$ triples and $2\alpha$ singletons, with $m=5\alpha$. Also $D_L=\alpha$. The $3\alpha$ terminal wedges charge $6\alpha=3a=D_{a,L}$ bounded edges of unbounded black pieces. Thus every old black gap between successive old directions receives a charge, since the old projective polygon it cuts has at least three sides and exactly two edges cut. White positions are numbered modulo $m$ as in 03-half. The occupied positions are distinct, and no two vacancies are consecutive. So there are exactly $6\alpha-m=\alpha$ adjacencies among occupied positions.

The local position argument of [03-twelve36](03-twelve36.md), section on one triple and one quintuple, applies. To specify its scope, every unused line is regular and receives one singleton exit. Its other interval serves an inward or outward triangle at a higher miss, since $P_L=0$ and the $2\alpha$ such triangles require exactly that many intervals. These are separate double gaps since higher misses are not adjacent to singleton chambers. The inward wall at each higher miss yields the pure base in the positive sector at its adverse apex, uniquely specified by that apex. The levels $h-1$ at these apices for $h=3,5$ are below the levels at infinity. No two can occur on one supporting branch. Two distinct levels there would force an intervening pure base line with two empty gaps. Thus the nearest internal singleton slots on both incident supports are distinct across assignments. The apex gap is black and all exposed transpositions are at white positions, so its rank agrees on the two supports. The nearer axis hit of the higher miss is one step from the apex gap, while each slot is $h$ steps away on opposite sides. These are the position counts of 03-twelve36 without any assumption on the other angular indices.

Normalize the quintuple's three positions to $-3,0,2$ by rotation and reflection. Each ordinary triple group occupies both ends of a four-position interval and one interior point. Each such group accounts for one adjacency. At most one other adjacency can occur. In particular **no skipped interior position of an ordinary group can be occupied**, as that would use two extra adjacencies. Here adjacencies between groups are always extra, and filling a skipped position by any other group makes both incident adjacencies external to its owner. But one of $-2,-1$ must be occupied by an ordinary group. Its four-position interval cannot fit there without including $-3$ or $0$, a contradiction.

### Additional zero-defect exclusions

For $D=0$ the case $\beta=0,U=2$ at $\mu=m+1$ is excluded by the same argument: $m=5\alpha+1$ and there are only $\alpha-1$ adjacencies. I also exclude $\beta=1,U=0$ for **both** $\mu=m+1,m+2$.

In the latter cases let $Y$ be the only black miss, of depth two. The other misses are $\alpha$ triples and $2\alpha+2$ singletons. Each unused line receives one singleton exit and one interval at a multiple miss, since $P_L=0$. The $2Z=6\alpha+4$ potential free rays at white misses outnumber the $D_{a,L}=3a=6\alpha+3$ available charges. Thus some singleton $X$ is nonterminal, with neighbor $Y$. As in [03-exhaustion](03-exhaustion.md), the wall crossed between the two carries the exit of $X$ adjacent to the inward interval of $Y$, giving a triple gap. A second predecessor is impossible since this wall has only two internal intervals. Each triple is terminal and clean by $\lambda=0$, and all singleton swaps in a common chamber are disjoint. Thus only the ray from $X$ toward $Y$ is not free. All the bounded-edge charges of old unbounded black pieces are taken, and every bounded old black face is triangular.

Here is the local rank calculation needed from 03-exhaustion. The adverse apex for $X,Y$ has just their shared wall negative among nonincident forms, since the triple gap with only the singleton separator negative adjoins the empty supporting side on that wall. Every other adverse apex comes from a distinct inward triple wall and has two nonincident negatives, as in 03-half. Thus there is at most one adverse crossing on a supporting branch, since consecutive adverse crossings are impossible by the pure bases. On either participating support the nearest internal white slot from an apex end is therefore its assigned singleton. Each ordinary triple yields the usual three positions in an interval of length four with one internal adjacency, by the same one-hit and three-hit distances. The apex rank is unchanged since at either support the only separated pairs transpose at white ranks, except possibly the pair at $Y$. Of the two supports separating $Y$ only its singleton label is active, and the transposition at $Y$ is at the end of its side adjacent to the empty side, away from the ordinary apex.

Orient the old ranks so the short group reads $a,U',A$ as in 03-exhaustion, with $U'$ the empty support and $A$ the separator of $X$. Write $X=F\cap J'$, $Y=C'\cap J'$. From this end the first three hits on $A$ are $C',F,J'$, going out to $C',J',F$ and then $J',C',F$. Indeed the order at the triple gap starts with the two hits at $Y$, then the last hit at $X$. Only the latter pair transposes back to $A$ since the first wire cannot give a second predecessor. Write $x$ for the white position between $C',F$ in the final order, with increasing ranks in the displayed sense. It has no terminal. The old incoming black face of $Y$ is bounded since otherwise its finite edge $XY$ would be uncharged. This triangle gives $C'\cap F$ incident with $X$ by a finite edge, so that vertex cannot expose the pair $C',F$ as a missed terminal. It would have to be on the opposite end of $F$ from $X$ with a retained crossing between. The free ray at $X$ charges the gap after $x$. The nearest slot on $a$ is a terminal at $x-2$, by moving two hits from $x$ to the apex gap and two further hits into that side. There are no other hits in these off-side gaps. The slot counts concern old positions only, so do not use a collapsed gap or the parity of $m$.

Thus position $x-1$ must be a terminal since the gap preceding $x$ needs a charge. There are $3\alpha+1$ terminals, and one extra ray charge from $X$. Above the $m=5\alpha+4-(\mu-m)$ necessary charges this leaves $\alpha+\mu-m-1$ extra. The $\alpha$ internal group adjacencies use $\alpha$ of them, and $x-2,x-1$ use one more. At most these are available. In particular $x+1$ and $x-3$ are vacant. The ordinary group containing $x-1$ cannot use that position in its adjacent pair, since $x-2$ is separate and $x$ is vacant. But its isolated member must have another member at distance two, also impossible.

As an example, for 48 lines the only remaining possibility at $\mu=14$ is $\beta=0,U=4$, giving $\alpha=2$ and $D_L=0$. There can be no ordinary triple since it would be clean and cost old defect. Thus there are two quintuples. The six terminals occupy alternate white positions modulo twelve by exhaustion of all twelve charges. Yet a quintuple gives positions $t,t+2e,t-3e$ by the same count as above, of both parities. Thus at 48 lines **$\mu\ge15$**.
