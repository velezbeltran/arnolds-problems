"""2001-5. Check cyclic support counts and angular Euler characteristics.
Uses only Python 3 stdlib. Fixed small bounds, exhaustive and deterministic.
"""
from collections import Counter
from itertools import combinations
from math import comb, gcd


def count(m, q, a):
    if not (2 <= 2*a <= q <= m+a):
        return 0
    numerator = 2*m*comb(q, 2*a)*comb(m+a-1, q-1)
    assert numerator % q == 0
    return numerator//q


def orbit_count(m, q, a):
    total = 0
    for j in range(m):
        b = m//gcd(m, j)
        if q % b == a % b == 0:
            total += count(m//b, q//b, a//b)
    assert total % m == 0
    return total//m


def cyclic_differences(I, m):
    return tuple(b-a for a, b in zip(I, I[1:] + (I[0]+2*m,)))


def verify(m):
    faces = Counter()
    orbits = Counter()
    wordcounts = Counter()
    for q in range(2, 2*m+1):
        for I in combinations(range(2*m), q):
            word = cyclic_differences(I, m)
            a2 = sum(k % 2 for k in word)
            if a2 == 0:
                continue
            assert a2 % 2 == 0
            a = a2//2
            faces[q,a] += 1
            if m == 3:
                wordcounts[max(word[k:] + word[:k] for k in range(q))] += 1
            if not any(tuple(sorted((x+2*j) % (2*m) for x in I)) < I
                       for j in range(1, m)):
                orbits[q,a] += 1
    for q in range(2, 2*m+1):
        for a in range(1, m+1):
            assert faces[q,a] == count(m,q,a)
            assert orbits[q,a] == orbit_count(m,q,a)
    for l in range(1,m+1):
        assert sum((-1)**q*c for (q,a),c in faces.items() if a<=l) == int(l == m)
    assert sum(faces.values()) == (2**m-1)**2
    print(m, sum(faces.values()), sum(orbits.values()))
    if m == 3:
        print({"".join(map(str,w)): v for w,v in sorted(wordcounts.items())})


if __name__ == '__main__':
    print("real pairs, maximal faces incl interior, two-step orbits")
    for m in range(1,9):
        verify(m)
