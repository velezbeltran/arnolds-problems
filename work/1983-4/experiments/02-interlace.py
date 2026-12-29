"""Integer certificates for the balanced doubling in 02-interlace.md."""

from itertools import combinations
from math import comb, pi, tan
from pathlib import Path
from runpy import run_path

# q: projective excess, two linear forms on the source rows
CHARTS = {
    16: (39, (16, 23, -4), (11, -43, 16)),
    20: (61, (42, 10, -8), (6, 2, -61)),
    22: (76, (-33, 6, -1076), (-56, 65, -3346)),
    24: (91, (597, 1268, -152), (38, 193, 90)),
    26: (106, (-15, 59, 17563), (17, 22, 42209)),
    30: (144, (-340, -133, -15681), (-1, 22, 14435)),
    34: (186, (-44, -55, -3254), (-23, 19, -5826)),
}

# New integer rows (u, v, w) for u*x + v*y + w = 0.
DIRECT = {
    28: (125, [
        (276, 24, -6071), (272, 53, -227), (264, 84, -741),
        (259, 98, 1410), (239, 140, -2093), (229, 157, -6826),
        (212, 179, 1857), (191, 201, -1204), (158, 227, 1650),
        (130, 245, 67), (98, 259, 1890), (84, 264, -349),
        (38, 274, -651), (24, 276, 527), (-23, 276, 1889),
        (-54, 272, 4638), (-84, 264, -3287), (-102, 257, -347),
        (-128, 246, 104), (-160, 226, 3709), (-190, 201, 2226),
        (-199, 192, 542), (-227, 158, 1138), (-239, 139, -3513),
        (-259, 99, -12592), (-268, 69, -2255), (-272, 51, 1077),
        (-276, 17, -45),
    ]),
    42: (286, [
        (1783, 5, -7861), (1770, 212, 227680), (1754, 318, -95427),
        (1736, 407, -9725), (1680, 596, 71094), (1648, 681, -12692),
        (1547, 887, -12336), (1517, 937, 29863), (1397, 1108, -14772),
        (1363, 1150, 16190), (1246, 1275, -14290), (1207, 1312, 9082),
        (1108, 1397, -15151), (964, 1500, 4405), (801, 1593, -13289),
        (736, 1624, 2120), (541, 1699, -15820), (469, 1720, 946),
        (324, 1753, -14114), (223, 1769, 609), (94, 1780, -16324),
        (-37, 1783, 1067), (-198, 1772, -11963), (-292, 1759, 2083),
        (-402, 1737, -12014), (-558, 1694, 3826), (-713, 1634, -7062),
        (-806, 1590, 6152), (-1001, 1475, -6590), (-1072, 1425, 9134),
        (-1162, 1352, -4459), (-1244, 1278, 12144), (-1311, 1209, -3797),
        (-1412, 1089, 15875), (-1476, 1000, -91), (-1549, 883, 21014),
        (-1614, 757, 877), (-1676, 609, 27741), (-1715, 486, 4570),
        (-1748, 353, 38066), (-1778, 138, 6560), (-1782, 58, 53776),
    ]),
    46: (344, [
        (2754, 97, 12795), (2740, 293, -529551), (2719, 453, 6553),
        (2667, 695, 444251), (2612, 879, 3262), (2547, 1053, 169022),
        (2470, 1223, -5438), (2380, 1390, 98810), (2354, 1434, -6953),
        (2172, 1696, -14290), (2099, 1786, 60960), (1890, 2006, 43148),
        (1741, 2136, -16422), (1596, 2247, 30310), (1459, 2338, -22920),
        (1291, 2435, 21566), (1182, 2490, -21390), (974, 2578, -26891),
        (917, 2599, 13915), (705, 2664, -28334), (529, 2705, 8199),
        (253, 2744, -37368), (180, 2750, 4007), (-147, 2752, 1898),
        (-298, 2740, -33862), (-500, 2710, 299), (-670, 2673, -38416),
        (-861, 2618, 247), (-987, 2573, -35536), (-1228, 2467, 1974),
        (-1323, 2418, -36106), (-1583, 2256, -29073), (-1640, 2215, 6107),
        (-1858, 2035, -32189), (-1932, 1965, 10651), (-2133, 1746, -28337),
        (-2182, 1684, 17085), (-2351, 1439, -29928), (-2378, 1393, 26383),
        (-2515, 1128, -23835), (-2547, 1054, 39857), (-2638, 799, 55430),
        (-2678, 652, -20454), (-2723, 424, 85428), (-2741, 285, -15573),
        (-2754, 92, 167568),
    ]),
}


def dot(a, b):
    return sum(x*y for x, y in zip(a, b))


def check(rows, q, expected):
    assert len(rows) == q and q % 2 == 0
    assert all(v > 0 for u, v, w in rows)
    # Floating point only proposes root brackets. A polynomial sign
    # change in each of q-1 disjoint brackets proves they are exhaustive.
    scale = 10**7

    def poly(x):
        return sum((-1)**(k//2)*comb(q, k)*x**k*scale**(q-k)
                   for k in range(1, q, 2))

    last = None
    for i in range(1, q):
        x = round(scale*tan((i-q//2)*pi/q))
        assert last is None or last < x-1
        assert poly(x-1)*poly(x+1) < 0
        assert sum(scale*u < (x-1)*v for u, v, w in rows) == i
        assert sum(scale*u <= (x+1)*v for u, v, w in rows) == i
        last = x+1

    signed = 1
    for (a,b,c), (d,e,f) in combinations(rows, 2):
        X, Y, Z = b*f-c*e, c*d-a*f, a*e-b*d
        assert Z
        values = [(u*X+v*Y+w*Z)*Z for u, v, w in rows]
        assert values.count(0) == 2
        signed += 1 if sum(value < 0 for value in values) % 2 else -1
    assert abs(signed) == expected
    print(q, abs(signed), 2*q, q*q//2 + abs(signed))


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    cases = run_path(str(Path(__file__).with_name("04-even.py")))["CASES"]
    witnesses = run_path(str(Path(__file__).with_name("05-count.py")))["witnesses"]
    for q in sorted(set(CHARTS) | set(DIRECT)):
        if q in DIRECT:
            expected, rows = DIRECT[q]
        else:
            expected, A, B = CHARTS[q]
            if q in witnesses:
                source = [(x, y, 1) for x, y in witnesses[q]]
            else:
                source = [(100*x, -z, 100*y) for x, y, z in cases[q][-1]]
            rows = []
            for p in source:
                u, v, w = dot(A, p), dot(B, p), p[2]
                rows.append((u,v,w) if v > 0 else (-u,-v,-w))
        check(rows, q, expected)
