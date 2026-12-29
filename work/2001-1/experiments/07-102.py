"""Exact finite checks for the 102-oval degree-12 construction."""
from collections import Counter, defaultdict
from itertools import combinations

import sys

N = int(sys.argv[1]) if len(sys.argv) == 2 else 10
assert N in (10,11)
S = [(x,y) for x in range(N+1) for y in range(N+1-x)]
H = {(x,y): x*x+x*y+y*y+100*max(70-9*x-7*y,9*x+7*y-72,0) for x,y in S}


def row(p):
    x,y = p
    return x*(x+1), y*(y+1), (x+1)*(y+1)


def form(p,q):
    x,y,z = row(p)
    u,v,w = row(q)
    return x*v+y*u-2*z*w


def minor(p,q):
    return form(p,p)*form(q,q)-form(p,q)**2


def rank_three(T):
    (a,b,c),(d,e,f),(g,h,i) = map(row,T)
    return a*(e*i-f*h)+b*(f*g-d*i)+c*(d*h-e*g) != 0


def lower(T):
    (a,b),(c,d),(e,f) = T
    D = (c-a)*(f-b)-(d-b)*(e-a)
    if abs(D) != 1:
        return False
    A,B,C = map(H.get,T)
    s = ((B-A)*(f-b)-(C-A)*(d-b))//D
    r = ((C-A)*(c-a)-(B-A)*(e-a))//D
    return all(H[x,y] > A+s*(x-a)+r*(y-b) for x,y in S if (x,y) not in T)


def main():
    cells = list(filter(lower,combinations(S,3)))
    assert len(cells) == N*N
    edges = defaultdict(list)
    for i,T in enumerate(cells):
        for p,q in combinations(T,2):
            edges[p,q].append(i)
    graph = defaultdict(set)
    counts = Counter()
    for (p,q),neighbors in edges.items():
        M = minor(p,q)
        axis = any(p[j] == q[j] == 0 for j in (0,1))
        top = sum(p) == sum(q) == N
        assert len(neighbors) == (1 if axis or top else 2)
        assert (M == 0) == axis
        assert not top or M > 0
        counts[len(neighbors),(M>0)-(M<0)] += 1
        if M < 0:
            assert form(p,q) > 0
            i,j = neighbors
            graph[i].add(j)
            graph[j].add(i)
    assert counts == {(1,0):2*N,(1,1):N,(2,1):3*N*(N-1)//2-13,(2,-1):13}
    singular = 0
    for i,T in enumerate(cells):
        if not rank_three(T):
            assert all(minor(*e)>0 for e in combinations(T,2))
            singular += 1
        if i in graph:
            assert rank_three(T) and (0,0) not in T
            print(i,T,sorted(graph[i]))
    assert singular == {10:35,11:44}[N]
    assert len(graph) == 13 and sum(map(len,graph.values())) == 26
    seen = {min(graph)}
    for _ in graph:
        seen |= {j for i in seen for j in graph[i]}
    assert seen == set(graph)
    print('Isolated regular, isolated singular, crossing cells, crossed edges:',
          len(cells)-len(graph)-singular,singular,len(graph),counts[2,-1])


if __name__ == '__main__':
    main()
