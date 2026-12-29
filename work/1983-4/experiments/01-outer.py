"""Local implications of three changed triples in a perfect projective table."""
from collections import Counter
from functools import cmp_to_key
from itertools import combinations, permutations
from pathlib import Path
from runpy import run_path

if not __debug__:
    raise RuntimeError('Run with assertions enabled')
source = run_path(str(Path(__file__).with_name('05-repaired.py')))
lines, det = source['LINES'], source['determinant']
N = 106
outer = range(53, N)
mask = (1 << N) - 1
pos = {(i,j): sum(1 << k for k in range(N) if det(lines, (i,j,k)) > 0)
       for i in range(N) for j in range(N) if i != j}


def order(i):
    # Reorient each pencil direction into the positive half-turn from 0.
    signs = {j: 1 if (pos[i,0] >> j) & 1 else -1
             for j in range(1, N) if j != i}

    def cmp(a,b):
        return -det(lines, (i,a,b)) * signs[a] * signs[b]
    seq = sorted(signs, key=cmp_to_key(cmp))
    assert all(cmp(a,b) < 0 for a,b in combinations(seq,2))
    return [0] + seq


def patterns():
    for n in [3,4]:
        for v in permutations(range(n)):
            edges = [(x,y) for x,y in combinations(range(n),2)
                     if v.index(x) > v.index(y)]
            if len(edges) != 3:
                continue
            counts = Counter(x for p in edges for x in p)
            if len(counts) < n:
                continue
            if any(abs(x-y) == 1 and counts[x] % 2
                   for x,y in zip(v,v[1:])):
                continue
            yield v, edges


def forces(i, changed, seq):
    # The complete changes at i are known. At each consecutive pair
    # j,k, the determinant signs at (i,j) and (j,k) must agree up to
    # one global sign after removing i,j,k. Use the smaller complement.
    toggles = Counter()
    for t in changed:
        for j in t:
            if j != i:
                toggles[j] |= 1 << (sum(t)-i-j)
    out = set(changed)
    for j,k in zip(seq,seq[1:]+seq[:1]):
        allowed = mask ^ (1<<i) ^ (1<<j) ^ (1<<k)
        diff = (pos[i,j] ^ toggles[j] ^ pos[j,k]) & allowed
        if diff.bit_count() > 51:
            diff ^= allowed
        while diff:
            p = diff & -diff
            out.add(tuple(sorted((j,k,p.bit_length()-1))))
            diff ^= p
    return out


def twice_weight(j, triples):
    return sum((2,3,6)[sum(a < 53 for a in t)] for t in triples if j in t)


def check():
    cases = list(patterns())
    assert {p for p,_ in cases} == {(2,1,0), (1,3,0,2), (2,0,3,1)}
    stats = Counter()
    for i in outer:
        p = order(i)
        assert all(min(j,k) < 53 for j,k in zip(p,p[1:]+p[:1]))
        for start in range(len(p)):
            y = p[start:] + p[:start]
            for perm, edges in cases:
                changed = {tuple(sorted((i,y[a],y[b]))) for a,b in edges}
                w = twice_weight(i, changed)
                if w >= 10:
                    continue
                assert w in (8,9)
                seq = [y[j] for j in perm] + y[len(perm):]
                implied = forces(i, changed, seq)
                partners = {j for t in changed for j in t if j >= 53} - {i}
                assert len(partners) == 2
                if all(twice_weight(j, implied) >= 14 for j in partners):
                    stats[w, 'transfer'] += 1
                else:
                    inner = Counter((j,k) for t in implied
                                    for j,k in combinations(t,2) if k < 53)
                    assert max(inner.values()) >= 48
                    stats[w, 'excluded'] += 1
    print(sorted(stats.items()))


if __name__ == '__main__':
    check()
