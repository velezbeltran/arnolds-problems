# [1983-4](../../../catalog/1983/1983-4.json) · Adversarial audit of the balanced intrusion bound at 32

29 December 2026 UTC. **Pass at the versions below.** I tested the
conditional conclusion that every straight arrangement of 32 distinct
lines with affine excess 172 has $\mu\ge10$ for every split into 16
old and 16 new lines and every open affine chamber of the new lines.
One flaw about a free ray in the original nine-intrusion argument
is corrected in the reviewed version. My [second reduction](05-marks.md)
uses a different incidence count and avoids that argument altogether.
I reviewed the reduction to the 25 rows separately from checking their
unrealizability. The negative results concern the hypotheses specified
here. They do not exclude a straight arrangement with more intrusions.

## Reviewed versions

SHA-256 prefixes at this review are listed below. References to
sections and line numbers use these versions.

| File | Prefix |
|---|---|
| [03-nearseparation](../attempts/03-nearseparation.md) | 8141391b0305 |
| [03-exhaustion](../attempts/03-exhaustion.md) | fcc7b7d502a5 |
| [03-projective](../attempts/03-projective.md) | b9dc0cf07846 |
| [04-separated](../attempts/04-separated.md) | acaa355cbdc2 |
| [02-level](../attempts/02-level.md) | 9801b2956764 |
| [02-hull](../attempts/02-hull.md) | c4ed922ba348 |
| [02-four](../attempts/02-four.md) | c9405fa7ebce |
| [02-thirtysix](../attempts/02-thirtysix.md) | 907d3e839611 |
| [01-nine](01-nine.md) | b1d723828b8a |
| [03-words.cpp](../experiments/03-words.cpp) | 6f82f29c0536 |
| [03-ranks.py](../experiments/03-ranks.py) | 182e3b4477d4 |
| [03-chirotopes.py](../experiments/03-chirotopes.py) | 357095852da2 |
| [01-nine.cpp](../experiments/01-nine.cpp) | dfe973eb6e36 |

The dependencies have a noncircular order. The signed sweep in
04-separated and the initial swap estimates of 03 come before the
four-intrusion deductions of 04. The balanced exterior identity and
sign chains at the end of 02-hull use neither the four-intrusion
deductions nor the later exhaustive search. The auxiliary uses of
02-thirtysix are local chord and transition arguments. I did not
assume the conclusion for 36 or a completeness claim about known
arrangements. The parallel-ray argument used from 01-size is checked
directly below.

## Starting hypotheses and colors

For $n=32$ there are $C=496$ pairs. The unrestricted projective
loss numerator at 172 is
$6(C/3-1+8-172)=2$. Any triple costs at least six there, and a pencil
cannot attain the target. Thus the arrangement is projectively
simple. In the notation of 03-projective, $D\equiv 2C\pmod3$ gives
$D=2$, and $z=t=h=s=0$ in its loss identity. There are nine doubles
and fourteen singles on $H$. The two excess sides must be spent in
two different black faces cut diagonally between doubles. Hence
all other black faces are triangular. I use the letter $z$ below in
the sense of 02-hull for the number of exterior old vertices.

With $\mu\le9$, every old line contains at least five retained
finite vertices, since there are at least fourteen finite ones
on each. In particular all old lines meet the selected affine part.
Choose the new forms positive there. The old coloring agrees with
the total one in this part and, by even degree, throughout the
projective chamber $B$. Old black need not be the old majority.
At a finite missed vertex the old incoming rays point toward any
chosen chamber points on its incident lines. Their directions are
independent of the choices by strict separation. With $h$ negative
new forms the total sign in the incoming sector is the old one
times $(-1)^h$. A white singleton has a black total incoming sector.
At a new-new crossing, equal incident signs give black exactly at
an adverse crossing. Thus a favorable corner of $B$ is white inside.

## Signed sweep and exchange checks

I rederived the auxiliary chart computation in 04-separated. With
$L_j=X-a_jZ-b_jY$, $T_i=Y-u_iX-v_iZ$, a mixed term has sign
$\operatorname{sgn} b_j$ times the omitted factors and a new-new
term has their negative sign. The missing factors leave even
degree, allowing evaluation in the original chart. Old lines with
one endpoint direction on $H$ contribute opposite finite sums when
there is no mixed parallel. For a mixed parallel the constant
restriction of the parallel new form is positive, since the old
line meets the selected chamber. The remaining finite signs sum
to the negative of the mixed term on $H$.

At a parallel old pair $j,k$ use $A,P$ as in 04. The two mixed
sums give $(1-P)A(1-\operatorname{sgn}(b_j b_k))$. The change at
their old crossing gives $(1-P)A\operatorname{sgn}(b_j b_k)$.
Their sum cancels the old chart correction $(P-1)A$. This treats
both possible signs at the old double.

When dilating the new lines, generic center excludes old vertices
coinciding with new vertices. Simultaneous events on disjoint
triples can be localized separately. At an old-new-new event the
two moving restrictions have the same derivative sign at collision,
since their shared zero lies to one side of the fixed positive
point on that old wire. This cancels the mixed terms. At an
old-old-new event only the disappearing triangle's color matters.
For each finite old vertex the earlier separating walls change
the product sign successively. The first event improves exactly when it corresponds
to old white in the sector toward the chamber, since the opposite
old sector has the same sign. Thus a vertex contributes $+1,-1$
to $k_*$ according to white or black when its depth is odd and
zero otherwise. Each multiple miss costs at least one worsening.

