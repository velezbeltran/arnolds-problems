# [1983-4](../../../catalog/1983/1983-4.json) · Candidate charts after changing one triangle

29 December 2026 UTC. This finite check concerns the projective signs
of [05-repaired](05-repaired.md), allowing arbitrary continuous changes
of coordinates preserving these signs, or any other realization of
them. It gives necessary conditions only.

## Pair sets

Use the labels of the 106 oriented forms. A chamber mask on the sphere
records their positive signs. For each pair, form the determinant signs
on other labels and include their simultaneous negatives. At each pole
all four completions occur since no third form vanishes there. Every
chamber is obtained this way since each spherical face has a vertex.
Masks determine chambers by convexity. The resulting counts are 7420
even and 3712 odd. Every even chamber has three vertices. Halving for
antipodes gives projective difference 1854.

The projective line removed at infinity cuts a succession of chambers.
Traverse its lift for a half-turn, starting immediately before crossing
label 0, on the side where its bit is zero. Every label is used once.
A single crossing changes one bit. A double crossing changes two bits
at a vertex of the current chamber. A double crossing is favorable if
both chambers are even. The affine difference is 1854 plus favorable
doubles minus unfavorable doubles. Indeed the chambers cut by the line
each split in two, and the single transitions alternate the parities,
so only doubles contribute to the difference of the chambers cut.
The sign of the difference cannot reverse with at most 53 doubles.

We enumerate paths with only singles and favorable doubles. A double
can be replaced by two single steps through an adjacent chamber, so
any higher-scoring chart contains a corresponding path for each
chosen subset of its favorable doubles. This replacement is only
a combinatorial operation. When splitting the first crossing at label
0, take that label first. The first chamber then still has a facet
on label 0.

For each start mask, memoize the maximum remaining number of favorable
doubles en route to its complement. The used labels are its symmetric
difference with the current mask. Enumerate only suffixes whose upper
bound suffices, retaining the sets of paired labels and suppressing
duplicates. The table gives exact counts in this path search.

| Pairs | Every pair entirely in 53–105 | Every pair meets 0–52 | Other |
|---:|---:|---:|---:|
| 25 | 23426 | 70252 | 0 |
| 26 | 53 | 166 | 0 |

Two consecutive favorable doubles in the reduced cyclic path are
impossible since distinct vertices of the same triangle share a label.
Thus at least two singles separate successive doubles and 26 is the
maximum. In particular a chart attaining 1880 must have exactly 26
favorable pairs and no unfavorable pair.

## A geometric exclusion

For each parallel pair $P$ choose a common affine normal $v_P$ scaled
so its two equations differ in constant term by one. Along either line
of $P$, using tangent vector $Jv_P$ as unit of parameter, the segment
cut by another pair $Q$ has parameter length
$1/|\det(v_P,v_Q)|$. This number is symmetric in $P,Q$.
Strict containment of one segment in another therefore gives a strict
comparison of two variables indexed by unordered pairs of pairs.

For labels $i,j$ of $P$, the order along $i$ is the projective order
cut at its intersection with $j$. It is determined up to reversal by
the triple signs. In the two-dimensional quotient of row space by $i$,
normalize every other row $a$ except $j$ by dividing by $[ija]$.
These rows lie on an affine line and the sign of their two-row area
is the sign of $[iab]/([ija][ijb])$, giving the comparator.
Test both members of each pair. A directed cycle precludes realization
independently of any angular bounds. Five of the 219 sets at 26 pairs
fail this test.

Run [05-charts.py](../experiments/05-charts.py) from the repository root
with assertions enabled

    python3 work/1983-4/experiments/05-charts.py

Checked at SHA-256 prefix `adabd3e4e097` with [05-repaired.py](../experiments/05-repaired.py)
at `4e251db03cdb`. No sufficiency claim is made for the surviving sets.
