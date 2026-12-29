"""Exact affine witness for M(32), with integer arithmetic only."""

from itertools import combinations

# Each row gives a*x + b*y + c = 0.
LINES = (
    (-9865, 1636, 67),
    (-9436, 3311, -1875),
    (-8427, 5384, 405),
    (-7424, 6700, -1049),
    (-6635, 7482, 532),
    (-3899, 9208, 708),
    (-3899, 9208, -728),
    (-536, 9986, -560),
    (462, 9989, 714),
    (2664, 9639, -655),
    (3852, 9228, 687),
    (6703, 7421, 504),
    (7806, 6250, -1176),
    (8905, 4550, 345),
    (9489, 3155, -2013),
    (9918, 1281, 81),
    (8391, 5440, -11258),
    (9843, 1764, -11153),
    (9768, -2141, -10984),
    (8229, -5681, -10228),
    (5462, -8376, -11713),
    (2200, -9755, -11315),
    (-2196, -9756, -12292),
    (-5037, -8639, -9876),
    (-8391, -5440, -14083),
    (-9843, -1764, -12310),
    (-9768, 2141, -12186),
    (-8229, 5681, -10203),
    (-5462, 8376, -11057),
    (-2200, 9755, -10952),
    (2196, 9756, -11309),
    (5037, 8639, -11167),
)


def verify(lines):
    assert len(lines) == 32 and all(a or b for a, b, c in lines)
    assert all(c < 0 for a, b, c in lines[16:])
    regions, parallels, misses = set(), [], []
    for i, j in combinations(range(32), 2):
        a, b, c = lines[i]
        d, e, f = lines[j]
        x, y, z = b*f-c*e, c*d-a*f, a*e-b*d
        assert x or y or z
        # Multiplying by z gives the affine sign when z is nonzero.
        values = [u*x+v*y+w*z for u, v, w in lines]
        assert [k for k, v in enumerate(values) if v == 0] == [i, j]
        if z == 0:
            parallels.append((i+1, j+1))
            continue
        signs = [int(v*z > 0) for v in values]
        if j < 16 and any(signs[16:]):
            misses.append((i+1, j+1, tuple(k+1 for k in range(16, 32) if signs[k])))
        # All four sign choices occur locally at this simple vertex.
        for signs[i] in (0, 1):
            for signs[j] in (0, 1):
                regions.add(tuple(signs))
    counts = sorted(sum(sum(r) % 2 == k for r in regions) for k in (0, 1))
    assert len(parallels) == 9 and counts == [174, 346]
    assert len(regions) == 1+32+32*31//2-len(parallels)
    assert sorted(len(m) for i, j, m in misses) == [1, 1, 1, 1, 3, 3]
    print("Parallel pairs", parallels)
    print("Missed old vertices with separating lines", misses)
    print("Color counts", counts, "difference", counts[1]-counts[0])


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Leave assertions enabled")
    verify(LINES)
