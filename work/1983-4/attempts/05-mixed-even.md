# [1983-4](../../../catalog/1983/1983-4.json) · Remaining parity for a mixed pair

Candidate sequel to [05-mixed](05-mixed.md) at 763dbf0a,
using [02-half](02-half.md) at 04aac8ea. Under the same
zero-defect mixed hypotheses I get
$$
                              \mu\ge q-3.
$$
By 05-mixed it remains only to exclude $\mu=q-4$,
$m$ even, $h=m-1$ and $e=0$ in its notation.

## One unit of slack

Put $A_0=A'-(h-4)$ and $G_0=A_0+L-3\delta+R$.
Both are nonnegative as in 02-half and its two identities give
$$
\begin{aligned}
  1&=A_0+T_0+2R-Q/2+u+2\gamma,\\
  4&=6w+4G_0+8(2R-Q)+20\gamma+16u .
\end{aligned}
$$
Thus $w=u=\gamma=0$, $Q=2R$, $R\le1$. The exterior identity
of 02-hull gives $2(Z+W)=3(P_L+P_T)$ since there are no
old doubles, no all-negative misses and no quadrilaterals.
Thus $T_0=Z+W-3b-3Q/2$ is a multiple of three and vanishes.

In fact $R=0$. Apply the interval count of 03-half to **all**
white singles. As noted there, the at-most-one exit rule
requires no terminality, and the pure old alternative costs
at most $2R$. Thus the $2b+2R$ singles require at least
$2b$ exits on the $2b$ regular unused lines, so $\lambda=0$.
If $R=1$, two pure old triangles must occur at white single
outward sectors. Their earlier remaining vertex in the
singleton sweep is black and therefore the unique black single.
Their later one is another white single. Each outward origin
therefore precedes the black single and its other neighbor
follows the black single, so the two white-white edges are
distinct. Thus both contribute to $E$, and both arrivals at
the black single give $I\ge1$. But the joint bound gives
$E+I\le A_0+R=1$.


Write $U_0=U-(h-3)$, nonnegative and even. Then
$$
 A_0=1,\quad b=\alpha+\beta,\qquad
 3\delta=\alpha-\beta-U_0 .
$$
Apart from $P$, use the $U_0/2+I$ exclusions of 02-half,
with no predecessors charged at terminal triples since
$\lambda=R=\gamma=0$. This gives
$C\ge\alpha-1-U_0/2-I$, hence
$$
                   \beta+U_0/2+E+J\le1
$$
by the joint bound. Thus either every miss is white, or there
is precisely one black miss $Y$, of depth two. In the latter
case $I=0$ since no nonterminal white triple is possible
and two incoming singletons would use both intervals at the
inward wall of $Y$ in addition to its own interval. Indeed
the crossing of a wall on an edge from a singleton to $Y$
uses consecutive intervals on opposite sides of that wall,
as in 03-exhaustion. There is no pure old triangle since
$P_L=Q=0$, and the inward triangle at $Y$ uses a separator
by its two retained old rays. Exactly one singleton $X$
is nonterminal in this case. At least one is needed since
$2Z=3a+1$ by substitution, and every nonterminal white
miss must precede a black miss by the subsequent-swap rule.
Thus in all cases $I=0$ and all white misses except possibly
$X$ are terminal.

## The two singleton slots at the special apex

The proof of the special apex in 05-mixed still applies.
It used only $h=m-1$, the two mixed triangles, saturation
and the one exit on each unused line. In particular the
adverse apex $O=N\cap B$ has affine nonincident depth
$m-2$ and its old sign vector is that of rank one on the
old direction circle, by moving through the mixed triangle
to $F\cap N$ and then along the pure edge to $O$.


On either apex line from $O$ toward its supporting side,
let $j$ count other adverse crossings along this segment.
They are all at smaller nonincident depth. There are
$m-2$ new crossings including the side endpoint, and
$m-3-2j$ old hits by saturation. Associate to the special
apex the $(j+1)$st internal white slot from that end of
the side. There is such a slot because each adverse
incidence gives one. The old-hit distance from $O$ to this
slot is $m-1$ on either line.

