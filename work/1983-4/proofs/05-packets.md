# [1983-4](../../../catalog/1983/1983-4.json) · Four-line restrictions beyond tight supports

29 December 2026 UTC. **Candidate lower bound of 26 projective triangle
mutations** from the 171 witness to any straight 32-line arrangement
attaining 172, with free changes of chart and the intermediate
pseudoline convention of [01-support](01-support.md). This is a
distance bound. It says nothing about existence of the target.

I reviewed that proof at SHA-256 prefix `587271be0f75` and its checker at
`d7d6de92c987`. The commutation, support and freezing arguments check
out. In particular the shortest intervening repetition proof works
after choosing any outside line as infinity. Among three crossings on
each of the repeated triple's lines, the fourth line is initially and
finally outside the other two. It changes order with both or neither.
For the tight four-line converse, if the two swaps on crossings with
$j,l$ then $j,k$ occur along $i$ and the other swap is forbidden,
$l$ initially lies between $j,k$. The analogous statement on $j$
gives the asserted cut. I use the cluster, support, freezing and
shortest repetition results from that proof.

## Repetitions on small supports

A cluster can be run first. For contribution two and support size
at most 26, the union test in the accompanying checker excludes
seven initial marked quadrilaterals losing original white neighbors.
Exactly six lose neighbors, so the two untouched ones consume both
final marks after this cluster. Every initial black triangle present
at this endpoint must be triangular there.

I first justify using the existing padded 21-label freezing test even
if some triples occur repeatedly. In this paragraph call a pair fixed
if **every** triple using it occurs an even number of times in this
cluster. Choose an outside line as infinity. Along any other line,
the relative order of two crossings reverses exactly when the
corresponding triple occurs oddly. Crossings with infinity never
move through any other crossing. Thus a pair fixed in this sense
has the same vertex signs at the two endpoints. The initial test
using exterior signs freezes only pairs that never participate.

The two closure rules are sound for this endpoint interpretation.

* Suppose two vertices of an initial black triangle are fixed.
  The edge between them is still present at the endpoint. On its
  line the two crossings have unchanged order relative to every
  other crossing, including the cut at infinity. On infinity itself
  all crossings are stationary in order. Thus the same black label
  abuts the same edge, as follows from the two endpoint sectors.
  Because that black face is triangular, the same third pair closes
  it. The sign at the third vertex of the line carrying the first
  edge agrees with the black sector, and all other nonincident
  signs are those of that sector. For a finite third vertex the
  sector is lifted in the chosen affine chart. This also applies
  when the fixed edge is on infinity, using the same side of that
  edge on the sphere. If the third vertex is on infinity its pair
  is already fixed. In particular all third-vertex signs are
  unchanged. At a finite vertex each sign toggles precisely for
  the corresponding triple, so the third pair is fixed.
* Any odd triple is a reversal on each of its three lines. Its
  crossings cannot straddle a fixed crossing since their two
  comparisons with that crossing are unchanged. Therefore they
  satisfy the same initial open-interval test of 01-support, and
  a pair in no remaining candidate is fixed.

All pairs thus freeze for supports up to 21 by the 176 padded
checks. This would leave every vertex with the same four sector
labels at the endpoint, hence the whole set of topes and its
signed excess unchanged. Contribution two is impossible there.

## Shortening a nearest repetition

For a cluster of $k$ flips on $s$ labels, the slack $k+2-s$ dominates
the slack of every nonempty connected subcollection. Start with that
subcollection and append the rest in connected order. Each extra
flip adds at most one label. I claim that **at slack at most four
there is no repeated triple in a shortest path**, provided there is
a line outside the support. Bring this cluster to the start and
choose such a line for infinity.

Suppose $e=ijk$ repeats and take two closest occurrences of a
repeated triple. By the intervening parity argument of 01-support,
for every fourth line $l$ either all three of $ijl,ikl,jkl$ occur
between these copies or none do. Each occurs at most once in that
interval. At least one such $l$ is needed, since otherwise the copies
commute together and cancel. Two would give a connected set of eight
flips on five labels of slack five. Thus there is exactly one.
Write $f,g,h$ for the three flips with $l$ in chronological order.

The word $e,f,g,h,e$ can be made consecutive by commutations. To see
this, follow line $i$ between the two copies. The crossings with
$j,k$ start and end adjacent. No line outside $Q=\{i,j,k,l\}$ can
pass either crossing during this interval, so no outside crossing
lies between them. The crossing with $l$ passes each once, hence
between its two swaps it lies between them and cannot pass any
outside crossing. The same holds on $j,k$. A move outside $Q$ before
the middle move $g$ can thus share no pair with an earlier move of
this word. Sharing a pair of $e$ is excluded by uniqueness of $l$.
Sharing a pair involving $l$ with $f$ would require both swaps on
the corresponding line to have already happened. Symmetrically a
move after $g$ shares no pair with any later word move. Commute the
former moves to the left and the latter to the right.