Write $J,J_L$ for the signed projective excesses, $k$ for the
number of old doubles, $h_L$ for its white-flanked subcount. The
old chart term is $k-2h_L$ and the other doubles give $9-k$.
The resulting comparison is
\[
 J=J_L-2h_L+120+2(k_*-b),\qquad
 D_L+3h_L=3a-6,\qquad D_{a,L}=3a+2-2k,\quad a=k_*-b .
\]
In particular $a\ge2$. In the old affine defect, one counts
bounded sides of unbounded old black pieces as well as excess
sides of bounded black pieces. Equality after charging all the
available units therefore forces the bounded black faces to be
triangular.

## Supporting sides, swaps and charges

Following a supporting line through a lifted half-turn from its
side of $B$, the other 15 signs each change once from plus to
minus. In the fourteen off-side gaps alternation forces an old hit
except possibly next to an adverse endpoint. A line incident with
$b_i$ adverse crossings including $c_i$ side endpoints thus has
$h_i\le2+2b_i-c_i$ old hits on its side. For $h_i>0$ checking the
four endpoint colors yields $(h_i+c_i-2)/2$ interior white slots.
Saturating the incidence capacity on that line forces all exceptions
to be distinct empty gaps and all other off-side gaps to have one
hit. At $b_i=0$ a side with hits has two, since the endpoints are
both white. A line with no side hits can still support $B$.

For a singleton sweep the two old segments from the separating line
to the missed vertex stay positive for every other new form by
convexity. Hence every earlier crossing on one of these segments
is in the same list. Simultaneous events use disjoint wires.
An earlier omitted swap elsewhere cannot move either rank because
the number of wires below each participating wire is determined
only by its own crossings.

For an initial improving swap, a line with an intermediate endpoint
would have to leave its triangle through an old side and produce a
prior swap. At a noninitial improvement the last swap touching the
incoming ranks was on a neighboring gap, or else a pair recrossed.
The two incoming wedges on the common wire are on the same side,
and exactly one change of color intervenes. This works in the full
sweep at a wall too, with the old wedges at arbitrary depths.
A worsening singleton can therefore sponsor at most two further
singleton improvements. At a multiple miss the net gain is at most
one. I recover $k_*\le2b+g$, $\mu=k_*+2g\ge2a+g$. Together with
$b\ge1$ this gives $g\le3$ at $\mu\le9$.

For the reverse charges from white nonterminals, the first later
swap touching either outgoing wire must be black by the same
neighbor argument. Any separating wall for the predecessor also
separates the successor, so the incoming charges at a black
singleton use the same sweep. There can be at most two. Two
predecessors force the two outside wire partners to be different,
because the outside ranks are untouched until the common swap.
The reverse statement applies to two successors by the last-swap
rule. Thus either double charge needs a four-sided or larger old
face. If both occur at the same singleton, the partners are the
same two on each side, so two quadrilaterals would have complementary
diagonals joining the same two vertices. A fifth old line cannot
avoid both. Marks inside one face are nonadjacent. This gives the
stated $3H/2\le D_L$ for $H$ doubly marked singletons, since two
marks on a quadrilateral can share its unit cost while
$\lfloor j/2\rfloor\le j-3$ for $j\ge5$. The substitution in the
general bound works even retaining an additional nonnegative
$2\gamma$ in the intermediate inequality.

A free outgoing ray of a white vertex charges the inward finite
edge on the other wire, which exists because that wire has retained
vertices. Two charges to one edge would point inward toward each
other on a line with retained points between them. Thus $W$ white
and $N$ black misses require $2(W-2N)\le D_{a,L}$. With $D_L=0$
I also checked the stronger inequality $2W-N\le D_{a,L}$ of
lines 298–304. A consecutive white-to-white pair on an outward
ray would have a black triangle on their joining edge turning
inward at the first and outward at the second. It is bounded since
it has two finite edges. The common separating form would have
to be larger than at the first and smaller than at the second
at the third corner. Two incoming white neighbors of a black
miss would have their own triangle edge pointing inward at both
ends and containing retained vertices. These arguments also cover
multiple misses, so there is at most one nonfree outgoing white
ray per black miss.

### A failed free-ray claim

The original 03-nearseparation at 072b9e1efa3a, line 340, asserted
that each nonterminal white in the single-worsening case has a
free ray. In the local order $A,F,G,D$ the swaps
$AF,GD,AD,FD,AG$ block both outgoing rays of $AF$. This is a
local counterexample to the proposed inference. It does not give
a 172 witness. I suggested the following repair and rechecked it
in 8141391b0305. Write $X=AF$, $R=AD$, $S=FD$. Follow the black
side of $XS$ inward at $X$ on $A$ and outward at $S$ on $D$.
The latter ray is free since all swaps after $R$ are disjoint
improvements. The inward bounded edge at $X$ is still charged,
distinct from the edge $XS$ charged by $S$ and from other inward
charges. If the neighboring swap does not repeat, the ordinary
free-ray charge applies. The repair also gives at least ten charges
in the seven-single case with two predecessors.

## Exterior and incidence checks

I checked the following inputs before using the case distinctions.

