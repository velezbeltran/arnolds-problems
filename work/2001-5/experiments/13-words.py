"""Check formulas in ../attempts/13-versal.md. Python 3, no dependencies or RNG.
Run python3 work/2001-5/experiments/13-words.py from the repository root.
"""
from collections import Counter
from functools import lru_cache
from math import comb, gcd


@lru_cache(None)
def trace_coeffs(r, j):
    # Apply the alternating weak transition matrices, tracking strict edges.
    out = Counter()
    for i in range(j):
        states = {(i, 0): 1}
        for k in range(2*r):
            nxt = Counter()
            for (a, q), count in states.items():
                for b in (range(a, j) if k % 2 == 0 else range(a+1)):
                    nxt[b, q + (a != b)] += count
            states = nxt
        for q in range(2*r+1):
            out[q] += states[i, q]
    return out


def B(r, q, v):
    return sum((-1)**(v-j)*comb(v, j)*trace_coeffs(r, j)[q]
               for j in range(1, v+1))


def orbit_count(r, q, v):
    num = sum(B(gcd(r, i), q//h, v) for i in range(r)
              for h in (r//gcd(r, i),) if q % h == 0)
    assert num % r == 0
    return num//r


def direct(r):
    # Generate complete rank words, omitting impossible prefixes.
    labelled, orbits = Counter(), Counter()

    def visit(w, unused):
        if len(unused) > 2*r-len(w):
            return
        if len(w) == 2*r:
            if w[-1] < w[0]:
                return
            q = sum(a != b for a, b in zip(w, w[1:] + w[:1]))
            labelled[q, v] += 1
            if all(w <= w[k:] + w[:k] for k in range(2, len(w), 2)):
                orbits[q, v] += 1
            return
        for a in range(v):
            if w and (a-w[-1])*(-1)**(len(w)-1) < 0:
                continue
            visit(w+(a,), unused-{a})

    for v in range(2, 2*r+1):
        visit((), set(range(v)))
    return labelled, orbits


for r in range(1, 8):
    labelled, orbits = Counter(), Counter()
    for q in range(2, 2*r+1):
        for v in range(2, q+1):
            labelled[q, v] = B(r, q, v)
            orbits[q, v] = orbit_count(r, q, v)
        # Euler characteristic with compact supports within all open q-faces.
        assert sum((-1)**v * labelled[q, v] for v in range(2, q+1)) == (
            (-1)**q * (comb(2*r, q) - 2*comb(r, q)))
    if r <= 4:
        from_words = direct(r)
        for table, check in zip((labelled, orbits), from_words):
            assert +table == +check
    print(r, sum(labelled.values()), sum(orbits.values()))
