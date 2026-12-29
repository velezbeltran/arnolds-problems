# [1983-4](../../../catalog/1983/1983-4.json) · Mixed pairs at the last possible depth sum

Candidate extension assuming [05-mixed-even](05-mixed-even.md)
at 21a054c3 and its dependencies. If $\mu=q-3$ under those
hypotheses, then $m$ is even. Thus for odd $m$ the presence
of a mixed pair forces $\mu\ge q-2$.

## Reductions valid for both parities

Let $P$ have depth $h$, and subtract the saving $S=h-4$
for odd $h$, or $S=h-3$ for even $h$, as in 02-half.
Write $K=\mu-m-S$, $A_0=A'-S$ and
$G_0=A_0+L-3\delta+R$. The two equations of 05-mixed-even
now have left sides $K,4K$ respectively. In particular
$$
              3w/2\le K\le2+e,\qquad w\ge2e .
$$
Thus $e\le1$.

In fact $w=e=0$. If $e=1$ then $w=2$. Both black sectors
of the same-facing pair at infinity are mixed triangles with
one old side, hence consume all four available nonempty
adverse flanks. They are at high level by the opposite pair
bound. If $e=0$ and $w>0$ then $w=1$; in this case there
are no nonempty adverse flanks. Indeed any such flank
belongs to a mixed triangle at this adverse sector and needs
a nonempty adverse flank on the other incident line as well.
Both flanks are off-side since black corners inside the
distinguished chamber are impossible. But each line with
such a flank requires positive individual waste by 03-uniform.

In either positive-waste case, the charges for low-level
nonempty flanks in 05-half disappear. Keeping the charge
$w/2$ for empty minima gives $A_0\ge3\delta-J-C+w$,
hence $G_0\ge w$. Thus $K\ge5w/2$, impossible in both
cases. In particular $N$ is positive at $P$ by the mixed
triangle argument of 05-mixed. Hence $h=m-1$.


Now $K\le2$, so $u=\gamma=0$ and $2R-Q\le1$. By the
exterior identity, $Z+W$ is divisible by three, so an odd
$Q$ would force $T_0\ge3/2$ and $2R-Q/2\ge3/2$. Thus
$Q=2R$ and $T_0=0$. As in 05-mixed-even, the $2b+2R$
white singles must give exactly $2b$ singleton exits and
$2R$ pure old outward triangles. In each such triangle
the middle vertex in the singleton sweep is a black single,
the last a white single. Indeed the triangle is white in
the old coloring and the two rays facing inward at the
last vertex bound that triangle. The edges from first to
last are distinct since a given full edge has just one
incident black triangle. Each black single receives at most
two charges at the middle vertex, hence all receive two.
Consequently $E+I\ge3R$, whereas the joint estimate gives
$E+I\le A_0+R\le K\le2$. Thus $R=0$ and all unused lines
receive a singleton exit, forcing $\lambda=0$.

## Odd m

Suppose $m$ odd. Then the black miss $P$ has even depth
$h=m-1$ and $K=A_0=1$. Write $U_0=U-(h-2)$ and
$\beta_0=\beta-1$. Since $A'=h-2$,
$$
             3\delta=\alpha-1-\beta_0-U_0 .
$$
In counting clean triples, $P$ can receive at most one
nonterminal charge plus one for an incoming mark there.
Elsewhere the $U_0/2+I$ argument applies, counting only
the remaining incoming marks. There are no predecessor
assignments by $\lambda=R=\gamma=0$. Thus
$$
 C\ge\alpha-1-U_0/2-I,\qquad
 C+E+I\le D_L\le3\delta .
$$
It follows that $U_0=\beta_0=E=0$ and all bounds here are
equalities.


In particular the full $1+I$ arrivals possible at $P$ are
needed for nonterminal triples, so all singletons are terminal.
The special apex and its slot argument from 05-mixed-even
apply unchanged: the $m-1$ negatives at $P$ still come
from the opposite pairs, and the two slots at distance
$m-1$ old hits from the common apex are terminal singletons.
Here rank zero at the marked gap is old black instead of
white. Rank one at the apex is white, so the two slots at
ranks $1\pm(m-1)$ are again adjacent white positions
projectively.

This gives $C+I+1\le D_L$, a contradiction. To detail
the additional charge, $I$ is at most one, at $P$, with
two bounded edges from nonterminal triples. These edges
are disjoint from the retained-endpoint edges at the $C$
clean triples and the two adjacent terminal singletons.
On a polygon used by $C$, the edges at clean triples and
at least one extra singleton edge were required already,
with at most $j-2$ bounded edges for a cut polygon with
$j$ sides. The two terminal singleton edges increase that
minimum by at least one on their common polygon, and the
incoming mark adds two more wherever present. On a polygon
without a clean triple the ordinary incoming-mark bound
suffices unless it also carries the two singleton edges,
in which case there are at least four bounded edges and
two further sides. A polygon with just the singleton pair
has at least two bounded edges and two further sides.
This proves the claimed charge.


