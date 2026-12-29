# [1983-4](../../../catalog/1983/1983-4.json) · A 36-line example with seven parallel pairs

I find $216\le M(36)\le218$. This improves the lower estimate in [04-thirtysix](04-thirtysix.md) by one. It reaches the upper bound for arrangements with precisely seven parallel pairs and no triple crossing. No unconditional upper improvement is asserted.

In the repository root run

    python3 work/1983-4/experiments/03-thirtysix.py

The [integer rows](../experiments/03-thirtysix.py) give the coefficients of $Ax+By+C=0$. The verification reuses the driver of 04 and the two counts of 05, all in integer arithmetic. Every triple has nonzero determinant and exactly seven pairs are parallel. Of $1+36+630-7=660$ affine regions, 222 have one parity and 438 the other, so the excess is 216. Conversely on 36 lines in projective general position the projective excess is at most $630/3-1=209$, and seven parallel pairs can add at most seven when choosing the affine chart, by [03-projective](03-projective.md).

For discovery I used a straight realization obtained by reviewer 02 of the projective restriction of row 20 in [02-thirtysix](02-thirtysix.md). I varied the candidate line at infinity through two crossing points of that realization. For other points I tested whether the proposed line meets both input lines at edges adjacent to their crossing and on the correct sides for a black-flanked double. I then varied all thirty-six equations, sharing the normals up to sign in each of seven targeted pairs and penalizing violations of the original projective triple signs by damped least squares. Rounding to a common scale of $10^4$ produced the displayed integer data. The verifier requires neither the search nor the proposed intrusion bounds.

**Provenance.** The projective combinatorial type already occurs in the [Parpalak–Utkin gallery, 35-9r8ildpjgkof.json](https://github.com/ud1/kobon-solutions/blob/d19e98cd63662601aa81de1ca0bce9d875c36460/gallery/data/35/35-9r8ildpjgkof.json), after adding the gallery infinity as a line. The [gallery comparison](../experiments/00-gallery.py) identifies both the starting 02 realization and the displayed witness with that same type. The contribution here is the affine realization with the chosen seven parallel pairs. A projective combinatorial match by itself does not give those incidences on a new infinity.
