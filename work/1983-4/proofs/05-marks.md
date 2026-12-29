# [1983-4](../../../catalog/1983/1983-4.json) · A shorter reduction to the last nine-intrusion case

29 December 2026 UTC. **Independent candidate reduction.** I obtain
the same two last cases as [03-nearseparation](../attempts/03-nearseparation.md)
by counting the mixed ends of diagonals together with ordinary marks.
The change is useful because it rules out most parallel counts before
classifying the misses. This note assumes the basic counts reviewed in
[05-mu-audit](05-mu-audit.md). It still needs the last two geometric
exclusions of 03, including the finite test.

Assume 32 lines have difference 172. Fix **any** balanced split into
16 old lines and 16 new lines, and any open affine chamber of the new
lines. Write $B$ for the projective chamber and orient the new forms
positive in the chosen affine part. Suppose $\mu\le9$.
Every old line has at least 14 finite old vertices, at least five
of them retained in the chosen part. Let $F$ be the number of
distinct finite misses. A miss has depth $h$ equal to the number of
negative new forms there. Write $W,N$ for the numbers of white and
black misses, using the old sector facing the chamber. Use $k$ for
old parallel pairs, $r$ for opposite new pairs, $e$ for same-facing
new pairs, $b$ for adverse new crossings, $g$ for worsenings,
$k_*=\mu-2g$ and $a=k_*-b$.

I use the following preliminary facts.

* All crossings are simple projectively. All nine doubles on the line
  at infinity $H$ have black flanks. There are two projective black
  quadrilaterals, both cut diagonally on $H$. All other black faces are
  triangles. Every black interval of $H$ has at least one double end.
* $D_L+3h_L=3a-6$, $D_{a,L}=3a+2-2k$. Here $D_L,D_{a,L}$ are
  the old defects and $h_L$ counts white-flanked old doubles in the
  old coloring that agrees with total black in $B$. In particular $a\ge2$.
* $b\ge1$ by [02-hull](../attempts/02-hull.md) or
  [04-separated](../attempts/04-separated.md). Thus $g\le3$,
  $h\le7$, and the number $M$ of misses of depth at least two is
  at most three. With $s,u$ white and black singleton counts,
  the number $I$ of initial white singleton swaps satisfies
  $s-2u\le I\le2b$, improved to $s-u\le I$ when $D_L=0$.
  Terminals cost two edges each. In general $2(W-2N)\le D_{a,L}$,
  and when $D_L=0$ the stronger $2W-N\le D_{a,L}$ holds.
* In the notation of 02-hull let $z$ count all exterior projective
  old vertices, $v$ count black interior corners of $B$, $P_L,P_T$
  count exterior pure black faces, and $M_o$ count alternating
  exterior black quadrilaterals. Then
  $2z-v=D_o+3P_L+3P_T-3M_o$, $P_T\le2b-v$.
  Each exterior pure new triangle uses one adverse sector.

## Count all mixed endpoints opposite old directions

Each old double uses **both** diagonal quadrilaterals. This follows
from [02-four](../attempts/02-four.md), last section, without its
other parallel restrictions. A triangle at the double would have
a third line reaching both facing rays of the old parallels toward
opposite affine ends. A new third line cannot do this. Its form
would have to be negative at both ends, since there is a retained
old vertex on each parallel beyond the finite triangle corner on
the other side. An old third line gives two finite old vertices of
opposite affine signs in the same lifted new chamber. Their affine
separator sets would be complementary, costing 16 intrusions.
Likewise two old doubles on one quadrilateral must be opposite and
all four sides old, with the same impossible complementary sets at
the two finite corners. Thus $k\le1$.

There are $p=7-k+r+e$ old singles, by subtracting $2k$ and the
$9-k-r-e$ mixed doubles from 16. Take their $p$ black intervals
and the $2k$ black intervals at old doubles. These are all distinct.
Their other ends are mixed or new doubles. A new double used here
must be oppositely oriented.

* For a triangle from an old single to a new double, the edge on
  the old line crosses $H$, so its two finite vertices are opposite
  extremes on the old line. A retained vertex lies between them.
  The two parallel new forms vanish at the two extremes and are
  both positive at the retained vertex, forcing opposite derivatives.
* For a diagonal from an old double to a new double, the new lines
  must cut the two parallel old lines on opposite free ends. Again
  the retained points force opposite normals.

Therefore the number $Y$ of these intervals ending at mixed doubles
satisfies
\[
                   Y\ge p+2k-2r=7+k-r+e.                 \tag{1}
\]
It counts both ordinary marks of [02-level](../attempts/02-level.md)
and diagonals between old and mixed doubles.

