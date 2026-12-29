"""Thirteen intrusions, a=3. See 03-thirteen36.md. Pipe 03-words13.cpp -DCHAIN output here."""
from itertools import combinations
from itertools import permutations
import functools

@functools.lru_cache(None)
def make(i, ranks):
    """Walk one line, recording exterior intervals, adverse incidences and pure bases."""
    ways = []

    def dfs(g, n, j, tokens, advs, mins, maxs, arr, preva):
        if len(advs) > 2 or len(mins) > 2 or len(maxs) > 2 or (n < abs(g - 8)):
            return
        for k in range(19 - j):
            if k >= 2 and preva:
                break
            if k >= 2:
                r = (2 * i + 26 + j + k - 1) % 36
                side = (r + n) % 2
                if n or not side:
                    token = (r, n + 1 - side, side)
                    if token not in ranks or token in tokens:
                        break
                    tokens = tokens + (token,)
            if g == 16:
                if j + k == 18 and k > 0 and (not preva) and (n == 8):
                    ways.append((tokens, advs, mins, maxs, arr + [(n, k)]))
                continue
            if not g and k == 0:
                continue
            last = bool((2 * i + 26 + j + k + n) % 2)
            for a in range(1 + (k == 0 and (not preva))):
                step = -1 if last ^ a else 1
                if n + step < 0 or n + step > 8:
                    continue
                aa, mm, xx = (advs, mins, maxs)
                if a:
                    if min(n, n + step) < 1:
                        continue
                    aa += (min(n, n + step),)
                elif not k and (not preva):
                    if last:
                        if n < 3:
                            continue
                        xx += (n - 2,)
                    else:
                        mm += (n + 1,)
                if preva and k:
                    continue
                dfs(g + 1, n + step, j + k, tokens, aa, mm, xx, arr + [(n, k)], a)
    dfs(0, 8, 0, (), (), (), (), [], False)
    return ways

def run(seq):
    """Exact cover of all required intervals, matching the two pure bases at each depth."""
    ranks = tuple(((r % 36, h, side) for r, h in seq for side in range(2)))
    a = [make(i, tuple((u for u in ranks if 1 <= (u[0] - 2 * i - 26) % 36 <= 17))) for i in range(18)]
    target = set(ranks)
    sol = []

    def dfs(i, T, A, M, X, w):
        if i == 18:
            if T != target or sorted(M) != sorted(X) or sorted(A) != sorted(M + X):
                return
            sol.append(w)
            return
        for tokens, advs, mins, maxs, arr in a[i]:
            if T.intersection(tokens):
                continue
            if len(A + advs) > 4 or len(M + mins) > 2 or len(X + maxs) > 2:
                continue
            dfs(i + 1, T.union(tokens), A + advs, M + mins, X + maxs, w + [(i, tokens, advs, mins, maxs, arr)])
    dfs(0, set(), (), (), (), [])
    return sol

def fits(seq, rows):
    """Enumerate negative forms at all misses, then match slots on each pair of lines."""

    def sense(i, j):
        return 1 if (j - i) % 18 < 9 else -1

    def candidate(i, w):
        t, advs, mins, maxs, arr = w[1:]
        start = 2 * i + 26
        old = [(start + j) % 18 for j in range(18)]
        options = []
        req = 0
        for h, (r, d) in enumerate(seq):
            r = r % 36
            if 1 <= (r - start) % 36 <= 17 and (r, d, 1) not in t:
                options.append(h)
            if (r, d, 0) in t:
                req |= 1 << h
        for m in range(1 << len(options)):
            mask = sum((1 << h for j, h in enumerate(options) if m >> j & 1))
            if mask & req != req:
                continue
            if mask & 1 and (not mask & 2):
                continue
            if seq[-1][0] == 34 and mask & 2 and (not mask & 32):
                continue
            order = old[:]
            for j in [5, 1, 0, 2, 3, 4]:
                if mask >> j & 1:
                    p = (seq[j][0] - start) % 36
                    order[p - 1], order[p] = (order[p], order[p - 1])
            b = sum((1 << j for j in range(18) if (start - j - 1) % 36 < 18))
            p = 0
            slots = []
            for g, (n, k) in enumerate(arr[:-1]):
                for j in order[p:p + k]:
                    b ^= 1 << j
                p += k
                step = arr[g + 1][0] - n
                slots.append((min(n, n + step), b, step))
            yield (mask, slots)
    cand = [list(candidate(i, w)) for i, w in enumerate(rows)]

    def allowed(i, l, j, r):
        return [(p, q) for p, (n, b, s) in enumerate(l) if s == sense(i, j) for q, (N, B, S) in enumerate(r) if n == N and b == B and (s == -S)]
    has = {}
    for i, L in enumerate(cand):
        for j in range(i + 1, 18):
            if j == i + 9:
                continue
            for a, l in L:
                for b, r in cand[j]:
                    has[i, a, j, b] = allowed(i, l, j, r)

    def dfs(i, ans, dep):
        if i == 18:
            if all((dep[j] == d for j, (_, d) in enumerate(seq))):
                yield ans
            return
        for a, l in cand[i]:
            if any((not has[j, b, i, a] for j, b in enumerate(ans) if i - j != 9)):
                continue
            nd = [d + (a >> j & 1) for j, d in enumerate(dep)]
            if any((u > d or u + 17 - i < d for u, (_, d) in zip(nd, seq))):
                continue
            yield from dfs(i + 1, ans + [a], nd)
    for ans in dfs(0, [], [0] * 6):

        def ok(i, j, p):
            u = 0
            for g, (n, k) in enumerate(rows[i][-1]):
                for h, (r, d) in enumerate(seq):
                    if u < (r - 2 * i - 26) % 36 < u + k and (r % 36, d, int(n == d)) in rows[i][1]:
                        if bool(ans[j] >> h & 1) != ((p < g) == (sense(i, j) == 1)):
                            return False
                u += k
            return True
        pairs = []
        good = True
        for i, j in combinations(range(18), 2):
            if j - i != 9:
                pq = has[i, ans[i], j, ans[j]]
                pq = [(p, q) for p, q in pq if ok(i, j, p) and ok(j, i, q)]
                if not pq:
                    good = False
                    break
                pairs.append((len(pq), i, j, pq))
        if not good:
            continue
        pairs.sort()

        def collect(k, pos, used):
            if k == len(pairs):
                yield (ans, pos.copy())
                return
            _, i, j, pq = pairs[k]
            for p, q in pq:
                if (i, p) in used or (j, q) in used:
                    continue
                pos[i, j] = p
                pos[j, i] = q
                yield from collect(k + 1, pos, used | {(i, p), (j, q)})
        yield from collect(0, {}, set())

