[1983-4](../../../catalog/1983/1983-4.json) · 2026-12-29 · Candidate necessary condition

# Levels along infinity in balanced partitions

Take $n=2q$ with $q\ge6$ even. Assume affine equality as in [03-projective](03-projective.md). Split into $q$ old lines $L$ and $q$ new lines $T$. Fix an affine $T$ chamber and count intrusions $\mu$ as in [03-nearseparation](03-nearseparation.md). Write $D\in\{0,2\}$ for the total projective black defect. At infinity $H$ write $k,d,m$ for the numbers of $LL,TT,LT$ doubles, so
$$
 k+d+m=q/2+D/2.
$$

Call a single old hit marked when its neighboring double on the black side is mixed. Let $X$ count these marks. Suppose temporarily $\mu<q-2$, ensuring every old line has a finite crossing with another old line inside the affine chamber. Put $a_0=\lceil(q/2-D)/3\rceil$.

* If $X=1$, then $\mu\ge 2a_0+q/2-D/2-3k-3$.
* If $X\ge 2$, then $\mu\ge 2a_0+q-D-6k-38$.

In particular for **$D=2$, no old parallels**, every balanced split satisfies
$$
 \mu\ \ge\ \min(q-2,\ 2a_0+q/2-4,\ 2a_0+q-40),
$$
a lower bound of $5q/6-O(1)$. With arbitrary $k$ the two-mark bound applies whenever $m\ge D+2k+2$ and $\mu<q-2$. These statements impose no upper bound on the maximum without restrictions on the partition.

## Directions and incidence slots

There are $p=q/2-D/2-k+d$ old singles. Each uses a distinct black interval of $H$ with one double endpoint by equality. Each such interval cuts a black triangle since all black quadrilaterals use diagonals between doubles. Hence
$$
 X\ge p-2k-2d=q/2-D/2-3k-d=m-D-2k.
$$
When $k=0,D=2$ we have $m\ge2$ since $2d+m\le q$. If $m=2$ and $X=0$, then $p=2d$ and all $TT$ slots are occupied by old singles. There are no new singles, so both mixed doubles need each other on both sides, impossible in the circular order.

Use the count $b$ of adverse $TT$ crossings and $a=k_*-b\ge a_0$ of 03, where $k_*$ is the net gain. Normalize $T$ forms positive in the affine chamber. Split $d=r+e$ into oppositely oriented and similarly oriented parallel pairs of normals. Each of the latter gives an adverse crossing by the black arcs on $H$.

A singly missed white vertex with no earlier swap touching either wire in its singly missed sweep is called initial. Each needs one internal white interval on its separating supporting side. The capacity $2b$ for these intervals is a sum over $T$ lines of their numbers of adverse incidences, by 03. Let $w$ be this capacity minus the number of initial vertices. Then
$$
 w\ge e,\qquad
 w\ge 2e-\tfrac12(2d+2k+X-p).
$$
Indeed in every similarly oriented pair at least one line cannot separate a single miss, by nesting. If this pair is next to an old single on a black interval, the other line must also waste at least one unit of its own capacity. Otherwise it supports the chamber, with every internal white slot occupied. The supporting-side inequality in 03 is then sharp, so both off-side gaps adjacent to the adverse crossing (or one if an endpoint) are empty of old hits. This rules out a black triangle with one old side there, except possibly inside the projective chamber. The latter would require an old chord meeting no other old chord. At most $(2d+2k+X-p)/2$ pairs have neither neighboring interval occupied by an old single. This proves both inequalities.

## Spending the net gain

Write $g$ for the number of worsening events, so $\mu=a+b+2g$. Use $\alpha$ for the number of white odd multiple misses, $\gamma$ for black odd multiple misses, $R$ for singly missed black vertices and $B_2$ for those among the latter charged by two subsequent improvements in the singly missed sweep. The predecessor argument of 03 gives
$$
 a+b\le 2b-w+B_2+\alpha-\gamma,
 \qquad
 \mu\ge 2a+w+2g-B_2-\alpha+\gamma.
$$
Here the single white count is at most $2b-w+R+B_2$. If $P$ is a finite old vertex, write $h(P)$ for its number of separating lines. The term $2g-B_2-\alpha+\gamma$ is a sum of nonnegative contributions, each at least $h(P)-2$. Indeed for single black points $B_2$ costs at most one unit against two. For white odd multiple points, $(h-1)/2$ worsenings contribute $h-1$ before subtracting one. Even multiples give $h$ and black odd multiples give at least $h+1$.

Every marked interval runs through a triangle with a finite old crossing $P$. The other two lines meeting at its mixed endpoint consist of the second old line and one new line. The old vertex is finite since the first old line has a single direction. Both old edges at $P$ go out to infinity in the affine part containing $P$, one to the mixed endpoint, one across the single hit. Thus $P$ cannot be used by a second mark, since each old line has other finite old crossings. The sign vector of new forms at $P$ agrees up to reversal with that at an interior point of the marked interval, using continuity in the triangle and the absence of new lines through $P$.

