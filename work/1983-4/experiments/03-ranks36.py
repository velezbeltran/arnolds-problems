"""Pipe 03-words36.cpp output here. Adapted from 02-ranks36.py."""
from itertools import combinations
import sys

if not __debug__:
    raise RuntimeError("Keep assertions enabled")
rows = list(tuple(map(int, line.split())) for line in sys.stdin if line.strip())
def certify(row):
    x, t, e, mask, cut, *moves = row
    X = x + 9 * (x < cut)
    P = t + 9 * ((t < cut) != bool(mask & (1<<3)))
    K = (P + (1 - e) // 2) % 18
    w = [2 * ((i-cut) % 9) for i in (X,X+2,X-3, P, P+e, P-2*e)]
    L = range(1, 19)
    T = range(18)
    H = 37
    det = {}
    def record(i,j,k,v):
        for a,b,c in ((i,j,k),(j,k,i),(k,i,j)):
            assert det.get((a,b,c),v)==v
            det[a,b,c],det[b,a,c]=v,-v

    # Lifted old signs at infinity. Mask bit j means old line j positive.
    def mask_at(g):
        return sum(1 << j for j in L if (g-j) % 36 < 18)

    def start(i):
        return 2*i + 26 - 2*cut

    def sense(i, j):
        return 1 if (j-i) % 18 < 9 else -1

    # Check angular signs and all triples containing old pairs.
    for i, j in combinations(L, 2):
        record(i, j, H, -1)
    for i in T:
        for j in L:
            record(i+19, j, H, (-1 if mask_at(start(i)) >> j & 1 else 1))
        for j in T:
            if i != j:
                record(i+19, j+19, H, (0 if abs(i-j) == 9 else -sense(i, j)))

    pairs = [[] for i in T]
    for lines, pair in [
        ((X-1,X,X+1,X+2,X+3), (w[0], w[0]+1)),
        ((X+3,), (w[1], w[1]+1)), ((X-3,), (w[2], w[2]+1)),
        ((K, K+e, K+2*e), (w[3], w[3]+1)),
        ((K+2*e,), (w[4], w[4]+1)), ((K-2*e,), (w[5], w[5]+1)),
    ]:
        for i in lines:
            pairs[i % 18].append(pair)

    old_masks = {}
    for i in T:
        g = start(i)
        order = [(g+j) % 18 + 1 for j in range(18)]
        for a, b in pairs[i]:
            p, q = order.index(a), order.index(b)
            assert abs(p-q) == 1
            order[p], order[q] = b, a
        signs = [mask_at(g)]
        for j in order:
            signs.append(signs[-1] ^ (1 << j))
        old_masks[i] = signs
        for a, b in combinations(L, 2):
            record(a, b, i+19, (1 if (a, b) in pairs[i] else -1))

    word = [a for j, a in enumerate(w) if not mask >> j & 1]
    word += list(range(1, 18, 2))
    word += [b for a in moves for b in (a, a-1, a+1)]
    word += [18-a for j, a in enumerate(w) if mask >> j & 1]
    old = list(L)
    for z in word:
        a, b = old[z-1:z+1]
        assert a < b and det[a, b, H]
        for k in L:
            if k not in (a, b):
                record(a, b, k, (-1 if old.index(k) < z else 1))
        old[z-1:z+1] = b, a
    assert len(word) == 153

    # Each slot is specified by level, old signs, and forward/backward
    # angular sense of the incident line. Pin the two adverse pairs.
    slots = {}
    fixed = {}

    def store(i, hits, back, reverse=False):
        if reverse:
            hits = [18-v for v in hits[::-1]]
            back = {15-v for v in range(16) if v not in back}
        assert len(back) == 8
        for pos in range(16):
            n = 8 + pos - 2*sum(v < pos for v in back) - (pos in back)
            slots[i % 18, pos] = n, old_masks[i % 18][hits[pos]], (-1 if pos in back else 1)

    unused = {(X-2) % 18, (X+2) % 18, (K-1) % 18, (K+1) % 18}
    for i in set(T) - unused:
        hits = list(range(1, 9)) + list(range(10, 18))
        for a, b, n in [(X-3, X+3, 4), (K-2, K+2, 2)]:
            if i not in (a % 18, b % 18):
                continue
            j = b % 18 if i == a % 18 else a % 18
            z = 8+n if sense(i, j) > 0 else 7-n
            fixed[i, j] = z
            for p in range(16):
                hits[p] += 2*(p >= 8) - (p >= z) - (p > z)
        store(i, hits, set(range(8)))
    store(X+2, [1,2,3,4,5,5,7,8,9,11,12,13,14,15,16,17], {0,1,2,3,4,6,7,8})
    store(X-2, [1,2,3,4,5,6,7,9,10,11,12,13,13,15,16,17], {0,1,2,3,4,5,6,12})
    store(K+e, [1,2,3,4,5,6,7,7,9,11,12,13,14,15,16,17], {0,1,2,3,4,5,6,8}, e < 0)
    store(K-e, [1,2,3,4,5,6,7,9,10,11,11,13,14,15,16,17], {0,1,2,3,4,5,6,10}, e < 0)
    pos = {}
    for i, j in combinations(T, 2):
        if abs(i-j) == 9:
            for k in range(1, 37):
                if k not in (i+19, j+19):
                    record(i+19, j+19, k, -det[i+19, k, H])
            continue
        choices = [(p, q) for p in range(16) for q in range(16)
                   if slots[i, p][:2] == slots[j, q][:2]
                   and slots[i, p][2] == sense(i, j)
                   and slots[j, q][2] == sense(j, i)
                   and fixed.get((i, j), p) == p and fixed.get((j, i), q) == q]
        assert len(choices) == 1, (i, j, choices)
        pos[i, j], pos[j, i] = choices[0]
        sign = slots[i, pos[i, j]][1]
        for k in L:
            record(i+19, j+19, k, (1 if sign >> k & 1 else -1) * det[i+19, j+19, H])
    for i in T:
        assert sorted(p for (a, b), p in pos.items() if a == i) == list(range(16))
        for j in T:
            for k in T:
                if (i, j) in pos and (i, k) in pos and pos[i, j] < pos[i, k]:
                    record(i+19, j+19, k+19, -sense(i, j)*sense(i, k))


    print(*(det[z] for z in combinations(range(1,38),3)))
assert len(rows) == 28
for row in rows:
    certify(row)
