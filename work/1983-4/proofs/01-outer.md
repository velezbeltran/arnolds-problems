# An untouched outer label at radius 85

29 December 2026 · [1983-4](../../../catalog/1983/1983-4.json). Alternative cut selection for [05-neighborhood](../attempts/05-neighborhood.md). It does not by itself enumerate neighboring types.

Compare the 106 oriented rows of [05-repaired](../experiments/05-repaired.py) with a simple real projective arrangement of imbalance 1854. If at most 85 triple signs differ, at least one of the 53 labels numbered 53 through 105 belongs to no changed triple. Call those labels outer, and the first 53 inner.

Write $h$ for the number of changes, $d_i$ for the number containing $i$ and $d_{ij}$ for the number containing both labels. Both tables have all majority faces triangular. Their majority product signs agree since at least $3710-12h>1856$ original majority faces survive via unchanged vertex signs. The proof of $d_i=0$ or $d_i\ge3$ in [05-neighborhood](../attempts/05-neighborhood.md) applies here. The temporary cut for that proof excludes at most $5+h<106$ labels. Hence at most $h$ labels are involved. Fix a line $E$ uninvolved in any changed triple and use it as infinity. The changed triples through each other label $i$ give exactly the inversions along $i$ in this chart. All comparison denominators have fixed signs.

Suppose all 53 outer labels are involved. At an outer label $i$, give a changed triple through it weight $1,3/2,3$ according as the triple contains zero, one or two inner labels. Denote the sum there by $w_i$. Then
$$
 3h=\sum_{i\text{ outer}}w_i+3\#\{\text{changed all-inner triples}\}.
$$

On each outer label in the original table no two other outer labels are cyclically consecutive. The checker below verifies this. Thus among the inversions along any such $i$ at least two involve inner labels. Otherwise the inner labels remain in order and at most one outer partner can move across one inner label into the next gap. Each gap originally contains at most one outer label, so there can be at most one additional inversion between outer labels. This would give $d_i\le2$. Hence $w_i\ge d_i+1\ge4$.

For a pair meeting the outer set, $d_{ij}\le d_i\le255-4\cdot52-1=46$ taking $i$ outer. For an inner pair, each changed triple on that pair and an outer label $j$ gives $w_j\ge5$. Different such triples use distinct outer labels. All-inner triples cost three each, so $d_{ij}\le255-4\cdot53=43$ for every inner pair.

If $w_i<5$ then $d_i=3$. Its inversion graph has one nontrivial component, on three or four consecutive partners. Indeed any inversion across an intermediate entry forces an inversion involving that entry, so components are intervals. A two-element component is impossible. It gives a common adjacency with odd $d_{ij}=1$, contradicted by the triangle sign comparison in [05-neighborhood](../attempts/05-neighborhood.md). With three inversions only one nontrivial component remains, with at most four members by connectivity. Number entries from zero. Enumerating the permutations with three inversions, every entry involved, and no common adjacency incident to odd inversion degree leaves $210,1302,2031$.

Check every placement on the original cyclic order. The three changes specify the entire new determinant signs through $i$. Suppose $j,k$ are consecutive in the new cyclic order on $i$. The intervening segment borders a majority triangle whose other sides lie on $j,k$. In particular $i,k$ are consecutive on $j$. The new signs $[ij\ell]$ and $[jk\ell]$ for $\ell\ne i,j,k$ thus agree up to one simultaneous reversal. Indeed use lifts of the two vertices joined by the intervening arc on $j$, which has no other crossings. Relative to the old second list this forces either a mask of changes or its complement on 103 entries. The smaller one is necessary by the bounds on $d_{jk}$. Collect all forced changes, counting each triple only once. Conflicting implications already exclude a placement.

Run `python3 work/1983-4/experiments/01-outer.py` with assertions enabled and Python 3.10 or later. The [checker](../experiments/01-outer.py) uses exact integer determinants. A partner means another outer label occurring in one of the three changed triples through $i$. There are exactly two partners in each case tested.

| $w_i$ | Some inner pair forced to have at least 48 changes | Both partners forced to have weight at least 7 |
|---|---:|---:|
| 4 | 53 | 2703 |
| 4.5 | 106 | 5300 |

The first column of counts is impossible. In the second, on each changed triple through an outer label of weight below five, every other outer member transfers to it one fifth of its own weight on that triple. Two recipients are never on the same triple, since every such partner has weight at least seven. Donors keep at least $4\cdot7/5>5$. At weight four there is one all-outer triple and two triples with one inner member. The transfer is $(2+2\cdot3/2)/5=1$. At weight $4.5$ there are three triples with one inner member, giving $9/10$. Thus the adjusted weights are all at least five, giving $3h\ge265>255$, impossible.
