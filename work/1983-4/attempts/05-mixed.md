# [1983-4](../../../catalog/1983/1983-4.json) · One mixed direction

Candidate improvement to the last section of [02-half](02-half.md)
at 5a878c03152d. Under its zero-defect hypotheses $q=2m\ge20$,
if there is a mixed parallel pair, then
$$
                              \mu\ge q-4.
$$
This is conditional on attaining the full affine ceiling.
I use the notation of that proof, including the local reductions
there and [03-half](03-half.md) at ac1e6f791eb6. The point is
that a unique high adverse crossing would force two ungrouped
white positions exactly half a projective cycle apart.

## Equality bookkeeping

Suppose $\mu=q-5$. The conclusion of 02-half already gives
$x=1$, $e=w=0$, $h=m-1$ odd at the marked vertex $P$, with
all other parallels in opposite new pairs. Indeed the even case
saves one extra unit and the final estimate before using $w\ge2e$
is $\mu\ge m+w+h-4$. Thus $m$ is even. Equality in the
first identity for $H$ in the stability section forces
$$
 A'=h-4,\quad T_0=R=Q=\gamma=u=0,\quad L=3\delta.
$$
The predecessor count $M$ there vanishes by 03-half.
In the corresponding estimate for $C$, use $h-4$ fewer
exclusions from $U$ since $P$ costs $h-3$ but is excluded
only once. Hence $C\ge\alpha-U+h-4$. As $C\le3\delta$,
comparison with $A'=U+W+3\delta-\alpha$ gives $W=0$.
Also $E=I=0$ by the improved $A'\ge3\delta-J-C+h-4$
and the joint bound.

Thus all misses are white, initial on every separating sweep,
and terminal, since a predecessor or successor in that sweep
would give a black swap by the nearest-swap argument.
Apart from $P$ there are only singles and triples, since any
second odd high miss permits another strict saving in $U$.

Consequently $s=2b$, $U=h-3$, $T_0=\alpha-b$ and
$a=b+\alpha=2\alpha$. Now $A'=h-4$ gives
$$
           D_L=3\delta=\alpha-1,\qquad m=5\alpha+1,
$$
using $C\ge\alpha-1$ and $C\le D_L$.

## The special apex

Write $F$ for the new line parallel to the old line $\ell$
and $N$ for the unique new single. Orient all new forms
positively on the chosen chamber. The two black triangles at
the mixed direction have sides $F,\ell,\ell'$ and $F,\ell,N$,
with $P=\ell\cap\ell'$. At $P$ both $F,N$ are positive, since
all $m-1$ opposite pairs contribute a negative in the lift of
the marked interval. Here and below take the lift through the
ordinary affine copy of $P$.

By saturation as in 02-uniform, all $2b$ unused lines are
regular, every active support has at most one old hit per
off-side gap, and every unused line receives one singleton exit.
Indeed there are $2b$ such exits and no regular line takes two.
The two old hits on $F$ from the marked triangle belong to one
gap, which cannot be supporting because its nonincident signs
are mixed. Thus $F$ is unused. This high gap and the singleton
gap are distinct because their sign counts disagree even up
to reversal. Hence both are double gaps.

By the sign-list argument of 02-uniform the high gap and the
unique empty gap flank $F\cap A$ for some $A$, the singleton
separator. Write $B$ for the other endpoint label of the empty
gap. Its pure black triangle has adverse apex $A\cap B$.
In the high gap the black side on $F$ between old hits is
positive, so at its end near $A$ the black side is negative.
Favorability gives $A$ positive there. In the pure triangle
$F$ is positive and both $A,B$ are negative, by favorability
at both endpoints. Thus $B$ was negative at $P$, and there
are $m-2$ nonincident negatives at the apex.