Every interval counted in $Y$ uses a **distinct finite old vertex**
in the same new chamber. For an ordinary mark this is the finite
intersection of the two old sides of its triangle. Both rays toward
$H$ are free of further old crossings, so a second mark cannot use
the opposite sector. A diagonal to a mixed corner has one further
old crossing, by following the side labels around the quadrilateral.
This crossing is finite and lies on an old line incident to the mixed
corner. The two diagonal quadrilaterals fill the entire $H$ chord of
the new chamber containing the old double, leaving no ordinary mark
there. Their finite old crossings, when both exist, are distinct.
On different parallels they cannot coincide, and on one parallel
they would be the two opposite extremes of a line having many
finite crossings.

Each such finite vertex has depth at least $r$ by restriction to the
open interval on $H$. For a singleton miss, the mixed endpoint
cannot be on its separator, since both old lines of the miss meet
that separator at finite points.

* When $r=0$, the level-zero and singleton chambers supply at most
  four intervals together. If $H$ meets $B$, two ends are possible
  there and only the first and last singleton chambers of a lifted
  half-turn can occur. Each of the latter loses the end on its
  separator. If $H$ misses $B$, at most two singleton chambers occur.
  Any two such open gaps have distance two modulo reversal in the
  list of new directions counted with multiplicity, so three are
  impossible. Each supplies at most two ends.
* When $r=1$, a singleton must be negative on one of the two
  opposite forms. In the lift where all other 14 forms are positive
  their common positive set on $H$ is one arc, by convexity.
  Splitting at the opposite pair supplies no additional mixed
  endpoints. Thus at most two singleton intervals contribute.

Consequently $Y\le4+M$ at $r=0$, $Y\le2+M$ at $r=1$, and
$rY\le\mu$ at $r>0$. If $k=0$ one also has $Y\ge1$. Indeed the
only numerical exception to (1) would use seven opposite pairs with
all fourteen slots occupied by old singles. No new singles remain
and both mixed doubles would have to neighbor each other on both
sides in the cyclic order.

## Only seven or eight opposite pairs remain

At $r=0$, (1) forces $k=e=0$, $Y=7$ and $M=3$. At least two
singletons are needed. The three multiple misses spend all three
worsenings, so $\mu=9$, $k_*=3$, $b=1$. The only possible depths
are $1,1,2,2,3$ since three doubles and three singleton whites would
require three initial slots. No three vertices lie in one exterior
new chamber, so $P_L=0$. But $2z-v=10-v\le2+3(2-v)$ is impossible.

At $r=1$ the required six marks exceed five. For $2\le r\le5$
one has $r(7-r)\ge10$.

For $r\ge6$, $H$ misses $B$, hence $D_o=2$ and $v=0$. Indeed a
black triangle at an interior corner would require a whole old chord
with no retained crossing, or a chamber empty of old lines.
The exterior identity gives $z\equiv1\bmod3$, with $z=F+k$.

At $r=6,7$ a mark or mixed diagonal requires a miss of depth at
least six. Thus $g=3$, $\mu=9$, $k_*=3$, $b=1$. A depth-six miss
would leave three initial singleton whites, impossible. A septuple
and two singleton whites give $F=3$, hence $k=1$. Since $Y\le1$,
(1) gives $r=7,e=0$. The new signs at the old double have even
parity since $D_L=h_L=0$, whereas all finite misses are odd.
Thus both diagonals go to new doubles, since either mixed endpoint
would require a finite old vertex in that chamber.

At $r=8$, necessarily $k=1,e=0$. Both diagonals end at new doubles.
Here $h_L=0$ since eight new signs are negative at the old double,
so $D_L=3a-6$. We have
\[
 F\in\{3,6,9\},\qquad 2F=3(P_L+P_T)
\]
because both quadrilaterals have consecutive old sides. The same
identity holds for the remaining septuple case at $r=7$.

## Counting the remaining profiles

For $r=8$ every exterior pure old face is a triangle. Its vertices
would be finite misses with identical separator sets, as the old
double already uses both quadrilaterals and complementary sets cost
16. In a singleton chamber every noninitial white singleton produces
a distinct pure old triangle. Its incoming sector is black in the
full arrangement. One preceding old crossing is on its boundary
before the separator, so its third side must be old. These triangles
have unique furthest vertices in the corresponding outward sweep.

Conversely a pure old triangle in a singleton chamber is a bounded
old white triangle. Its first and last swaps are white misses and
its middle swap is black. With only one black singleton, two such
triangles would need four other white singletons under the same
separator, since they would occupy opposite sectors at that crossing
in a convex chamber.

For $F=9$ all are singletons. Let $u$ of them be black, so
$k_*=9-2u$ and $u\le3$.

* $u=0$ requires $b\ge5$ and at least 18 charges, exceeding $3a$.
* $u=1$ requires $b\ge3$ and at least six terminals, forcing
  $3a=12,b=3$. The six initial slots are saturated. Every adverse
  sector therefore gives a pure new triangle, so $P_T=6$.
  Yet two or more noninitial white singletons require $P_L\ge2$.
* $u=2$ requires $b=2$ or 3. The latter gives $D_L=0$ and
  $2W-N=12>6$. At $b=2$ at least three of four initial slots
  are occupied. Each adverse crossing has at least one saturated
  incident line, yielding $P_T=4$, while $P_L\ge3$.
