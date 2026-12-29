"""Projective topes and signed flip obstruction for the 32-line witness.

Run in Python 3.10+ with assertions. The form convention is ax+by=c.
These coefficients precede the common shear used for the paper's sweep.
"""
from collections import Counter
from itertools import combinations

small = [
    (112,0,-1357), (112,0,1681), (106,36,256), (95,60,-319),
    (79,79,-1579), (79,79,2201), (54,98,241), (25,109,191),
    (0,112,1088), (0,112,-2259), (-24,109,-547), (-61,94,7),
    (-79,79,-634), (-79,79,1516), (-94,61,671), (-109,25,-187)]
dirs = [(981,195), (831,556), (556,831), (195,981)]
large = [(s*a,b,t*10**6) for a,b in dirs for s in (-1,1) for t in (-1,1)]
forms = [(a,b,-c) for a,b,c in small+large]
n = len(forms)
full = (1 << n)-1


def canonical(t):
    return min(t, t ^ full)


def distance(x, y):
    d = (x ^ y).bit_count()
    return min(d, n-d)


topes = set()
pairs = 0
for i, j in combinations(range(n), 2):
    a,b,c = forms[i]
    d,e,f = forms[j]
    v = b*f-c*e, c*d-a*f, a*e-b*d
    pairs += v[2] == 0
    p = [sum(x*y for x,y in zip(r,v)) for r in forms]
    assert p.count(0) == 2
    t = sum((z > 0) << k for k,z in enumerate(p))
    for u in (0, 1):
        for w in (0, 1):
            topes.add(canonical(t | (u << i) | (w << j)))
assert len(topes) == 497 and pairs == 12
counts = Counter()
defects = []
for t in sorted(topes):
    size = sum(canonical(t ^ (1 << i)) in topes for i in range(n))
    assert size >= 3
    color = t.bit_count() % 2
    counts[color, size] += 1
    if not color:
        defects.extend([t]*(size-3))
assert counts == {(0,3):320, (0,4):8, (1,4):8, (1,5):25,
                  (1,6):123, (1,7):7, (1,8):6}
print('sides by parity', sorted(counts.items()))
print('defects', [f'{t:08x}' for t in defects])
for group, target in [(3,8), (6,16)]:
    diam = min(max(distance(i,j) for i,j in combinations(G,2))
               for G in combinations(defects,group))
    print(group, 'minimum diameter', diam)
    assert diam == target
