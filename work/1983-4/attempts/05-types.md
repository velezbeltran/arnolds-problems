# [1983-4](../../../catalog/1983/1983-4.json) · Three maximizing projective types at 106

29 December 2026 UTC. **Candidate strengthening of the fixed-pair result.**
For any prescribed number $t$ of parallel pairs from zero through 24,
there are at least three different projective combinatorial types
attaining the maximum affine excess $1854+t$. The cases of 25 and
26 pairs remain undecided by these examples.

Run with assertions enabled from the repository root.

    python3 work/1983-4/experiments/05-types.py

I ran [05-types.py](../experiments/05-types.py), SHA-256 prefix
e37e5a05fe8f, which reads the first example in
[05-repaired.py](../experiments/05-repaired.py) and includes the
other two. All three have no projective concurrence and the same
24 parallel pairs. In each case both affine counts give 1885 and
3763. Therefore the argument in [05-repaired](05-repaired.md)
applies to each. Breaking selected parallel pairs by small rotations
preserves projective type, and each parallel pair lost subtracts one
from the imbalance.

To distinguish the projective arrangements, ignore infinity. Give
each input line the sum of the numbers of sides of all projective
faces incident to that line, counting a face once. The number of lines
scoring exactly 950 is respectively **7, 10 and 6**. These are
invariants of the combinatorial type even under relabeling. Indeed
at a lift of a vertex the two vanishing forms can acquire either
sign independently. The remaining signs come from direct evaluation.
Each sign vector describes a convex cone and the opposite vector
describes its antipode. Identify these two by fixing the first sign.
Counting occurrences of the resulting vectors counts corners, and
every incident line appears at a corner. The test uses these counts
and the sets of incident faces to compute the scores.

The numerical search varied the central 27 labels of the
[original construction](01-106.md). The three starting sign tables
used rows 47490, 47492 and 47489 respectively (counting from one)
of the [Parpalak–Utkin archive](https://github.com/parpalak/pseudoline-algorithms/blob/master/data/exhaustive/27.uniq-p.txt.zst).
For the new examples I tried alternative cuts of the projective
tables with one added infinity and fitted the corresponding orders
along the inner lines, retaining the original projection constraints
on the outer points. I relaxed the outer parallelism equations with
the largest residuals. Only the final integer checks are needed for
the claim. In the given labelings and orientations every pair of
examples differs in exactly 18 triple signs, supported on the same
nine labels $0,4,16,20,24,28,30,34,41$. This last comparison
makes no assertion about the availability of a sequence of moves.

## Exhaustion on the nine labels

The three examples are exactly the simple projective determinant sign
tables of excess 1854 obtainable by varying only triples contained in
that nine-label set. Here we fix the labelings and row orientations.
In particular this is an exhaustive list under that restriction for
any of the fixed-pair equality problems just considered. Run

    python3 work/1983-4/experiments/05-nine-switch.py

I ran this [verifier](../experiments/05-nine-switch.py) at SHA-256
prefix 66e459af1416. It gives 25 and 3.

Use row $E=105$ as infinity and take the lift $E=1$. The 105 affine
lines have neither parallels nor triple points by simplicity. Their
faces correspond to projective faces since $E$ itself is an input
line. Use the product of the signs of the oriented forms for color.
Choose a sweep with no vertical lines or simultaneous crossings.
The initial 106 gaps give signed sum zero. At each crossing $i,j$
the new gap contributes the sign of the product of all other forms
there, times the sign on the pair in the new gap. The former is
determined by the signs of $[ijk]/[ijE]$ for $k$ outside the pair
and different from $E$. The latter equals minus the product of the
two upward derivative signs. A common upward direction can be
selected by taking the direction of any fixed input line on $E$
and moving slightly to one side. Its evaluation signs on all forms
are then fixed by the brackets with $E$. Thus the contributions at
all crossings outside the 36 pairs in the set of nine are fixed.
At those 36 crossings even the signs of each of the other 96 affine
forms are independent of the pair, by the direct check in the
verifier.

Order the nine labels as $(0,41,34,30,28,24,20,16,4)$, and negate
the last eight forms for this argument. For every $i$ preceding
$j$ we have $[ijE]<0$ in these orientations. Take the preceding
choice of upward direction at the direction of row zero on $E$,
choosing the lift where the last eight are positive and perturbing
to make the first positive too. Therefore the nine lines start
in the indicated order, from bottom to top, since their slopes
strictly decrease. At a crossing of two of them let $m$ count
how many of the other seven are below that crossing. Their
product sign is $(-1)^{7-m}$, and the pair sign is negative.
Hence the 36 contributions sum to a fixed sign times $36-2w$,
where $w$ counts odd values of $m$. The samples all have $w=25$,
as checked by the determinant signs. Changing these 36 contributions
cannot reverse a signed excess of magnitude 1854. Keeping that
magnitude therefore requires the same $w$.

For an upper list allow every sequence of adjacent swaps reversing
the nine labels, swapping each pair once. With positions starting
at zero, each move on an increasing adjacent pair in positions
$m,m+1$ earns $m$ modulo two. The maximum remaining score is
computed recursively on the permutation, since each swap adds
an inversion. Keeping exactly the moves attaining that maximum,
collect the masks of positive brackets on increasing triples
of positions in the original ordering. When labels $a<b$ cross,
record the bit for $a,b,c$ with $c>b$ precisely if $c$ lies
above the crossing. Indeed $[abE]<0$ and the value of form $c$
there is then negative. This determines each bit once, and the
computed maximum is 25. The set of masks giving it agrees exactly
with the three integer samples. The test needs no assumption of
straight realizability of an arbitrary swap sequence.
