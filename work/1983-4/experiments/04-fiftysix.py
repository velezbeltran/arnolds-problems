"""Exact checkerboard counts for the 56-line candidate with 18 pairs."""

from itertools import combinations
from pathlib import Path
from runpy import run_path

INNER = [
    (1000000, 0, -853660), (1000000, 0, 523996), (993385, 114833, -200186),
    (948868, 315673, -84140), (942922, 333013, -574909), (848251, 529594, -18225),
    (794385, 607414, -245229), (751057, 660238, 368797), (623490, 781831, -423385),
    (623490, 781831, 1983237), (492964, 870050, 194404), (332962, 942940, -341278),
    (281342, 959607, 99830), (114465, 993427, 623), (0, 1000000, 722001),
    (0, 1000000, -636152), (-114414, 993433, -100202), (-262385, 964963, -197997),
    (-333105, 942890, -1206076), (-531014, 847363, 388504), (-555429, 831564, -335250),
    (-675899, 736994, 202159), (-707319, 706895, 20765), (-846172, 532911, -23712),
    (-900969, 433884, 674749), (-900969, 433884, -521627), (-954459, 298343, 162316),
    (-989592, 143904, -55140),
]
OUTER = [(s*a, b, c)
         for a, b in [(99371221, 11196448), (94388333, 33027906), (84672420, 53203208), (70710678, 70710678), (53203208, 84672420), (33027906, 94388333), (11196448, 99371221)]
         for s in (-1, 1) for c in (-10**12, 10**12)]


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
    certify(INNER, 4, [137, 266])
    certify(INNER+OUTER, 18, [529, 1050])
    for a, b in combinations(INNER, 2):
        z = a[0]*b[1]-a[1]*b[0]
        if z:
            assert all(det(a, b, c)*c[2]*z > 0 for c in OUTER)
