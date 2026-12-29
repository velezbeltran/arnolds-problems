# [1983-4](../../../catalog/1983/1983-4.json) · Cuts by nine old and thirteen new lines

29 December 2026 UTC. **Candidate finite exclusion.** In the [01-size](01-size.md) setting with $p=9,t=13$ I exclude attaining the affine ceiling.

At equality $D=0$ or $3$, $h=0$. By [04-separated](04-separated.md), the old parallel count is zero, so all old vertices are in $B$ projectively. With $f$ supporting lines and $b$ adverse $TT$ vertices, 01-size gives
$$
 f\ge9-D,\qquad18+2f\le4b,\qquad 3b=D-F+24\le D+24.
$$
This excludes $D=0$. At $D=3$ all nontriangular black faces are quadrilaterals cut diagonally by $H$. Moreover $F$ is the old black defect after adjoining $H$, a multiple of three. If $F=3$, the interior defect is at least three by 01-size, yet only one diagonal could lie inside $B$, since all interior doubles would be old. Hence $F=0,b=9$. Write $m,d$ for mixed and new doubles on $H$, so $m+d=7$. Every black interval on $H$ has at least one double endpoint by [03-projective](03-projective.md).

## If infinity misses the open chamber

Now $f\ge9$ by the last section of 04-separated, hence $f=9$ and equality throughout the supporting count.

Call the nine supports active and the other four lines unused. Each active side has exactly two old hits. Indeed no internal white gap is possible between successive hits, by the exterior gap argument in 04-separated, so at most two occur per side. No interior black corner occurs since interior faces are triangular and each old chord crosses others. Each active line therefore has exactly two adverse crossings off the supporting side, and every adverse vertex joins two active lines. In detail nine old hits on such a line leave seven for the eleven off-side gaps. At least two adverse vertices are needed to save four hits, and all eighteen adverse incidences are now accounted for. Thus both gaps flanking each adverse crossing are empty, with one old hit in every other off-side gap. No adverse vertices are consecutive.

Both black sectors at each adverse crossing give pure $T$ faces, since the adjacent rays reach $TT$ vertices first, and a black face with three $TT$ vertices must be pure. Each exterior chamber of $T$ has two transition corners between the two chains of opposite incident signs, by [02-hull](02-hull.md). Therefore every pure triangle uses one adverse vertex and every pure quadrilateral two, necessarily opposite. Every other exterior black face is either a triangle with one old side or an alternating quadrilateral. Indeed consecutive old sides would give an exterior $LL$ crossing and three consecutive new sides would give adjacent $TT$ corners. Those corners cannot both be transitions since the whole intervening sign chain would then be uncut, impossible for a chamber containing an old chord joining opposite chains. Nor could either be adverse by purity.

Write $m,d$ for the mixed and $TT$ doubles, $m+d=7$. Every mixed double uses an unused line. Otherwise it would have to meet triangles on both black intervals, since an alternating quadrilateral needs two old hits in a single off-side gap. The paired mixed triangle argument of [04-thirtysix](04-thirtysix.md) excludes that possibility. Thus $m\le4$.

The $9-m$ old singles require $TT$ doubles across black intervals since every such interval has a double end and the face is a triangle outside $B$. If $Q$ quadrilaterals are pure, this gives
$$
 2Q\le 2d-9+m=5-m .
$$
The other $3-Q$ diagonals join mixed doubles. The nonnegative number of new singles is $13-m-2d=m-1$. With other hits on $H$ there are at most $m-1$ mixed-to-mixed adjacencies. Thus $m=3,4$ with $Q=1,0$ respectively. The mixed doubles form one consecutive chain in either case.

Each of the at least three $TT$ doubles has oppositely oriented normals. Indeed an adverse pair would consist of two active lines. Both supports have finite points in the closure of the chosen affine chamber since $H$ misses the open $B$, excluding similarly oriented parallel supports. For favorable pairs the conclusion follows from the black flanks on $H$, as the two forms restrict there with opposite signs. Hence along the open intervals of $H$ either lift gives at least three positive and three negative new signs.

## If infinity meets the chamber

Here $9-m\le2$ by 04-separated, so $m=7,d=0$. The two old singles have black intervals leading to mixed doubles. Both intervals lie inside $B$, since the remaining triangle vertex is an old crossing. Thus the chord $H\cap B$ has mixed endpoints and both singles inside it, with no room for an interior diagonal. Every exterior diagonal joins mixed doubles and its face must be alternating since no $LL$ corner lies outside $B$.

The remaining arc of $H$ therefore contains seven mixed doubles including its ends. Three of the six intervening gaps are alternating diagonals. Each other gap contains exactly two single hits of $T$ since its ends have black flanks and no black interval has two single endpoints. Follow the lift from $B$ through this arc. The number of negative $T$ forms increases from zero to thirteen. In particular the seven mixed crossings have successive ordinals starting at one and increasing by one or three according as the gap is a diagonal or not.

## A sweep in the exterior

Take a closed strictly convex disk $K$ in the chosen open affine chamber containing all old crossings in its interior. For example, intersect the chamber with a sufficiently large box, shrink its bounding halfplanes slightly and round its boundary while preserving all the strict inclusions. Each old projective line cuts out one exterior arc between its two boundary points. They are disjoint and the endpoint list around $K$ has two identical halves since each pair crosses inside. Thus the arcs divide the exterior Möbius band into nine columns. More explicitly, for any two consecutive arcs take the pencil centered at their old crossing. Use the angular interval between their rays on one of the two corresponding boundary gaps of $K$. The exterior portions of these pencil lines sweep precisely the column, connecting that boundary gap to the opposite one. No other old exterior arc can enter since it has both ends elsewhere and crosses neither boundary arc.

