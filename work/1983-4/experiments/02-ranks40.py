"""Pipe 02-words40.cpp output here. Adapted from 03-ranks.py."""
from itertools import combinations
import sys

if not __debug__:
    raise RuntimeError("Keep assertions enabled")
rows = list(tuple(map(int, line.split())) for line in sys.stdin if line.strip())
def certify(row):
    x, t, e, mask, cut, *moves = row
    X = x + 10 * (x < cut)
    P = t + 10 * ((t < cut) != bool(mask & (1<<3)))
    K = (P + (1 - e) // 2) % 20
    w = [2 * ((i-cut) % 10) for i in (X,X+1,X-2, P, P+e, P-2*e)]
    L = range(1, 21)
    T = range(20)
    H = 41
    det = {}
    def record(i,j,k,v):
        for a,b,c in ((i,j,k),(j,k,i),(k,i,j)):
            assert det.get((a,b,c),v)==v
            det[a,b,c],det[b,a,c]=v,-v

    # Lifted old signs at infinity. Mask bit j means old line j positive.
    def mask_at(g):
        return sum(1 << j for j in L if (g-j) % 40 < 20)

    def start(i):
        return 2*i + 29 - 2*cut

    def sense(i, j):
        return 1 if (j-i) % 20 < 10 else -1

    # Check angular signs and all triples containing old pairs.
    for i, j in combinations(L, 2):
        record(i, j, H, -1)
    for i in T:
        for j in L:
            record(i+21, j, H, (-1 if mask_at(start(i)) >> j & 1 else 1))
        for j in T:
            if i != j:
                record(i+21, j+21, H, (0 if abs(i-j) == 10 else -sense(i, j)))

    pairs = [[] for i in T]
    for lines, pair in [
        ((X, X+1, X+2), (w[0], w[0]+1)),
        ((X+2,), (w[1], w[1]+1)), ((X-2,), (w[2], w[2]+1)),
        ((K, K+e, K+2*e), (w[3], w[3]+1)),
        ((K+2*e,), (w[4], w[4]+1)), ((K-2*e,), (w[5], w[5]+1)),
    ]:
        for i in lines:
            pairs[i % 20].append(pair)

    old_masks = {}
    for i in T:
        g = start(i)
        order = [(g+j) % 20 + 1 for j in range(20)]
        for a, b in pairs[i]:
            p, q = order.index(a), order.index(b)
            assert abs(p-q) == 1
            order[p], order[q] = b, a
        signs = [mask_at(g)]
        for j in order:
            signs.append(signs[-1] ^ (1 << j))
        old_masks[i] = signs
        for a, b in combinations(L, 2):
            record(a, b, i+21, (1 if (a, b) in pairs[i] else -1))

    word = [a for j, a in enumerate(w) if not mask >> j & 1]
    word += list(range(1, 20, 2))
    word += [b for a in moves for b in (a, a-1, a+1)]
    word += [20-a for j, a in enumerate(w) if mask >> j & 1]
    old = list(L)
    for z in word:
        a, b = old[z-1:z+1]
        assert a < b and det[a, b, H]
        for k in L:
            if k not in (a, b):
                record(a, b, k, (-1 if old.index(k) < z else 1))
        old[z-1:z+1] = b, a
    assert len(word) == 190

    # Each slot is specified by level, old signs, and forward/backward
    # angular sense of the incident line. Pin the two adverse pairs.
    slots = {}
    fixed = {}

    def store(i, hits, back, reverse=False):
        if reverse:
            hits = [20-v for v in hits[::-1]]
            back = {17-v for v in range(18) if v not in back}
        assert len(back) == 9
        for pos in range(18):
            n = 9 + pos - 2*sum(v < pos for v in back) - (pos in back)
            slots[i % 20, pos] = n, old_masks[i % 20][hits[pos]], (-1 if pos in back else 1)

    unused = {(X-1) % 20, (X+1) % 20, (K-1) % 20, (K+1) % 20}
    for i in set(T) - unused:
        hits = list(range(1, 10)) + list(range(11, 20))
        for a, b, n in [(X-2, X+2, 2), (K-2, K+2, 2)]:
            if i not in (a % 20, b % 20):
                continue
            j = b % 20 if i == a % 20 else a % 20
            z = 9+n if sense(i, j) > 0 else 8-n
            fixed[i, j] = z
            for p in range(18):
                hits[p] += 2*(p >= 9) - (p >= z) - (p > z)
        store(i, hits, set(range(9)))
    h1=[1,2,3,4,5,6,7,8,8,10,12,13,14,15,16,17,18,19]
    h2=[1,2,3,4,5,6,7,8,10,11,12,12,14,15,16,17,18,19]
    b1=set(range(8))|{9}
    b2=set(range(8))|{11}
    store(X+1,h1,b1)
    store(X-1,h2,b2)
    store(K+e,h1,b1,e<0)
    store(K-e,h2,b2,e<0)
    pos = {}
    for i, j in combinations(T, 2):
        if abs(i-j) == 10:
            for k in range(1, 41):
                if k not in (i+21, j+21):
                    record(i+21, j+21, k, -det[i+21, k, H])
            continue
        choices = [(p, q) for p in range(18) for q in range(18)
                   if slots[i, p][:2] == slots[j, q][:2]
                   and slots[i, p][2] == sense(i, j)
                   and slots[j, q][2] == sense(j, i)
                   and fixed.get((i, j), p) == p and fixed.get((j, i), q) == q]
        assert len(choices) == 1, (i, j, choices)
        pos[i, j], pos[j, i] = choices[0]
        sign = slots[i, pos[i, j]][1]
        for k in L:
            record(i+21, j+21, k, (1 if sign >> k & 1 else -1) * det[i+21, j+21, H])
    for i in T:
        assert sorted(p for (a, b), p in pos.items() if a == i) == list(range(18))
        for j in T:
            for k in T:
                if (i, j) in pos and (i, k) in pos and pos[i, j] < pos[i, k]:
                    record(i+21, j+21, k+21, -sense(i, j)*sense(i, k))


    print(*(det[z] for z in combinations(range(1,42),3)))

for row in rows:
    certify(row)