In fact $A=N$. Otherwise $A,B$ belong to different parallel
pairs since the pairs are opposite and hence favorable.
The end of the high gap across the mixed point is $F\cap N$
by the second mixed triangle. Hence $F\cap A$ is at the end
across the other old hit $F\cap\ell'$. This latter hit has
reversed affine lift since its edge from $P$ crosses infinity
at the old single. The lift stays reversed to $F\cap A$ and
then to $A\cap B$ because $F$ and $A$ each have a parallel,
so their infinity points cannot lie inside these edges.
At the reversed apex the mates of $A,B$ are negative and
each remaining pair contributes at least one negative. Indeed
in the usual affine chart opposite-oriented parallel forms
positive on a common chamber cannot both be nonpositive.
This would give at least $2+(m-3)=m-1$ negatives, impossible.

Thus the high gap has endpoint $F\cap N$ across the mixed
point, in the ordinary affine lift. The pure edge from here
to $N\cap B$ stays finite since the infinity point of $N$
is interior to its other incident edge toward $N\cap\ell$
in the second mixed triangle. The special adverse apex
$N\cap B$ is therefore at affine nonincident depth $m-2$.

## Ordinary groups of positions

On the old direction circle each exposed white wedge has a
white position, reduced projectively modulo $m$. They are
distinct since their incident pairs are distinct. We explain
the needed part of the grouping in 03-half, without using
its even spacing assumption for new directions.

Each of the $\alpha-1$ ordinary triples gives its own adverse
apex at affine nonincident depth two. Indeed its inward wall
is unused, as the interval is off-side. Its other interval
is a singleton exit, separated since a singleton and a triple
are not adjacent. Thus the two double gaps and the pure
base give the transition of 02-thirtysix. In its notation,
the triple negatives are $V,c,K$ with $V$ the wall and
$c$ the singleton separator, the apex is on $c,d$, and
the nonincident negatives there are $V,K$. These low
chambers miss infinity.

The apex sector with $c,d$ positive is prescribed, hence the
base and its inward interval are unique, proving distinctness.
Together with the special apex these exhaust $b=\alpha$.
In particular on either branch from an active supporting
side there is at most one ordinary apex, because it is the
third new crossing. A special apex may be farther out.

Assign to each ordinary apex the nearest internal white slot
on each of $c,d$ from the corresponding end of its supporting
side. These slots are distinct across assignments since the
saturated side carries one slot per adverse incidence, and
each is occupied by a singleton. With $t$ the white position
of the triple the two slots give positions
$$
                         t+\epsilon,\qquad t-2\epsilon
                      \quad(\epsilon=\pm1).
$$
For clarity, this is only the local rank calculation from
03-half. The crossings toward the apex from each side are
$K,V$, then the other apex line, by the pure triangle. On
$c$ the pair at the triple comprises the one hit between
$K,V$ and the first hit on the side, by the clear triangle
argument of 03-uniform. Its transposition therefore has the
rank at the side endpoint. The nearest internal slot is two
old hits farther in. From the apex to either internal slot
there are three old hits, one off-side and two on the side.
The apex gap itself is unchanged in either parallel sweep
since the transpositions are at the side endpoints or inside
the side. Indeed the only triple separators in addition to
their unused wall are the two supports incident to their
side-end transposition, and the special high miss transposes
only if separated by the line being swept. For the latter
qualification see below. The ranks on the two branches run
oppositely from the apex since both supporting sides are
toward the sector where the two incident forms are positive.
This proves the formula projectively, requiring no indexing
of new directions by uniformly spaced old gaps.


More explicitly, terminal misses have disjoint old pairs,
since each ray runs free to a white interval on infinity
and each old direction is incident with only one old white
interval projectively. Every parallel sweep toward a new
line thus performs disjoint swaps at exposed ranks. At the
ordinary apex on $c$, the old hit nearest the apex toward
the supporting side is one member of the ordinary triple
pair. Its partner is farther toward the side, so the apex
gap is not a transposition there. Its old sign vector is
therefore one at infinity. On $d$ this same gap cannot be
a transposition either. A reversed internal pair has a
sign vector not seen on infinity, since it changes just
one bit from a neighboring gap but not the bit crossing
to either of its two neighbors. This argument excludes
even a transposition from the special high miss.