Each new line gives a continuous wire, one point per transverse pencil interval. Choose a continuous ordering from one end of those intervals to the other, carrying this choice from column to column. On returning after nine columns the order reverses, since the chosen boundary points have run over half the endpoint list. Start with wire labels $0,\ldots,12$ in increasing order. A $TT$ crossing is an adjacent swap of an increasing pair because it is their only crossing. Simultaneous disjoint swaps can be ordered arbitrarily.

Lift each transverse interval continuously from its initial point on $K$, with all new signs positive there. The number of negative new signs runs from zero to thirteen. The product of the old signs is constant within a column and flips on passage to the next. Thus the slots $i=0,\ldots,11$ between ranks $i$ and $i+1$ where the intervening sector is black have one preferred parity, alternating by column. At a preferred swap the opposite-sign sectors are black. The nonpreferred swaps are precisely the nine adverse crossings.

As in [04-columns](04-columns.md), within a column commute each preferred swap left until immediately after the last earlier neighboring adverse swap, or to the beginning if none. This is possible because all other intervening swaps commute, with no repeated identical slot unless a neighbor intervenes, by reducedness. Each column then starts with a subset of its six preferred slots followed by blocks consisting of an adverse swap and a subset of its two neighboring preferred slots. Count a nonexistent neighbor as omitted. There are exactly
$$
 9\cdot6+3\cdot9-\binom{13}2=3
$$
omissions.

Every alternating diagonal on $H$ between two mixed doubles traverses an entire column, since $H$ also avoids $K$ and crosses each old line once in their cyclic order. The two new sides of this quadrilateral meet both bounding old lines with no intervening crossing. Indeed the complementary segment on either new side would encounter all seven other old lines. Thus these two wires remain adjacent and untouched throughout. If $j$ new signs are negative on the lifted open diagonal, its slot $i=j-1$ is preferred but omitted at the start of the column, with adverse swaps at $i\pm1$ forbidden.

## Exhaustion

The [C++ search](../experiments/04-nine.cpp) uses only these necessary conditions. Each call attempts the next initial preferred slot or, once these are exhausted, ends the column or places one more block. It checks increasing swaps and charges omissions, apart from the already specified omissions. Any completion uses all 78 swaps and has to reverse the row.

* Outside, cut before the first two successive diagonals in the mixed chain. Choose the transverse orientation to make the first preferred parity even, possible since reversal sends $i$ to $11-i$. The two fixed slots lie between 2 and 9 since each sign occurs at least three times. They differ by one since the common endpoint changes one new sign. There is one further omission.
* Inside, cut at the first mixed double on leaving $B$ along $H$. Choose the transverse orientation giving the lift positive just before this crossing. This choice is continuous along the six columns because $H$ avoids $K$. The first preferred parity is even since the first black gap has one new sign negative. For each of the twenty choices of three diagonal gaps, the successive crossing ordinals $j$ are as above. At each mixed hit the first $j-1$ labels at that cut are negative just before it, and the first $j$ just after. These sets grow by inclusion along the arc. The program checks inclusion from each post-hit prefix into the next pre-hit prefix. All three omissions are fixed at slots $j-1$ for gaps of ordinal increment one.

From the repository root run

    c++ -O3 -std=c++17 work/1983-4/experiments/04-nine.cpp -o /tmp/nine
    /tmp/nine

The output gives calls and completions in the two cases.

    21200077 0
    2652108 0

## Consequence for all unequal sizes with more new lines

I obtain **$p<2s$ for $p\ge5$ and $s=t-p\ge2$**, equivalently $p<2n/5$, at the unrestricted ceiling under the affine separation hypothesis. Here $n=p+t$ is even. Indeed [04-separated](04-separated.md) already bounds $p\le20$ for any exception. Enumerate the remaining possibilities with the lower bounds on $F$ from 01-size, using projective defects congruent to the number of edges modulo three. Use the general 01-size inequality and the two separate necessary bounds from 04-separated according as $H$ misses or meets the open chamber. Here $e$ denotes $\eta$ there.

```python
for p in range(5, 21):
    for s in range(2, p//2+1, 2):
        n = 2*p+s
        for D in range(n*(n-1)%3, 6, 3):
            e = (n//2)%2-D//3
            k = (n//2+D-e)//2
            F = p//2+p*(p-1)%3 if p%2 == 0 else p*(p+1)%3
            v = s*(p-2*s+2)
            if e < 0 or D < F or v > (3*s-2)*(D-F):
                continue
            if v <= 4*(D-F)+(s-2)*e or (p%2 and p <= k+2+2*e):
                print(p,s,D)
```

The output is $(6,2,5),(9,4,3),(11,4,2),(11,4,5)$. The second case is excluded above. In the first, $H$ misses the chamber and $F=3$ by congruence, forcing $\ell\le1$. Then $D_i\ge F-2\ell\ge1$, impossible since every quadrilateral is cut diagonally by $H$. For eleven old lines there are no old parallels. Hence $D_i\ge F$ while $D_i\le2$ since either $D=2$ or all nontriangles are diagonally cut with at most one diagonal inside. Thus $F=0$ by congruence. Adjoining $H$ gives twelve projective lines with triangular black faces, excluded by the [eleven-line sweep](../proofs/13-independent.md).
