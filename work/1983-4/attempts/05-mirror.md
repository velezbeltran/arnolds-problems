# 1983-4 · Reflection without fixed lines at 32 · 29 December 2026

[Record](../../../catalog/1983/1983-4.json) · English scan pp. 50 and 423.
This is a candidate computer-assisted exclusion for the 32-line case.
It uses the elementary upper bounds and sweep argument in
[the draft](../paper.tex) and the
[stand-alone C++17 verification](../experiments/05-mirror.cpp).
An arrangement may still attain 172 without such a symmetry.
In particular, reflection with a pair of fixed lines is a separate case.

## Reduction to four masks

Suppose an arrangement of 32 straight affine lines attains imbalance
172 and admits an affine reflection fixing no member of the arrangement.
Call the larger class black. Put the reflection in coordinates
\((x,y)\mapsto(x,-y)\), so no vertical occurs. A horizontal line
must be paired. The parallel directions will be indexed by consecutive
blocks in the slope order, counting individual lines from zero.

By the even-ceiling argument projective simplicity is necessary.
With k parallel pairs and \(C=496\) the affine and projective identities
give
\[
  516=525-k-2D_a=493+3g-2D_p,\qquad g\le k.
\]
Thus \(8\le k\le9\) and k is odd. Necessarily
\(k=9,\ D_a=0,\ g=9,\ D_p=2\), since g has the parity of k.
All bounded black faces are triangles and all unbounded black faces
are wedges. Each double hit on the line at infinity has black intervals
on both sides. All nonhorizontal parallel pairs occur in reflected
pairs of directions, so the two horizontal lines occur.

On the mirror axis between consecutive vertices the invariant chamber
is white. Indeed a black triangle would need a fixed side and a black
wedge would meet the axis in a ray. There are 15 axis crossings and
they preserve the axis color. Thus the middle gap in a vertical sweep
is white and the black gaps have odd numbers of lines below them.
The two lines in each parallel direction bound a white gap at the
left end since the neighboring intervals at infinity are black. Their
positions are \(2j+1,2j+2\), with \(0\le j\le14\), using zero-based
slots from bottom to top. The selected nine j's are symmetric about
7, which itself is selected.

Consecutive double hits force a projective black face of at least
four sides, since a chord joining two vertices of a triangle cannot
pass through its interior. Different intervening intervals give distinct
faces by convexity. At most two such adjacencies are possible by
\(D_p=2\). There are at least two, since separating nine selected
positions on this path of fifteen positions would require eight
unselected positions and only six are available. The two ends of the
path are separated in the cyclic order by single hits. The possible
four-element selections among \(0,\ldots,6\), encoded by sums of
\(2^j\), are therefore 43, 45, 53, 85. With 6 selected the only
choice is alternating 0,2,4,6. Otherwise exactly one adjacent pair
is required among the four selected indices in 0 through 5.

## Reduced words and pruning

Use \(s_i\) for the exchange of slots i and \(i+1\). The initial
labels equal their slots. The final list q is the reversal with the
order within each parallel pair restored. Every pair of lines except
a parallel pair crosses once. Order swaps by the abscissa of their
crossings. Simultaneous crossings are disjoint and can be grouped
in mirror orbits. Commuting disjoint swaps preserves all orders of
crossings on individual lines.

For even i the subsequence on \(s_i\) and its existing neighbors
starts and ends with \(s_i\) and alternates \(s_i\) with a neighbor,
by the wedge and triangle condition in that black gap. The left and
right unbounded faces differ because the lowest \(i+1\) labels change.
As in the draft's eleven-line argument, commute all first even swaps
to a prefix. After each odd swap commute forward both of its even
neighbors. They are required before any intervening dependent swap
by that same alternation. They cannot have already been allocated to
an earlier odd swap because each adjacent odd occurrence requires
its own following even swap. The order among odd swaps is undisturbed.

Thus after the prefix there are blocks
\[
 K_i=s_i s_{i-1}s_{i+1}\qquad(i\ \text{odd}).
\]
Mirrored blocks \(K_i,K_{30-i}\) with \(i<15\) are disjoint and
may be performed together. A central block \(K_{15}\) stands alone.
The 15 axis vertices each use one central block. The 487 crossings
give 157 blocks after the 16 initial exchanges. Hence the folded
word has \(15+(157-15)/2=86\) letters among \(1,3,\ldots,15\).
A lexicographically least representative under commuting disjoint
folded blocks never decreases by more than two at a step. Every word
therefore has a representative visited by the unpruned recurrence.

