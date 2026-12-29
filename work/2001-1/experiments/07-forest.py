"""Enumerate all possible edges and primitive cells of the translated quintic."""
from itertools import combinations
from math import gcd


def row(p):
    u, v = p
    return u*(u+1), v*(v+1), (u+1)*(v+1)


def form(p, q):
    x, y, z = row(p)
    a, b, c = row(q)
    return x*b+y*a-2*z*c


def minor(p,q):
    return form(p,p)*form(q,q)-form(p,q)**2


def primitive(A,B,C):
    (a,b),(c,d),(e,f) = A,B,C
    return abs((c-a)*(f-b)-(d-b)*(e-a)) == 1


def volume(A,B,C):
    (a,b,c),(d,e,f),(g,h,i) = map(row, (A,B,C))
    return a*(e*i-f*h)+b*(f*g-d*i)+c*(d*h-e*g)


def main():
    points = [(i,j) for i in range(4) for j in range(4-i)]
    crossing = []
    total = 0
    singular = []
    for a,p in combinations(points,2):
        if gcd(a[0]-p[0],a[1]-p[1]) != 1:
            continue
        m = minor(a,p)
        assert (m==0) == (a[0]==p[0]==0 or a[1]==p[1]==0)
        if sum(a)==sum(p)==3:
            assert m>0
        if m<0:
            crossing.append((a,p))
    for T in combinations(points,3):
        if not primitive(*T):
            continue
        total += 1
        if volume(*T)==0:
            assert all(minor(a,p)>0 for a,p in combinations(T,2))
            singular.append(T)
    print('Primitive triples:', total)
    print('Crossing pairs:', crossing)
    print('Singular triples:', singular)
    assert [edge for edge in crossing if (1,1) in edge]==[((0,0),(1,1))]


if __name__=='__main__':
    main()