1. **02-hull.** Each exterior old chord crosses from one sign
   chain to the other, by one sign change per new line from $B$ to
   its opposite lift. Projection along the interior point separates
   the two chains since neither lift of that point belongs to the
   exterior cone. There are exactly two transitions. An empty black
   chamber spends a nontransition adverse sector, an empty white
   chamber two adverse transitions, and a one-chord chamber one
   adverse transition. Thus the surplus over two chords is at most
   $6b$. At $b\le2$ this is less than 14, ensuring uniqueness of
   the chamber meeting every old line. The exterior identity follows
   by counting twice the old corners plus new corners minus old
   sides. On a mixed face with $s$ sides and $u$ old runs the
   contribution is $s-3u$. The interior estimate charges a pure
   exterior old face by its old edges even if it changed color.
   An old chamber cut into two interior pieces must have at least
   three uncharged edges, since otherwise every new line crosses
   the same two edges and the complementary arc on either old
   line gives a second chamber meeting all old lines. The arc
   contains all crossings on that line and an exterior endpoint
   belonging to a charged edge. This verifies the bound including
   duplicated pieces. At $b=0$ the defect is at least eight.
   At $b=1$ equality forces $v=M=0,P_T=2$. This uses the balanced
   portion of 02-hull.
2. **02-level.** For $d$ new doubles the old singles number
   $7-k+d$. Every old single needs a triangle ending in a double
   on its black side. A mixed end identifies a unique finite old
   vertex on two empty rays. The new signs there agree up to
   simultaneous reversal with the open interval at infinity.
   The opposite pairs therefore force one negative each in either
   lift. With no old doubles at least one mark is compulsory since
   otherwise seven new doubles leave two mixed doubles needing
   each other on both sides.

   With $r=0$ opposite pairs there are at most two singleton
   chambers on $H$ by cyclic sign distance two. If $H$ enters $B$,
   the chord of each singleton chamber loses the endpoint on its
   separator, since both lines of a singleton miss intersect that
   separator at finite points. With $r=1$ remove the opposite pair
   and look at the one arc on which the other forms are positive.
   Only its two ends can provide singleton marks. For same-facing
   pairs nesting wastes one initial slot. A same-facing pair beside
   an old single would need a second lost slot by the saturated
   off-side test. In fact such an incidence is impossible here by
   the retained-point argument of [05-marks](05-marks.md).
3. **Parallel rays.** Both black sectors at an old double require
   quadrilaterals, even if the double is inside $B$. A third old
   side in a triangle forces complementary separator sets on two
   finite vertices. A third new side would cut off opposite affine
   ends of the parallels with the same positive form on retained
   points. This also rules out two old doubles on one quadrilateral,
   by the complementary-set test for opposite doubles. A diagonal
   with an old end therefore has either a mixed opposite vertex and
   a finite old corner or a new opposite vertex with two mixed
   neighbors. This proves the ray test used in 01-size and 02-four
   directly for the required setting.
4. **Unused lines.** On a lifted unused line with all endpoints
   favorable, the signs just before successive new crossings satisfy
   $s_{j+1}=(-1)^{h_j+1}s_j$ for $h_j$ old hits in the gap. If no
   gap is empty the sole double gap would be a supporting side with
   hits. If exactly one is empty, its two excess hits elsewhere give
   either one triple gap with the empty gap supporting, or two double
   gaps without support. This follows by following the signs for
   fifteen steps, which negates them.

   Two distinct singleton exits on two double gaps would force the
   intervening even gap to be empty, since the shorter lift changes
   only the two singleton labels and the opposite order would give
   a support. The resulting black triangle has both labels negative
   and the unused form positive. Its apex would be a forbidden
   black corner of $B$. Equal exit labels on different gaps are
   excluded by convexity. Two singleton exits in a triple gap would
   require adjacent singleton chambers, impossible. With one exit
   under label $a$ a nonsupport's other even gaps flank the unique
   exceptional crossing $a$. Crossing $a$ and one old hit preserves
   the black side. This proves the transfer to the transition
   chamber on the other double gap in the uses of 02-four.
5. **Common first separator.** If a black double miss $R$ has no
   earlier miss with both separators, its two incoming segments
   reach a separator before any other line. The black triangle
   requires the same first separator $U$ on both. A singleton
   preceding it has the second separator $A$. Distinct such
   incoming charges would force four sides in the old black face
   even when $R$ is multiple, because both are now in the same
   full sweep at $A$. A triangle at each end of their connecting
   segment has a common old hit on $U$, using both intervals of
   one triple gap.

## Case ledger at 32

Below $I$ counts initial white singleton swaps. The inequalities
$1\le b$, $2\le a=\mu-2g-b$ and $\mu\ge2a+g$ exclude omitted
larger $g$ or smaller $\mu$. I also reconstructed the profiles
by listing integer partitions of $\mu$ with signed parts for white
and black and testing the above inequalities. The alternate
[05-marks](05-marks.md) ledger groups the survivors by $F$ instead.

### Four and five

At four, $g=0,b=2$ forces four exposed white vertices, $k=0$,
$D_L=0$, exact coverage of all eight old black intervals and thus
alternating white positions.
In 04-separated the exterior identity forces the two exterior
quadrilateral types to be pure new or alternating. An interior
black corner would need a diagonal through the first mixed hits.
The next interior white slot on the incident loaded support has both
hits finite by the singleton charge, excluding this. With $v=0$ the
white positions at distance at least four permit one internal white
slot per side, so there are four loaded and eight other active sides.
I also checked the supplementary radial count of 03 lines 124–145.
The two counts differ by $2(n_{ij}-m_{ij})-e_{ij}+e_{ji}$ modulo
16 and its absolute value is at most ten. A transposed singleton
gap is internal and has no new crossing. Thus there is no hidden
multiple of sixteen.

