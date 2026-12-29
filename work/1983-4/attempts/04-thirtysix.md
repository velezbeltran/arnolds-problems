# [1983-4](../../../catalog/1983/1983-4.json) · 36 lines with six parallel pairs

29 December 2026 UTC. Candidate improved lower bound for the affine checkerboard problem on English p. 50, comment on p. 423. I obtain $215\le M(36)\le218$. The upper end follows from the [draft](../paper.tex). The lower end uses the [integer witness](../experiments/04-thirtysix.py). Run from the repository root with assertions enabled.

    python3 work/1983-4/experiments/04-thirtysix.py
    36 6 223 438 215

Each row represents $Ax+By+C=0$. Integer determinants certify that no three projective lines are concurrent. Six pairs are parallel, so there are $1+36+\binom{36}2-6=661$ regions. The two exact methods of [05-census](05-census.md) agree on both counts. For six pairs this attains the projective upper bound $\binom{36}2/3-1+6$.

For discovery I took [the 35-line gallery certificate](https://github.com/ud1/kobon-solutions/blob/d19e98cd63662601aa81de1ca0bce9d875c36460/gallery/certificates/35/35-3bfir97k3kfqb.json) with its projective infinity added as one more input. I searched for sets of disjoint vertices near a common transversal with the correct flanking color and varied the normalized homogeneous rows by damped least squares. The targeted constraints were preservation of triple signs and incidence of the selected vertices with a new infinity. The successful target used the zero-based pairs $(17,33),(18,31),(19,34),(21,32),(23,26),(24,25)$ in the source row order. Sharing integer normals within the pairs after rescaling gave the final data. The external seed and numerical optimization are unnecessary for verification. Attainment with seven or more pairs remains unresolved here.

## A stricter ceiling for balanced separated arrangements

Let $q=2r$ with $r\ge3$ odd. For a projectively simple arrangement of $2q$ lines partitioned into $q$ old lines $L$ and $q$ new lines $T$, suppose every finite old vertex lies in one open affine chamber of $T$. I claim
$$
 \Delta\le\left\lfloor 2q^2/3+q/12\right\rfloor-2.
$$
This improves [the separation ceiling](04-separated.md) by one at all these sizes. In particular 36 lines in this class cannot exceed 215. I do not claim the integer witness above belongs to the class.

**Arithmetic of a putative equality in the earlier ceiling.** Write $C(s)=\binom s2$, $u=2C(q)\bmod 3\in\{0,2\}$, $A=(4C(q)-3-2u)/3$, $K=(3r+u-1)/2$. The earlier integer ceiling is $A+K$ by substitution. Choose black to give $\Delta\ge0$, and normalize all $T$ forms positive in the affine chamber. Write $B$ for its projective chamber and choose old black to agree inside $B$. Use the [projective counts](03-projective.md) with $H$ the original infinity. Write $D,D_L$ for the full and old black projective defects and $k=\ell+m+d$ for the number of double hits of $H$, of types $LL,LT,TT$ respectively. Write $h$ for the number of doubles with white flanks, $h'$ for those among them involving $T$, and $h_L$ for old doubles flanked by white in the **old** coloring. Let $b$ count adverse $TT$ crossings as in 04-separated, those whose equal-sign sectors are black.

The signed sweep there and the two projective counts give
$$
 \Delta=A+k-2c,\qquad c=(D_L-u)/3+h_L+h'+b\ge0,\qquad
 3\Delta=C(2q)-3-2D+3k-6h .
$$
Here $c$ is integral. If $\Delta=A+K$, then $k=K+2c$ and $D=r+u+3c-3h$. At least $2k-q-h$ black intervals of $H$ have two double endpoints, since the black-flanked doubles number $k-h$ and there are $2q-2k$ singles. Each such interval cuts a different black face diagonally, costing a defect. Thus $c+2h\le1$. In particular $h=0$, and if $c=1$ all black faces are triangles except for quadrilaterals cut diagonally by $H$. Applying the same interval count to old black gives
$$
 2\ell\le r+D_L+h_L\le r+u+3c,
 \qquad \ell\le (r+u-1)/2+2c.
$$

**No adverse crossings.** By the supporting-line and exterior arguments of 04-separated, every exterior $T$ chamber has two old chords. They join opposite sign chains by [02-hull](02-hull.md). At each of the two transition corners the adjacent sector is black. With disjoint chords these two corner pieces are triangles with one $L$ side each, and the middle piece is white. With crossing chords the black pieces are two quadrilaterals with an $LL$ corner each. Indeed endpoints occur on both sides adjacent to each transition, and all other corners are white.

Consider either incidence of a mixed double with a black interval of $H$. At most two incidences over all mixed doubles can lie inside $B$, since $H$ cuts this convex chamber in at most one interval. Outside $B$ the quadrilateral option is impossible, as its $LL$ corner lies on $H$ by separation and is adjacent to both mixed corners along old lines. In a triangle the side opposite the mixed corner lies on a $T$ line and $H$ must hit its interior. Each single $T$ hit can be used just once. Thus
$$
 2m\le q-2d-m+2\mathbf1_{H\cap B\ne\varnothing}.
$$
If $d=0$, then $m=k-\ell\ge r$, impossible. Each $TT$ double has opposite oriented normals, since it is favorable with black flanks. Hence $H$ misses the open $B$. Now $3k-q\le3\ell+d$, forcing $d\ge r$ by the bound on $\ell$. Therefore $d=r$, $m=0$, $\ell=k-r\ge1+2c$. On every old doubled direction the new product is negative, being a product of $r$ negative pairs. Hence $h_L=\ell>c$, a contradiction.

**One adverse crossing.** Now $c=1$, $D_L=u$, $h_L=0$, $\ell\le(r+u-1)/2$. The interior black defect satisfies
$$
 D_i\ge r+D_L-2z+v\ge1
$$
where $z\le\ell$ counts exterior $LL$ vertices and $v$ counts corners of $B$ black inside. Indeed the chord and boundary sides total $2q+2(C(q)-z)+v$. The black pieces number at most $(q(q-1)-D_L)/3+q/2$, since each duplicated old face uses two of the $q$ black boundary arcs, as in 04-separated. Thus some black quadrilateral inside $B$ is cut diagonally by $H$, forcing $H$ to meet the open chamber. All $TT$ doubles therefore have similarly oriented normals and are adverse, so $d\le1$.

Write $P$ for the number of pure exterior black faces with only $T$ sides and $M$ for the exterior black quadrilaterals with alternating $L,T,L,T$ sides. There can be no pure exterior $L$ face since all its corners would lie on $H$. The unconditional exterior identity of 02-hull gives
$$
 2z-v=D-D_i+3P-3M,\qquad M\le1+P
$$
by the lower bound on $D_i$ and $D=r+u+3$. Each pure $T$ face is an entire exterior $T$ chamber. It has exactly two transition corners between opposite incident signs by the two-chain argument there. Every other corner is adverse, so each such face is triangular and $P\le2$ since $b=1$.

Count the mixed incidences again. Outside $B$ a face containing such an incidence cannot have an $LL$ corner. Such corners lie on $H$ and none can be adjacent to the mixed corner. Even an opposite $LL$ corner would force three $L$ sides and a second $LL$ corner. Thus an exterior triangle uses a single $T$ hit as before. An exterior quadrilateral joins the mixed double to a $TT$ double or is alternating with both ends mixed. If $d=1$, the unique adverse crossing is on $H$. Each pure exterior $T$ triangle then consumes one incidence at that double and one single $T$ hit opposite, unavailable to mixed doubles. Consequently
$$
 2m\le2+(q-m-2d)+2d+2M-2dP,\qquad
 3m\le 2r+4+2(1-d)P .
$$
But $m=k-\ell-d\ge r+2-d$, impossible for either $d=0$ or $1$ since $r\ge3$. This exhausts the cases.

## Stability for all balanced separated sizes

The same argument gives quantitative structure without assuming exact equality. Take $q=2r$ for any $r\ge3$ now, and retain the notation above. Write
$$
 \delta=A+(3r+u)/2-\Delta,\qquad
 I=\mathbf1_{H\cap B\ne\varnothing}.
$$
Thus $\delta$ measures the loss from the unrounded balanced separation ceiling with old defect residue included. I claim
$$
 (r-d)+3((r+u)/2-\ell)\le 3\delta+2I-2h,
 \qquad
 r-d\le 3\delta+2I-2h .
$$
In particular a bounded loss forces all but boundedly many new lines to have partners within $T$, and the old parallel count differs from $r/2$ by a bounded amount.

Indeed $k=(3r+u)/2-\delta+2c$, $D=r+u+3c-3h$ and
$$
 0\le D-(2k-q-h)=2\delta-c-2h=:\eta .
$$
Thus $c\le 2\delta$. The interior estimate $D_i\ge r+D_L-2z+v$ remains valid. Define $M$ for general exterior black faces as in 02-hull, summing the number of runs of $L$ sides minus one over faces using both kinds. In particular it bounds the number of alternating quadrilaterals. The unconditional exterior identity there gives
$$
 3M= D-D_i+3P-2z+v\le D-r-D_L+3P
 \le 3(b+h'-h+P).
$$

Let $F$ count exterior black faces with at least three $T$ sides and one $L$ side. At least one of the $TT$ corners must be adverse. Otherwise there are exactly two such corners, both transitions, so the entire $T$ edge between them forms one sign chain in the containing exterior chamber. The old chord would have to hit this chain since its endpoints lie on opposite chains. Yet the chain is uncut. Thus $F+P\le2b$ by counting adverse black sectors, and $2M+F\le6b+2h'-2h$.

Mixed doubles supply at least $2m-2h'$ black incidences. At most $2I$ are interior. Each exterior black face with at least two old runs uses at most two mixed incidences since $H$ cuts it in at most one interval, giving at most $2M$ such incidences. A face with just one old run has at most two old edges since successive $LL$ vertices would lie on $H$. With two old edges both mixed corners would be adjacent to an $LL$ vertex, so neither can be on $H$. With one old edge at most one mixed corner lies on $H$ since they are adjacent. Thus outside the faces counted by $M$, each exterior mixed incidence consumes a face counted by $F$ or belongs to a triangle requiring a single $T$ hit. Consequently
$$
 2m-2h'\le 2I+q-m-2d+2M+F ,
$$
giving
$$
 3k-q-3\ell-d\le 2I+6b+4h'-2h .
$$
Substitution gives the first claim since $b+h'\le c$. For the second, use
$2\ell\le r+D_L+h_L\le r+u+3(c-b-h')$
before bounding the right side, obtaining
$$
 r-d\le 3\delta+2I-\tfrac32(c-b)-\tfrac12 h'-2h .
$$
This proves the desired estimates. If $I=1$ all $TT$ double normals face the same way within their pairs, so $d\le b+h'\le c$. In particular $r>5\delta+2$ forces $I=0$. At $\delta=0$ one obtains $d=r$, $\ell=(r+u)/2$ and the old arrangement itself attains the unrestricted affine upper bound.

## Paired mixed triangles

The following local obstruction also applies to **odd** balanced halves. Let each old line have a finite old vertex inside the affine chamber. Suppose $L_i,T_i$ are parallel, with both black intervals on $H$ at their double running through triangles whose opposite sides lie on $T_j,T_k$ respectively. Then $T_i$ cannot support this affine chamber. If $H$ misses $B$, the obstruction is projective as well.

Indeed write $L_i,T_i$ as $y=0,1$. The two triangles use opposite rays on each line. Within either triangle the rays on the two lines point in opposite directions in the affine chart. To see this, its opposite side meets $H$ at an interior point. A side joining the two parallels through infinity approaches $y=0$ from $y<0$ and $y=1$ from $y>1$. Equivalently the projective segment between $(a,0,1)$ and $(b,1,1)$ uses lifts $(a,0,1)$ and $(-b,-1,-1)$ of opposite last signs, so the same lifted infinite vertex gives opposite signed rays. Consequently $T_j,T_k$ are the leftmost and rightmost hits on $L_i$, but the rightmost and leftmost respectively on $T_i$. They are distinct because each of the two parallels has other hits. Since some finite old vertex lies between them on $L_i$, the two forms are positive toward one another there. Their positive half-lines on $T_i$ are therefore disjoint. At infinity their signs are opposite. This rules out an affine supporting side. If $H$ misses the open chamber, the lifted chamber containing the chosen affine point has positive last coordinate throughout, so a projective side would also give an affine one.

In particular when $H$ misses $B$, a supporting $T_i$ cannot give such a mixed pair. In the no-adversity balanced case all $T$ lines support $B$ and every exterior black piece is one of the two types described earlier. Thus $m=0$ whenever $b=h'=0$ and $H$ misses $B$.

## Odd balanced halves with nonzero residue

Assume the same affine separation and projective simplicity, but now $q=2r+1\ge7$ and $q\equiv1\bmod3$. Using the odd sweep of the team lead, I claim the unrestricted affine ceiling for $2q$ cannot be reached. This condition concerns the partition, not the unrestricted problem.

Write $D_L$ now for the black defect of $L$ **with $H$ included**, coloring by the old affine signs. Each old parallel pair makes a triple with $H$, so $D_L\equiv q(q+1)\equiv2\bmod3$ by [03-projective](03-projective.md). The signed sweep gives
$$
 \Delta=\frac{C(q+1)-3-4}{3}+C(q)+k-2c,\qquad
 c=(D_L-2)/3+\ell+h'+b .
$$
For clarity the old affine count is $(C(q+1)-3-2D_L)/3-\ell$. At a single old hit the sum of mixed terms reproduces its old crossing with $H$, since the two far signs of the remaining old factors agree. With a mixed parallel the two finite lists have the same parity, and twice their oddness indicator plus the parallel sign factor $(-1)^{\text{right count}}$ equals one. At an old parallel pair the far signs are opposite. In the [separation notation](04-separated.md) the finite mixed sum on wire $j$ is $-PA\operatorname{sgn}(b_j(b_j-b_h))$, since the lists have opposite parity. Together with the other wire and the old pair crossing this gives $-PA$, canceled by the chart term $PA$. The old triple with $H$ has zero sweep contribution. Initial signs agree since $H$ and all new forms have positive vertical derivative.

Equality in the unrestricted ceiling requires $h=0$, $D=2$ or $5$, with $k=r+1$ or $r+3$ respectively. Thus $c=0$ or $1$. If $b=0$, every mixed double outside $B$ requires two single $T$ hits, except for at most $2I$ incidences inside. This follows from the two-chord exterior argument above, which applies equally to odd sizes. Hence $m\le q-2k+2\ell+2I\le-1+2I$ since $\ell\le c$. This forces $I=1$ and $d\ge r$, impossible since all $TT$ doubles have opposite normals.

Otherwise $b=c=1$ and $\ell=0$, so all old vertices lie in $B$ projectively. By the odd interior estimate of [02-hull](02-hull.md), $D_i\ge2$. Indeed choosing an auxiliary infinity missing the closed chamber gives an old affine arrangement with all its vertices inside. Clipping its faces to $B$ replaces the line at infinity of each unbounded face by at least one side. The black defect with this auxiliary line included is again $2\bmod3$ by simplicity and the size $q+1$. But every nontriangular black face must be a quadrilateral cut diagonally by the original $H$ in the $D=5$ case, and $H$ cuts the interior of $B$ in at most one chord. This contradicts $D_i\ge2$.

## Small odd cases of the least-pair alternative

Here $q=2r+1\in\{5,9\}$. The team lead's argument for $q\ge11$, $3\mid C(2q)$, has the following extension. Equality in the unrestricted ceiling with $k=r+2$ double directions is impossible for these two sizes. For $k=r$, the two-chord bound gives $m\le1+2I$, and if $I=0$ paired mixed triangles force $m=0$. I leave the latter case with $I=1$ separate.

Suppose $k=r+2$ at equality. The previous odd count now uses residue zero, so $D_L/3+\ell+b+h'=1$, $D=3$ and $h=0$. All black faces are triangles except three quadrilaterals cut diagonally by $H$. With $b=0$, the mixed count gives $m\le-3+2\ell+2I$, forcing $I=1,\ell=1,m\le1,d=0$, impossible. Therefore $b=1$, $\ell=0$, and all $LL$ vertices are inside $B$. A mixed incidence on an exterior triangle needs a single $T$ hit. Allowing six other incidences on the three diagonals gives $2m\le q-m-2d+2I+6$, so $m\le3+2I$. Since $q-m-2d=m-3\ge0$, the case $I=0$ forces precisely three mixed doubles, each flanked on both sides by another mixed double. This cannot occur since $H$ has other hits. Hence $I=1$ and $d\le1$.

If $d=1$, the parallel new lines give the unique adverse vertex. Since $I=1$, one cannot rule out both lines supporting the projective chamber simply by nesting the affine half-planes. Instead use the exterior identity
$$
 3M=3-D_i+v+3P,\qquad D_i\le1,
$$
where $M$ counts exterior alternating quadrilaterals, $P$ exterior pure black $T$ faces. If $q=9$, $m=5$ saturates the mixed count. Thus all three diagonals join two mixed endpoints, and the two interior incidences use an interior triangle or triangles. Hence all diagonals are exterior and $M=3$, $D_i=v=0$. It follows that $P=2$. But each pure face is a triangle at the adverse double, using one single $T$ hit opposite, whereas both available single $T$ hits were used by mixed incidences.

If $q=5$, $m=3$ leaves no single $T$ hit, so $P=0$. Since $D_i\le1$ and $v\le1$, integrality forces $M=1$. Take either new line of this alternating quadrilateral. It has a mixed double on $H$, so every $TT$ crossing along it is favorable. No gap between consecutive $TT$ crossings can be empty of old hits. Otherwise a black edge joining two favorable $TT$ corners belongs either to a pure triangle or to a diagonal quadrilateral. The latter has at most one favorable $TT$ corner since it has a mixed endpoint and must use the adverse double as its other endpoint if it has two $TT$ corners. This is impossible. Therefore exactly one gap has two hits and all others one. Starting after this exceptional gap, lifted crossing signs agree by the odd counts and favorability. Hence this gap supports $B$, and the interval between its two old hits is black inside. Yet this is the only possible edge of the exterior alternating quadrilateral, a contradiction.

For $d=0$, necessarily $q=5$ and $m=4$. There is one old and one new single hit. Both singles have a black interval ending at a double, by the equality conditions. The old single requires an interior triangle since its mixed neighbor forces an $LL$ corner. Thus no diagonal lies inside $B$. In particular $v=0$ by the odd interior estimate. Every diagonal between mixed pairs uses an exterior alternating quadrilateral, since there are no exterior $LL$ corners. The four doubles form one consecutive chain on the black arc between the singles. Write $T_1,\ldots,T_4$ for their new labels in order.

On each of $T_2,T_3$, the old hit on $H$ lies between two other old hits in the same gap between consecutive $TT$ crossings, by the two adjacent alternating quadrilaterals. Neither line can have a hit supporting side of $B$. Indeed such a side has at least two hits by $v=0$, and each of the three off-side gaps needs one hit unless incident to the sole adverse vertex. At most two such gaps are exempt. A triple off-side gap would therefore require at least $2+3+1=6$ hits. A triple on-side gap with the middle hit on $H$ instead gives an interior black incidence there, by transversality of $H$ to the side.

To fit all ten endpoints among the remaining three sides, the two lines at the adverse crossing must both support with four hits each, and the last side with two, by the supporting bound. Thus $T_2,T_3$ have only favorable crossings. Each triple gap leaves two hits for the other three gaps, so each line has an empty gap. Each empty gap between favorable corners belongs to a pure black triangle of $T$, because a black triangle with two $TT$ corners is pure and all black quadrilaterals alternate. Each such triangle uses one adverse sector and has only one edge joining favorable corners, so there are exactly two such gaps, one on each line. Its three remaining gaps have counts $3,1,1$. Starting a lifted traversal just after the empty gap, the other $T$ forms have the same signs just before their respective zeros by favorability and odd gap counts. Hence the empty gap is itself a side of $B$ up to choice of lift.

All five new lines therefore support $B$. The dual convex pentagon description of 04-separated implies each exterior triangle shares one side with $B$, its two transition corners being endpoints of this side. The other two lines meet at the adverse vertex, so the side belongs to a common neighbor of the two adverse labels in the cyclic pentagon. Two labels in a pentagon have at most one common neighbor, contradicting the two different pure bases.

The other alternative $k=r$, $I=1$ really occurs at $q=5$. Here is a witness obtained from two nested approximate regular pentagons, changing chart to put two mixed intersections on infinity. Use the affine rows $(A,B,C)$ in $Ax+By+C=0$ with the first five old.

    -9900 0 -1
    0 9900 -1
    9840 5802 -1
    6360 -6162 -1
    -5800 -10040 -1
    0 -9900 -100
    9900 0 -100
    19740 -4098 -100
    16260 -16062 -100
    4100 -19940 -100

All triple determinants are nonzero and each old intersection has all five new affine forms negative by substitution. Both double directions are mixed and the exact sweep of [05-count.py](../experiments/05-count.py) gives 35 and 19, attaining 16. Thus one cannot impose zero mixed pairs uniformly in the small odd cases.
