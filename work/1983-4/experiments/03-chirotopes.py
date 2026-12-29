"""Twenty-five candidate rank-three sign assignments at n=32.

Run with Python 3.10+. Each output row lists 5456 signed integers in
lexicographic order of increasing triples on 1..33. Pass --verify for
the three-term Grassmann-Pluecker sign checks. Each row uses sixteen
old lines, sixteen new lines and the line at infinity. The data do
not establish realizability by straight lines.
"""
from itertools import combinations
import sys

# Exposed-gap parameters followed by 35 blocks of three old swaps.
DATA = """
1 3 -1 6 4 12 10 8 6 4 2 10 8 6 4 8 6 14 12 10 8 6 4 2 12 10 14 12 10 8 6 4 8 6 10 8 14 12 10 12
1 4 -1 0 2 6 4 2 6 8 10 8 6 4 12 10 8 6 4 2 14 12 10 8 6 4 2 6 10 8 12 10 8 6 4 14 12 10 8 6
1 4 -1 0 2 6 4 2 8 6 4 10 8 6 12 10 8 6 4 2 4 12 10 8 6 14 12 10 8 6 4 2 4 10 8 14 12 10 8 6
1 4 -1 0 2 6 4 2 8 6 12 10 8 6 4 2 10 8 6 4 12 14 12 10 8 6 4 2 10 8 6 4 12 10 8 14 12 10 8 6
1 4 -1 0 2 6 4 2 10 8 6 4 8 6 10 12 10 8 6 4 2 14 12 10 8 6 4 2 12 10 8 6 4 8 10 14 12 10 8 6
1 4 -1 0 2 6 10 8 12 10 8 6 4 2 6 4 8 14 12 10 8 6 4 2 12 10 8 6 4 6 10 8 14 12 10 8 6 14 12 10
1 4 -1 14 2 6 4 2 6 8 10 8 6 4 12 10 8 6 4 2 14 12 10 8 6 4 2 6 10 8 12 10 8 6 4 14 12 10 8 6
1 4 -1 14 2 6 4 2 8 6 4 10 8 6 12 10 8 6 4 2 4 12 10 8 6 14 12 10 8 6 4 2 4 10 8 14 12 10 8 6
1 4 -1 14 2 6 4 2 8 6 12 10 8 6 4 2 10 8 6 4 12 14 12 10 8 6 4 2 10 8 6 4 12 10 8 14 12 10 8 6
1 4 -1 14 2 6 4 2 10 8 6 4 8 6 10 12 10 8 6 4 2 14 12 10 8 6 4 2 12 10 8 6 4 8 10 14 12 10 8 6
1 4 -1 14 2 6 10 8 12 10 8 6 4 2 6 4 8 14 12 10 8 6 4 2 12 10 8 6 4 6 10 8 14 12 10 8 6 14 12 10
1 5 1 0 2 4 2 8 6 4 12 10 8 6 4 2 10 8 6 4 12 10 8 6 14 12 10 8 6 4 2 4 14 12 10 8 6 12 10 8
1 5 1 0 2 4 6 4 2 8 6 10 8 12 10 8 6 4 2 6 4 14 12 10 8 6 4 2 10 8 12 10 8 6 4 14 12 10 8 6
1 5 1 0 2 4 6 10 8 12 10 8 6 4 2 6 4 8 12 10 14 12 10 8 6 4 2 8 6 4 6 10 8 12 10 14 12 10 8 6
1 5 1 0 2 4 8 6 12 10 8 6 4 2 10 12 14 12 10 8 6 4 2 8 6 4 10 8 6 4 10 12 14 12 10 8 6 10 8 12
1 5 1 14 2 4 2 8 6 4 12 10 8 6 4 2 10 8 6 4 12 10 8 6 14 12 10 8 6 4 2 4 14 12 10 8 6 12 10 8
1 5 1 14 2 4 6 4 2 8 6 10 8 12 10 8 6 4 2 6 4 14 12 10 8 6 4 2 10 8 12 10 8 6 4 14 12 10 8 6
1 5 1 14 2 4 6 10 8 12 10 8 6 4 2 6 4 8 12 10 14 12 10 8 6 4 2 8 6 4 6 10 8 12 10 14 12 10 8 6
1 5 1 14 2 4 8 6 12 10 8 6 4 2 10 12 14 12 10 8 6 4 2 8 6 4 10 8 6 4 10 12 14 12 10 8 6 10 8 12
4 5 1 14 1 8 6 4 2 6 4 10 8 12 10 8 6 4 2 12 10 8 6 4 6 10 8 14 12 10 8 6 4 2 14 12 10 8 6 4
6 3 -1 14 1 4 8 6 12 10 8 6 4 2 4 10 8 6 12 14 12 10 8 6 4 2 10 8 6 4 12 14 12 10 8 6 4 8 10 12
6 3 -1 14 1 4 8 6 12 10 8 6 4 2 12 10 8 6 4 14 12 10 8 6 4 2 14 12 10 8 6 4 10 8 6 8 12 10 14 12
6 3 -1 14 1 6 8 12 10 8 6 4 2 6 4 14 12 10 8 6 4 2 10 8 12 10 8 6 4 6 8 14 12 10 8 6 4 14 12 10
6 3 -1 14 1 12 10 8 6 4 2 14 12 10 8 6 4 2 8 6 10 12 10 8 6 4 14 12 10 8 6 4 8 6 12 10 8 14 12 10
1 3 -1 8 4 12 10 8 6 4 2 10 8 6 4 8 6 14 12 10 8 6 4 2 12 10 14 12 10 8 6 4 8 6 10 8 14 12 10 12
"""