## Even m with no black misses

Suppose $m$ even and every miss white. Then
$U_0=U-(h-3)$ is even and
$$
    3\delta=\alpha+1-U_0,\qquad b=\alpha,\quad a=2\alpha .
$$
Every miss is terminal by the subsequent-swap rule and all
ordinary triples are clean. The special singleton adjacency
of 05-mixed-even requires $D_L\ge C+1$, where
$C\ge\alpha-1-U_0/2$. Thus $U_0\le2$.

Suppose $U_0=2$. There is exactly one white miss $Y$ of
depth five apart from $P$ and the ordinary misses. Then
$m=5\alpha+1$, with $\alpha$ odd, so $m\ge16$.
We show this also leads to a contradiction. The inward
triangle at $Y$ has a separator $V$ for its new side,
because all old rays are clear to the chamber. Its unused
line has two double gaps, one for the singleton exit and
one for this triangle, since the two chambers are not
adjacent. The sign-list rule in 02-uniform again gives a
pure base adjacent to this latter gap. The pure triangle
has $V$ negative and both its apex labels positive.
Its apex $O$ has nonincident depth four, since the singleton
separator changes from negative to positive in going along
$V$ from the triangle at $Y$ to the pure triangle, with
$V$ itself negative on both interiors. All parts of this
construction are finite by the opposite pair bound. This
apex is distinct from the special apex and the $\alpha-2$
ordinary apices by depth, so there are no others.

At $O$ the old sign vector is the gap on infinity next
to the terminal position of $Y$. Indeed the pure triangle
lies just past one of the hits of $V$ on the two incident
wires, so relative to the outward sector at $Y$ just the
other old sign has changed. Thus its old rank is $2t\pm1$,
where $t$ is the white position of $Y$.


As in 05-mixed, no transposed gap can have this sign
vector, since all swaps are disjoint and exposed. Transport
the ranks toward both supporting sides. Assign to $O$
the $(j+1)$st internal singleton slot from each such end,
where $j$ counts nearer adverse vertices on that branch.
This orders the incidences by depth on each branch. The
ordinary and special slots are still first and last on
their branches when present. The old-hit distance from $O$
to either slot is $4-1-2j+2(j+1)=5$ by saturation.
Consequently the two assigned terminal positions are
$t-2,t+3$ or $t-3,t+2$.

The $\alpha-2$ ordinary groups of 05-mixed still apply,
using their first slots. Together with the special pair
their adjacencies exhaust $D_L\le\alpha-1$. Thus neither
$t$ nor its two assigned positions has an occupied neighbor.
There must be two consecutive vacancies between $t$ and
its assigned position at distance three. But $3\alpha$
occupied positions with exactly $\alpha-1$ adjacencies
form $2\alpha+1$ runs, requiring all $m-3\alpha=2\alpha+1$
vacancies separately. This excludes $U_0=2$.

The remaining all-white case therefore has $m=5\alpha-1$,
$\alpha$ odd. The $\alpha-1$ ordinary groups and the special
pair give $\alpha$ adjacencies. At least one further adjacency
is necessary by the vacancy count, and $D_L\le\alpha+1$
allows exactly one. Thus no two vacancies are consecutive.
This is a necessary pattern only.


## Even m with black misses

Suppose $m$ even and $\beta>0$. Now put $U_0=U-(h-3)$ again.
Then
$$
 A_0=2,\qquad b=\alpha+\beta,\qquad
 D_L\le3\delta=\alpha+1-\beta-U_0 .
$$
The clean count gives $C\ge\alpha-1-U_0/2-I$ so
$$
               \beta+U_0/2+E+J\le2.
$$
The cases are thus one or two black doubles at depth two,
possibly a further white depth five when there is just one
double, or one black miss of depth four.

In the last case equality in the clean count forces all its
possible $1+I$ arrivals to be from triples. All singletons
are terminal. In the other cases a nonterminal singleton
must charge a black double by the subsequent-swap rule.
At most one singleton charges each double, using adjacent
intervals at the inward wall as in 05-mixed-even. The
charging singleton uses the first internal slot of an end
with a depth-one adverse apex, by exactly the same argument.
For clarity the other axis of the double goes through to
the supporting side without meeting an earlier double: that
would have the very same two separators by monotonicity
and hence a shared segment without a new crossing. This
contradicts the inward triangle with a new base, since
$P_L=0$. A second singleton on that other segment would
use a third internal interval. Thus the two special-apex
slots are terminal also in these cases.