Replace this consecutive word by $h,g,f$. Throughout the original
word the six vertices of $Q$ have the same signs on every outside
line, since those signs are unchanged and agreement propagates by
shared vertices. Thus no outside crossing obstructs a triangle on
$Q$ during the replacement either. On each side, two vertices with
matching exterior signs have no outside crossing between them since
a pair of affine pseudolines meets at most once. A triple therefore
admits a flip if its three vertices agree on the fourth line. These
three affine segments then bound an empty triangle, as every other
line is unbounded and cannot enter without a boundary crossing.

For each proposed flip, compare the preceding moves on the other
three triples of $Q$ with those preceding its occurrence in the old
word. The two lists as sets are complementary. For $h$ they are
empty versus $e,f,g$, for $g$ they are $h$ versus $e,f$, and for
$f$ they are $h,g$ versus $e$. At each vertex the fourth sign has
therefore reversed, so agreement still holds. The shorter word ends
with the same crossing orders and signs, since the parities on every
triple agree. These orders with the unchanged directions at infinity
specify the same labelled arrangement up to isotopy by identifying
the vertices, the intervening edges with their sectors, then the
disc faces. The remainder of the path is unchanged. This contradicts
minimality and proves the claim.

## Connected paths with small support slack

In a shortest path, test a contribution-one cluster of length
at most $K=11$, or a contribution-two cluster of length at most
$K=24$. Its support $T$ has size $s\le K+2$ and by the preceding
argument and the original union test we may take $s\ge11$ or $s\ge22$, respectively.
Thus the connected cluster has slack at most four and every triple
occurs at most once. For every connected subset $D$ of its triples,
adding the others in connected order gives
\[
 |D|\le K,\qquad |D|+2-|\bigcup D|\le K+2-s.
\]

Enumerate the exact support and a group of $3j$ marked labels losing
neighbors by padding the mandatory unions of 01-support. Remove
pairs outside $T$ and those disagreeing on the common exterior
region. For contribution two apply the two freezing rules as well.
For contribution one we make no triangular endpoint assumption.
Reject if any line of the exact support has no remaining pair.

A candidate triple uses three remaining pairs. For each four-label
set in $T$, called a packet here, enumerate a list of potentially
legal subsets of its at most four candidate triples. Start from the
empty subset. To add a triple $e$, the three pair vertices of $e$
must all have the same sign on the fourth line just before this
flip. Indeed its bounded triangle in the decone avoids that line.
At the vertex opposite $j\in e$, the fourth-line sign is the
initial one toggled exactly if the triple omitting $j$ in this
packet is already in the subset. No other flip changes that sign.
This proves by induction that the actual intersection of the
cluster with each packet is listed. We require no joint ordering
across different packets.

Grow a connected partial set $D$. Whenever its intersection with
a packet is unlisted, branch over the inclusion-minimal additions
in that packet making the intersection listed. These additions
all meet a previous triple in a pair. If a true cluster contains
$D$, at least one choice remains inside it, by taking a minimal
listed superset within its packet intersection. Repeat until
every restriction is listed, discarding sets violating either
size bound. Only packets of newly added triples need rechecking.
First apply this procedure to singletons and remove triples which
yield no possibility.

For each line in $T$ use the remaining triples containing that line
as a target set. Every such target must meet the actual cluster,
since $T$ is its exact support. Join triples sharing a pair. Try
all pairs of target sets in decreasing order of minimum graph
distance, stopping if one pair fails. For each pair search for a
path between them, applying the packet additions after every extension.
If a cluster exists,
take a shortest such path within it. It has at most $K$ vertices
and no chord, so after leaving a vertex we can block that vertex
and all its neighbors at later extensions. Distance to the second
target in the full remaining graph lower-bounds the steps still
needed. Every prefix can be followed with partial sets inside
the cluster, even if additions have already included later path
vertices. The search rejects every case.

Run from the repository root with Python 3.10 or later and assertions
enabled. The [checker](../experiments/05-packets.py) imports and
executes 01-support.py. The final rows give the following counts.

    python3 work/1983-4/experiments/05-packets.py

| $K$ | $s$ | Padded cases | All labels after exterior test | Packet tests |
|---:|---:|---:|---:|---:|
|11|11|32|32|32|
|11|12|688|176|176|
|11|13|6992|464|464|
|24|22|884|132|8|
|24|23|2680|224|9|
|24|24|5460|378|11|
|24|25|7872|471|23|
|24|26|8248|620|89|

Consequently every positive contribution-one cluster needs at least
13 flips by parity, and a contribution-two cluster needs at least
26. Reaching the target requires either two or more of the former,
one of the latter, or reversing the majority at cost at least 161.
This proves the proposed bound. The proof does not exclude a path
of length 26. In particular at slack at least five the nearest
repetition can involve more than one traversing line, and a
contribution-one cluster of 13 flips is outside these tests.
