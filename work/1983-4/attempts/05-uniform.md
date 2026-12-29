# [1983-4](../../../catalog/1983/1983-4.json) · Combining the two counts on old polygons

29 December 2026 UTC. **Candidate necessary condition.** Assume that
the main affine ceiling for $2q$ lines is attained and $q\ge90$
is even. In the notation of [03-uniform](03-uniform.md), every
balanced split and every affine chamber satisfy
$$
                 27\mu\ge13q-890D .
$$
This improves the leading coefficient. It does not prove an
unconditional upper improvement. I use the local maximum argument
in 03-uniform at SHA-256 prefix fc377f8911ea and the free-ray count
of [02-uniform](02-uniform.md), with a joint estimate replacing
the separate charges to the old defect.

## Setting

Recall that the $q$ old lines form $L$, and the remaining $q$ form
$T$, with defining forms positive on the chosen chamber of $T$.
A finite old vertex has depth $h$ equal to the number of negative
new forms there. The sum of the depths is $\mu$. Positive-depth
vertices are misses, classified by old color in the sector whose
two rays point toward the chamber on the two incident old lines.
Call these directions inward, and their opposites outward.
Write the counts as follows.

| Incoming old color | Depth one | Odd depth at least three | Even positive depth |
|---|---:|---:|---:|
| white | $s$ | $\alpha$ | $u$ |
| black | $R$ | $\gamma$ | $\beta$ |

Suppose the proposed inequality fails. We have $\mu<q-2$, so
every old line has a retained finite old crossing inside the chosen
chamber. The reductions of 03-uniform apply with the new threshold.
Indeed $7q/12-3D/2-9\ge (13q-890D)/27$ for $q\ge90$. Thus every
old single direction faces a new double.
The number of opposite new pairs is at least
$q/2-D/2-(\mu-5q/12+4D/3)>6$, so chamber closures at depth
at most three miss infinity. Here $D=0$ or $2$ is the total
projective black defect.

Let $g$ count worsenings and $b$ adverse new crossings. Put
$$
 a=\mu-2g-b,\quad a_c=(q/2-D)/3,\quad
 \delta=a-a_c,\quad W=R+\beta+\gamma,\quad Z=s+\alpha+u .
$$
Write $D_L$ for old projective black defect, $k$ for old doubles,
$Q$ for noninitial white singles, and $w$ for the unused part
of initial capacity $2b$. The estimates of
[03-nearseparation](03-nearseparation.md) give
$$
 D_L\le3\delta,\qquad D_{a,L}=3a+D-2k,\qquad
 Q\le2R,\qquad s=2b-w+Q=a+b+R-\alpha+\gamma.
$$
In particular $b=a+w+R-Q-\alpha+\gamma$.
Retain the exterior count (1) of 03-uniform, that is
$$
 T_0=Z+W+k-3b-\tfrac32(Q-w)+15D\ge0.
$$

For the clean triple count it is useful to keep the exact
extra cost
$$
 U=2(g-R-\beta-\gamma-\alpha-u)\ge0 .
$$
Each odd white miss of depth at least five costs at least one
extra worsening. Each black miss at depth at least three also
costs at least one extra worsening. A nonterminal white triple
sends a charge to such a black
miss by the first-subsequent-swap rule of 03-nearseparation.
Every one of its three separating forms stays negative farther
along the outward wire. A black miss can receive at most two
such charges. Thus at most $U$ of the $\alpha$ vertices are
either deeper than three or nonterminal triples.

## Counting predecessors and the surviving local constructions

Assign the $Q$ noninitial white singles to their last neighboring
black predecessors in the singleton sweeps. Also assign each
terminal white triple with a predecessor to one such black
predecessor, by the latest swap on either wire before it in a
full outward sweep of a separator. These assignments use actual
old edges. In the singleton case the segment stays inside the
same convex singleton chamber. In the full sweep no intervening
old crossing on the wire can be skipped. In both cases the
incident edge runs outward from that black miss and inward from
the white miss.

Let $J$ count black misses receiving two of these assignments.
At most $W+J$ assignments are possible. A clean triple means a
terminal white triple with no predecessor in any such sweep.
Their number is at least
$$
 \alpha-U-W-J+Q .
$$

Apply the local maximum construction of 03-uniform to each
clean triple. Write $C$ for the number surviving all discards.
The proof there, before replacing $5w/2$ by $3w$, gives
$$
 C\ge\alpha-U-W-J+Q-\tfrac52w-30D .
