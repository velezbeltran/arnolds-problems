"""Verify a homogeneous GP obstruction for each full sign row on stdin."""
from collections import Counter
from itertools import combinations, permutations
from pathlib import Path
import sys


def check(signs, proof):
    assert len(signs) == 7770 and set(signs) <= {-1,0,1}
    chi = {}
    for t, s in zip(combinations(range(37), 3), signs):
        for p in permutations(t):
            chi[p] = s*(-1)**sum(i>j for i,j in combinations(p,2))

    basis = {}
    def remainder(r):
        for k in sorted(basis):
            weight = r.get(k,0)
            if weight:
                for t,v in basis[k].items():
                    r[t] -= weight*v
        return {t:w for t,w in r.items() if w}

    # Each zero bracket [eab] implies proportionality between
    # [ea*] and [eb*]. Use a fixed nonzero coordinate as reference.
    for e in range(37):
        for a,b in combinations([k for k in range(37) if k!=e],2):
            if chi[e,a,b]:
                continue
            labels = [k for k in range(37) if k not in (e,a,b)
                      and chi[e,a,k] and chi[e,b,k]]
            for j in labels[1:]:
                i = labels[0]
                r = Counter()
                for u,v,c in ((a,i,1),(b,j,1),(b,i,-1),(a,j,-1)):
                    r[tuple(sorted((e,u,v)))] += c
                r = remainder(r)
                if r:
                    t = min(r)
                    assert abs(r[t]) == 1
                    basis[t] = {k:v*r[t] for k,v in r.items()}

    assert proof
    r = Counter()
    for e,a,b,c,d,w,z in proof:
        assert len({e,a,b,c,d}) == 5
        p = chi[e,a,c]*chi[e,b,d]
        assert p and p == chi[e,a,d]*chi[e,b,c] == chi[e,a,b]*chi[e,c,d]
        assert min(w,z) >= 0 and w+z > 0
        for i,j,v in ((a,c,w+z),(b,d,w+z),(a,d,-w),(b,c,-w),(a,b,-z),(c,d,-z)):
            r[tuple(sorted((e,i,j)))] += v
    assert not remainder(r)


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions')
    proof = [tuple(map(int,l.split())) for l in Path(sys.argv[1]).read_text().splitlines()]
    count = 0
    for l in sys.stdin:
        check(list(map(int,l.split())),proof)
        count += 1
    assert count
    print(count,'sign lists excluded by',len(proof),'tuples')
