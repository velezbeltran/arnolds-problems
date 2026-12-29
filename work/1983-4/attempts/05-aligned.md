# [1983-4](../../../catalog/1983/1983-4.json) · Two more deformed arrangements

29 December 2026 UTC. **Candidate equalities $M(82)=1126$ and
$M(90)=1356$.** Use [the upper bound in the draft](../paper.tex)
and the following independent integer lower bounds. Neither result
depends on the proposed deformation rule.

Run from the repository root with assertions enabled.

    python3 work/1983-4/experiments/05-aligned.py

The [data and verifier](../experiments/05-aligned.py) specify each
line by $Ax+By+C=0$. Every homogeneous triple has nonzero determinant.
The indicated number of pairs have vanishing normal determinant.
As for [54 lines](05-fiftyfour.md), exact counting by region signs
and by the change in vertical gaps at each crossing agrees.

| Lines | Parallel pairs | Smaller | Larger | Difference |
|---:|---:|---:|---:|---:|
|41|0|288|574|286|
|45|0|346|690|344|
|82|20|1129|2255|1126|
|90|22|1359|2715|1356|

I searched with the odd-half-size rule of [05-fiftyfour](05-fiftyfour.md).
The starting projective types were those of the 42- and 46-line
examples in [05-count](../experiments/05-count.py), obtained from
[Parpalak and Utkin, Appendix B](https://arxiv.org/pdf/2604.22035v1)
as detailed in [05-census](05-census.md). I tried fixing a seed line
as the temporary infinity, cyclically shifting the remaining angles,
and fitting the orientation inequalities with an adjustable outer
layer of antipodal pairs plus one further line. In the row order
of 05-count, zero-based, the respective successful choices of
temporary infinity were 15 and 15, with shifts 11 and 25 in the
angular order used for initialization. After selecting a consistent
sign of the old offsets I expanded the outer distances and rounded.
The final counts use only the printed integers.

The related **odd** triangle maxima are already represented in the
Parpalak–Utkin gallery. Their earlier rational certificates record
901 triangles on [53 lines](https://github.com/ud1/kobon-solutions/blob/d19e98cd63662601aa81de1ca0bce9d875c36460/gallery/certificates/53/53-o67f487lia79.json),
2133 on [81 lines](https://github.com/ud1/kobon-solutions/blob/d19e98cd63662601aa81de1ca0bce9d875c36460/gallery/certificates/81/81-164v1mq31zre5.json)
and 2581 on [89 lines](https://github.com/ud1/kobon-solutions/blob/d19e98cd63662601aa81de1ca0bce9d875c36460/gallery/certificates/89/89-23ajtqpsb1itp.json).
The deformed arrangements certify even affine checkerboard counts.
I make no priority claim about odd triangle maxima or distinctness
from earlier projective types.
