"""Perfect 36-line projective arrangement and comparison with 04-thirtysix."""
from collections import Counter
from itertools import combinations
from pathlib import Path
from runpy import run_path

LINES = (
    (-1978, 297, -470),
    (-1885, 668, -702),
    (-1797, 878, -319),
    (-1589, 1214, -523),
    (-1281, 1536, -627),
    (-987, 1740, -849),
    (-683, 1880, -117),
    (-436, 1952, -187),
    (-98, 1998, -184),
    (292, 1979, -240),
    (482, 1941, 362),
    (782, 1841, -16),
    (997, 1734, 534),
    (1391, 1437, 369),
    (1451, 1376, 220),
    (1717, 1025, 546),
    (1864, 724, -197),
    (1974, 318, 237),
    (-1996, -131, 3602),
    (-1837, 792, 3652),
    (-1294, 1525, 3378),
    (-886, 1793, 3552),
    (-193, 1991, 3339),
    (321, 1974, 3741),
    (787, 1839, 3325),
    (1451, 1377, 3963),
    (1750, 969, 4828),
    (1996, 131, 4817),
    (1837, -792, 4921),
    (1537, -1280, 4372),
    (886, -1793, 4112),
    (193, -1991, 3779),
    (-321, -1974, 3676),
    (-965, -1752, 3674),
    (-1451, -1377, 3512),
    (-1899, -627, 3547),
)


def fingerprint(lines):
    n = len(lines)
    full = (1 << n) - 1
    corners = Counter()
    for i, j in combinations(range(n), 2):
        a, b, c = lines[i]
        u, v, w = lines[j]
        p = b*w-c*v, c*u-a*w, a*v-b*u
        mask = 0
        for k, row in enumerate(lines):
            if k in (i,j):
                continue
            d = sum(x*y for x,y in zip(p,row))
            assert d
            if d > 0:
                mask |= 1 << k
        for sector in (0, 1 << i, 1 << j, (1 << i) | (1 << j)):
            corners[mask | sector] += 1
            corners[full ^ (mask | sector)] += 1
    cells = Counter((m.bit_count() % 2, v) for m,v in corners.items() if m & 1)
    assert sum(cells.values()) == 631
    return cells


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Keep assertions enabled")
    other = run_path(str(Path(__file__).with_name("04-thirtysix.py")))
    other["certify"](LINES, 6, [223, 438])
    prior = other["LINES"]
    for rows, expected in [(LINES, [30, 162, 15, 3, 1]), (prior, [30, 161, 17, 2, 1])]:
        faces = fingerprint(rows)
        assert faces[1, 3] == 420
        assert [faces[0, i] for i in range(5, 10)] == expected
        print("420 triangles, 211 other faces. Sizes 5 to 9:", *expected)