## Two exceptional ranks

Orient the old projective ranks so that the marked white
gap is rank zero, its next endpoint is $\ell$, and the next
gap at rank one contains the direction of $N$. This last
fact follows from the second mixed triangle. White positions
are half the even ranks. The line $N$ is an active support
because of its adverse incidence. Travel along it from the
end on the mixed triangle toward the supporting side.
The first new crossings are $F,B$ and no old hit occurs up
to $B$. The remaining nonincident depth there is $m-2$,
so there are $m-2$ further crossings to the side, counting
the side endpoint. The first gap after $B$ is empty, and
each ordinary adverse apex on this branch removes two
further hits by saturation. Thus if there are $j$ such
ordinary apices, $j=0$ or $1$, there are exactly
$m-3-2j$ old hits from this infinity end to the side.


The transported ranks increase from one in this traversal.
Indeed $\ell$ is the last old hit, by the mixed triangle
edge through infinity, and no transposition involves $\ell$
because $N$ is positive at $P$. Hence the sweep from the
exterior starts away from $\ell$ in the old cyclic order.
Slot $j+1$ from this end of the side has rank
$$
              1+(m-3-2j)+2(j+1)=m.
$$
It exists and is unassigned. The possible ordinary apex
on this branch has consumed the nearest slot, and one on
the other branch would consume the farthest with a distinct
incidence. The additional incidence at the special apex
supplies the remaining slot. Thus the terminal position
$m/2$ is outside all ordinary groups, as is $P$ at zero.

Finally there are $3\alpha$ terminal positions, with
$\alpha-1$ groups of three and three ungrouped positions.
Each adjacency costs at least one unit of old defect by the
free-ray count in 03-half. Each ordinary group already has
one adjacency, exhausting $D_L$. It spans four consecutive
positions with both ends occupied, and nothing else can
occupy the skipped position. Between consecutive groups
or isolated positions one vacant position is required.
These blocks exactly use $5(\alpha-1)+2\cdot3=m$
positions, including their following vacancies. Therefore
the directed distance between any two ungrouped positions
is congruent to two or four modulo five. But $m/2$ is
congruent to three since $m=5\alpha+1$ is even.
This contradiction excludes equality at $q-5$.


## A further parity restriction

If $\mu=q-4$, then necessarily $m$ is even, $e=0$, $h=m-1$.
Thus for odd $m$ the mixed bound is $\mu\ge q-3$.

Indeed the inequalities in the last section of 02-half give
$$
  \mu\ge m+w+h-4\ge 2m+e-5 .
$$
If $e=1$ then equality throughout requires $w=2$,
$A'=h-4$ and $T_0=R=Q=u=\gamma=0$. But the second identity
for $H$ in 02-half would then give $\mu=m+A'$, incompatible
with $\mu=m+A'+w$. Hence $e=0$.

If $h=m$, then $w=0$ and $N$ is negative at $P$, since
the opposite pairs account for $m-1$ negatives and $F$ is
positive. In the lift from $P$ along the marked triangle,
the black sector of the other mixed triangle at $F\cap N$
has $F$ negative and $N$ negative. Indeed the $F$ side
changes at the mixed double, whereas $N$ retains its sign
right up to its own edge. Thus this mixed triangle uses an
equal-sign adverse sector. This is impossible at $w=D=0$
by the incidence count in 03-uniform.

Finally suppose $h=m-1$ even. Then the improved saving for a
black $P$ is $h-3$, so equality forces $w=0$ and
$A'=h-3$. The joint bound and the improved saving in
$A'\ge3\delta-J-C+h-3$ give $I=0$ as well. But two
nonterminal triple charges at $P$ would give an incoming
mark, as in the stability section of 02-half. Thus at most
one such charge occurs. Since $P$ still costs $h-2$ in $U$
and one in $W$ without serving as a predecessor, this saves
$h-2$, contradicting the value of $A'$.

