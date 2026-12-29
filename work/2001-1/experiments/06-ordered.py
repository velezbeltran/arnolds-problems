"""Exact octic exclusion for x4=p2. Run with Python 3 and assertions enabled."""
from math import comb, prod
from pathlib import Path
from runpy import run_path

if not __debug__:
    raise ValueError("enable assertions")
base = run_path(str(Path(__file__).with_name('06-pockets.py')))
P, der = base['P'], base['derivative']
X, l, d, e, a, g, K = [P({tuple(int(i == j) for i in range(7)): 1})
                        for j in range(7)]
x3 = 3*X+l-1
Q = (X-1)*(X*X+l*X+l*l*d)
w = der(Q)
R = 3*(e-X)
L = -(5+K)*X*(X+l*a)*(X-g)
B = L*R+x3*Q-w*w
C = x3*R+2*w
V = C*C+3*B
W = -27*L*Q-9*C*B-2*C*C*C
Z = 2*V*der(W)-3*der(V)*W
assert max(i[0] for i in Z) == 8


def at(y):
    # Return D/l^2 and C at X=-l*y.
    xx = l-1-3*l*y
    qq = -(1+l*y)*(y*y-y+d)
    ww = 3*l*y*y-2*(l-1)*y+l*d-1
    return ww*ww-xx*qq, 3*xx*(e+l*y)+2*l*ww


D1, C1 = at(a)
D2, C2 = at(0)
numerator = D1*C2*C2-D2*C1*C1
assert min(i[4] for i in numerator) >= 1
ratio = P({(j,r,s,t,u-1,v,n): z for (j,r,s,t,u,v,n),z in numerator.items()})
assert ratio*a == numerator
coeff = [P({(0,)+i[1:]: v for i,v in Z.items() if i[0] == j})*(-1)**j
         for j in range(9)]
tests = [ratio, coeff[8], coeff[0], coeff[1], coeff[3]]
for upper in (e,g):
    tests.extend(upper*(j+1)*coeff[j+1]-(8-j)*coeff[j] for j in range(7,-1,-1))


def transform(row, deg, axis, half=None):
    """Apply one unnormalized Bernstein conversion, or restrict to one half."""
    n = deg[axis]
    stride = prod(d+1 for d in deg[axis+1:])
    result = [0]*len(row)
    for j in range(n+1):
        for i in range(n+1):
            if half == 1:
                w = (1 << j)*comb(i,j)
            elif i <= j:
                w = comb(n-i,j-i)
                if half == 0:
                    w *= 1 << (n-j)
            else:
                continue
            if not w:
                continue
            for offset in range(0, len(row), stride*(n+1)):
                dst = offset+j*stride
                src = offset+i*stride
                for k in range(stride):
                    result[dst+k] += w*row[src+k]
    return result


def expand(poly, deg, small):
    row = [0]*prod(n+1 for n in deg)
    for (i,*idx),val in poly.items():
        assert not i
        offset = 0
        for j,n in zip(idx,deg):
            assert 0 <= j <= n
            offset = offset*(n+1)+j
        row[offset] = val*4**(deg[1]-idx[1]+(deg[2]-idx[2] if small else 0))
    # Final K=z/(1-z) already uses this basis after clearing (1-z)^2.
    for j in range(5):
        if deg[j]:
            row = transform(row, deg, j)
    return row


deg = (6,3,2,3,0,0)
full = expand(ratio, deg, False)
assert max(transform(full, deg, 2, 1)) <= 0
assert max(transform(transform(full, deg, 2, 0), deg, 2, 1)) <= 0
print("e >= 1/4 excluded")

deg = (9,4,4,3,3,2)
tokens = iter(Path(__file__).with_suffix('.txt').read_text().split())


def parse():
    op = next(tokens)
    if op == 'F':
        label = int(next(tokens))
        return {label}, [(label,1)]
    if op == 'L':
        pairs = []
        while (label := int(next(tokens))) != -1:
            pairs.append((label,int(next(tokens))))
        assert pairs and all(w > 0 for j,w in pairs)
        return {j for j,w in pairs}, pairs
    axis = int(op)
    assert axis in range(6)
    left, right = parse(), parse()
    return left[0] | right[0], (axis, left, right)


def check(tree, rows):
    needed, node = tree
    if isinstance(node, list):
        assert all(sum(w*x for x,w in zip(xs,weights)) <= 0
                   for weights in [[w for j,w in node]]
                   for xs in zip(*(rows[j] for j,w in node)))
        return 1,0
    axis, left, right = node
    count = depth = 0
    for half, child in enumerate((left,right)):
        c,h = check(child, {j: transform(rows[j],deg,axis,half) for j in child[0]})
        count += c
        depth = max(depth,h+1)
    return count,depth


tree = parse()
assert next(tokens,None) is None
assert tree[0] <= set(range(len(tests)))
print("leaves, maximum depth", check(tree,{j: expand(tests[j],deg,True) for j in tree[0]}))
