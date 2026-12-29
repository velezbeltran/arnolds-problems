"""Certify a tangent-grid obstruction for the 22, 26, 28, 42 and 46 line witnesses.

The floating-point simplex calculation only proposes nonnegative multipliers.
Acceptance uses integer arithmetic on the original rows, with interval errors.
"""
from functools import cmp_to_key
from itertools import combinations, permutations
from math import comb, pi, tan
from pathlib import Path
from runpy import run_path

if not __debug__:
    raise RuntimeError("run with assertions enabled")
D = 10**9
ERROR = 10**5   # 10^-4 after division by D


def grid(m):
    # The positive roots of Im (D + i*x)^m are D*tan(k*pi/m).
    def polynomial(x):
        return sum((-1)**(j//2)*comb(m,j)*x**j*D**(m-j)
                   for j in range(1, m, 2))
    u = [int(D*tan(k*pi/m)) for k in range(1,m//2)]
    assert 1 < u[0] and all(a+1 < b for a,b in zip(u,u[1:]))
    assert all(polynomial(a)*polynomial(a+1) <= 0 for a in u)
    return [-a for a in u[::-1]]+[0,0]+u


def chirotope(witness):
    # Sign of row determinants for (slope,-1,intercept).
    chi = {}
    for i,j,k in combinations(range(len(witness)),3):
        a,b = witness[i]
        c,d = witness[j]
        e,f = witness[k]
        det = (c-a)*(f-b)-(e-a)*(d-b)
        assert det
        chi[i,j,k] = chi[j,k,i] = chi[k,i,j] = 1 if det>0 else -1
        chi[j,i,k] = chi[k,j,i] = chi[i,k,j] = -chi[i,j,k]
    return chi


def inequalities(chi, a, H, W):
    # Candidate rows indexed by intercept order. Variables are positive
    # adjacent gaps in descending b order for forms x - b*y - a*z.
    m = len(a)
    e = {i: chi[i,H,W] for i in range(m+2) if i not in (H,W)}
    ids = sorted(e, key=cmp_to_key(lambda i,j: -chi[i,j,H]*e[i]*e[j]))
    order = sorted(e, key=cmp_to_key(lambda i,j: -chi[i,j,W]*e[i]*e[j]))
    rank = {i:r for r,i in enumerate(order)}
    assert all(chi[i,j,H]*e[i]*e[j]>0 for i,j in combinations(ids,2))
    assert all(chi[i,j,W]*e[i]*e[j]>0 for i,j in combinations(order,2))
    # Any subset of triples suffices for a contradiction. Use adjacent
    # intersections on each line to reduce the number of rows.
    chosen = set()
    for i in ids:
        others = sorted((j for j in ids if j!=i), key=cmp_to_key(
            lambda j,k: -chi[i,j,k]*chi[i,j,W]*chi[i,k,W]))
        for j,k in zip(others,others[1:]):
            chosen.add(tuple(sorted([ids.index(i),ids.index(j),ids.index(k)])))
    for u,v,w in sorted(chosen):
        i,j,k = ids[u],ids[v],ids[w]
        sign = chi[i,j,k]*e[i]*e[j]*e[k]
        terms = [0]*m
        terms[rank[i]] = a[v]-a[w]
        terms[rank[j]] = a[w]-a[u]
        terms[rank[k]] = a[u]-a[v]
        # Negative signed determinant. A realization requires row.gaps < 0.
        total = 0
        row = []
        for x in terms[:-1]:
            total -= sign*x
            row.append(total)
        assert max(map(abs,row))>0
        yield row


def propose(rows, seed=0):
    # Maximize sum of nonnegative gaps with positive, perturbed right sides.
    scales = [max(map(abs,row)) for row in rows]
    from random import Random
    rng = Random(seed)
    tab = [[x/s for x in row]+[1.+rng.random()*.25] for s,row in zip(scales,rows)]
    d = len(rows[0])
    tab.append([-1.]*d+[0.])
    basis = list(range(d,d+len(rows)))
    cols = list(range(d))
    for _ in range(500):
        entering = [j for j in range(d) if tab[-1][j]<-1e-9]
        if not entering:
            break
        j = min(entering,key=cols.__getitem__)
        i = min((i for i,r in enumerate(tab[:-1]) if r[j]>1e-9),
                key=lambda i:(tab[i][-1]/tab[i][j], basis[i]))
        basis[i],cols[j] = cols[j],basis[i]
        pivot = tab[i][j]
        tab[i][j] = 1.
        tab[i] = v = [x/pivot for x in tab[i]]
        for l,r in enumerate(tab):
            if l!=i and r[j]:
                multiplier = r[j]
                r[j] = 0.
                tab[l] = [x-multiplier*y for x,y in zip(r,v)]
    weights = {}
    for j,col in enumerate(cols):
        if col>=d and tab[-1][j]>0:
            weights[col-d] = round(10**7*D*tab[-1][j]/scales[col-d])
    return weights


def certified_radius(rows):
    # Nonnegative integer linear combination of necessary inequalities.
    weights = propose(rows)
    assert all(type(t)==int and t>=0 for t in weights.values())
    mass = sum(weights.values())
    assert mass>0
    lower = min(sum(t*rows[i][j] for i,t in weights.items())
                for j in range(len(rows[0])))
    # Each coefficient is zero or the difference of two intercepts.
    return lower//(2*mass)


def check(witness):
    n = len(witness)
    a = grid(n-2)
    chi = chirotope(witness)
    minimum = D
    for H,W in permutations(range(n),2):
        radius = certified_radius(list(inequalities(chi,a,H,W)))
        assert radius>ERROR, (n,H,W,radius)
        minimum = min(minimum,radius)
    print(n, n*(n-1), 'ordered axes certified. Minimum radius in units 1/D:', minimum)


def subcheck(witness):
    # For the two larger cases, derive contradictions on subsets. Keep
    # a chosen half of the lines plus H, or plus line 1 if H is retained.
    n = len(witness)
    m = n-2
    tangents = grid(m)
    cot = [None]+tangents[:m//2]+tangents[m//2+1:]
    assert len(cot)==m
    source = chirotope(witness)
    core = set(range(0,42,2)) if n==42 else set(range(0,19,2))|set(range(19,45,2))
    minimum = D
    cache = {}
    for H in range(n):
        keep = sorted(core|({1} if H in core else {H}))
        h = keep.index(H)
        assert len(keep)==m//2+2
        chi = {(i,j,k):source[keep[i],keep[j],keep[k]]
               for i,j,k in permutations(range(len(keep)),3)}
        for W in range(n):
            if W==H:
                continue
            e = {i:source[i,H,W] for i in range(n) if i not in (H,W)}
            ids = sorted(e,key=cmp_to_key(lambda i,j:-source[i,j,H]*e[i]*e[j]))
            assert all(source[i,j,H]*e[i]*e[j]>0 for i,j in combinations(ids,2))
            phase = {W:0}
            for j,i in enumerate(ids,1):
                phase[i] = j-int(j>m//2)
            # Use x as the new infinity. Rotation on H subtracts its phase.
            for w,x in enumerate(keep):
                if x==H or phase[x]==m//2:
                    continue
                g = {i:chi[i,h,w] for i in range(len(keep)) if i not in (h,w)}
                order = sorted(g,key=cmp_to_key(lambda i,j:-chi[i,j,h]*g[i]*g[j]))
                a = [cot[(phase[keep[i]]-phase[x])%m] for i in order]
                if a[0]>a[-1]:
                    a = [-v for v in a]
                assert a==sorted(a)
                rows = tuple(tuple(row) for row in inequalities(chi,a,h,w))
                if rows not in cache:
                    try:
                        cache[rows] = certified_radius(rows)
                    except ValueError:
                        # No pivot in the heuristic. Try another anchor.
                        cache[rows] = 0
                if cache[rows]>ERROR:
                    minimum = min(minimum,cache[rows])
                    break
            else:
                raise AssertionError((n,H,W))
    print(n, n*(n-1), 'ordered axes certified. Minimum radius in units 1/D:', minimum)


if __name__=='__main__':
    cases = run_path(str(Path(__file__).with_name('05-count.py')))['witnesses']
    for n in (22,26,28):
        check(cases[n])
    for n in (42,46):
        subcheck(cases[n])