$$
For clarity, the $w$ costs are at most $2w$ for nonempty
flanks at adverse crossings and $w/2$ for two empty minima
without either label carrying an internal white slot. The
$D$ costs are $4D$ on the inward polygons, $4D$ on adjacent
intervals, $8D$ at minima, $2D$ at adverse chamber corners,
$4D$ for the extra hits beyond a supporting side and $8D$
for the first white slot. The output of each survival is an
unbounded old black face with two bounded edges, one inward
from the clean triple and another inward from an initial
white singleton.

## A common charge to old defect

Let $E$ be the number of nonfree outward rays of white misses
whose first old crossing is a white miss. Equivalently these
are finite edges from one white miss outward to another. I claim
$$
                    E+J+C\le D_L. \tag{1}
$$
Use the unique old black polygon at each such edge. Within
one old black polygon write $j$ for its number of sides, $e$
for these oriented edges, $m$ for the corners marked by $J$
on their outgoing sector, and $c$ for surviving constructions
assigned to it. Each mark has two white neighbors along finite
edges pointing away from the mark, so the marks are nonadjacent.

First suppose $c>0$. This polygon has at most $j-2$ bounded
edges since infinity cuts it or touches a vertex. The $c$
constructions use $c$ different bounded edges inward from the
triples, and at least one further bounded edge inward from a
singleton. Indeed the opposite endpoint of every such edge
is retained. To see this, if there were a miss between one
of these vertices and the first retained crossing, one of
its separating forms would also separate the given vertex.
This would give a predecessor, contradicting cleanness at
the triple or initiality at the singleton. Thus none of these
edges occurs among the $e$ oriented edges or the $2m$ finite
edges at marked corners, all having missed endpoints. We
obtain $c+1+e+2m\le j-2$.

For $c=0$ apply the oriented-edge proof in 02-uniform with
these more general marks. Here are the details, as a mark
now need not be singly missed. Every white corner of the
specified kind uses one inward and one outward ray of its
old black polygon. A finite edge between two such corners
is oriented, since two inward rays would have a retained
crossing between them and two outward rays cannot point
toward one another. An edge between them crossing infinity
uses two outward rays.

* For $m\ge3$ at least $2m\ge m+3$ edges are unavailable.
* At $m=2$ the two neighbors between the marks on either
  intervening chain must use outward rays along that chain,
  since both use their inward rays at the marks. They cannot
  coincide or be linked by a completely oriented chain.
  Thus at least five edges are unavailable.
* At $m=1$ the same argument requires a break in the
  complementary chain. With only one break, both ends of
  the exceptional edge are white misses. That edge crosses
  infinity and all others are finite with all vertices
  finite. This contradicts the affine-chart signs along the
  boundary of a convex lift. At least four edges are unavailable.
* At $m=0$, if every corner is a white miss, balance of
  inward and outward rays makes every edge oriented. But a
  form separating the starting vertex decreases strictly
  all the way along the oriented cycle. Otherwise, having
  fewer than three unavailable edges requires exactly one
  exceptional corner. The other corners form an oriented
  path from $X$ to $Y$. The edge to the exceptional corner
  from $X$ goes inward, hence is finite because it points
  toward a retained crossing. The edge from $Y$ to the same
  corner is finite by chart signs. A form separating $X$ must
  be larger there than at $X$ along the inward ray, yet it
  decreases along the path and on the outward ray from $Y$.

Thus $e+m+c\le j-3$ in every case, establishing (1). Note
that the two neighbors of a mark are distinct even in the
new assignment because each successor is assigned only once.

## Combination

The free-ray count gives $2Z\le D_{a,L}+2W+E$. Each free
outward ray at a white miss charges a distinct bounded edge
on an unbounded black piece. Each nonfree one either ends
at a black miss, of which there are at most two such arrivals
per vertex, or contributes to $E$. Put
$$
 A=\tfrac52w+U+W-Q+3\delta-\alpha+30D,\qquad
 L_0=3a+D-2k+2W+3\delta-2Z.
$$
By (1) and the lower bound for $C$, we have $A\ge E$.
Also $L_0\ge3\delta-E\ge0$. Thus $A+L_0-3\delta\ge0$.
Using $Z=a+b+R+\gamma+u$ and
$\mu=a+b+2(R+\alpha+\beta+\gamma+u)+U$, expansion gives
$$
\begin{aligned}
27\mu={}&17A+15T_0+4(A+L_0-3\delta)+5L_0\\
        &+13q-890D+78R-\tfrac{63}{2}Q+57u+78\gamma+6U+3k .
\end{aligned}
$$
All terms outside $13q-890D$ sum to a nonnegative number since
$Q\le2R$. This contradicts the supposed failure.
