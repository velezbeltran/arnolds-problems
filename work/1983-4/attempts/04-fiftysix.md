# [1983-4](../../../catalog/1983/1983-4.json) · 56 straight lines with imbalance 521

29 December 2026 UTC. Candidate improved lower bound, with English statement p. 50 and comment p. 423. The [integer verifier](../experiments/04-fiftysix.py) uses homogeneous rows $(a,b,c)$ for $ax+by+c=0$. Run from the repository root with assertions enabled.

    python3 work/1983-4/experiments/04-fiftysix.py
    28 4 137 266 129
    56 18 529 1050 521

Columns give size, parallel pairs, the two counts and absolute difference. The listed result was reproduced with the two exact methods of [05-census](05-census.md). All triples have nonzero determinant. Thus there are $1+56+\binom{56}2-18=1579$ regions. Every finite old vertex lies in the same open chamber of the outer lines as the origin, checked by sign products. The [separation](04-separated.md) bound for this size is 524 and the unrestricted ceiling is 526. Neither is settled here.

Discovery used reviewer 05's 54-line construction as a source of a 28-line projective type, taking the 27 old rows together with their original line at infinity. Its search seed was class `P27-1xlxif1e1n6zb`, row 47489 of [Parpalak's projective data](https://raw.githubusercontent.com/parpalak/pseudoline-algorithms/master/data/exhaustive/27.uniq-p.txt.zst) after decompression. I varied the chart and looked for adjacent direction pairs that could collapse without changing the signs of any old triple. A modification of 05's angular least squares method gave a realization with four parallel directions, corresponding to row pairs $(0,1),(8,9),(14,15),(24,25)$ starting at zero. Fourteen large strips with normal angles near the odd multiples of $\pi/28$ provided the remaining lines, following [05-fiftysix](05-fiftysix.md). Only the final rational realization and exact checks enter the bound.