## Counting levels

At each mark use an interior point on its black interval. Remove the $r$ opposite pairs of new forms for this count. Each pair contributed exactly one negative in either lift on $H$. The remaining $q-2r$ forms include all mixed directions. In the cyclic list of remaining directions with multiplicity, no gap contains more than two marks. Indeed each mark uses a mixed direction on the boundary of its gap, with at most one mark on each facing side.

For $X\ge2$ list the marks cyclically. Compare each to the mark $\lfloor X/2\rfloor$ positions farther along. Each connecting arc contains at least $\lfloor X/4\rfloor$ remaining form zeros counted with multiplicity. This follows because $j$ gaps contain at most $2j$ marks including both marks at the ends of the comparison. Each remaining form changes sign once over a half-turn. Thus the number of unequal signs in any two lifts of the compared points is at least $\lfloor X/4\rfloor$, since exchanging one lift replaces the count on one arc by the count on the other. Choose the lifts matching the respective vertices $P$. Each differing sign requires a negative at one end. Adding the comparisons yields, also trivially when $X=1$,
$$
 \sum_{P\ \mathrm{marked}} h(P)\ \ge\ rX+\tfrac X2\lfloor X/4\rfloor .
$$
Consequently
$$
 \mu\ge 2a+w+(r-2)X+\tfrac X2\lfloor X/4\rfloor.
$$

For $X=1$ use $w\ge e$ and $d\ge q/2-D/2-3k-1$. For $X\ge2$ use the second bound on $w$ and set $Y=2d+2k+X-p\ge0$. Since $d=q/2-D/2-3k-X+Y$ we get
$$
 \mu\ge 2a+q-D-6k+\tfrac32Y+r(X-2)
            +\tfrac X2\lfloor X/4\rfloor-4X .
$$
The last two terms together have minimum $-38$ (write $X=4j+s$ with $0\le s<4$). This proves the claims.

## Adding the incoming-edge estimate

One can keep unused capacities and high levels in the final combination of [03-nearseparation](03-nearseparation.md). This yields stronger necessary conditions **without restricting old parallels**.

* If any old single has a black interval ending at a double other than $TT$, then
$$
 \mu\ge 7q/12-3D/2-9.
$$
Thus the possible exception requires all old singles to face $TT$ doubles, in particular $m\le D$.
* If $X=1$, then
$$
 \mu\ge 11q/12-11D/6-2k-4.
$$
Together with the two-mark estimate, for $D=2,k=0$ this gives $11q/12-O(1)$.

The assumption $\mu<q-2$ is automatic for any counterexample to these bounds. Use the additional notation $A_2,\beta,u,D_L$ of 03. Put $F=\sum_P\max(0,h(P)-3)$ over all finite old vertices. In the count of worsening events,
$$
 2g\ge2(R+\alpha+\beta+\gamma+u)+F,
$$
since alternating events at a vertex of multiplicity $h\ge2$ include at least $\lfloor h/2\rfloor$ worsenings. Keeping the $-k$ term from the old affine defect gives the incoming and outgoing bounds
$$
 a+b\le (3a+D)/2-k+A_2+\gamma+2\beta-u,\qquad
 b\ge a+w-B_2-\alpha+\gamma.
$$
Thus $\alpha+2\beta+A_2+B_2\ge a/2-D/2+k+w+u$.
 In $\mu=a+b+2g$, insert the lower bound on $b$ and then on this combination to obtain
$$
 \mu\ge 5a/2-D/2+k+2w+F+3u+\gamma+2R-A_2-2B_2
 \ge 5q/12-4D/3+k+2e+F.
$$
The last step uses $A_2+2B_2-2R\le 2D_L/3$, $D_L\le3a-q/2+D$ and $a\ge(q/2-D)/3$.

If $X=1$ use $F\ge r-3$ and $d\ge q/2-D/2-3k-1$. For the first bound we claim
$$
 F\ge (r+X)/3-9.
$$
If $X=0$ but an old single faces an old double, the corresponding triangle has two finite old vertices. At either one the new signs agree up to reversal with the signs on the open interval, so $F\ge\max(0,r-3)$. If $X\ge1$, use
$$
 F\ge\max(0,X(r-3)+X\lfloor X/4\rfloor/2).
$$
This implies the claim directly for $r\ge4$. For $r\le3$ it suffices to check $X\le27$, since the floor is at least seven thereafter. For $X\le24$ the claim is automatic. For $25\le X\le27$ the estimate gives $F\ge rX$. Now $k+2e+F\ge(3k+d+X)/3-9\ge q/6-D/6-9$, proving the assertion.
