"""Exact short-row calculations for 2002-8, Python 3.10+, standard library only.

Run: python3 work/2002-8/experiments/13-short-rows.py
No random inputs. Fixed dimensions and lengths keep all checks finite.
"""
from collections import Counter
from fractions import Fraction
from itertools import combinations, permutations
from math import gcd, prod


def weak_compositions(n, k):
    for cuts in combinations(range(n+k-1), k-1):
        endpoints = (-1,) + cuts + (n+k-1,)
        yield tuple(y-x-1 for x, y in zip(endpoints, endpoints[1:]))


def composition_data(a, order):
    left = []
    t = []
    p = 0
    for x in a:
        left.append(p)
        p += x
    t = [0]*len(a)
    p = 0
    for i in order:
        t[i] = p-left[i]
        p += a[i]
    return left, t


def observed(a, order):
    """Construct the actual permutation, report the block visits of each orbit."""
    labels = [i for i, x in enumerate(a) for _ in range(x)]
    permutation = [r for i in order for r, tag in enumerate(labels) if i == tag]
    # permutation here is the inverse map, with the same cycle sets.
    seen = set()
    counts = Counter()
    for r in range(len(labels)):
        if r in seen:
            continue
        b = [0]*len(a)
        while r not in seen:
            seen.add(r)
            b[labels[r]] += 1
            r = permutation[r]
        counts[tuple(b)] += 1
    return counts


def transitive_vectors(q, order):
    return [b for b in weak_compositions(q, len(order)) if observed(b, order)[b] == 1]


def band(a, b, order):
    """Count translations of a marked orbit by intersection of integral intervals."""
    L, d = composition_data(a, order)
    labels = [i for i, x in enumerate(b) for _ in range(x)]
    _, t = composition_data(b, order)
    r = 0
    s = 0
    low, high = 0, sum(a)
    for _ in labels:
        i = labels[r]
        low = max(low, L[i]-s)
        high = min(high, L[i]+a[i]-s)
        r += t[i]
        s += d[i]
    return 0 if s else max(0, high-low)


def gap_graph(b, order):
    B, t = composition_data(b, order)
    return [(B[i]+j, B[i]+j+t[i]) for i,x in enumerate(b) for j in range(x+1)]


def circulation_rays(edges):
    """Enumerate simple directed cycles, retaining loops and parallel edges."""
    def visit(origin, v, seen, used):
        for j,(tail, head) in enumerate(edges):
            if tail != v:
                continue
            if head == origin:
                yield tuple(int(i in used or i == j) for i in range(len(edges)))
            if head > origin and head not in seen:
                yield from visit(origin, head, seen | {head}, used | {j})
    return [r for v in sorted(set(x for x,y in edges)) for r in visit(v, v, {v}, set())]


def nontree_edges(edges):
    groups = {v:v for e in edges for v in e}
    result = []
    for i, (v,w) in enumerate(edges):
        x, y = groups[v], groups[w]
        if x == y:
            result.append(i)
        else:
            groups = {u: x if g == y else g for u,g in groups.items()}
    assert len(set(groups.values())) == 1
    return result


def rank(rows):
    a = [list(map(Fraction, row)) for row in rows]
    j = 0
    if not rows:
        return 0
    for c in range(len(a[0])):
        i = next((i for i in range(j,len(a)) if a[i][c]), None)
        if i is None:
            continue
        a[j], a[i] = a[i], a[j]
        for i in range(j+1,len(a)):
            scale = a[i][c]/a[j][c]
            a[i] = [x-scale*y for x,y in zip(a[i],a[j])]
        j += 1
    return j


def triangulate(rays, dim):
    # Every facet of this circulation cone or any face sets an edge to zero.
    if len(rays) == dim:
        yield rays
        return
    pivot = rays[0]
    visited = set()
    for c, x in enumerate(pivot):
        if x == 0:
            continue
        boundary = tuple(r for r in rays if r[c] == 0)
        if boundary in visited:
            continue
        visited.add(boundary)
        if rank(boundary) == dim - 1:
            for simplex in triangulate(boundary, dim-1):
                yield (pivot,) + simplex


def det(rows):
    if not rows:
        return 1
    return sum((-1)**i * r[0] * det([s[1:] for j,s in enumerate(rows) if j != i])
               for i,r in enumerate(rows) if r[0])


def expected_constant(b, order):
    edges = gap_graph(b, order)
    cols = nontree_edges(edges)
    rays = circulation_rays(edges)
    d = gcd(*map(sum,rays))
    _, t = composition_data(b, order)
    assert d == gcd(*(x-t[0] for x in t))
    assert len(cols) == len(b) == rank(rays)
    v = Fraction()
    for simplex in triangulate(tuple(rays),len(cols)):
        size = abs(det([[ray[i] for i in cols] for ray in simplex]))
        assert size
        v += Fraction(d * size, prod(sum(ray) for ray in simplex))
    return d, v


def check(k, order, end, qmax):
    candidates = [b for q in range(1,qmax+1) for b in transitive_vectors(q, order)]
    for n in range(k,end+1):
        for parts in weak_compositions(n-k,k):
            a = tuple(x+1 for x in parts)
            actual = observed(a, order)
            for b in candidates:
                assert band(a,b,order) == actual[b], (a, b, order)
                if actual[b]:
                    plus = tuple(x+y for x,y in zip(a,b))
                    assert observed(plus,order)[b] == actual[b]+1
                if actual[b] > 1:
                    minus = tuple(x-y for x,y in zip(a,b))
                    assert min(minus) > 0
                    assert observed(minus,order)[b] == actual[b]-1


if __name__ == "__main__":
    rev = (3,2,1,0)
    for q in range(2,9):
        coeff = Counter()
        for b in transitive_vectors(q,rev):
            d,v = expected_constant(b,rev)
            coeff[d] += v
            if d>1:
                print("  exceptional", b, "span", d, "coefficient", v)
        print("q", q, "leading expectation by span", dict(sorted(coeff.items())))
        if q == 6:
            assert coeff[3] == Fraction(1,27)
    check(4,rev,18,6)
    for order in permutations(range(4)):
        check(4,order,10,4)
    print("Band and expansion/deletion checks passed.")