As in the odd case, these slots give the additional charge
$$
                    E+I+C+1\le D_L .
$$
Indeed for a depth-four black miss the possible incoming
mark uses triple neighbors. For depth-two doubles no
incoming mark occurs and at most one $E$ edge needs
counting. That edge has both endpoints missed and cannot
coincide with any of the two edges from the terminal slots
to retained vertices. On a polygon carrying these two
edges, adding the one $E$ edge requires another side.
This proves $\beta+U_0/2+E\le1$.


It remains to exclude $\beta=1$, $U_0=E=0$. Write $Y$ for
the double and $X$ for the single charging it, necessary
by $2Z=3a+1$. Use the unused support $V$ and active
support $A$ as in 05-mixed-even. All other white misses
are terminal, and in addition to $Y$ the only possible
noninitial miss is $P$ since $\lambda=0$. The old affine
defect is exhausted by the $2Z-1$ free rays. In particular
every bounded old black face is triangular.
The parameters give $D_L=\alpha$ and $m=5\alpha+3$,
with $\alpha$ odd.

### The missing position

We give the local calculation as in 03-exhaustion, checking
also possible contact with $P$. Call the wires at $X$
$f,j$ and those at $Y$ $c,j$. On $V$ they occur in order
$c,j,f$ starting from $A$, and on $A$ in order $c,f,j$
from the $V$ end by the first-slot calculation. Thus
sweeping outward from $A$ these three go from $c,f,j$
to $c,j,f$ to $j,c,f$. No later swap can touch $f$ since
$E=0$ and its only possible first successor would be a
white miss. Nor can a later swap touch $c$, now between
two labels it cannot swap with. Indeed the old incoming
black face at $Y$ has the finite side $YX$, not charged
by a free ray. Thus it must be bounded by defect exhaustion
and is triangular. Its third vertex $f\cap c$ has retained
vertices between it and $X$ if it is missed, since it is
inward on $f$ from $X$ and $X$ is initial. That contradicts
the edge to $X$. Thus it is retained.


Orient the local numbering from the $V$ end of $A$ into
that side. Let $x$ be the white position at the rank of
$X$, now between $c,f$ at infinity. It cannot be a terminal
position since $c\cap f$ is retained. Let $a$ be the
partner of $A$ at the depth-one apex on the other side
of $V$. The slot nearest the apex on $a$ gives a terminal
position $x-2$. To check rank transport, the old gap at
that apex is two hits from the slot on either support.
If its rank on $A$ is unchanged, it has the old sign
vector from infinity, and the same rank on $a$ since
all swaps there are disjoint exposed swaps. The only
alternative is a swap at $P$ at the apex rank itself,
possibly touching $j$. Then the apex has the old sign
vector obtained by reversing the two incident signs from
the exposed white gap at $P$. This gap too must transport
with the same rank on $a$. Indeed its modified vector
is not on infinity, and $a$ separates neither $X$ nor
$Y$ since $a$ differs from $A,V$. The exposed swap giving
that vector on $a$ is unique: in a cyclic list of sign
vectors with successive changes of distinct labels through
a half-turn, reversing the two labels bounding a gap gives
a vector differing in one sign from just the two neighboring
gaps. This identifies the central gap for $q\ge6$.
The two measured rank changes from the apex are opposite
as before, giving $x-2$.

The ordinary groups persist. Their clean triple and
two terminal slots are disjoint from $X$ and the special
slots. In particular no depth-one and depth-two adverse
apex can use the same end, since they would be consecutive
and violate the saturated gap rule. The ordinary apex
gap is unchanged on the support with the clear triple
hits, and on its mate by the same sign-vector argument.
If the mate is $A$, the only swaps other than isolated
ones affect just the three hits from the opposite end or
the gap preceding those hits, away from this apex.


As $D_L=\alpha$, the ordinary groups and the adjacent
special pair already exhaust the adjacencies. Besides these
groups and the pair there are just two isolated positions
$P$ and $x-2$ (or $x+2$ in reversed order). Including
one vacancy after each block uses
$5(\alpha-1)+3+2+2=m-1$ positions. The distance from $P$
to the first special position in the original numbering
is $m/2\equiv4\bmod5$. Thus this portion of the circle
must contain the second isolated position and no spare
vacancy: the possible residues are $2,3$ without it and
$4,0$ with it, depending on whether the spare vacancy is
included. But an isolated position there must have an
occupied position at distance two on both sides. This
contradicts the missing position $x$.

Thus equality $\mu=q-3$ requires the all-white case
$m=5\alpha-1$ above.

