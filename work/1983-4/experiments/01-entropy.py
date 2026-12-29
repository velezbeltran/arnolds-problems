"""Exact verifier for row 34 of 02-ranks36.py. See ../proofs/01-rows36.md."""
from collections import Counter
from itertools import combinations, permutations
from pathlib import Path
import sys


if not __debug__:
    raise RuntimeError('Run with assertions enabled')

N = 37
rows = sys.stdin.read().splitlines()
assert len(rows) == 112
signs = list(map(int, rows[33].split()))
assert len(signs) == 7770 and set(signs) == {-1, 0, 1}
chi = {}
for vertices, value in zip(combinations(range(N), 3), signs):
    for a, b, c in permutations(vertices):
        chi[a,b,c] = value * (-1)**((a>b)+(a>c)+(b>c))


def sign(a, b, c):
    return chi.get((a,b,c), 0)


def bracket(i, j, k):
    assert sign(i,j,k)
    return tuple(sorted((i,j,k)))


def terms(e, a, b, c, d, mode):
    # The two positive entries precede the two negative entries.
    product = sign(e,a,c)*sign(e,b,d)
    assert product and product == sign(e,a,d)*sign(e,b,c)
    assert sign(e,a,b)*sign(e,c,d) == (0 if mode == 2 else product)
    denom = ((a,b),(c,d)) if mode == 1 else ((a,d),(b,c))
    return tuple(bracket(e,i,j) for i,j in ((a,c),(b,d)) + denom)


base, complement, equations = [], [], []
for e in range(N):
    order = []
    orient = {}
    for a in range(N):
        if a == e:
            continue
        for b in order:
            if sign(e,a,b) == 0:
                k = next(x for x in range(N) if sign(e,b,x))
                for j in range(N):
                    if sign(e,b,j) and j != k:
                        equations.append(terms(e,a,b,j,k,2))
                break
        else:
            orient[a] = 1 if not order else sign(e,order[0],a)
            order.append(a)

    # Match the ordering of 01-nine.cpp. Validity only uses the sign
    # checks in terms, independently of the rule for selecting rows.
    for i in range(2,len(order)):
        for j in range(i,1,-1):
            a,b = order[j],order[j-1]
            if sign(e,a,b)*orient[a]*orient[b] <= 0:
                break
            order[j-1],order[j] = a,b
    size = len(order)
    for i,j in combinations(range(size),2):
        if j-i in (1,size-1):
            continue
        labels = (e,order[i],order[(i+1)%size],order[j],order[(j+1)%size])
        if len(base) == 6992:
            assert labels == (11,24,32,25,31)
        base.append(terms(*labels,0))
        complement.append(terms(*labels,1))
assert len(base) == 21096


def add(d, r, x):
    for j, term in enumerate(r):
        d[term] += x if j < 2 else -x


basis = {}


def remainder(d):
    for pivot in sorted(basis):
        a = d[pivot]
        if a:
            for j,v in basis[pivot].items():
                d[j] -= a*v
    return {k:v for k,v in d.items() if v}


for r in equations:
    d = Counter()
    add(d,r,1)
    d = remainder(d)
    if d:
        pivot = min(d)
        assert abs(d[pivot]) == 1
        basis[pivot] = {j:v*d[pivot] for j,v in d.items()}
assert len(basis) == 558

data = Path(__file__).with_suffix('.txt').read_text().split()
values = iter(map(int, data))
for target, threshold in ((base[6992],13), (complement[6992],9)):
    d = Counter()
    for r in base:
        z = next(values)
        assert z >= 0
        add(d,r,z)
    weight = next(values)
    assert weight > 0
    add(d,target,-weight)
    lower = 0
    for _ in range(next(values)):
        j, a, b, z = (next(values) for i in range(4))
        assert 0 <= j < len(base) and 0 < a <= 256 and 0 < b <= 256 and z > 0
        add(d,base[j],a*z)
        add(d,complement[j],b*z)
        # Floor of ten times the binary entropy bound.
        w = (a+b)**(10*(a+b)) // (a**(10*a)*b**(10*b))
        lower += z*(w.bit_length()-1)
    assert not remainder(d)
    assert lower > threshold*weight
    print(lower, '>', threshold, '*', weight)

assert next(values,None) is None
assert 100**10 < 2**13 * 42**10
assert 100**10 < 2**9 * 54**10
assert 42+54 < 100
