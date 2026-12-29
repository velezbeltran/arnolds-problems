"""Independent degree-12 patchwork audit. Python 3.11+, assertions enabled.
Order cuts globally by the rank-one direction and trace every local arc.
"""
from itertools import combinations
from collections import Counter, defaultdict
from math import isqrt

def height(x,y):
    return 100*max(70-9*x-7*y,9*x+7*y-72,0)+x*x+x*y+y*y

points = [(i,j) for i in range(11) for j in range(11-i)]
h = {p:height(*p) for p in points}

def sub(a,b):
    return a[0]-b[0],a[1]-b[1]

def det(a,b):
    return a[0]*b[1]-a[1]*b[0]

def lower(t):
    a,b,c = t
    u,v = sub(b,a),sub(c,a)
    w = det(u,v)
    if abs(w)!=1:
        return False
    s = ((h[b]-h[a])*v[1]-(h[c]-h[a])*u[1])*w
    r = ((h[c]-h[a])*u[0]-(h[b]-h[a])*v[0])*w
    return all(h[p]-h[a]>s*(p[0]-a[0])+r*(p[1]-a[1]) for p in points if p not in t)

def row(p):
    x,y = p
    return x*(x+1),(x+1)*(y+1),y*(y+1)

def entry(a,b):
    x,y,z = row(a)
    u,v,w = row(b)
    return x*w+z*u-2*y*v

def minor(e):
    a,b = e
    return entry(a,a)*entry(b,b)-entry(a,b)**2

def cross(u,v):
    return tuple(u[i]*v[j]-u[j]*v[i] for i,j in [(1,2),(2,0),(0,1)])

def dot(u,v):
    return sum(x*y for x,y in zip(u,v))

def sign(a):
    return (a>0)-(a<0)

def roots(q):
    # Enclose both roots using a common denominator. Distinct enclosures
    # suffice to prove the cyclic order of cuts on the projective line.
    c,b,a = q
    d = b*b-4*a*c
    assert a and d>0
    k = 10**10
    u = isqrt(d*k*k)
    for i in (-1,1):
        yield (-sign(a)*b*k+i*u)//(2*abs(a))

def main():
    triangles = [t for t in combinations(points,3) if lower(t)]
    # Projected faces have disjoint interiors and cover the full area.
    assert len(triangles)==100
    inc = defaultdict(list)
    for t in triangles:
        for e in combinations(t,2):
            inc[e].append(t)
    stats = Counter((len(f),sign(minor(e))) for e,f in inc.items())
    assert stats=={(2,1):122,(2,-1):13,(1,0):20,(1,1):10}
    assert all(entry(a,a)<0 for a in points)
    cuts = {}
    for e,faces in inc.items():
        a,b = e
        if len(faces)==1:
            assert (minor(e)>0)==(sum(a)==sum(b)==10)
        if minor(e)<0:
            assert entry(a,b)>0 and len(faces)==2
            # rank-one row (1,z,z^2) lies on the projective line of e
            q = cross(row(a),row(b))
            cuts[e] = list(roots(q))
    pieces = defaultdict(list)
    isolated = Counter()
    degrees = Counter()
    for t in triangles:
        a,b,c = t
        determinant = dot(row(a),cross(row(b),row(c)))
        es = [e for e in combinations(t,2) if e in cuts]
        if not es:
            isolated[bool(determinant)] += 1
            if not determinant:
                assert all(minor(e)>0 for e in combinations(t,2))
            continue
        assert determinant
        degrees[len(es)] += 1
        events = sorted((z,e) for e in es for z in cuts[e])
        assert all(j[0]-i[0]>4 for i,j in zip(events,events[1:]))
        # In trace-positive orientation the opposite coordinate is
        # (c0+c1*z+c2*z^2) / dot(row(p),q). It has the same sign on
        # both outside rays and the opposite sign between its two cuts.
        for i,(z,e) in enumerate(events):
            p, = set(t)-set(e)
            q = cross(row(e[0]),row(e[1]))
            outer = sign(q[2]*dot(row(p),q))
            before = outer if z==cuts[e][0] else -outer
            pieces[z,e,before].append((t,(i-1)%len(events)))
            pieces[z,e,-before].append((t,i))
    # Both surviving coordinates at each cut are positive in this
    # orientation. The two transverse coordinates have equal signs.
    graph = defaultdict(list)
    for pair in pieces.values():
        u,v = pair
        assert u[0]!=v[0]
        graph[u].append(v)
        graph[v].append(u)
    assert all(len(x)==2 for x in graph.values())
    seen = set()
    lengths = []
    for x in graph:
        if x in seen:
            continue
        stack = [x]
        n = 0
        while stack:
            u = stack.pop()
            if u not in seen:
                seen.add(u)
                n += 1
                stack.extend(graph[u])
        lengths.append(n)
    print("Edge counts",dict(stats))
    print("Crossing triangles by number of crossing edges",dict(degrees))
    print("Isolated, singular then regular",isolated[False],isolated[True])
    print("Cycle lengths in arcs",sorted(lengths))
    total = sum(isolated.values())+len(lengths)
    print("Total after resolving singular charts",total)
    assert total==102

if __name__=="__main__":
    main()