def go():
    """X, R and four terminal whites ordered by their projective positions."""
    for x, r, terms in [(3, 4, [1, 1, 1, 3]), (1, 2, [1, 1, 1, 7]), (1, 4, [1, 1, 1, 5]), (1, 6, [1, 1, 1, 3]), (3, 6, [1, 1, 1, 1]), (1, 2, [1, 1, 3, 5]), (1, 4, [1, 1, 3, 3]), (1, 2, [1, 3, 3, 3])]:
        for order in sorted(set(permutations(terms))):
            for mask in range(16):
                if mask & 8 and order[-1] <= r:
                    continue
                seq = [(0, x), (-1, r)] + [(2 * (j + 9 * (mask >> j // 2 - 1 & 1)), order[j // 2 - 1]) for j in (2, 4, 6, 8)]
                sol = run(seq)
                if sol:
                    yield (seq, sol)

def recover():
    results = []
    n = 0
    for seq, sol in go():
        n += len(sol)
        for lines in sol:
            for bits, positions in fits(seq, lines):
                results.append((seq, lines, bits, positions))
    print(n, len(results), file=sys.stderr)
    assert n == 6 and len(results) == 1
    seq, lines, bits, positions = results[0]
    assert seq == [(0, 1), (-1, 2), (4, 5), (8, 1), (30, 1), (34, 3)]
    return (lines, bits, positions)

from itertools import combinations
import sys

if not __debug__:
    raise RuntimeError("Keep assertions enabled")
rows = list(tuple(map(int, line.split())) for line in sys.stdin if line.strip())
def certify(row):

    x,t,d,mask,cut,e,*moves=row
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
        return 2*i + 44 - 2*cut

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

    labels=[(14,17),(14,16),(2,3),(6,7),(10,11),(14,15)]
    for i in T:
        for z in [5,1,0,2,3,4]:
            if ans[i]>>z&1:pairs[i].append(labels[z])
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

    word=[14,15,16,10]+list(range(1,18,2))
    word+=[b for a in moves for b in (a,a-1,a+1)]
    word+=[16,12]
    old = list(L)
    for z in word:
        a, b = old[z-1:z+1]
        assert a < b and det[a, b, H]
        for k in L:
            if k not in (a, b):
                record(a, b, k, (-1 if old.index(k) < z else 1))
        old[z-1:z+1] = b, a
    assert len(word) == 153

    for i,j in combinations(T,2):
        if abs(i-j)==9:
            for k in range(1,37):
                if k not in (i+19,j+19):record(i+19,j+19,k,-det[i+19,k,H])
            continue
        sign=old_masks[i][sum(k for n,k in wall[i][-1][:pos[i,j]+1])]
        for k in L:record(i+19,j+19,k,(1 if sign>>k&1 else -1)*det[i+19,j+19,H])
    for i in T:
        assert sorted(p for (a, b), p in pos.items() if a == i) == list(range(16))
        for j in T:
            for k in T:
                if (i, j) in pos and (i, k) in pos and pos[i, j] < pos[i, k]:
                    record(i+19, j+19, k+19, -sense(i, j)*sense(i, k))


    print(*(det[z] for z in combinations(range(1,38),3)))


wall,ans,pos=recover()
assert len(rows)==42
for row in rows:
    certify(row)
