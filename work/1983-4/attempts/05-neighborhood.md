# [1983-4](../../../catalog/1983/1983-4.json) · An unrestricted neighborhood of the perfect 106-line table

29 December 2026 UTC. **Candidate finite classification.** Compare the
nonzero three-row determinant signs of 106 labeled oriented projective
lines with those of [the first example](../experiments/05-repaired.py),
using increasing triples. Among all simple straight arrangements of
projective imbalance 1854 with at most **49** signs different, the
only possible sign tables are the three realized in
[05-types](05-types.md). No assumption on the labels of the changes
or on a path of mutations is needed. Relabelings and sign choices can
be made before applying the test.

Consequently any new perfect projective type giving 1879 with 25
parallel pairs, or 1880 with 26 pairs, must differ on at least 50
triples in every comparison with this first table. This leaves open
whether the three known types admit such a chart. It gives no
unconditional improvement on the maximum.

## An untouched label

The projective face counts are 3710 and 1856. Each majority face is
a triangle, since the 11130 edges border that color once. The
majority color stays the same in these orientations. Indeed, signs
of a face are its positive-set mask up to complementation. At each
pair intersection use the determinant signs of the other forms,
filling the two incident bits arbitrarily. All four completions
occur. If none of the triples containing this pair changes,
all four masks persist. At most $3\cdot49$ pairs are affected,
so at most $4\cdot3\cdot49$ majority masks can disappear. This
leaves more than 1856 in the original color, the one with
positive product. The sign of the product in the first example
can be checked directly by the face count of 05-charts.

Write $d_i$ for the number of altered triples through $i$, and
$d_{ij}$ for the number through the pair $i,j$. We claim
$d_i=0$ or $d_i\ge3$. Suppose $1\le d_i\le2$, and collect the
labels occurring in those triples, a set of size at most five.
Choose an input label $E$ outside this set such that all triples
of $E$ with two collected labels are unchanged. At most 49 more
labels are excluded by this requirement.

Decone at $E$. Along $i$ the orders of intersections with all
other labels except $E$ differ by precisely $d_i$ inversions.
Indeed the sign comparing $j,k$ along $i$ is, up to a common
orientation, the sign of
$$
                   [ijk]/([ijE][ikE]).
$$
This follows by restricting the forms to $i$, or by normalizing
the two intersections to the lift $E=1$. All denominator signs are
unchanged. In two orders differing by one or two inversions
there is a pair of collected labels $j,k$ adjacent in both orders
with $d_{ij}=1$. For one adjacent swap or two disjoint swaps take
the two members of one swap. In the remaining case two adjacent
swaps move one entry past two others. Take those two others,
which stay adjacent.

The finite segment along $i$ between these intersections has a
majority triangle on one side, necessarily on $i,j,k$. This is
true for both orders. Its lift in $E=1$ is bounded since $E$
itself is an input line, and the triangle has no vertex on $E$.
The triangle signs on $i,j,k$ are determined by evaluating
each form at the opposite vertex. All three change by the
same factor, the change of sign of $[ijk]$, since the three
denominator signs involving $E$ are unchanged. All remaining signs
can be read at $i\cap j$. The product on the triangle consequently
changes by $(-1)^{d_{ij}}=-1$, impossible.

Thus at most 49 labels are affected, by summing $d_i$. At least
one of the 50 labels 56 through 105 in zero-based numbering is
untouched. Use such a label as infinity for the rest of the proof.

## Odd sorting words

For each proposed cut label $E$ choose the same ordering and
reorientations for the other 105 rows in both tables. Require
$[ijE]>0$ when $i$ precedes $j$ after reorientation. This is
possible by placing the normals in an open half-circle in their
angular order, with zero-based label 0 first. Negate all 105
rows if necessary so the product of the reorienting signs is
positive. These choices depend only on the unchanged signs at
the cut. Take positive determinant coordinates with $E=1$ and
all 105 forms increasing upwards. Perturb the upward direction
within the allowed open arc to avoid simultaneous events.
The slopes then strictly increase in the stated order.

