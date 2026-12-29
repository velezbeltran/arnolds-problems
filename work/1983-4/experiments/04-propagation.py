"""Exact local conditions for 04-propagation.md. Python 3.10+, assertions enabled."""
from collections import Counter
from fractions import Fraction
from functools import reduce
from itertools import combinations
from operator import xor
from pathlib import Path
from runpy import run_path

if not __debug__:
    raise RuntimeError("assertions required")
source = lambda name: run_path(str(Path(__file__).with_name(name)))
A, B = source("02-forty.py"), source("05-fortyeight.py")


def verify(forms, target):
    n = len(forms)
    full = (1 << n) - 1
    canon = lambda a: min(a, a ^ full)
    dist = lambda a, b: min((a ^ b).bit_count(), n - (a ^ b).bit_count())
    topes = set()
    for i, j in combinations(range(n), 2):
        u,v,w = forms[i]
        a,b,c = forms[j]
        X,Y,Z = v*c-w*b,w*a-u*c,u*b-v*a
        dots = [a*X+b*Y+c*Z for a,b,c in forms]
        assert dots.count(0) == 2
        t = sum(1 << k for k,p in enumerate(dots) if p > 0)
        for bit in range(4):
            topes.add(canon(t | ((bit & 1) << i) | ((bit >> 1) << j)))
    assert len(topes) == 1+n*(n-1)//2
    N = {v: {canon(v ^ (1 << j)) for j in range(n)} & topes for v in topes}
    color = Counter(v.bit_count() % 2 for v in topes).most_common()[0][0]
    marks = sorted(v for v in N if v.bit_count()%2 == color and len(N[v]) > 3)
    assert all(len(N[v]) == 4 for v in marks)
    assert len(marks) == (32 if n == 80 else 12)
    G = [set(marks[i:i+2]) for i in range(0,len(marks),2)]
    U = [set.union(*(N[a] for a in g)) for g in G]
    Q = [{w for w in u if len(N[w]) == 4} for u in U]
    for g,u,q in zip(G,U,Q):
        assert all(len(N[w]) >= 4 for w in u)
        assert all(g <= N[w] for w in q)
    centers = lambda b: canon(reduce(xor, N[b]))
    gap = lambda s,t: min(dist(x,y) for x in s for y in t)
    if n == 48:
        E,C = [],[]
        for i,g in enumerate(G):
            assert Q[i]
            tris = set.union(*(N[w] for w in Q[i]))-g
            assert all(len(N[b]) == 3 for b in tris)
            E.append(U[i] | set.union(*(N[b] for b in tris)))
            C.append({centers(b) for b in tris})
            assert min(len(N[w]) for w in E[i]-Q[i]) >= (5 if i==5 else 6)
        for i,j in combinations(range(6),2):
            assert gap(E[i],E[j]) >= (12 if j==5 else 4)
            assert gap(C[i] | Q[i],C[j] | Q[j]) >= (12 if j==5 else 8)
            if j == 5:
                assert gap(C[i],E[j]) >= 12 and gap(E[i],C[j]) >= 12
        assert gap(C[2]|Q[2],C[5]|Q[5]) >= 20
        print(n, "six groups, separated last group, creator lower bound 9")
        return

    # Each black label supporting a quadrilateral belongs to just one owner.
    owner = {}
    for i,g in enumerate(G):
        for w in Q[i]:
            for b in N[w]-g:
                assert owner.setdefault(b,i) == i
    weights = {}
    for i,g in enumerate(G):
        for w in U[i]:
            available = N[w]-g
            soft = {b for b in available if owner.get(b,i)==i}
            den = len(N[w])-3-len(available-soft)
            assert den >= 1
            for b in soft:
                row = weights.setdefault(b,{})
                row[i] = max(row.get(i,0), Fraction(1,den))
    assert all(sum(row.values()) <= 1 for row in weights.values())
    S = {b for b in weights if sum(weights[b].values()) == 1}
    W = {w for b in S for w in N[b] if len(N[w]-S) <= 3}
    possible = {}
    for b in S:
        forced = N[b]-W
        if len(forced) <= 3:
            possible[b]=(reduce(xor,(w ^ b for w in forced),b),3-len(forced))
    iso = []
    for i,g in enumerate(G):
        if U[i] & W != Q[i] or not Q[i]:
            continue
        local = {b for b in S if owner.get(b)==i}
        if not local or not all(len(N[b])==3 and len(N[b]&W)==1 for b in local):
            continue
        C = {centers(b) for b in local}
        if min(dist(c,x)-r for c in C for b,(x,r) in possible.items()
               if b not in local) <= 4:
            continue
        if gap(C, set(marks)-g) <= 3:
            continue
        assert all(weights[b] == {i:1} for b in local)
        iso.append(i)
    inactive = [i for i,u in enumerate(U) if not u & W]
    assert len(iso)+len(inactive) > target//2
    print(n, "saturated labels", len(S), "isolated groups", iso, "inactive", inactive,
          "creator lower bound", len(G)-target//2+1)


verify(A['INNER']+A['OUTER'],0)
verify(B['INNER']+B['OUTER'],0)
verify(A['COMPRESSED']+A['MIDDLE']+A['FINAL'],2)
