"""Necessary partial bracket tables for 44 lines. See 02-fourteen44.md."""
from itertools import combinations

q = 22
m = 11

if not __debug__:
    raise RuntimeError('Keep assertions enabled')

def signs44(pairs, par, slots, pos, mask, cut, W, extra):
    det = {}
    H = 44
    T = range(22)
    L = range(22)

    def rec(a, b, c, v):
        for i, j, k in ((a, b, c), (b, c, a), (c, a, b)):
            assert det.get((i, j, k), v) == v, (i, j, k, v, det[i, j, k])
            det[i, j, k] = v
            det[j, i, k] = -v

    def sense(i, j):
        return 1 if (j - i) % 22 < 11 else -1
    for i, j in combinations(L, 2):
        rec(i, j, H, 0 if (i, j) == (par - 1, par) else -1)
    for i in T:
        g = 2 * i + 32 - 2 * cut
        for j in L:
            rec(i + 22, j, H, -1 if mask(g) >> j & 1 else 1)
        for j in T:
            if j != i:
                rec(i + 22, j + 22, H, 0 if abs(i - j) == 11 else -sense(i, j))
    for k in range(44):
        if k not in (par - 1, par):
            rec(par - 1, par, k, det[par - 1, k, H])
    for i in T:
        for a, b in combinations(L, 2):
            if (a, b) != (par - 1, par):
                rec(a, b, i + 22, 1 if (a, b) in pairs[i] else -1)
    for i, j in combinations(T, 2):
        if j - i == 11:
            for k in range(44):
                if k not in (i + 22, j + 22):
                    rec(i + 22, j + 22, k, -det[i + 22, k, H])
            continue
        p = pos[i, j]
        for a in L:
            rec(i + 22, j + 22, a, (1 if slots[i, p][1] >> a & 1 else -1) * det[i + 22, j + 22, H])
    for i in T:
        assert sorted((pos[i, j] for j in T if (i, j) in pos)) == list(range(20))
        for j in T:
            for k in T:
                if (i, j) in pos and (i, k) in pos and (pos[i, j] < pos[i, k]):
                    rec(i + 22, j + 22, k + 22, -sense(i, j) * sense(i, k))

    # Sweep from either end up to the specified swaps only.
    def prefix(right):
        p = list(L)
        if right:
            p[par - 1], p[par] = (p[par], p[par - 1])
            p.reverse()
        R = []
        if extra and (not right) and (len(W) == 7):
            j = 2 * (-cut % 11)
            R += [j - 1, j]
        for w in W:
            if ((w - cut) % 22 >= 11) == right:
                i = 2 * ((w - cut) % 11)
                R.append(22 - i if right else i)
        for i in R + (list(range(1, 22, 2)) if extra else []):
            a, b = p[i - 1:i + 1]
            for k in L:
                if k not in (a, b):
                    rec(a, b, k, (-1 if p.index(k) < i else 1) * (-1 if right else 1))
            p[i - 1:i + 1] = (b, a)
    prefix(False)
    prefix(True)
    print(*(x for z in combinations(range(45), 3) for x in [det.get(z, 1), int(z in det)]))


