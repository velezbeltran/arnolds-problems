# [1983-4](../../../catalog/1983/1983-4.json) · A second obstruction for the 32-line witness

**Candidate strengthening, 29 December 2026 UTC.** Starting from the
171 witness in the [draft](../paper.tex), any route by individual
projective triangle mutations to a straight arrangement attaining 172
takes **at least twelve** mutations, even with free chart changes.
Use the sign conventions, input and flip rules in the
[mark argument](00-flips.md). Intermediate steps may be pseudoline
flips. The endpoint must be simple projectively by the equality
conditions in the draft. This argument does not decide existence.

Let $B,W$ be the initial black and white projective topes and $M$
the eight initial black quadrilaterals. Write $N(x)$ for initial
neighbors. All other initial black faces are triangles. The signed
excess must go from 159 to 163 or to $-163$. The second option takes
at least 161 flips. In the first, white deletions outnumber black
deletions by two, so fewer than twelve flips means at most four black
and six white deletions.

Let $S$ contain all initial black labels ever deleted, padded to four
with arbitrary additional labels in $B$. Every white label ever deleted
from $W$ belongs to
$$
 A(S)=\{w\in W: |N(w)\setminus S|\le3\}.
$$
Indeed, until its first deletion it retains each adjacency to a black
label outside $S$. A mutation deletes only edges incident with the
disappearing triangle, by the local six-sector picture. The white
face must be triangular just before its deletion.

At least six members of $M$ have a neighbor in $A(S)$. Each untouched
one retains all four initial neighbors, so it never becomes triangular
and contributes at least one of just two final black marks. This
condition suffices for a small enumeration of possible $S$. Select
an increasing list among the 24 white neighbors of $M$, each touching
at least one additional member of $M$, stopping at six or more.
For each selected white label $w$ add just enough of its neighbors to
the current partial set to leave at most three outside, branching over
all choices and pruning above four labels. For any genuine $S$ choose
the list from $A(S)$ greedily in sorted order, skipping redundant
choices. Every addition can be made inside $S$. Thus some output lies
in $S$. The 864 distinct outputs all have size three, leaving just one
arbitrary extra black label to test.

Let $U$ consist of the initial white topes absent at the end. Enumerate
$U\subseteq A(S)$ with $2\le u=|U|\le6$. There are exactly $u-2$
final white topes outside $W$. Discard a case if more than two members
of $M\setminus S$ have no neighbor in $U$, since those quadrilaterals
still have at least four sides. Here we use that at both straight
endpoints, topes are neighbors exactly at projective Hamming distance
one, even if one disappeared temporarily.

For each $c\in B\setminus S$, the surviving old white labels supply
exactly $|N(c)\setminus U|$ neighbors. To have three sides requires
at least
$$
 r_c=\max(0,|N(c)\cap U|-\mathbf1_{c\in M})
$$
additional distinct white neighbors. Create a list with $r_c$ copies
of $c$. Two copies of the same label must use distinct white topes.
Two different labels can use a common white tope only at mutual
distance two, by parity and the triangle inequality. In every remaining
case the check finds $u-1$ entries pairwise at distances other than
two. This contradicts availability of only $u-2$ new white topes.

Run with Python 3.10 or later and assertions enabled from the repository root.

    python3 work/1983-4/experiments/01-incidence.py

The [checker](../experiments/01-incidence.py) imports the initial
topes from the adjacent 00-flips.py. Repeated tests from different
seed triples are harmless.

For $u=2,3,4,5,6$ respectively the run performed 7,680, 718,592,
562,144, 155,008 and 17,888 separation tests. All passed.
The check covers at most ten flips. At twelve flips the allowed
set $S$ can have five members, outside this enumeration.
