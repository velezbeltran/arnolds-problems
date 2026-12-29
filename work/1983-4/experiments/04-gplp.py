"""Discovery LP only. See ../proofs/04-log36.md and 01-entropy.py."""
import argparse
import math
import sys
from collections import Counter
from functools import cmp_to_key
from itertools import combinations, permutations

parser = argparse.ArgumentParser()
parser.add_argument('side', choices=['u','v','strict'])
parser.add_argument('--target', type=int, default=6992)
parser.add_argument('--dual', help='convert solver output to integer rows with trial weights')
parser.add_argument('--labels', help='record the pivot and four labels of each base row')
args = parser.parse_args()
triples = list(combinations(range(37), 3))
lists = [list(map(int,l.split())) for l in sys.stdin]
assert len(lists)==1 or args.side=='strict'
signs = lists[0]
assert all(len(r)==len(signs) and set(r)<={-1,0,1} for r in lists)
assert all((s==0)==(v==0) for r in lists for s,v in zip(signs,r))
assert len(signs) == len(triples) and set(signs) <= {-1,0,1}
index = {}
chi = {}
for j, t in enumerate(triples):
    for p in permutations(t):
        index[p] = j
        chi[p] = signs[j] * (-1)**sum(a>b for a,b in combinations(p,2))


def comparison(e,a,b,c,d,side):
    a1 = chi[e,a,c]*chi[e,b,d]
    assert a1 and chi[e,a,d]*chi[e,b,c] == a1
    assert chi[e,a,b]*chi[e,c,d] == (0 if side == 'eq' else a1)
    s,t = ((a,b),(c,d)) if side == 'v' else ((a,d),(b,c))
    return {index[e,a,c]:1, index[e,b,d]:1, index[e,*s]:-1, index[e,*t]:-1}


# Eliminate exact zero-product equalities. Substitutions go from
# smaller to larger indices, so this reduction terminates.
basis = {}
def reduce_row(row):
    r = Counter(row)
    while True:
        k = next((j for j,w in r.items() if w and j in basis),None)
        if k is None:
            return {j:w for j,w in sorted(r.items()) if w}
        weight = r[k]
        for j,w in basis[k].items():
            r[j] -= weight*w


labels = []
for e in range(37):
    order = []
    for a in range(37):
        if e == a:
            continue
        for b in order:
            if not chi[e,a,b]:
                others = [t for t in range(37) if t not in (e,a,b) and chi[e,b,t]]
                for t in others[1:]:
                    r = reduce_row(comparison(e,a,b,others[0],t,'eq'))
                    if r:
                        k = min(r)
                        assert abs(r[k]) == 1
                        basis[k] = {j:w*r[k] for j,w in r.items()}
                break
        else:
            order.append(a)
    def compare(a,b):
        if a == b:
            return 0
        return -chi[e,a,b]*chi[e,order[0],a]*chi[e,order[0],b]
    order[1:] = sorted(order[1:],key=cmp_to_key(compare))
    q = len(order)
    for i,j in combinations(range(q),2):
        if j-i not in (1,q-1):
            a,b,c,d = order[i],order[(i+1)%q],order[j],order[(j+1)%q]
            t = (e,a,b,c,d)
            # Each relative sign below absorbs ordering of the bracket.
            def valid(r):
                def ratio(i,j):
                    k = index[e,i,j]
                    return r[k]*signs[k]
                return (ratio(a,c)*ratio(b,d) == ratio(a,d)*ratio(b,c)
                        == ratio(a,b)*ratio(c,d))
            if all(valid(r) for r in lists):
                labels.append(t)
if args.labels:
    with open(args.labels,'w') as f:
        for t in labels:
            print(*t,file=f)

# Remove line rescaling freedom using independent incidence vectors.
rows = [reduce_row(comparison(*t,side)) for side in 'uv' for t in labels]
counts = Counter(i for r in rows for i in r)
pivots = {}
fixed = set()
for j,_ in counts.most_common():
    v = sum(1 << k for k in triples[j])
    while v:
        k = v.bit_length()-1
        if k not in pivots:
            pivots[k] = v
            fixed.add(j)
            break
        v ^= pivots[k]
assert len(fixed) == 37
columns = {j:i for i,j in enumerate(sorted(set(counts)-fixed))}
rows = [{columns[j]:w for j,w in r.items() if j in columns} for r in rows]
m = len(labels)
assert 0 <= args.target < m
print('target',labels[args.target],args.side,'size',m,'pivots',len(basis),file=sys.stderr)


def constraints():
    if args.side == 'strict':
        for r in rows[:m]:
            yield 1,1,1,r
        return
    for r in rows[:m]:
        yield 0,0,1,r
    yield 0,1,-1,rows[args.target + m*(args.side=='v')]
    for i,t in enumerate(labels):
        if t[0] != 36:
            continue
        for a,b in [(1,1),(1,4),(1,16),(1,64),(4,1),(16,1),(64,1)]:
            h = (a+b)*math.log2(a+b)-a*math.log2(a)-b*math.log2(b)
            # Deliberately approximate, for searching only.
            scale = math.floor(h*10000)/10000
            r = Counter({j:w*a for j,w in rows[i].items()})
            for j,w in rows[i+m].items():
                r[j] += b*w
            yield 1,0,scale,{j:w for j,w in r.items() if w}


system = list(constraints())
print(len(columns),len(system))
if args.dual:
    with open(args.dual) as f:
        solution = list(map(float,f))
    assert len(solution) == len(system)+len(columns)
    if args.side=='strict':
        scale = max(solution[:m])
        for (rhs,c,s,r),y in zip(system,solution):
            print(len(r),y/scale,*(u for j,w in r.items() for u in (j,w)))
        sys.exit(0)
    print('trial dual value',sum(rhs*y for (rhs,_,_,_),y in zip(system,solution)),file=sys.stderr)
    for (rhs,c,s,r),y in zip(system,solution):
        print(len(r),(y-c)/s,*(u for j,w in r.items() for u in (j,-w if c else w)))
else:
    for rhs,c,s,r in system:
        print(rhs,c,len(r),*(u for j,w in r.items() for u in (j,w/abs(s))))
