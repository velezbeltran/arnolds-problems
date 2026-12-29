# [1983-4](../../../catalog/1983/1983-4.json) · Small white faces at low affine defect

29 December 2026. Candidate structural restrictions. Suppose $n\ge8$ is even and the arrangement is projectively simple. Use [03-projective](03-projective.md) notation, with $D$ the black projective defect and $t=D-a$ after subtracting one unit for each black interval on the infinity line $H$ with two double endpoints. Call a black quadrilateral cut diagonally by $H$ a marked quadrilateral. Each other black nontriangle consumes at least one unit of $t$.

* At $t\le1$ there is no white projective triangle.
* At $t=0$ there are at most $D$ white projective quadrilaterals and at least six white projective pentagons. More precisely, when some interval of $H$ is not a marked diagonal, each maximal run of $r$ consecutive marked diagonals accounts for at most $2\lfloor r/2\rfloor$ white quadrilaterals.

For example, at 36 and excess 217, writing $j=D/3$ gives $j+z+t+3h=2$ by 03-projective. If $j=0$ all black faces are triangular, so again there is no white triangle. Otherwise $t\le1$. Thus no such arrangement is obtained from a projectively perfect one by a single triangle flip and a change of chart. A flip lowering the projective excess would create a white triangle. At twelve pairs necessarily $j=2$, $t=0$, and the second bound applies. Attainment at 217 remains undecided here.

## Neighbors along infinity

Represent the chambers by their signs up to simultaneous reversal. By the [sign metric](../proofs/00-flips.md), two distinct marked quadrilaterals bordering the same white chamber have distance two. Indeed the adjacent sides on the white chamber use distinct lines, and each adjacency changes one sign. On $H$ the distance between their interior intervals is the smaller of the two counts of intervening labels, counting doubles twice. Each arc begins and ends at a double crossing, so distance two requires consecutive intervals sharing a double vertex. The two labels at this vertex are precisely the sides on which the white chamber abuts these quadrilaterals. Their common point is therefore that corner of the white chamber if the two sides are consecutive. Since $H$ contains at least four arrangement hits, three marked quadrilaterals cannot all border one white chamber.

A white triangle has three distinct black nontriangular neighbors. Two triangles cannot share an edge because the other two lines of one would have both arcs from the edge endpoints to their intersection used up by the triangles, leaving no room for an additional crossing. If two neighbors were marked, their shared double vertex on $H$ would be a corner of the white triangle by the preceding paragraph. Each diagonal would end on the line carrying the opposite white side, since at the far end of the shared edge the quadrilateral continues along this line. These two endpoints on $H$ must be distinct, which is impossible. At least two neighbors therefore consume units of $t$.

## White quadrilaterals

Assume $t=0$. A white quadrilateral cannot have black triangles on opposite sides, by the [four-side argument](03-gluing.md). Both triangles would have to end at the same crossing of the remaining two lines, which would each then have only three crossings. Thus the white quadrilateral has at least two marked neighbors and hence exactly two. Its two marked sides must be adjacent. It is charged to the shared endpoint of their two consecutive intervals on $H$. At most two such charges lie at any endpoint, from the two white sectors.

A marked quadrilateral $Q$ cannot neighbor white quadrilaterals across two sides meeting at a finite vertex $V$. To see this write the endpoints of its diagonal as $B,C$ and let $b,c$ be the lines through $B,C$ respectively meeting at $V$. The white quadrilateral across the side on $b$ must also border the other marked quadrilateral at $B$, since $B$ is the only double vertex of $H$ on $b$. Write $A$ for the other end of that preceding diagonal. Its four sides are the two lines through $A$ and the two through $B$. Hence the white quadrilateral uses both lines through $B$, the line $c$ through $C$ and one line through $A$. Across its side from $V$ along $c$ lies the black triangle opposite $Q$ at $V$, whose third side must then be that line through $A$. Interchanging $B,C$ shows that the same third side passes through the other end of the following diagonal at $C$. These are distinct points on $H$, a contradiction.

Each marked quadrilateral thus has at most two such white neighbors, since any three of its sides contain two meeting at a finite vertex. Counting twice gives the bound $D$. In a run with $r$ marked diagonals the charges occur only at the $r-1$ internal endpoints. Consecutive endpoint counts sum to at most two by the same argument, proving the run bound. Finally, if $w_s$ counts white $s$-gons, Euler and black edge counting give
$$
 \sum_s (6-s)w_s=6+2D,
$$
so $w_3=0$, $w_4\le D$ imply $w_5\ge6$.