* $u=3$ gives $b=1,D_L=0$ and $2W-N=9>6$.

Here saturation on one incident line suffices because both adjacent
off-side gaps are empty of old hits, and the black faces there must
be triangles. A triangle whose edge joins two new crossings is pure
new. Each such triangle uses only one adverse corner.

For $F=6$ distribute the extra $\mu-6\le3$ units of depth.

* Six odd misses with at most one triple include the all-single
  case. If all are white, at least five are initial, so $3a\le9$
  cannot cover the twelve terminal charges. With one black,
  $k_*=4$, $b\le2$. Two or more blacks violate $k_*\ge3$.
  At $b=2$ the bound $2W-N=9>6$ excludes the case. At $b=1$
  at most two initial and two further singleton whites are possible,
  so there must be a white triple and four white singletons. The two
  adverse supports each use one initial slot, leaving at most three
  white singletons on the wall of the black miss. Thus $P_L\le1$
  whereas $P_T\le2$.
* One double or quadruple with five singles requires all five
  singles white or just one black. In the first case $b\ge3$,
  hence $b=3,D_L=0$, impossible since $2W-N\ge9>6$. In the
  second $k_*=3,b=1,D_L=0$, giving $I\ge4-1>2$.
* With two doubles, four whites among the singles are necessary,
  giving $b=2,D_L=0$. From $2W-N\le6$ both doubles are black.
* With a triple and a double at least four odd misses are white.
  With one odd black, $k_*=3,b=1$. A black triple leaves four
  initial slots needed. A black singleton leaves only three white
  singletons, so $P_L\le1$ whereas $P_T\le2$. With all five odd
  misses white, $2\le b\le3$. At $b=3$ the bound
  $2W-N\ge9>6$ excludes the case. At $b=2$ the double must be
  black, since otherwise all six are terminal with $3a=9$.
* Three doubles would leave three initial singletons and $b=1$.

## Three misses

Here $k_*=3$, all misses are white of odd depth and $b=1$.
All are exposed, with disjoint old labels. Thus $P_L=0$ and
$P_T=2$. This includes the septuple case at $r=7$.

The two pure triangles at the adverse point have different bases,
since otherwise they would be two faces of the arrangement of three
lines surviving a fourth. They are on unused lines. An active
nonadverse support has two hits on its side and one in every other
gap, and neither incident adverse line can be a base. The side
capacities $2+2b_i$ and 32 old chord ends now force exactly two
unused lines and two active adverse supports with four hits apiece.

On each unused line the only empty gap is its pure triangle base.
Indeed each empty gap has an incident black face
with at least two new corners, excluding either diagonal
quadrilateral. Thus the 16 old hits occupy 14 nonempty gaps, leaving
two intervals between ordinary successive hits within gaps per line.
Every singleton needs one such interval on its exit. Every deeper
miss needs two because its chamber is not adjacent to $B$.
All the corresponding black sectors are triangles with two old sides.
Hence at most one miss has depth above one, and the two-initial-slot
bound requires exactly one. Write its depth as $h=3,5,7$.

By the transition argument of [02-four](../attempts/02-four.md),
both unused lines have two double gaps, one for a singleton and
one for the deep miss. The chamber of the latter is a transition
chamber at the adverse vertex. Thus at its incident lift exactly
$h-1$ nonincident signs are negative. Each path toward that lift
from a loaded side crosses those $h-1$ forms once before the other
adverse label. These paths stay affine. At $r=8$ infinity needs at
least seven negatives. At $r=h=7$, reaching infinity with six
negatives would require an opposite pair vanishing there. Crossing
that point on its member would introduce a seventh negative, and
the endpoint itself cannot be an opposite double.

From each charged central white singleton slot to that adverse vertex
there are two side hits and $h-2$ off-side hits. Transporting the
cyclic order to infinity as in 03, the two positions differ by
$2h\bmod16$. The common gap is black since $h$ is odd. It cannot
be the collapsed white gap, and the two approaches have opposite
senses by the sign of the determinant of the two normals. Only
disjoint exposed white pairs transpose in either sweep.

But in the old arrangement $D_L=h_L=0$, $k=1$. The black intervals
next to the old double cut triangles from a vertex and have no finite
edge to charge. Each other black interval permits only one charge.
Hence among the seven ordinary white gaps starting after the double
the three exposed slots are necessarily the second, fourth and sixth.
Their differences in sixteen-position counting are multiples of four.
This contradicts $2h$.

## What remains

This leaves just $r=8,k=1,b=2$ and either

* four white singleton misses plus two black doubles, treated by
  the final eight-intrusion argument in 03-nearseparation, or
* four white singleton misses plus a white triple and a black double,
  treated by [03-exhaustion](../attempts/03-exhaustion.md) and
  [01-nine](01-nine.md).

In particular this reduction avoids the old pentagon argument,
the detailed surplus estimate for the exceptional $b=1$ case and
the direction count for the four-intrusion pattern.
