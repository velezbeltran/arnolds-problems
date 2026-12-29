# 1983-4 · 48 lines with difference 384 · 29 December 2026 UTC

[Record](../../../catalog/1983/1983-4.json) · English scan pp. 50 and 423.

[The certificate](../experiments/05-fortyeight.py) gives the integer rows
$(A,B,C)$ of the lines $Ax+By+C=0$. The first 24 lines have five parallel
pairs. The other 24 form twelve additional parallel pairs. Every determinant
of three rows is nonzero. Thus the affine region count is
$1+48+\binom{48}2-17=1160$. The two colors have 772 and 388 regions,
giving **384** as a lower bound. This leaves a gap of three to the
general even upper bound.

Run from the repository root with assertions enabled.

    python3 work/1983-4/experiments/05-fortyeight.py

The two methods of [05-count.py](../experiments/05-count.py) enumerate
sign vectors and sweep from infinity separately. The exact checks use
no floating-point arithmetic. The printed columns give size, pairs,
smaller count, larger count and difference.

    24 5 100 196 96
    48 17 388 772 384

## How the example was found

I used the 24-line target signs assembled in the search for
[interlaced configurations](02-interlace.md), derived from projective
paths in the [23-wire data](02-grid.md). For provenance, the selected
row is 508 in the local list of 723 candidate sign patterns. That
private list is unnecessary for checking the construction.

The initial angular target had six double directions at $4j\pi/24$ for
$0\le j<6$. I split the double at $j=1$ into two singles straddling its
former direction. In units of $\pi/24$, the two new directions lie in
$(3,4)$ and $(4,5)$. The other singles in each group have directions in
$(4j+1,4j+2)$ and $(4j+2,4j+3)$. The damped least-squares search penalized
violations of these angle constraints, of the prescribed triple signs
and of the condition that each retained strip contain the origin.
The outer directions approximate the odd integers in the same units.
I rounded the two sets of normals separately and varied the common
outer distance before checking both counts exactly. The proof requires
only the final integer rows. It gives no obstruction to keeping all
six pairs by a different construction.