Every unused line needs an empty gap and these use the four
available pure triangle bases. This rules out a pure quadrilateral.
The opposite bases at an adverse pair give two sides of the same
alternating quadrilateral by the unique chord of its chamber on $H$.
The parallel count in 02-four gives at least three opposite pairs.
I checked the affine contradiction with the two unused lines as
axes and the old parallels at one. The quadrilateral's two affine
sectors are $x<0,y>1$ and $x>1,y<0$, as their finite corners must
be mixed. Every remaining line has positive slope or would enter
one of them. The apex at $x<0,y>0$ has both intercepts on the
vertical axis positive. The exceptional crossing bounding the gap
at infinity there must be its largest intercept, since zero also
occurs. Its negative ray is exactly the one needed for the singleton
exit, which cannot share that gap. The lift is fixed by the low
depth of the singleton chamber.

At five, $(g,b)=(0,3)$ loses by ten charges, and $(1,1)$ with
all singles would require two successors at a zero-defect old
vertex. The sole other pattern is a triple white and two singleton
whites. For $z=3$ the two diagonals inside $B$ fill its chord,
leaving six old singles too few exterior marks.
For $z=4$ the old double chamber has even parity and the two loaded
singleton chambers each spend two of six surplus units. Two chords
crossing at a finite miss in an even two-chord chamber give two
black quadrilaterals requiring four different chord endpoints on
$H$. Three chords spend one surplus plus one lost deficit, so
the triple chamber costs at least two. Thus the old double uses
both quadrilaterals. Opposite new pairs keep infinity away from the
triple chamber. The two unused lines carry one singleton exit each
and the two sides at the triple. In the positive-intercept argument
the intersection of the first and next separator is outside the
positive quadrant. A line crossing the short side on the second
separator would have to cross one of the other clear sides.
This places the triple and the next singleton in adjacent white
positions, impossible for the zero-defect old triangles. The common
$2h$ computation in 05-marks also covers this case.

### Six

The $g=0$ case costs twelve edges with at most eleven available.
At $g=2$ one would have $b=0$. Thus $g=1,b=2$, $D_L=0$.
For one black and five white singletons, the only nonterminal
white and the one noninitial white must be on the same wall as
the black. Repeating the same neighboring gap on both sides
would preserve two triangles on three lines despite a fourth line.
Different gaps leave one free ray at the predecessor and an
additional uncharged edge. A white double yields five exposed
vertices. For a white triple the direction inequality of 02-four
forces seven opposite pairs, leaving the two mixed doubles isolated
from all permitted neighbors. For a black double, the common first
separator and zero old defect allow at most one predecessor. Even
then seven edges are required, hence $k=0$. The direction count
allows just zero or seven opposite pairs. At zero all four exits
and the chord through $B$ are required, but at least three
singleton labels would need to meet $H$.

### Seven

At $g=0$ there are fourteen charges and at most eleven available.
For $g=1,b=3$ the exposures and any free predecessor charge exceed
eight. At $g=1,b=2$ saturation excludes doubles. The triple gives
five exposed, $k=0$, and the same zero-or-seven direction alternatives
as before. With all singles the two successors are forced, with at
most two predecessors. At $k=0$ the same direction test again
applies since only the exposed vertices can give marked triangles.

For $k=1$ the corrected inward charges already exclude the case.
I also checked the original five-swap argument. The only possible
orders differ by exchange of disjoint predecessor or successor
swaps. The middle slot at the exceptional support is black. A
diagonal inside $B$ would remove two of four available chord and
old-double incidences, leaving at most five of the six required
old singles after the exterior exits. Thus the middle triangle
closes the incoming old quadrilateral. The other face cannot be
a second quadrilateral with the same opposite corner. The budget
of three forces a pentagon and $h_L=0$. The opposite bounded edge
of this pentagon has retained endpoints, since each extreme
direction already borders the exposed successor. The portion
inside $B$ therefore has three old sides and at least one new side,
contradicting interior triangularity.

For $g=2$ there is one adverse crossing, $D_L=0$, at least one
odd multiple white miss. Spending the two worsenings gives exactly
the four profiles of lines 222–226. No pure exterior old face
occurs. In particular for a triangle of three singleton swaps, the
middle swap would preserve the two opposite triangles on those
three lines, impossible with a fourth. At $k=0$ the mark count
and depth cost exclude every $r$. At $k>0$ the four-or-fewer limit
from $D_o=2z-6$ excludes the five-vertex profile. The higher
chambers in the triple-plus-double profile spend at least four
surplus units besides the four spent by the loaded singleton
chambers.
For three exposed whites, an interior old double would leave too
few marks. The exterior one occupies both quadrilaterals as at five.
Two triples and a singleton would need five intervals on the two
unused lines, which have just four. With one quintuple the direction
count forces eight opposite pairs. Each central white slot lies
two side hits and three exterior hits from the common adverse gap.
Thus the two slots differ by ten modulo sixteen, incompatible with
the three exposed positions numbered 2, 4, 6 among the seven
ordinary white positions.

### Eight

At $g=0$ the cost is sixteen against at most fourteen. At $g=1$
a white double or triple already gives six exposed against at
most eleven edges. Seven white and one black singletons have
at least five exposed. A black double has at most two predecessors
with one free ray each, requiring at least ten edges. Both
surviving alternatives force $b=3,k=0$. In the first the available
terminal labels cannot meet the required direction count, even
allowing one unused initial slot. In the second all slots are used.
The first separator is unused by the off-side cap, and one
nonterminal uses a slot on the second separator. Thus the two first
labels at infinity cannot provide four terminal marks as well as
meet the chamber of the double.

