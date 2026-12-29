# Isolation of the two 36-line projective types

29 December 2026 · [1983-4](../../../catalog/1983/1983-4.json) · finite obstruction. The comparison here is in triple signs. No assumption about a path of mutations is made.

Let $A$ be either of the oriented projective sign tables in [02-projective36](../experiments/02-projective36.py) and [04-thirtysix](../experiments/04-thirtysix.py). Let $B$ be a simple straight projective arrangement with the same 36 labels and absolute projective excess 209. If their signs on increasing triples disagree fewer than 48 times, the tables are identical or disagree exactly 42 times. Thus, by [the chart obstruction](01-cuts36.md), a straight example giving affine excess 218 must differ in at least 48 triples from **each** reference under **every** labeling and choice of orientations. This does not improve the unrestricted numerical upper bound.

Both references occur in the [gallery comparison](00-gallery.md). I use the sorting argument of [05-neighborhood](../attempts/05-neighborhood.md) and its [later search](../attempts/05-radius.md) at smaller size. The additional issue is that the radius now exceeds the number of lines, so a separate argument is needed for a valid cut.

## Local signs and an untouched line

Every majority face in each arrangement is a triangle, as $420$ faces account for the $1260$ edges. For $h\le47$ disagreements let $d_i$ and $d_{ij}$ count disagreements containing the indicated label or pair. We have $\sum_i d_i=\sum_{i<j}d_{ij}=3h\le141$.

If $d_i\le5$, use a line $E$ other than $i$ and its at most ten partners in changes through $i$ as infinity. The orders on $i$ then differ in exactly those $d_i$ inversions by comparison of $[ijk]/([ijE][ikE])$. In particular the pair of intersections $j,k$ on $i$ bounding any common adjacency in the two orders gives the same majority triangle labels $i,j,k$. If $[jkE]$ is unchanged, the ratio of majority colors is $(-1)^{d_{ij}}$. Indeed each of the three forms on this triangle has its sign determined by evaluating at the opposite vertex. All three change signs together exactly when $[ijk]$ does. Every other form can be read at the intersection of $i,j$. This gives the stated parity. We can change $E$ to any other admissible cut to do this comparison, since adjacency in both linear orders gives adjacency in both cyclic orders.

The majority colors agree. Take $i$ of smallest incidence, necessarily at most three. Of the 35 cyclic adjacencies along $i$, at least 23 involve no partner in a changed triple through $i$. These remain adjacencies by the inversion comparison, including those next to the cut itself. One of these pairs has $d_{jk}\le6$ by the total count. Pick the comparison cut outside the labels $i,j,k$, all partners of $i$ and all third labels changed at $j,k$. The parity above is even.

In fact $d_{jk}\le24$ everywhere. Suppose $D=d_{jk}\ge25$, and call the $D$ labels $i$ of changed triples $ijk$ the partners of this pair. Every other pair has degree at most $h-D+1\le23$. For a partner $i$ with $d_i=2$ the order on $i$ has two disjoint adjacent swaps or one entry passing two others. Take the endpoints of the other swap, or the two passed entries. In either case these give a common adjacency different from the pair $j,k$, and each has inversion degree one. The corresponding pair incidence is at most 23, so a comparison cut avoiding all changed denominators exists. This gives odd parity, impossible.

Let $x$ partners have $d_i=1$, so $j,k$ are adjacent along $i$ both before and after. Let $y$ have $d_i=3$ with $j,k$ adjacent in at least one order, and $z$ have $d_i=3$ with $j,k$ adjacent in neither. By the two black triangles at the vertex $j,k$ in each arrangement, $2x+y\le4$. For each of the $z$ partners, both remaining changes on $i$ involve $j$ or $k$. Indeed take one intervening entry before and one after. If they differ then each changes comparison with at least one of $j,k$. If they are the same, that entry reverses comparison with both. Thus at least $z$ distinct changed triples outside the $D$ contain $j$ or $k$, since each such triple covers at most two of these $2z$ incidences. Counting degrees left at partners gives
$$
3(h-D)-z\ge \sum_{i\text{ partner}}(d_i-1)\ge 3D-3x-y-z.
$$
This implies $6D\le 3h+3x+y\le147$, a contradiction.

For $d_i\le5$ no common adjacency touching odd inversion degree can occur. With at most nine labels participating in inversions, a comparison cut excludes at most $1+9+1+24=35$ labels since one of the neighbors participates. With ten, the inversions are five disjoint adjacent swaps and one can take both neighbors among those ten. In particular $d_i=1,2$ are impossible.

## Compatibility of low degrees