Sweep from right to left. Number slots starting at zero from
the bottom, and write $s_j$ for the swap of slots $j-1,j$.
Lines start in increasing order and finish reversed, crossing
each other once. An odd gap, one with an odd number of lines
below, has positive product. Each piece at that rank between
successive swaps there is a triangle and so experiences exactly
one swap at a neighboring rank. The first and last pieces at
an interior odd rank have no neighboring swap before closing or
after opening, respectively, since a side of each is on $E$.
The top gap lasts through the whole sweep and has exactly one
neighboring swap, at rank 104, since it has a side on $E$ and
two affine sides meeting at one finite vertex.

Commute disjoint swaps. All 52 first odd swaps can be taken
first. Each even swap can then be followed at once by the
odd swaps closing the pieces on either side, since no other
swap touching those ranks can intervene. Hence the remaining
word consists of blocks
$$
        s_j,s_{j-1},s_{j+1}\quad(j=2,4,\ldots,102)
$$
and one shorter block $s_{104},s_{103}$. There are 1803 blocks
because $5460=52+1802\cdot3+2$. Take a lexicographically
least sequence of centers among those related by commuting
blocks on disjoint slots. After center $j$ the next center is
at least $j-2$, as a larger drop would commute to the left.

Each triple of increasing labels $a,b,c$ crosses in one of
two orders. Its bracket is negative for order $ab,ac,bc$
since $c$ is above $a\cap b$ and $[abE]>0$. It is positive
for order $bc,ac,ab$. Thus commuting disjoint swaps preserves
every sign, and the complete word determines the whole table.

## Search and pruning

At each step only interchange increasing pairs. A swap on
labels $a<b$ decides a triple for the first time precisely
when the third member is a smaller label still before them
or a larger one still after them. These conditions mean
that the three labels still have their original relative
order at the time just before the swap. Count a disagreement
with the reference sign once, at this first decision. The
checker stores the relevant label sets as masks and maintains
the actual prefix sets by changing just one prefix per
adjacent interchange.

For a pruning test, keep the pending crossings along each
wire $x$ in the order they would have on the reference wire.
For each other label, this rank is the number of third labels
crossed earlier, hence is recovered from the reference triple
signs. Keep separate masks for pending smaller and larger
labels.

Suppose the next center must be at least $l$. In each slot
pair $(i,i+1)$ with even $0\le i<l-2$, let the current entries
be $a,b$. If any crossing is still required on either of these
wires, the first block touching this slot pair has center $i+2$.
Indeed the only other possibility is center $i$, which cannot
be reached without first visiting $i+2$ by the drop rule.
This first block is full length. Hence $a$ must meet one
larger label before meeting any smaller label, and $b$ must
meet two larger labels before any smaller one. An empty
required choice rules out the branch.

Whenever $x$ is forced to meet a larger label $z$ before its
pending smaller labels $y$, every such $y$ earlier than $z$
on the reference wire costs a future disagreement on $y,x,z$.
Their relative order is still unchanged at the present step.
Minimize this count over choices by taking the earliest pending
larger label on the reference wire, or the earliest two for $b$.
Add the resulting lower bounds across all these wires. The
charged triple has unique middle label $x$, and the two larger
labels for a given $b$ are distinct. Thus nothing is charged
twice or already included in the spent budget.

## Reproduction

Run from the experiments directory, with Python assertions enabled
and a C++17 compiler supporting 128-bit integers.

    python3 05-types.py
    c++ -std=c++17 -O3 -Wall -Wextra -Werror 05-neighborhood.cpp -o /tmp/near106
    python3 -c 'import runpy; [print(*r) for r in runpy.run_path("05-repaired.py")["LINES"]]' | /tmp/near106

I ran the [checker](../experiments/05-neighborhood.cpp)
at SHA-256 prefix b89cdb6904b2 against 05-repaired.py
4e251db03cdb. Row bounds put the absolute sum of determinant
terms below $6(3\cdot10^6)^2(3\cdot10^{16})<2^{127}$.
Each of the 50 cuts gave one word at zero disagreements, two
at 18 and none at any other distance through 49. The checker
reports the cut followed by the first two counts and asserts
all counts. All three known tables have all these unchanged
cuts available since their differing triples use only labels
below 56. Each table requires at least one word at each cut,
so the word count leaves room for no other table.