At $g=2,b=1$ both loaded supports have four hits. Two charged
successors at a black singleton would require it in the central
gap of four wires, where the old incoming parity is white. Hence
the two worsenings give two triple whites and two white singles.
At $k=0$ this needs seven opposite pairs as before. At $k=1$
the two triples must share a chamber by surplus counting.
Only four exterior gap intervals are available, forcing both
quadrilaterals to include finite misses. At most one can fill
the chord of the triple chamber and neither can fill a singleton
chord, since the endpoint on the separator is unavailable. The
parallel-ray argument also excludes this profile via 05-marks.

At $g=b=2$, $D_L=0$. At $k=0$ the original argument allows a
same-facing pair serving a single at the price of both lost slots.
I checked its borderline $X=6$ calculation. Saturation would need
two interior marks, both singleton marks and both higher marks.
Thus the exterior quadrilaterals alternate. The exterior equation
forces four pure new faces using every adverse sector, at odds
with that pair serving a single. The retained-point test excludes
such service at once. At $k>0$, $2W-N\le8-2k$ forces four singleton
whites and two black doubles with one predecessor each, $k=1$.
An outgoing edge between the doubles would need a third multiple
miss by triangularity. The common first separators are unused.
When the old double is inside, $12=D_o+3P_T-3M_o$ implies
$D_o=0$ and both diagonals fill the chamber chord. The exterior
capacity then falls short. Outside, the two parallel rays and
the depth count exclude $1\le r\le5$ and require $r=8$ if
$r\ge6$. At zero the first two singleton labels would have to
carry all four charges of the two distinct adverse pairs.

### Final double-double geometry at eight

The old double has the two quadrilaterals, with new doubles
opposite. Every finite miss has two black triangles. All four
initial slots are occupied. The 32 chord ends give twelve active
lines by subtracting the eight excess hits on loaded supports.
Each adverse sector is a pure new triangle. The four unused
lines must each carry one empty base, so the four singleton exits
and four sides at doubles use all their internal intervals.
The first separator $U$ at a double shares a hit between its two
triangles on the precursor segment and must have a triple gap.
There is one predecessor per double, and these predecessors are
distinct since a single exit sharing two hits would need one
unused line to serve two multiple misses. The outward base line
cannot have a triple gap since it would join terminal rays across
a low-level chamber without infinity.

The transition on the nonsupport places the adverse apex just
after $U$ on the other separator. In 03's eight-intrusion notation,
the triple gap from this end on $U$ reads $C,J,A$. The first
interval is black toward the double, as the favorable endpoint
is black on the singleton side before the first hit, hence white
after it. On the other separator $V$ the adjacent side hits are
$C,A,J$ by the one singleton transposition. A second swap touching
$C$ would give a second predecessor of the double. Sweeping outward
then gives $C,J,A$ followed by $J,C,A$. The common gap at the apex
is unchanged in both sweeps. A parallel strip collapses to the same
projective gap zero.

I enumerated the charge triples
$\{o-\epsilon,o-3\epsilon,o+3\epsilon\}$ for $o=0,2,\ldots,14$
and $\epsilon=\pm1$ modulo 16. The only unordered pair covering
$\{3,5,7,9,11,13\}$ is $(6,+1),(10,-1)$. The gap eight is
therefore bounded in reverse order by the same two old labels.
The two incoming triangles share their third vertex. Their other
corners are consecutive on one line with empty rays at both ends,
contradicting its many finite crossings.

### Nine before the last six-vertex case

At $g=0$ eighteen charges exceed fourteen. At $g=1$ the losses
can come from exactly one double of either color, a white triple
or a black singleton. Both doubles fail by charges. A white triple
or black singleton forces $b=3,k=0$ by the terminal and corrected
inward-edge counts. Every slot is occupied. The direction capacities
are at most four low-level marks for $r=0$, two singleton marks
for $r=1$, and only a possible triple mark for $r\ge2$.
This excludes both.

At $g=3$ we have $b=1,D_L=0$. In the pure-old-face argument a
bounded old white polygon in one fixed exterior chamber has white
extremes in the common sweep. There is no white-white edge by the
zero-defect rule. At least one odd white multiple already spends
a worsening, so the polygon must have two opposite black misses
and be a quadrilateral. Each neighboring old triangle must use
the two other neighboring walls and hence the four triangles of
the four-wall arrangement all survive. Those triangles cover
every edge, leaving no crossing for a fifth line. This verifies
the needed absence of pure exterior old faces. No infinite vertex
can intervene on such a face because the neighboring finite
separator sets would have to be complementary. With $P_L=0$ the
surplus and mark arguments reduce to a septuple and two singles.
At the adverse apex there are six nonincident negatives. Even if
$r=7$, an earlier crossing of infinity with only six negatives
would have to be an opposite double, adding a seventh negative
before the apex. Thus both paths are affine. Each travels two
side and five off-side hits, giving a forbidden difference fourteen.

At $g=2$, $k_*=5$ forces $b=2,3$. For $b=3$, zero old defect
and $2W-N\le8-2k$ force $k=0$ and five whites with two black
doubles. For $b=2$, the initial count leaves at most one slot
lost. At $k=0$ the mark test excludes every $r$. At $k>0,r=0$
I checked the last argument in 02-four. The two old diagonals
fill the chord of the old double's chamber. Saturating the
necessary marks would require use of precisely that chamber,
because it is central, a visited singleton or contains a higher
finite corner of a diagonal. At $1\le r\le3$ there are too few
low-level marks. Depth four or five at $r\ge4$ would leave too
many initial slots needed or five exposed. Thus the opposite
vertices on the diagonals are new doubles. Their two occupied slots
force $r=8$.