Inversion components are intervals since inverting a pair forces each intervening element into that component. A component with just one or two inversions is impossible by the common adjacency test, as above. Thus when $3\le d_i\le5$ there is one nontrivial component, on at most $d_i+1$ entries.

Call a label of degree three, four or five low. The routine `degree_check` in [01-local36.py](../experiments/01-local36.py) places all eligible permutations (3, 7 and 17 respectively) at each of the 35 cyclic positions on each label. A contact of $i$ is another low label $j$ sharing at least one changed triple. The two choices must agree on the set of changed third labels at $i,j$ and on the two new triangle partners there. Indeed the two neighbors of $j$ along $i$ are the same unordered pair as the neighbors of $i$ along $j$, by triangularity on both sides. The checker tries every subset of possible contacts for a fixed choice on $i$ and each compatible choice at those contacts. If two contacts $j,k$ participate in a changed triple $i,j,k$ it checks that their choices are mutually compatible there too.

For every surviving choice it verifies
$$
 \sum_{j\text{ low},\ d_j<d_i}2d_{ij}+
 \sum_{j\text{ low},\ d_j=d_i,\ j\ne i}d_{ij}
 \le 3d_i-7 .
$$
Charge each changed triple equally to its incident low labels of least degree if any. A low label starts with $d_i$ possible charges. For each triple it loses at most one per other lower-degree label and half per other equal-degree label. So it receives at least $d_i-(3d_i-7)/2=(7-d_i)/2$.

If every label is touched, with $a,b,c$ of degrees three, four and five, we have $h\ge2a+3b/2+c$ and $3h\ge216-3a-2b-c$. Adding three halves of the former bound to the latter gives $9h/2\ge216+b/4+c/2$, impossible for $h\le47$. Thus an untouched line exists.

## The finite search

The script adapts [05-radius.cpp](../experiments/05-radius.cpp) to 35 affine wires with the largest untouched label as infinity, now allowing label zero as cut. We negate the first vector of the reference to orient the majority positively, since [the sign count](01-cuts36.md) has odd positive mask parity. Use the same reorientation in any target. The cut signs agree, so all remaining rows can be ordered and reoriented together. The proof of the sweep and pruning is unchanged, with 17 initial odd swaps and 193 blocks, one of them short, giving $17+192\cdot3+2=595$ crossings. All degrees of touched labels are at least three, as required by the pruning test. The checker obtains one word at distance zero, two at 24 and one each at 40 and 42 for each reference. It emits the six tables at 24 and 40 in their normalized cut orders. In this normalization $[ijE]>0$ for $i<j$ and the bracket $[ijk]$ for $i<j<k<E$ is negative precisely if $ij$ crosses before $jk$ in the right-to-left sweep.

For distance 42 the script with `--cuts` negates the cut label to give odd parity for black chambers, then applies [the chart enumeration](01-cuts36.md) using the formal triple signs in place of the original cross products. This is valid for every real realization since the signs at each lifted vertex are precisely the signs of the corresponding determinants. There are four sign extensions on each candidate. None passes the bracket test. This leaves realizability at distance 42 without the optimal affine chart undecided.

All six tables at distances 24 and 40 and all eight extensions violate the [logarithmic bracket inequalities](01-nine.md) by exact integer dependence. Reproduce from the experiments directory with assertions enabled.

    D=$(mktemp -d)
    python3 01-local36.py > "$D/signs"
    shasum -a 256 "$D/signs"
    sed 's/n=33;/n=36;/;s/cases<25/cases<6/' 01-nine.cpp > "$D/check.cpp"
    clang++ -std=c++17 -O3 -ftrapv "$D/check.cpp" -o "$D/check"
    "$D/check" < "$D/signs"

The sign stream hash here was `08c758fc0c49f65656153b46695463a9ccf734615545344a7028701e340281f0` and the six integer dependence supports were 8068, 11335, 11404, 12843, 12302 and 8625. Numerical search can find different exact supports. The integer determinant checks use signed 128-bit arithmetic, and the bracket coefficients satisfy the bounds of 01-nine with fewer than 24,000 initial inequalities.

To reproduce the extra chart exclusions use

    python3 01-local36.py --cuts > "$D/extensions"
    sed 's/n=33;/n=37;/;s/cases<25/cases<8/' 01-nine.cpp > "$D/chart.cpp"
    clang++ -std=c++17 -O3 -ftrapv "$D/chart.cpp" -o "$D/chart"
    "$D/chart" < "$D/extensions"

The chart stream SHA-256 is `b71ac694b7d62f72eec6f035b836f9cc0e148225c864c345e3feb6034a640789`. The checker must give eight certifications.