Here are the additional necessary pruning rules. Write z for the inverse
of q. One block transforms slots in two adjacent even-odd pairs
\((a,b),(c,d)\) to \((c,a),(d,b)\). Each crossing must reverse an
inversion relative to q. The two members of a final even-odd slot
pair must have their mutual crossing in those very slots, either in
the prefix or in the last block to touch them. Thus b,c cannot be
final partners. If a,c or b,d are such partners their final slots
must be exactly those just assigned. Partnership is the exclusive-or
test on final slot numbers in the code.

For each label L and R in the program count its remaining crossings
from the left and right. In an even slot the next move may be two
places left or one place right. In an odd slot it may be one left or
two right. Hence if all remaining moves are to one side the parity
is forced. For example an even-slot label with only left moves has
an even count, and with only right moves has an odd count if nonzero.
Both labels in a slot pair move on the next block touching that pair.
Thus if one is finished both must be. Otherwise at least one of the
two moves for the pair as a whole must remain possible. These are
the tests in viable. By reflection it suffices to store the lower
half of the current slots. At the central block the two unknown upper
labels are precisely the reflected lower labels.

## Exact obstruction to straightening a word

The check even permits a nonsymmetric straight realization with the
same affine crossing data. Represent line i by
\(v_i=(m_i,1,b_i)\) when \(y=m_i x+b_i\), and infinity by
\(v_I=(0,0,1)\). Use brackets for determinants of triples in this
order. For \(a<b<c\) the bracket is positive precisely when ab crosses
before ac, assigning a missing ab crossing time \(+\infty\).
Indeed when the slopes differ the determinant is
\((m_a-m_b)(m_a-m_c)(x_{ac}-x_{ab})\).
When ab is parallel its sign is that of \(b_a-b_b<0\).
Also \([abI]\) has the sign of \(m_a-m_b\). These signs determine
all ordered brackets by alternation.

Scale both vectors of each parallel pair by their common positive
factor \(1/|b_a-b_b|\), so their difference is \(\pm v_I\).
In absolute value a triple containing this pair reduces to a bracket
with I and one representative from each of the two directions.
Brackets with I depend only on the two direction labels. For every
nonzero bracket write x for the log of its absolute value, identifying
variables by these reductions and disregarding the order of a triple.

For five distinct indices the Grassmann–Plücker identity gives
\[
 [eac][ebd]=[ead][ebc]+[eab][ecd].
\]
Whenever the three products have equal nonzero signs,
\[
 x_{eac}+x_{ebd}-x_{ead}-x_{ebc}>0.
\]
The code picks test quintuples by sorting other labels around e in
the rank-two quotient and taking two disjoint adjacent pairs. No
completeness of this selection is required. Each test checks all
three signs directly and does so also for its reflection
\(i\mapsto31-i,\ I\mapsto I\). Therefore averaging x with its
permuted copy preserves the strict inequalities. This justifies
the extra identification of reflected triples without assuming a
geometric symmetry of a possible realization.

The final test is integral. It requires a nonzero vector of nonnegative
integer weights on a subset of these strict rows with weighted sum
exactly zero in every variable. Such a dependence contradicts strict
positivity. Accelerated gradient iterations on squared hinge loss,
conjugate-gradient corrections and sparse elimination only search for
weights. Failed search or overflow guards yield no certificate. In
particular no optimization tolerance is an acceptance criterion.
The back substitution uses signed 128-bit sums of fewer than 10000
terms of magnitude at most \(10^{19}\) each. In the final integer
verification there are at most four contributions per row of magnitude
at most \(10^{13}\), hence the signed 64-bit sums are safe.

## Reproduction

From the repository root, build in a private working directory with
a C++17 compiler supporting signed 128-bit integers and assertions.

    clang++ -O3 -std=c++17 work/1983-4/experiments/05-mirror.cpp -o /tmp/arnold-05-mirror
    /tmp/arnold-05-mirror

The run should be evaluated by the final verified count and exit
status. No outside data or solver is used. The path counts below
include the indicated pruning and are not counts of isomorphism classes.

| Mask | Visited states | Completed words |
|---|---:|---:|
| 43 | 261282289 | 0 |
| 45 | 259433516 | 0 |
| 53 | 253209745 | 0 |
| 85 | 259438642 | 3220 |

On Apple clang 16.0.0 arm64, the program returned **verified 3220
of 3220** and exited zero in 349 seconds. The tested source SHA-256
was d52bef2d4ac05bfacecdd8ac5667301f96fb66773d1e8e08287271934ac5cf1f.
The archived copy 345e446f47d3f11921586c7fddb06f7d314449f91eb6dbfaba36ec857d83d32b
removes trailing blanks and explicitly converts three small vector sizes to int for warning-free comparison. This gives an exclusion
subject to the stated symmetry and the correctness of the enumeration
and certificate checker. Independent review is appropriate.