With eight opposite pairs the exterior identity gives $F=6$ or
9 finite misses. At nine, at least three noninitial singleton
improvements give distinct pure old triangles, since each has
its own furthest vertex in the sweep. Every adverse crossing has
a saturated incident support and yields both pure new triangles.
Then $2F=3(P_L+P_T)$ fails. At six, the three extra intrusions
could arithmetically be three doubles, a double and a triple,
or one quadruple. Three doubles exceed the worsening budget.
A quadruple spends both worsenings and would leave five initial
white singletons for four slots. Hence the triple is white,
the four singles white and the double black, since a white double
would make all six terminal. This supplies the hypotheses of
03-exhaustion.

## The last pattern in 03-exhaustion

### Local geometry

Here $D_L=3,D_{a,L}=9$ and both old and total double flanks are
black. All chambers of the six finite misses stay away from $H$
even at a new double, since at least seven other forms are negative
there. The count of twelve active and four unused lines and the
eight off-side interval charges works as at eight. There must be
a nonterminal white since five terminals cost ten. The triple $P$
cannot precede the double $R$ because its separators stay negative
farther out. A charging singleton $X$ is separated by $A$ and
uses the same old hit on $U$ as the inward triangle of $R$.
This spends the triple gap of $U$, precluding a second predecessor.

The successor test involving $P$ requires the full sweep, counting
a miss once per wall. A segment $RP$ would cross only the
one additional wall and have no other old crossing. Both triangles
would then need intervals on the same unused line, already
reserved for one singleton exit and one multiple miss. Any other
predecessor of $P$ would force an earlier black swap by the
last-swap rule. Therefore all inward segments from $P$ to its
separators are clear. The other outgoing ray of $X$ is free.
The four terminals and this ray exhaust all nine affine charges.

On $W$ the form is positive at $R$, so both incident new forms
at its pure apex are negative on the pure triangle side. Flipping
the exit label $a$ leaves the other label $A$ negative and the
sole negative nonincident label at $O$ is $U$. Thus the side order
is $a,U,A$ or its reverse. At $P$ the inward wall $V$ is negative,
so the exit label $c$ on $V$ is negative there and $d$ positive.
On the outward wall the exit is $d$. The two nonincident negatives
at their adverse apex $O'$ are $K,V$. The pure base puts $V$
immediately before the apex along each side, so $K$ is the first
crossing from each support. Thus $K$ supports $B$ and is active,
since only $U$ is an unused support. It has $c,d$ as neighbors
and cannot be $a$ or $A$ next to $U$. A shared endpoint of the
two groups uses opposite ends of that support.

### Angular ranks and possible reversal

Choose the clockwise sense $a,U,A$. Along infinity the new product
is positive off its zeros. The eight old black intervals each
contain one new double. Two in one interval would give a diagonal
unrelated to the old double, and the two intervals at the old
double must begin with diagonals to new doubles. The collapsed
white slot there is numbered zero. On new wall $i$, the sweep
from $2i+23$ to $2i+7$ modulo 32 has seven backward and seven
forward crossings. The side starts at white position
$i-1-b^-$ and ends at $i+b^+$ by counting the missing hits in
the empty gaps. This counts internal transpositions by ordinal
position. The sign mask there can change.

On $U$ the three hits are $C,J,F$, with first interval toward
$R$. The chain argument gives $C,F,J$ on $A$ because the only
transposition touching this group in the singleton chamber is
$F,J$. The sweep then ends in $J,C,F$. Thus $x$ is the white
position between $C,F$ at infinity, and the free charge is
$2x+1$.

The finite edge $XR$ is not charged at either end, so its incoming
old black face is bounded, and therefore a triangle. Its third
vertex $C\cap F$ exists affinely. This excludes a collapsed $x$.
A further miss there on $F$ would have to be at the opposite end
from $X$, leaving retained vertices on the edge, impossible.
Thus no terminal occupies $x$. At $O$ the gap survives both
sweeps. A collapsed gap can be assigned a projective index even
though it is absent on $H$. Choosing the wrong antipodal lift
would put $A$ eleven steps forward of $a$, beyond the seven
forward labels. This gives $a=x-2,A=x+1$ and terminal $x-2$.

At $P$ the positive-intercept argument used for five puts the
two hits on $c$ immediately across the crossing with $K$. There is
one off-side hit in the gap $V,K$. If $K$ failed to intervene
between the two hits then this gap would have zero or at least two
hits by the clear small triangle. Comparing the two positive
intercepts on each of $c,K$ puts the same crossing between the hits
on $K$. Thus its transposition only affects that end. On the
$d$ side the shared unchanged gap fixes the other end, with a
possible lift ambiguity resolved by the short angular arc. For
$e=+1$ the two terminal slots are $t+1,t-2$ and $K=t$. Reversing
the sense exchanges the beginning and end of $K$, so
$K=t+1$, terminals $t-1,t+2$ when $e=-1$. In both cases
$c=K+2e,d=K-2e$. A repeated supporting label still gives one
slot at each end.

The two possible angular arcs for a base line follow by the opposite
change directions of the two incident apex forms along the base.
In the unwanted arc its normal is a negative combination of the
apex normals. With the origin inside $B$ this prevents it from
being negative at the apex or meeting the both-negative sector.
This checks the short-arc selection for both apexes.

