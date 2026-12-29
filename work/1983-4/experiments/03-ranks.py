"""Pipe 03-words.cpp output here. See 03-exhaustion.md."""
from itertools import combinations
from pathlib import Path
from runpy import run_path
import sys

if not __debug__:
    raise RuntimeError("Keep assertions enabled")
reference = run_path(str(Path(__file__).with_name("03-chirotopes.py")))
rows = sorted(tuple(map(int, line.split())) for line in sys.stdin if line.strip())
assert len(rows) == 25
assert rows == sorted(tuple(map(int, line.split()))
                      for line in reference['DATA'].strip().splitlines())


def certify(row):
    x, t, e, mask, cut, *moves = row
    X = x + 8 * (x < cut)
    P = t + 8 * ((t < cut) != bool(mask & 2))
    K = (P + (1 - e) // 2) % 16
    u = 2 * (X - cut)
    w = [2 * ((i-cut) % 8) for i in (X-2, P, P+e, P-2*e)]
    parallel = 2 * (8-cut)
    L = range(1, 17)
    T = range(16)
    H = 33
    det = {}
    for (i, j, k), v in zip(combinations(range(1, 34), 3),
                            reference['assignment'](' '.join(map(str, row)))):
        for a, b, c in ((i, j, k), (j, k, i), (k, i, j)):
            det[a, b, c], det[b, a, c] = v, -v

    # Lifted old signs at infinity. Mask bit j means old line j positive.
    def mask_at(g):
        return sum(1 << j for j in L if (g-j) % 32 < 16)

    def start(i):
        return 2*i + 23 - 2*cut

    def sense(i, j):
        return 1 if (j-i) % 16 < 8 else -1

    # Check angular signs and all triples containing old pairs.
    for i, j in combinations(L, 2):
        assert det[i, j, H] == (0 if i == parallel and j == i+1 else -1)
    for i in T:
        for j in L:
            assert det[i+17, j, H] == (-1 if mask_at(start(i)) >> j & 1 else 1)
        for j in T:
            if i != j:
                assert det[i+17, j+17, H] == (0 if abs(i-j) == 8 else -sense(i, j))

    pairs = [[] for i in T]
    for lines, pair in [
        ((X, X+1), (u-1, u)), ((X+1,), (u-1, u+1)),
        ((X-2,), (w[0], w[0]+1)),
        ((K, K+e, K+2*e), (w[1], w[1]+1)),
        ((K+2*e,), (w[2], w[2]+1)), ((K-2*e,), (w[3], w[3]+1)),
    ]:
        for i in lines:
            pairs[i % 16].append(pair)

    old_masks = {}
    for i in T:
        g = start(i)
        order = [(g+j) % 16 + 1 for j in range(16)]
        if (g + order.index(parallel)) % 32 != parallel-1:
            a = order.index(parallel)
            order[a:a+2] = [parallel+1, parallel]
        for a, b in pairs[i]:
            p, q = order.index(a), order.index(b)
            assert abs(p-q) == 1
            order[p], order[q] = b, a
        signs = [mask_at(g)]
        for j in order:
            signs.append(signs[-1] ^ (1 << j))
        old_masks[i] = signs
        for a, b in combinations(L, 2):
            if (a, b) == (parallel, parallel+1):
                assert det[a, b, i+17] == det[a, i+17, H]
            else:
                assert det[a, b, i+17] == (1 if (a, b) in pairs[i] else -1)

    word = [u-1, u] + [a for j, a in enumerate(w) if not mask >> j & 1]
    word += list(range(1, 16, 2))
    word += [b for a in moves for b in (a, a-1, a+1)]
    word += [16-a for j, a in enumerate(w) if mask >> j & 1]
    old = list(L)
    for z in word:
        a, b = old[z-1:z+1]
        assert a < b and det[a, b, H]
        for k in L:
            if k not in (a, b):
                assert det[a, b, k] == (-1 if old.index(k) < z else 1)
        old[z-1:z+1] = b, a
    assert len(word) == 119

    # Each slot is specified by level, old signs, and forward/backward
    # angular sense of the incident line. Pin the two adverse pairs.
    slots = {}
    fixed = {}

    def store(i, hits, back, reverse=False):
        if reverse:
            hits = [16-v for v in hits[::-1]]
            back = {13-v for v in range(14) if v not in back}
        assert len(back) == 7
        for pos in range(14):
            n = 7 + pos - 2*sum(v < pos for v in back) - (pos in back)
            slots[i % 16, pos] = n, old_masks[i % 16][hits[pos]], (-1 if pos in back else 1)

    unused = {(X-1) % 16, X % 16, (K-1) % 16, (K+1) % 16}
    for i in set(T) - unused:
        hits = list(range(1, 8)) + list(range(9, 16))
        for a, b, n in [(X-2, X+1, 1), (K-2, K+2, 2)]:
            if i not in (a % 16, b % 16):
                continue
            j = b % 16 if i == a % 16 else a % 16
            z = 7+n if sense(i, j) > 0 else 6-n
            fixed[i, j] = z
            for p in range(14):
                hits[p] += 2*(p >= 7) - (p >= z) - (p > z)
        store(i, hits, set(range(7)))
    store(X, [1,2,3,4,5,6,7,7,10,11,12,13,14,15], set(range(7)))
    store(X-1, [1,2,3,4,5,6,8,9,9,11,12,13,14,15], {0,1,2,3,4,5,8})
    store(K+e, [1,2,3,4,5,6,6,8,10,11,12,13,14,15], {0,1,2,3,4,5,7}, e < 0)
    store(K-e, [1,2,3,4,5,6,8,9,10,10,12,13,14,15], {0,1,2,3,4,5,9}, e < 0)

    pos = {}
    for i, j in combinations(T, 2):
        if abs(i-j) == 8:
            for k in range(1, 33):
                if k not in (i+17, j+17):
                    assert det[i+17, j+17, k] == -det[i+17, k, H]
            continue
        choices = [(p, q) for p in range(14) for q in range(14)
                   if slots[i, p][:2] == slots[j, q][:2]
                   and slots[i, p][2] == sense(i, j)
                   and slots[j, q][2] == sense(j, i)
                   and fixed.get((i, j), p) == p and fixed.get((j, i), q) == q]
        assert len(choices) == 1, (i, j, choices)
        pos[i, j], pos[j, i] = choices[0]
        sign = slots[i, pos[i, j]][1]
        for k in L:
            assert det[i+17, j+17, k] == (1 if sign >> k & 1 else -1) * det[i+17, j+17, H]
    for i in T:
        assert sorted(p for (a, b), p in pos.items() if a == i) == list(range(14))
        for j in T:
            for k in T:
                if (i, j) in pos and (i, k) in pos and pos[i, j] < pos[i, k]:
                    assert det[i+17, j+17, k+17] == -sense(i, j)*sense(i, k)


for row in rows:
    certify(row)
print("Verified", len(rows), "rows")