Both such slots are occupied by terminal singletons. We
check the only possible exception $X$. As in 03-exhaustion,
its exit and the inward triangle at $Y$ share the hit on
an unused line $V$, so this is a triple gap. Hence $V$
has an empty supporting side, and this gap neighbors it
at the crossing with the singleton separator $A$ since
only $A$ is negative among the other new labels in that gap.
The empty side is a pure base, so on $A$ this branch has
an adverse apex immediately after $V$, at nonincident depth
one. The slot of $X$ is the first one from this end. To see
the order, the shared hit on $V$ is the middle of three.
The interval at $Y$ comes first from $A$ since the black
side of the gap begins on the positive side of $V$ by
favorability and reverses at the first old hit. From $V$
to $A$ through the singleton chamber only the last two of
these three wires transpose, at $X$. Indeed the first goes
straight through to $A$ without a swap, since a swap there
would give a second incoming singleton at $Y$. The other
two have no earlier swap from $A$ since $X$ is initial.
All three meet $A$ on its side by convexity along the
segments to retained crossings. The triangle from the
first wire back to $A\cap V$ is clear, as is the region
between these three wires apart from their stated swap.
Thus $X$ occupies the interval between the second and third
hits on $A$. This slot is distinct from either special slot
even if $A$ serves both apices.


The ranks from $O$ toward the two slots run in opposite
senses because both branches point toward the sector where
both incident forms are positive. Here one can transport
old ranks by parallel sweep on either supporting line.
Its old crossings are finite: neither support is $F$.
At $O$ the rank is the actual old gap since this sign
vector occurs on infinity. Explicitly on the half-circle
through the exterior of the support, the gaps start at one
tangent end and pass through the old directions once each.
Their distances in signs from the starting gap equal their
ranks. On the complementary half-circle the same distances
count in reverse cyclic sense. The lift of rank one at $O$
is in the exterior semicircle or its boundary for each line:
it is the limit toward the $N$ direction in the second
mixed triangle and the form $B$ is negative there by the
pure base $F$. Thus it transports with the exterior convention.
At the slots, each exposed single transposes its pair in
isolation in the sweep on its separator, so keeps the rank.
Consequently their positions are
$$
            (1+(m-1))/2=m/2,\qquad
            (1-(m-1))/2\equiv m/2+1\pmod m.
$$


This adjacency gives $D_L\ge C+1$. Indeed in addition to
the edges charged at the $C$ clean triples, the two special
singletons charge distinct bounded edges at the intervening
old black gap by the free-ray argument. These edges cannot
be triple edges, since their opposite endpoints are retained
for a clean triple. Each face charged at triples already
has at least one other bounded edge from a singleton by the
local construction. Thus even on a common face one extra
defect unit is required. Substitution gives
$$
       \alpha-\beta-U_0\ge D_L\ge C+1\ge\alpha-U_0/2.
$$
So $\beta=U_0=0$. All misses are terminal, $b=\alpha$,
$a=2\alpha$ and $m=5\alpha$.

## Last positions

Now the ordinary grouping of 05-mixed applies unchanged,
giving $\alpha-1$ groups of span four and one internal
adjacency apiece. The two special singleton slots are
ungrouped since all ordinary incidences are nearer their
supporting ends. The only other position is $P$ at zero.
The ordinary adjacencies and the special adjacency exhaust
$D_L\le\alpha$. Thus the groups of length four, the adjacent
pair and the isolated $P$ each need one vacancy after them.
This takes $5(\alpha-1)+3+2=m$ positions, leaving no further
vacancy. The distance from zero to the first position of
the adjacent pair must therefore be two modulo five.
But $m/2$ is a multiple of five as $m$ is even. This is
the required contradiction.