On $U$ the two hits at $R$ are eighth and ninth. Both outgoing
rays at $R$ are the same in the sweeps at $U$ and $A$ because both
separators cut the inward rays. Thus $2U+23+8=2x-1\bmod32$,
fixing $U=x,W=x-1$. On $W$ the exit gap has six previous new
crossings, the base eight and the $R$ gap nine. At $e=+1$ the
wrong choice $V=K-1$ would give the empty and exit gap the same
number of preceding crossings. For $V=K+1$ the base has six,
the $P$ gap seven, and the exit eight. On $W'=K-1$ the exit,
base and $P$ gap have six, nine and ten. Reversing sends gap $j$
to $14-j$, crossing $p$ to $13-p$ and interchanges the two
senses. This matches the four rows used for reconstruction.

### Crossing words

Terminal white wedges have distinct ordinary old white positions.
An ordinary white position lies between two old singles since the
parallel is black-flanked. The same two labels cannot supply
another terminal at the opposite lift because they cross only once.
A black interval off the old double cuts an old polygon through
two sides and leaves at least one bounded edge. Every such edge
must be charged. I checked the associated filter, the short-arc
filter on $K-x$, and the conflict filter at $u-2$. The independent
reverse enumeration below also works without all three filters.

Taking the cut in an unused white gap avoids vertical old lines.
The chosen lift has $u=2(X_0-y)$ in $\{2,4,\ldots,14\}$.
The parallel labels occur at $2(8-y)$ and the next rank. On the
left the two swaps at $u-1,u$ involve the labels $J,C$ and
$J,F$. The terminal events can commute to the indicated ends
because they are extreme on both their labels. Their right ranks
are complementary, since the only unreversed pair on the right
is the parallel pair and it belongs to no terminal.

Between successive swaps at the same odd rank the bounded face has
two sides plus one for each neighboring turn. An unbounded end has
one bounded edge per turn. The only uncharged-looking turn at
$u-1$ is already inside, after the first swap $R$, and is precisely
the turn of its incoming triangle. All eight odd swaps can therefore
be taken next. Any later even swap left after removing the terminal
events must be followed by its two odd neighbors before their
next turns. This counts $119-6-8=105$ swaps in blocks. A block
centered at $i$ changes four labels $(a,b,c,d)$ to $(c,a,d,b)$
by exchanging $b,c$ then $a,c$ and $b,d$. Each comparison must
agree with original rank and reverse with target rank. Decreasing
the next center by four or more would permit commuting two
disjoint blocks, so the lexicographically first representative
satisfies the lower bound in the code. Tied crossings on disjoint
wires may be ordered arbitrarily.

The memo table is cleared for each target. Within a target each
forward block increases inversions by three, so the depth is fixed
by the permutation. The successful-output recursion retraces all
such branches, even for states visited earlier. In particular it
does not discard different histories just because they reach
the same state.

### Rank reconstruction

For $L_j=y-m_jx-b_j$ in left-rank order one has $[ijH]<0$
at $i<j$ except the parallel pair. At its labels $i,j$ one has
$L_j=L_i-\delta H$ for $\delta>0$, giving
$\operatorname{sgn}[ijT]=\operatorname{sgn}[iTH]$.
The opposite new lines can be rescaled to add to a positive
multiple of $H$, yielding the negative sign in the analogous test.
At a finite old crossing the sign against any third label is
its evaluated sign times $\operatorname{sgn}[ijH]$. These
conventions agree across the old crossing word and the list of
six missed pairs.

The starting direction of each oriented new line is gap
$g=2i+23-2y$. At gap zero relative to the cut all old forms
are negative. In the clockwise traversal label $j$ is positive
for $(g-j)\bmod32<16$. The old parallel pair crosses together
at infinity and is reversed in the outward order on the right.
Transporting the order back to the line transposes exactly the
missed pairs, with $R$ before $X$ from infinity. This uses
affine half-planes, so a shared old label cannot belong to two
different disjoint transpositions on the same wall. The code
checks adjacency each time.

At slot $p$ with $b'$ preceding backward crossings the nonincident
negative count is $7+p-2b'$ minus one at a backward slot. An
active side starts after seven backward crossings. With $n$
nonincident negatives the adverse slot is $6-n$ before the side
or $7+n$ after it. The change in the count of preceding old hits
at slot $p$ is
$2[p\ge7]-[p\ge z]-[p>z]$ for an adverse slot $z$, accounting
for the extra side hits and two empty gaps. The four unused-line
tables agree with the direct crossing counts above.

For each nonparallel new pair the two slots must agree in old
signs and negative count and each must have the correct sense.
The computation found exactly one pair per crossing and each slot
is used once. The sign of a later form $k$ at an earlier crossing
with $j$ is its sign at the start of the line $i$, giving
$[ijk]$ sign minus the product of the two angular senses. This
checks every kind of triple, including those involving $H$.
Thus the six noncyclic new triples in the generator are verified
outcomes of the rank computation. They need not be postulated.

## Computational cross-checks

I ran the following from the experiments directory, using private
scratch paths for the temporary files.

~~~sh
clang++ -std=c++17 -O2 -Wall -Wextra -Werror -fsanitize=undefined -fno-sanitize-recover=all 03-words.cpp -o words
clang++ -std=c++17 -O2 -Wall -Wextra -Werror -fsanitize=undefined -fno-sanitize-recover=all 01-nine.cpp -o nine
./words > W
python3 03-ranks.py < W
python3 03-chirotopes.py --verify > G
./nine < G > N
~~~

The rank test gave 25 rows. The integer test certified all 25
cases with the exact positive support sizes in 01-nine. No
sanitizer error occurred. SHA-256 values were

