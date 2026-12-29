"""Check 28 and 56 integer lines Ax + By + C = 0 with two exact methods."""

from itertools import combinations
from pathlib import Path
from runpy import run_path

INNER = [
    (800, 0, -1576), (800, 0, 478), (795, 92, -296), (765, 234, 388),
    (740, 303, 6), (692, 401, 452), (676, 428, -100), (587, 543, -165),
    (564, 567, 116), (428, 676, 440), (347, 721, 1135), (347, 721, -824),
    (237, 764, -91), (160, 784, 20), (27, 800, 894), (-66, 797, 521),
    (-101, 794, 124), (-211, 772, 269), (-266, 754, -879), (-358, 715, -2811),
    (-474, 644, -575), (-514, 613, 259), (-589, 541, -8), (-676, 428, 1387),
    (-708, 372, 53), (-754, 266, 173), (-756, 262, -320), (-790, 126, 500),
]
OUTER = [(s*a, b, c)
         for a, b in [(4969, 560), (4719, 1651), (4234, 2660), (3536, 3536),
                      (2660, 4234), (1651, 4719), (560, 4969)]
         for s in (-1, 1) for c in (-2500000, 2500000)]

if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    methods = run_path(str(Path(__file__).with_name("05-count.py")))
    for lines, pairs, counts in [
        (INNER, 2, [139, 266]),
        (INNER + OUTER, 16, [531, 1050]),
    ]:
        assert sum(a*e == b*d for (a, b, _), (d, e, _) in combinations(lines, 2)) == pairs
        assert all(a*(e*i-f*h) + b*(f*g-d*i) + c*(d*h-e*g)
                   for (a, b, c), (d, e, f), (g, h, i) in combinations(lines, 3))
        assert sorted(methods["census"](lines)) == methods["sweep"](lines) == counts
        print(len(lines), pairs, *counts, counts[1] - counts[0])
