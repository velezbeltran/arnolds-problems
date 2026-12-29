"""Endpoint test for 10-compact-transfer. Integer arithmetic only.
Sparse polynomial operations adapted from 06-folds.py.
"""
from math import comb, prod
from collections import defaultdict


class P(dict):
    def __add__(self, other):
        p = P(self)
        for i, k in scalar(other).items():
            p[i] = p.get(i, 0) + k
        return p

    def __mul__(self, other):
        if isinstance(other, int):
            return P({i: k * other for i, k in self.items()})
        c = defaultdict(int)
        for i, k in self.items():
            for j, ell in other.items():
                c[tuple(x+y for x, y in zip(i, j))] += k * ell
        return P(c)

    __radd__ = __add__
    __rmul__ = __mul__

    def __neg__(self):
        return self * (-1)

    def __sub__(self, other):
        return self + (-other)

    def __rsub__(self, other):
        return -self + other


def scalar(b):
    return b if isinstance(b, P) else P({(0,)*7: b})


def derivative(p):
    return P({(i[0]-1,)+i[1:]: i[0]*k for i, k in p.items() if i[0]})


z,A,u,q,t,c,H=[P({tuple(int(i==j) for i in range(7)):1}) for j in range(7)]
x=1-A*z
w=x+z
delta=t*q*q
d=(t-1)*q*q*q
h=q+(1-q)*H
R=3*(h*w-x)
Q=x*x*x-delta*x*w*w+d*w*w*w
D=(3*x*x-delta*w*w)*(3*x*x-delta*w*w)-3*x*Q
L=c*z*(1-u*z)
C=3*x*R+2*(3*x*x-delta*w*w)
B=L*R-D
V=C*C+3*B
W=-27*L*Q-9*C*B-2*C*C*C
Z={k:v for k,v in (3*derivative(V)*W-2*V*derivative(W)).items() if v}

# Degree bounds after u=A*Y. Order A,Y,q,t,c,H.
degrees = (6, 2, 9, 4, 2, 3)
N = prod(n+1 for n in degrees)
strides = [prod(n+1 for n in degrees[j+1:]) for j in range(6)]


def transform(a, j, rows):
    step = strides[j]
    n = degrees[j]
    out = [0]*N
    for r,row in enumerate(rows):
        for i,weight in enumerate(row):
            if not weight:
                continue
            for start in range(0,N,step*(n+1)):
                for x in range(start,start+step):
                    out[x+r*step] += weight*a[x+i*step]
    return out


def initial(m):
    a = [0]*N
    for (j,A,u,q,t,c,h), val in Z.items():
        if j != m:
            continue
        index = (A+u,u,q,t,c,h)
        assert all(i<=n for i,n in zip(index,degrees))
        a[sum(i*k for i,k in zip(index,strides))] += val
    for j,n in enumerate(degrees):
        # x=(b(1-y)+d*y)/w, or x=40/(1-y) in position 4
        b,d,w = {3:(3,12,4),4:(40,40,1)}.get(j,(0,1,1))
        rows = [[sum(comb(i,r)*b**(i-r)*d**r*w**(n-i)
                     *(int(k==r) if j==4 else comb(n-i,k-r))
                     for r in range(min(i,k)+1))
                 for i in range(n+1)] for k in range(n+1)]
        a = transform(a,j,rows)
    return a


def split(a, j, right):
    n = degrees[j]
    rows = [[(comb(i,k)<<k if i>=k else 0) if right
             else (comb(n-i,k-i)<<(n-k) if i<=k else 0)
             for i in range(n+1)] for k in range(n+1)]
    return transform(a,j,rows)


# Preorder. Digits indicate the next coordinate to halve, dots are leaves.
tree = iter('514.42..02....145.02.10.3.42....125241.5.40.2....41.30.425....0.45.....423.510.3.4..0.4....32..15......')


def verify(values):
    token = next(tree)
    if token=='.':
        if any(min(values[i])>=0 for i in (0,1,4,6)):
            return 1
        if all(all(x>=y for x,y in zip(values[4],values[i])) for i in (3,5)):
            return 1
        raise AssertionError('unresolved leaf')
    return sum(verify({i:split(a,int(token),side) for i,a in values.items()})
               for side in (0,1))


if __name__ == '__main__':
    count = verify({i:initial(i) for i in (0,1,3,4,5,6)})
    assert next(tree,None) is None
    print(count,'leaves')