~~~text
W f8c940fd3ed4adb02b277c5614f23f4b1b97b807e93dc23b0da55d9ae6594d79
G a7dafeaf15876e1091a356d42a340fb7db5a582c7a37eab13877bd3df7a11d53
N a5f9c37d03d01453636188820a75ec905f370ea30733d22e730b7e52874cb421
~~~

I made these additional hostile checks in private scratch programs.
They are supplementary tests. The published test inputs and proofs
above do not depend on their availability.

* Independently searched backwards from the order on the right,
  using the inverse swaps $i+1,i-1,i$, checking each separate
  inversion against both the starting order and the stripped
  left target. I used a 64-bit permutation and cached failed
  states only, restricting the previous center to be at most
  the current center plus two. I obtained the same 25 full words.
  Removing the three filters mentioned above enlarged the initial
  search from 10 to 36 parameter choices and still gave exactly
  those 25 words.
* Recovered the new-line orders from the determinant signs alone.
  Along line $i$ the comparison of the finite crossings $j,k$ has
  sign $[ijk][ijH][ikH]$. Every pair of positions was checked.
  Adjacent old-hit counts on active lines, counts of adverse
  corners, the six depths and the resulting $x,t,e$ parameters
  agree with the generator's input in all rows.
* Searched all balanced subsets for counterexamples in each of the
  25 sign tables and in the separate integer 32-line sample with
  SHA-256 prefix e7cd77a528ab. For each prospective new line use
  the smaller of its positive and negative counts over finite pairs
  already chosen old. Costs never decrease as more old labels are
  selected. Sum the costs of labels already omitted and the
  cheapest remaining costs to make 16 new lines, pruning above ten.
  For a full subset with total at most ten, the majority choices
  hold simultaneously at some old vertex since there are many
  more than ten. This determines the corresponding chamber signs.
  In each table only the first 16 labels as old survived, with
  total nine. In the integer sample only the first 16 labels
  survived with total ten. This tests the counting conventions,
  not the universality of the inequality.
* For the pseudoline part of 03-nearseparation I checked that the
  projected initial angles put all nonparallel pairs in decreasing
  slope order after reorientation. The parallel offsets are
  ordered by a third transverse sign. Each accepted interchange
  has the prescribed lower set, and there are exactly $496-9=487$
  interchanges without repeats. In a polygonal realization each
  one creates one new chamber of sign $(-1)^j$ at rank $j$.
  The initial 33 gaps give a signed unit. A lower set cannot be
  recovered after its defining pair reverses, proving the count
  $346+174=520$ independent of a representation theorem.

## Checking the exact contradiction independently

The C++ test 01-nine uses alternation of brackets. At pivot $e$ a
parallel pair with $[eab]=0$ gives
$[eaj][ebk]=[ebj][eak]$. For nonzero products this gives a
homogeneous equation on the log absolute values. An ordered pair
of disjoint projected adjacent pairs $a,b$ and $c,d$ gives
$$
 [eac][ebd]=[eab][ecd]+[ead][ebc].
$$
The three signs are tested directly, so no assumption that a
claimed sort order is geometrically valid is needed. The corresponding
strict linear form has positive terms $x_{eac}+x_{ebd}$ and negative
terms $-x_{ead}-x_{ebc}$. The sparse reduction multiplies by the
absolute pivot before subtracting an equation and divides by positive
content. Dropping duplicates or rows with a one-sided column is safe
for a contradiction. A zero strict row is itself a contradiction.
The numerical search and the choice of pivot in a repair cannot
grant acceptance. The verifier checks nonnegative weights, at least
one positive, with every column summing to zero in the original
reduced strict rows.

I checked integer ranges with assertions active. At most
$33\cdot32\cdot29/2=15312$ rows with 5456 columns suffice, so even
a full flattened index and products of occurrence counts fit signed
32 bits. Reduction products use coefficients below 20000 before
each multiplication, giving differences below $8\cdot10^8$.
Repair pivots have absolute value one. The guarded integer updates
are bounded by $(8\cdot10^8)^2+8\cdot10^8$ in signed 64 bits, with
a further rejection above $10^6$. Finite nonnegative numerical
inputs at most $10^6$ scaled by $10^9$ are safe to round. Repaired
weights are checked against $10^{15}$. Dot products and back
substitution are bounded by
$15312\cdot10^{15}\cdot(8\cdot10^8)<2^{127}$.
I also ran the verifier with undefined behavior sanitization.

To attack the reduction I instrumented a scratch copy to emit the
original index tuples and the supported reduced rows and weights.
I checked these independently with Python integers without using
the equation basis. In each table the only collinear triples are
$H,u,v$ for disjoint pairs of parallel lines. In a real realization
put $H=e_3$, rescale each pair to have equal normal and then jointly
scale the two lines so that $v=u\pm H$. Negative scalings do not
affect the requirement of equal signs of the three products, since
each involves the same labels with the same multiplicities.
Therefore for every transverse $j$
$$
 |[Huj]|=|[Hvj]|=|[uvj]|.
$$
My independent check reconstructed the three product signs for
each original tuple from G. I converted its strict row to canonical
indices by replacing any pair inside a bracket by one member and
$H$, replacing either paired label in an $H$ bracket by the same
representative, and sorting indices within each absolute bracket.
I collected coefficients and divided by positive content.
Each table gave 14538 distinct primitive forms. Every supported
reduced row after this same normalization matched one of those
forms with the correct orientation. Independently summing the
weighted unnormalized reduced rows in all 5456 columns gave zero
with positive integer weights on the support in all 25 instances.
Thus even if the implementation of sparse substitution had silently
introduced a non-equation, the supported rows still give a direct
contradiction on any real realization in these coordinates.
