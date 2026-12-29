# [1983-4](../../../catalog/1983/1983-4.json) · Audit at twelve intrusions

29 December 2026 UTC. **Pass for the conditional exclusion of
$\mu=12$ at 36**, reviewing [03-twelve36](../attempts/03-twelve36.md)
at SHA-256 prefix f49e32574c7d. I use the incoming and outgoing
estimates reviewed [at 32](05-mu-audit.md) and the isolated-triple
and apex arguments checked [at eleven](05-ten36.md). This review
does not establish an unconditional ceiling improvement.

## Ledger

The upper bound of three worsenings gives at most three multiple
misses, each of depth at most seven. The direct marks count
[used previously](05-marks.md) works unchanged. Even allowing
four interior or singleton marks at $r=0$ gives at most seven.
At $r=1$ the residual zero gap contributes at most two singleton
marks. For $2\le r\le5$ at least four multiple marks are needed.
At six and seven the required products $r(9-r)$ are 18 and 14.
At eight even one mark costs too much depth. At nine no missed cell
meets infinity.

I checked the exterior lower bound including slack. A nonslack
endpoint of an adverse incidence suffices because the two black
sectors are triangles, and the first vertex along either direction
is new. There are at most two slack labels, so at most one adverse
crossing can lose its two guaranteed pure triangles. A singleton
chamber carries only arcs starting from the supporting side.
Indeed an old line meeting that chamber also meets the central
one, and the segment between the two points crosses only the
common separator. In the chamber the other old arcs move by
adjacent swaps with the same order convention. The first closure
of an internal white rank is initial, by triangularity across
the support. Each later closure cuts off another pure triangle.
No new wall can intervene between two such closures on the same
rank because their connecting old chains lie in the convex
singleton chamber. Such closures count different faces even
at different ranks, as the rank is constant throughout
a face. This gives the $Q$ term with no overlap.

I reran the integer loop. The bounds on $a,b,g$ and the
multiplicity budget allow every actual tuple. The only reason
to discard $R<g$ with no multiple is that every worsening would
then be a black singleton. Direct substitution from $k_*=a+b$
gives $s$ as in the code. The five rows consist of the two
choices of color for the double in the black-singleton row,
three black doubles, three white triples, and one quintuple
with one triple.

## First four rows

The opposite face on $XS$ in the five-swap diagram is distinct
from both charged faces and so triangular. Its continuation
along $A$ inward from $X$ must meet a finite old vertex by
retention. Two adjacent finite edges imply a bounded triangle
since an infinity cut cannot cross only the third edge. Thus
the third vertex follows $S$ on $D$. It must be black by the
incoming-color rule for a triangular face. The other forced
black vertex must be different since the two lines already met
at $R$. Neither color of the double permits this.

In the three-double row no successor of a double is possible.
A successor would have the same two negative labels. The old
triangle using this edge must be bounded, again using a
retained vertex inward from the second double. Its third
vertex lies between the two in an outward sweep of a common
separator and also has exactly the two negative labels.
The swaps on a shared wire at the first and middle vertices
must then have opposite colors. This rules out a cycle of
black adjacencies. All nine free-ray charges are necessary,
giving three singleton predecessors each with one free ray.
The unused-line allocation forces each intervening line to
have a triple gap. The pure base on its empty side uses an
adverse apex with just that unused label negative in the low
lift. Thus no two such bases use that apex. A support used
at both ends has distinct first slots there, by saturation.
This verifies the distinct terminal assignments. The rank
comparison has no changing apex gap, since doubles use black
ranks. I enumerated the translated and reflected three-element
sets directly. Only $\{8,1,2\}$ can take 8 after choosing
$\{0,6,7\}$, leaving an impossible consecutive triple.

I tried to defeat the unsaturated case by using both ends of
one inward gap for the same adjacency. Its endpoints meet
different old axes first, since the double gap contains the
two intercepts of the triple. The clear triangles on the
corresponding supports put these two different wires at their
first off-side hits. Hence the side-facing wires are different
too. Each is the one charging its side's intervening gap after
the terminal swap. So if both labels have slots, the adjacencies
at the triple are on opposite ends of the transported pair.
The maximum argument only requires $w\le1$, isolation of each
triple, and empty flanks. With $w=1$ each adverse crossing still
gives both pure triangles, filling the exterior count and
ensuring all these flanks are empty. Each multiple therefore
requires at least one adjacency with a singleton. All terminals
are distinct. Exhausting the twelve charges ensures each black
gap is covered because an old single-to-single slice always
leaves at least one finite edge. Thus there are exactly three
adjacencies, and there must be a pure minimum beside each
inward gap. This pure base is on the side with $V$ negative
and both incident endpoint forms positive, since both endpoints
are favorable. At its apex precisely two other forms are
negative. This specifies just one sector per adverse vertex
in the low lift. Sharing such a sector forces the same base
on the same line, with the two double gaps at opposite ends
of the empty interval. Their terminal ranks differ by two
individual old hits and so are adjacent, a fourth adjacency.

## Final row

The inward and outward bases at the same apex serve misses
at the same depth because changing one endpoint label takes
the two opposite sectors to the same count of negatives.
There is only one miss at each such depth. Two adverse
crossings on one branch would force the intervening base
label to carry two distinct empty gaps. The clear triangle
at the inward base only needs isolation on both wires and
the last double gap, even at depth five. The nearest slot
is $h$ individual hits away from the apex. Dividing the
differences of those ranks by two gives $m-1$ and $-m$
relative to the exposed rank in positive sense.

In dual coordinates with the origin inside the chamber, each
support normal is a strict convex hull vertex. A negative
nonincident label at the adverse apex belongs to its open
normal half-plane. If outside the arc, its segment to the
farther endpoint, together with the origin, encloses the
nearer endpoint, impossible. The outward base is in the same
arc by the opposite endpoint changes. This fills every
position. The forward and backward counts on the unused
lines pin the empty gaps at $10-h,7+h$, forcing the extreme
indices next to $c,d$. For the quintuple I get gaps $5,6,9$
and $7,12,13$ on the two bases. Directly iterating $t=1,\ldots,8$
and both senses left only $t=5,e=-1$. The lower lift conflicts
at base 7, the upper lift gives $K=15$.

## Computation

I compared [03-words36.cpp](../experiments/03-words36.cpp)
d31b9c52e133 and [03-ranks36.py](../experiments/03-ranks36.py)
d2179f0de5bc with their ten-intrusion versions. I checked
the positions, complementary right ranks, old pairs at the
two multiple misses, backward position sets, cumulative hits
and prescribed adverse levels. I independently searched from
the reversed order, undoing blocks by swaps $i+1,i-1,i$,
checking each reversal against the stripped left target and
requiring the earlier center to be at most the later one plus
two. I used a permutation rank as key and cached only failures.
All 28 words agreed after sorting. The generated sign file gave
SHA-256 be793c4d7b2402be425bf3cbee9d435f37f0b628ed20cb4bce0d3ca0d88a42c9.
I reran the modified obstruction checker from dfe973eb6e36
with signed overflow trapping and assertions, passing all 28.
At 37 labels the prior arithmetic bounds use at most
$37\cdot36\cdot33/2=21978$ strict rows and 7770 columns,
which still fit the verifier's indices and exact accumulator.
