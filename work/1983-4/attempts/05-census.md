# 1983-4 · Exact straight-line lower bounds · 2026-12-29

[Record](../../../catalog/1983/1983-4.json) · English scan pp. 50 and 423.
Target the absolute checkerboard imbalance for distinct affine lines,
allowing parallelism and concurrency. These are lower bounds. The upper
bound for each size requires a separate argument.

## Integer certificates

For \(y=ax+b\), take the following \((a,b)\) pairs at \(n=22\).

    (-62,0)  (-56,-8) (-75,-4) (-57,-15) (-88,-20) (-61,-18)
    (-73,-22) (-52,-20) (92,83) (-93,-102) (-34,-7) (-35,77)
    (-46,7) (-93,77) (-52,12) (-61,24) (-50,7) (-73,34)
    (-53,2) (-70,11) (-60,-1) (-35,-14)

I get 165 and 84, hence **81**. There are five parallel pairs and
no triple point. The same calculation for \(n=12\) gives 49 and 26,
hence **23**, with four parallel pairs and no triple point.

    (3,-9) (3,11) (14,-19) (14,6) (6,-2) (6,18)
    (-5,16) (-5,-8) (10,0) (7,3) (-25,7) (16,-13)

These match the generator-search figures in
[Belëv, Parpalak and Utkin, §8.1, pp. 34–35](https://parpalak.com/download/arnold.pdf).
The explicit integers above certify straight realizability independently
of the scope and stopping conditions of that search.

## Independent counts

[05-count.py](../experiments/05-count.py) uses only Python's standard library.
Run from the repository root.

    python3 work/1983-4/experiments/05-count.py --verify
    python3 work/1983-4/experiments/05-count.py --test

The first command prints size, number of parallel pairs, larger count,
smaller count and difference. Without arguments give rational triples
\(A,B,C\) for \(Ax+By+C=0\) as whitespace-separated rows on standard input.
Proportional triples are rejected.

1. Normalize each form, then parametrize its zero line by a rational point
   plus \(t(-B,A)\). Sample the open intervals complementary to all *distinct*
   finite zeros of the other restricted forms. At each sample keep the signs
   of the other forms and insert either sign in the missing coordinate.
   These are actual neighboring chambers by continuity. Every chamber
   has a side for nonempty arrangements, and a fixed sign pattern is convex,
   hence connected. Deduplicate the vectors and count by Hamming parity.
   Adjacent regions differ in exactly one sign.
2. As an independent check shear the abscissa to remove vertical lines.
   Before the first event the \(n+1\) vertical gaps have alternating parity.
   At a vertex with \(m\) lines through it and \(b\) below it, exactly
   \(m-1\) new gaps start, of parities \(b+1,\ldots,b+m-1\bmod 2\).
   They have this vertex as leftmost point in their closures, because two
   of the incident lines bound each gap and reverse order there. A distinct
   vertex on the same vertical slice acts in a disjoint neighborhood.
   Every chamber with finite left endpoint starts this way by convexity.
   Thus the two independent methods must agree up to a global color swap.

The second command cross-checks both methods on every subset of size
at most eight from the twelve lines \(x,y,x+y,x-y\in\{-1,0,1\}\)
(each expression set equal to each constant). This exercises parallel
families, vertical lines, simultaneous vertices and multiplicities up to four.

## Discovery

The 12-line example came from bounded simulated annealing of integer
slopes and intercepts with four slope equalities. The 22-line seed was
the odd-numbered data rows of [Parpalak and Utkin, Appendix B, Table 1,
p. 14](https://arxiv.org/pdf/2604.22035v1) together with the projective
line at infinity. I traversed sign vectors to seek a new line at infinity
crossing five vertices in majority-colored sectors and the remaining
lines singly. This suggests an order of slopes with five ties. I then
perturbed the dual points numerically to enforce these ties while targeting
the oriented triple signs. A bounded search rounded and adjusted the
coordinates. These heuristic steps need no correctness assumption for
the certificates. The count depends only on the displayed integers.

## Larger certificates

Further integer pairs are in the same verifier's `witnesses` dictionary.
Both methods give the following counts. The indicated \(k\) is the number
of parallel pairs. In each case the sum agrees with
\(1+n(n+1)/2-k\), excluding any finite multiple intersection.

| \(n\) | \(k\) | larger | smaller | difference |
|---:|---:|---:|---:|---:|
| 26 | 7 | 229 | 116 | 113 |
| 28 | 7 | 266 | 134 | 132 |
| 30 | 7 | 305 | 154 | 151 |
| 34 | 8 | 391 | 197 | 194 |
| 42 | 10 | 595 | 299 | 296 |
| 46 | 11 | 713 | 358 | 355 |

The [2012 tables, §8.1, p. 37](https://parpalak.com/download/arnold.pdf)
report 149 and 190 at the 30- and 34-line \((n,k)\), each unmarked for reliability.
The last two sizes have no rows in that section. This is a comparison
to those tables only.

At 26 the [2012 tables, §8.1, p. 36](https://parpalak.com/download/arnold.pdf)
also give 113 for seven pairs. I obtained a straight realization by starting
from projective class P25-1hqv0u67inm89, line 2311 in
[Parpalak and Utkin's pentagon data](https://raw.githubusercontent.com/parpalak/pseudoline-algorithms/master/data/exhaustive/25-b5.skip5.uniq-p.txt)
for their [enumeration, §7](https://arxiv.org/pdf/2607.29236v1).
The proposed transversal passes through the pentagon from vertex to
vertex. Between the other consecutive pairs of vertex events it crosses
two single lines at a time.

At 28 the same 2012 page records an unconfirmed 130 at seven pairs
and 131 at eight pairs. The seed was P27-36pfbnm4gj1wb at line 831 of
[the compressed 27-line projective data](https://raw.githubusercontent.com/parpalak/pseudoline-algorithms/master/data/exhaustive/27.uniq-p.txt.zst)
from the same repository. SHA-256 of the decompressed file is
165ff721249b06b2d941cbb6ebd1598810861a75785a25de42d94dde2c498a1b.
I screened the first thousand rows for realizations by a numerical fit,
then tested the projective cut paths of the candidate realizations.
The successful cut alternates seven vertex events with seven pairs of
single crossings.

For the other four rows I started with the [LineOrder gallery](https://zegalur.github.io/line-order/gallery/kobon.html),
P. Savchuk's 29-line table based on Suzuki and mirror-symmetric 33-line table,
and [Parpalak and Utkin, Appendix B, Tables 1 and 2, pp. 14, 16](https://arxiv.org/pdf/2604.22035v1)
for 41 and 45. The gallery rows specify the order in which each line meets
the others. I adjoined a projective line at infinity as above. Starting
from a majority cell, a search changes one sign if crossing a side and
two signs if crossing a vertex in majority sectors. It stops at the opposite
sign vector, changing each coordinate only once. Grouping simultaneous
changes gives a proposed order of slope classes. I used a damped Gauss–Newton
iteration on squared positive parts of violated determinant and slope-margin
constraints, followed by integer rounding and local perturbations.
A proposed path by itself does not certify a geometric transversal.
The final integer census is independent of the search and source data.

## A restriction on mirror searches

In a mirror-symmetric search suppose the axis is \(y=0\), two lines
are \(y=\pm1\), and the others occur in reflected pairs with finite,
nonzero slopes. Assume there are no finite multiple crossings, the
number \(h\) of lines above the axis at generic abscissae is even,
every odd vertical gap from the top belongs to the majority color,
and every bounded majority face is triangular while each unbounded one
has just two sides. If there are at least two nonhorizontal pairs, the
smallest absolute nonzero slope must occur in more than one pair.

Indeed write the upper arms as \(V_i(x)=s_i|x-t_i|\) with \(s_i>0\).
At each apex the upward sector is a majority face (gap \(h-1\))
and is bounded because of the horizontal cap. If \(s_i\) is uniquely
smallest, the third side of its triangle must be horizontal. Its slope
has to lie strictly between \(-s_i\) and \(s_i\) to meet both arms
above the apex. Thus the two contacts of \(V_i\) with \(y=1\)
are consecutive along that line. However, at either end of the
horizontal line, the region immediately above it also occupies gap
\(h-1\), with outer boundary given there by \(V_i\). Since each such
region has only two sides, those two contacts must be the leftmost and
rightmost contacts on the entire horizontal line. This contradicts
the existence of the other contacts.

In particular this rules out a horizontal mirror ansatz for 36 lines
with pairs of equal slopes in zero-based positions \((1,2),(5,6),\ldots,
(33,34)\) in the sorted slope list and all other slopes distinct,
under the face assumptions above. It gives no obstruction when the
shallowest reflected pair is tied or when the arrangement lacks the
assumed symmetry. The same shape restriction occurs at 28 despite the
successful asymmetric certificate.
