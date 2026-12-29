# 1983-4 · 56 lines with difference 519 · 29 December 2026 UTC

[Record](../../../catalog/1983/1983-4.json) · English scan pp. 50 and 423.

[Integer certificate](../experiments/05-fiftysix.py), using $Ax+By+C=0$.
Run from the repository root with assertions enabled.

    python3 work/1983-4/experiments/05-fiftysix.py

The columns show size, parallel pairs, smaller count, larger count and
difference. The checks use both the [sign-vector and sweep
methods](05-census.md) and rule out concurrent triples directly.

    28 2 139 266 127
    56 16 531 1050 519

Thus $M(56)\ge519$, two above the construction in
[02-interlace](02-interlace.md). The region count independently
satisfies $531+1050=1+56+\binom{56}2-16$. The result leaves a gap
of seven to the general upper bound.

For discovery, start with the 28-row list in
[02-interlace.py](../experiments/02-interlace.py). Number the rows
starting at zero. The two pairs $(5,6)$ and $(15,16)$ admit a
common angular deformation into parallel strips. In the search,
cycle the rows to start at five, reversing signs at wraparound.
Set the pair normals at angles zero and $10\pi/28$. For each
remaining index $j$ in the new order use a normal angle between
$(j-1)\pi/28$ and $j\pi/28$. I optimized the angles and offsets
to retain the oriented triple signs while keeping the origin
inside both strips. Appending 14 strips with normals near the odd
multiples of $\pi/28$ gave the claimed count after rounding.
Only the final integers and exact checks enter the bound.