def assignment(row, verify=False):
    x, t, e, m, y, *path = map(int, row.split())
    X = x + 8 * (x < y)
    P = t + 8 * bool(m & 2 and t > y or (not m & 2 and t < y))
    K = (P + (1 - e) // 2) % 16
    dl = 2 * (1 - y)
    r = 2 * ((8 - y) % 8)
    u = 2 * ((x - y) % 8)
    M = [u - 1, u]
    W = [X - 2, P, P + e, P - 2 * e]
    W = [2 * ((i - y) % 8) for i in W]
    M += [v for j, v in enumerate(W) if not m >> j & 1]
    M += list(range(1, 16, 2)) + [j for i in path for j in (i, i - 1, i + 1)]
    M += [16 - v for j, v in enumerate(W) if m >> j & 1]

    # C[i] records old vertices outside new wall i.
    C = {i: [] for i in range(16)}
    for labels, pair in [([X, X + 1], (u - 1, u)), ([X + 1], (u - 1, u + 1)), ([X - 2], (W[0], W[0] + 1)), ([K, K + e, K + 2 * e], (W[1], W[1] + 1)), ([K + 2 * e], (W[2], W[2] + 1)), ([K - 2 * e], (W[3], W[3] + 1))]:
        for i in labels:
            C[i % 16].append(pair)
    T = range(16)
    U = {(X - 1) % 16, X % 16, (K - 1) % 16, (K + 1) % 16}
    A = set(T) - U
    D = {i: [] for i in T}
    for i, j in [(X - 2, X + 1), (K - 2, K + 2)]:
        D[i % 16].append(j % 16)
        D[j % 16].append(i % 16)

    # All new triple signs are cyclic except these six.
    flips = set()
    for a, b in [(X - 2, [0, 1, 2]), (X - 2, [0, 1, 3]), (K, [-2, -1, 0]), (K, [-2, -1, 1]), (K, [-2, -1, 2]), (K, [0, 1, 2])]:
        flips.add(tuple(sorted(((a + (1 if a == X - 2 else e) * v) % 16 for v in b))))

    def chi(i, j, k):
        return (1 if (j - i) % 16 < (k - i) % 16 else -1) * (1 if tuple(sorted((i, j, k))) in flips else -1)

    def sg(i, j):
        return 1 if (j - i) % 16 < 8 else -1

    def inside(i, j, k):
        return -chi(i, j, k) * sg(i, j)

    def seq(i):
        st = 2 * i + 5 + 16 + dl
        v = [(st + a) % 16 + 1 for a in range(16)]

        def swap(a, b):
            x, y = (v.index(a), v.index(b))
            assert abs(x - y) == 1, (i, v, a, b)
            v[x], v[y] = (v[y], v[x])
        if (st + v.index(r)) % 32 != r - 1:
            swap(r, r + 1)
        for a, b in C.get(i, []):
            swap(a, b)
        g = sum((1 << a for a in range(1, 17) if (st - a) % 32 < 16))
        ans = [g]
        for a in v:
            g ^= 1 << a
            ans.append(g)
        return ans

    # Old sign masks in the gaps on each oriented new line.
    S = {i: seq(i) for i in T}

    # G[i,j] is the old sign mask at a finite new crossing.
    G = {}
    for i in T:
        for j in T:
            if i == j or abs(i - j) == 8:
                continue
            if i in U:
                if j in A:
                    continue
                c = (j - i + 8) % 16
                if {i, j} == {X - 1, X}:
                    c -= 1
                if {i, j} == {K - 1, K + 1}:
                    c -= e
            else:
                p = sum((inside(i, j, k) * sg(i, k) < 0 for k in T if k not in (i, (i + 8) % 16, j)))
                c = p + 1 + 1 * (p >= 7)
                for d in D[i]:
                    z = sum((inside(i, d, k) * sg(i, k) < 0 for k in T if k not in (i, (i + 8) % 16, d)))
                    c += 2 * (p >= 7) - int(p >= z) - int(p > z)
            if (j, i) in G:
                assert G[j, i] == S[i][c], (i, j, c)
            G[i, j] = G[j, i] = S[i][c]

    # Combine all signs with labels 1..16, 17..32, 33.
    N = list(range(1, 34))
    L = range(1, 17)
    T = range(17, 33)
    H = 33

    def angle(i):
        if i <= 16:
            return i if i not in (r, r + 1) else r + 0.5
        return 2 * (i - 17) + 5.5 + dl

    def dt(i, j):
        v = (angle(j) - angle(i)) % 32
        return 0 if v in (0, 16) else -1 if v < 16 else 1
    Dets = {}

    def put(i, j, k, v):
        for a, b, c in [(i, j, k), (j, k, i), (k, i, j)]:
            if (a, b, c) in Dets:
                assert Dets[a, b, c] == v, (i, j, k, v, Dets[a, b, c])
            Dets[a, b, c] = v
            Dets[b, a, c] = -v
    for i, j in combinations(N[:-1], 2):
        put(i, j, H, dt(i, j))
    p = list(L)
    for z in M:
        i, j = p[z - 1:z + 1]
        assert i < j
        for k in L:
            if k not in (i, j):
                put(i, j, k, -1 if p.index(k) < z else 1)
        p[z - 1], p[z] = (j, i)
    for k in T:
        for i, j in combinations(L, 2):
            if (i, j) == (r, r + 1):
                put(i, j, k, dt(i, k))
            else:
                put(i, j, k, 1 if (i, j) in C.get(k - 17, []) else -1)
    for i, j in combinations(T, 2):
        for k in L:
            put(i, j, k, -dt(i, k) if not dt(i, j) else dt(i, j) * (1 if G[i - 17, j - 17] >> k & 1 else -1))
        for k in T:
            if k in (i, j):
                continue
            if not dt(i, j):
                put(i, j, k, -dt(i, k))
            elif dt(i, k) and dt(j, k):
                a, b = (i - 17, j - 17)
                if a in U and b in A:
                    a, b = (b, a)
                put(i, j, k, dt(i, j) * inside(a, b, k - 17))
    if verify:
        for i in N:
            errors = 0
            for a, b, c, d in combinations([k for k in N if i != k], 4):
                x = Dets[i, a, b] * Dets[i, c, d]
                y = -Dets[i, a, c] * Dets[i, b, d]
                z = Dets[i, a, d] * Dets[i, b, c]
                if (max(x, y, z) > 0) != (min(x, y, z) < 0):
                    raise AssertionError((i, a, b, c, d))

    # Enumerate the sign vectors incident to finite vertices.
    F = set()
    for i, j in combinations(N[:-1], 2):
        if not dt(i, j):
            continue
        rr = sum((1 << k for k in N[:-1] if k not in (i, j) and Dets[i, j, k] * dt(i, j) > 0))
        F.update([rr, rr | 1 << i, rr | 1 << j, rr | 1 << i | 1 << j])
    assert len(F) == 520 and sum(((-1) ** v.bit_count() for v in F)) == -172
    # Read a wiring diagram directly, independent of the sign axioms.
    wires = N[:-1]
    flip = {i: (1 if angle(i) % 32 < 16 else -1) for i in wires}
    wires.sort(key=lambda i: angle(i) % 16)
    for z, (i, j) in enumerate(zip(wires, wires[1:])):
        if dt(i, j):
            continue
        k = next(k for k in wires if dt(i, k))
        if Dets[i, j, k] * dt(i, k) * flip[j] < 0:
            wires[z], wires[z+1] = j, i

    # Mask of all labels strictly below each crossing.
    todo = {}
    for i, j in combinations(wires, 2):
        if dt(i, j):
            assert dt(i, j) * flip[i] * flip[j] == -1
            todo[i, j] = sum(1 << k for k in wires if k not in (i, j)
                             and Dets[i, j, k] * dt(i, j) * flip[k] > 0)
    assert len(todo) == 487
    score = 1
    while todo:
        below = 0
        for z, (i, j) in enumerate(zip(wires, wires[1:])):
            if todo.get((i, j)) == below:
                del todo[i, j]
                wires[z], wires[z+1] = j, i
                score += (-1)**(z+1)
                break
            below |= 1 << i
        else:
            raise AssertionError("No admissible adjacent crossing")
    assert abs(score) == 172
    return [Dets[v] for v in combinations(N, 3)]


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError("Keep assertions enabled")
    for row in DATA.strip().splitlines():
        print(*assignment(row, '--verify' in sys.argv))
