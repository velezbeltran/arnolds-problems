"""Check an integer arrangement in the convention Ax + By + C = 0."""

from itertools import combinations
from pathlib import Path
from runpy import run_path

INNER = [
    (500, 0, -766), (500, 0, 4902), (496, 66, 2015), (464, 186, -569),
    (457, 203, -2817), (402, 297, 4224), (387, 316, -95), (309, 393, 1251),
    (250, 433, 2473), (250, 433, -6899), (179, 467, 120), (77, 494, -1469),
    (0, 500, 2722), (0, 500, -3844), (-77, 494, -342), (-177, 467, 195),
    (-250, 433, -2961), (-250, 433, 4044), (-315, 388, 1552), (-388, 316, 285),
    (-433, 250, -2200), (-433, 250, 5901), (-480, 139, 234), (-494, 78, -430),
]
OUTER = [(s*a, b, c)
         for a, b in [(4957, 653), (4619, 1913), (3967, 3044),
                      (3044, 3967), (1913, 4619), (653, 4957)]
         for s in (-1, 1) for c in (-25000000, 25000000)]


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    methods = run_path(str(Path(__file__).with_name("05-count.py")))
    for lines, pairs, counts in [
        (INNER, 5, [100, 196]),
        (INNER + OUTER, 17, [388, 772]),
    ]:
        assert sum(a*e == b*d for (a, b, _), (d, e, _) in combinations(lines, 2)) == pairs
        assert all(a*(e*i-f*h) + b*(f*g-d*i) + c*(d*h-e*g)
                   for (a, b, c), (d, e, f), (g, h, i) in combinations(lines, 3))
        assert sorted(methods["census"](lines)) == methods["sweep"](lines) == counts
        print(len(lines), pairs, *counts, counts[1] - counts[0])