def run(CL, par_abs, W, cut, extra, quints=False):
    par = (par_abs - 2 * cut) % q

    def mask(g):
        return sum((1 << j for j in range(q) if (g - 1 - j) % (2 * q) < q))

    def order(g):
        p = [(g + j) % q for j in range(q)]
        a = p.index(par - 1)
        assert p[a + 1] == par
        if (g + a) % (2 * q) != par - 1:
            p[a:a + 2] = [par, par - 1]
        return p
    pairs = [[] for i in range(q)]

    def add(g, H):
        z = order(0)
        j = 2 * (g - cut) % q
        if (g - cut) % q >= m:
            z[par - 1:par + 1] = [par, par - 1]
        assert j
        for t in H:
            pairs[t % q].append((z[j - 1], z[j]))
    # Unused data = reflection sign, zero gap, two extra hits, backwards set.
    unused = {}
    fix = {}
    if quints:
        for K, e in CL:
            k = K - (1 - e) // 2
            add(k, range(K - 1, K + 4) if e > 0 else range(K - 3, K + 2))
            add(k + 2 * e, [K + 3 * e])
            add(k - 3 * e, [K - 3 * e])
            unused[(K + 2 * e) % q] = (e, 7, 8, 11, set(range(7)) | {8, 9, 10})
            unused[(K - 2 * e) % q] = (e, 14, 9, 15, set(range(9)) | {14})
            fix[(K - 3) % q, (K + 3) % q] = 14
            fix[(K + 3) % q, (K - 3) % q] = 5
    else:
        add(-2, [-2])
        j = 2 * -cut % q
        assert (0 - cut) % q < m
        for i in (0, 1):
            pairs[i].append((j - 2, j - 1))
        pairs[1].append((j - 2, j))
        unused[0] = (1, 10, 11, 11, set(range(10)))
        unused[21] = (1, 11, 9, 12, set(range(9)) | {11})
        fix[20, 1] = 11
        fix[1, 20] = 8
        for K, e in CL:
            k = K - (1 - e) // 2
            add(k, [K, K + e, K + 2 * e])
            add(k + e, [K + 2 * e])
            add(k - 2 * e, [K - 2 * e])
            unused[(K + e) % q] = (e, 9, 10, 11, set(range(9)) | {10})
            unused[(K - e) % q] = (e, 12, 9, 13, set(range(9)) | {12})
            fix[(K - 2) % q, (K + 2) % q] = 12
            fix[(K + 2) % q, (K - 2) % q] = 7
    # Store depth, old signs and crossing sense at each slot.
    slots = {}
    for i in range(q):
        g = 2 * i + 32 - 2 * cut
        p = order(g)
        for a, b in pairs[i]:
            j, k = (p.index(a), p.index(b))
            assert abs(j - k) == 1
            p[k], p[j] = (p[j], p[k])
        signs = [mask(g)]
        for j in p:
            signs.append(signs[-1] ^ 1 << j)
        if i in unused:
            e, a, b, c, B = unused[i]
            hits = [j + 1 - (j >= a) + (j >= b) + (j >= c) for j in range(20)]
            if e < 0:
                hits = [22 - k for k in hits[::-1]]
                B = {19 - j for j in range(20) if j not in B}
        else:
            hits = [j + 1 + 1 * (j >= 10) for j in range(20)]
            B = set(range(10))
            for (t, l), z in fix.items():
                if i == t:
                    hits = [h + 2 * (j >= 10) - (j >= z) - (j > z) for j, h in enumerate(hits)]
        for j in range(20):
            slots[i, j] = (10 + j - 2 * sum((k < j for k in B)) - (j in B), signs[hits[j]], -1 if j in B else 1)
    pos = {}
    for i, j in combinations(range(q), 2):
        if j - i == 11:
            continue
        e = 1 if j - i < 11 else -1
        choices = [(a, b) for a in range(20) for b in range(20)
                   if slots[i, a][:2] == slots[j, b][:2]
                   and slots[i, a][2] == e and (slots[j, b][2] == -e)
                   and (fix.get((i, j), a) == a) and (fix.get((j, i), b) == b)]
        assert len(choices) == 1
        pos[i, j], pos[j, i] = choices[0]
    signs44(pairs, par, slots, pos, mask, cut, W, extra)


# Two quintuples, first at lifted position zero in positive sense.
solutions = []
for i in range(11):
    for e in (1, -1):
        S = {0, 2, 8, i, (i + 2 * e) % 11, (i - 3 * e) % 11}
        if len(S) == 6 and all((j in S or (j + 1) % 11 in S for j in range(11))):
            solutions.append((i, e))
assert solutions == [(6, -1)]
extra_rows = {6, 8, 14, 16}
run([(0, 1), (7, -1)], 17, [0, 2, 19, 6, 4, 9], 1, 1 in extra_rows, True)

# Two triples and a short group, pivoted at x = 0.
row = 1
for t, u in combinations([(i, e) for i in range(22) for e in [1, -1]], 2):
    K, L = [i + (1 - e) // 2 for i, e in (t, u)]
    if not (3 <= K <= 18 and 3 <= L <= 18 and (abs(K - L) >= 4)):
        continue
    S = {20} | {(j + s * e) % 22 for j, e in (t, u) for s in (0, 1, -2)}
    if len({j % 11 for j in S}) != 7 or 0 in S or 11 in S or (21 in S):
        continue
    if all((i in S or (i + 1) % 11 in S or i + 11 in S or ((i + 1) % 11 + 11 in S) for i in range(1, 11))):
        cut = next((y for y in range(12, 22) if y not in S and y - 11 not in S))
        for h in sorted((j for j in S | {0} if (j + 12) % 22 in S)):
            W = sorted(S)
            row += 1
            run([(K, t[1]), (L, u[1])], 2 * h + 1, W, cut, row in extra_rows)
assert row == 17
