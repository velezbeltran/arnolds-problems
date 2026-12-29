"""Exact 36-line checkerboard certificate, Ax+By+C=0."""

from itertools import combinations
from pathlib import Path
from runpy import run_path

LINES = [
    (26438, -36091, 22326), (-11829, 48458, 3445), (34750, -12782, 33601),
    (-9693, 49044, 889), (25833, 33488, 26668), (20, 49298, 8351),
    (36342, 15385, 30702), (-5205, 49674, 2318), (37460, 18632, 27379),
    (4352, 49169, 7967), (37482, -25314, 21314), (-1811, 49937, 1723),
    (12263, 47452, 9896), (-17841, 45953, -8365), (23104, 43083, 10491),
    (-13867, 47544, -6874), (31810, -35641, 14760), (-7153, -22721, 43961),
    (-12785, -12816, 46608), (-1953, -22078, 44819), (-16622, 1935, 47117),
    (3199, -25543, 42864), (-18183, 16551, 43536), (7898, -21294, 44544),
    (-15483, 28478, 38070), (-15483, 28478, -65355), (7898, -21294, -22756),
    (13300, -8109, 47512), (-8642, 35154, 34489), (10782, -36, 48824),
    (-2977, 32535, 37850), (-12785, -12816, -61260), (3199, -25543, -25802),
    (-7153, -22721, -49771), (-1953, -22078, -32555), (22300, -43443, 10745),
]


def det(x, y, z):
    (a, b, c), (d, e, f), (g, h, i) = x, y, z
    return a*(e*i-f*h) + b*(f*g-d*i) + c*(d*h-e*g)


def certify(lines, pairs, counts):
    methods = run_path(str(Path(__file__).with_name("05-count.py")))
    assert all(det(*p) for p in combinations(lines, 3))
    vertices = [(x, y) for x, y in combinations(lines, 2)
                if x[0]*y[1] != x[1]*y[0]]
    n = len(lines)
    assert len(vertices) + pairs == n*(n-1)//2
    assert sum(counts) == 1+n+len(vertices)
    assert sorted(methods["census"](lines)) == methods["sweep"](lines) == counts
    print(n, pairs, *counts, counts[1]-counts[0])


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    certify(LINES, 6, [223, 438])
