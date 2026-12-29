"""Exchanged infinity pair, attempts/10-compact-transfer.md.
Adapted from 06-pockets.py with corrected sign and distinct tests."""
from collections import defaultdict
from math import comb


class P(dict):
    def __add__(a, b):
        c = P(a)
        if isinstance(b, int):
            b = {(0,0,0): b}
        for i, n in b.items():
            c[i] = c.get(i,0)+n
            if c[i] == 0:
                del c[i]
        return c

    __radd__ = __add__

    def __neg__(a):
        return a*(-1)

    def __sub__(a, b):
        return a+(-b)

    def __rsub__(a, b):
        return (-a)+b

    def __mul__(a, b):
        if isinstance(b, int):
            return P({i: v*b for i,v in a.items() if b})
        c = defaultdict(int)
        for (i,j,k), v in a.items():
            for (r,l,h), w in b.items():
                c[i+r,j+l,k+h] += v*w
        return P({i: v for i,v in c.items() if v})

    __rmul__ = __mul__


p, s, t = [P({tuple(int(i == j) for i in range(3)): 1}) for j in range(3)]
m = 2*(1-p)
v = (1-p)*(1+3*s)
e = m+2*p*t
delta = m*m+v*v-v*m
d = m*v*(v-m)
Q = 8-2*delta+d
w = 12-delta
D = w*w-6*Q
R = 3*(e-2)
C = 6*R+2*w
C1 = 3*R+6
D1 = 18*w-3*Q
D2 = 216+6*w
V = C*C-3*D
z0 = D*(C*D1-2*D*C1)
z1 = 2*V*Q+C*D*R


def deriv(u):
    """Z' at the endpoint, with L'' set to zero."""
    B1 = -D1-R*u
    B2 = -D2+6*u
    V1 = 2*C*C1+3*B1
    return -V1*u*Q+4*V*u*w+C*(B1*B1-D*B2)+3*D*C1*B1+12*D*D


a0 = deriv(0)
a2 = R*(3*Q+C*R)
a1 = deriv(1)-a0-a2


def bern(a):
    """Ordinary coefficients to unnormalized Bernstein coefficients."""
    for j in range(3):
        deg = max(idx[j] for idx in a)
        b = defaultdict(int)
        for idx, v in a.items():
            for k in range(idx[j], deg+1):
                b[idx[:j]+(k,)+idx[j+1:]] += v*comb(deg-idx[j], k-idx[j])
        a = b
    return a


def chart(A, mode):
    """Two triangles meeting the degenerate corner p=1-s=0."""
    out = defaultdict(int)
    for (i, j, k), value in A.items():
        for r in range(j+1):
            idx = (i+r, r, k) if mode == 0 else (i, i+r, k)
            out[idx] += value*comb(j, r)*(-1)**r
    a = bern({idx: n for idx, n in out.items() if n})
    m = [max(idx[j] for idx in a)+1 for j in range(3)]
    return m, [a[i,j,k] for i in range(m[0]) for j in range(m[1]) for k in range(m[2])]


def cut(A, axis, side):
    m, a = A
    n = m[axis]-1
    step = [m[1]*m[2], m[2], 1][axis]
    out = [0]*len(a)
    # Precompute entries in transform scaled by 2^n.
    rows = [[(i*step, (comb(n-i,j-i) << (n-j)) if not side
              else (comb(i,j) << j))
             for i in (range(j+1) if not side else range(j,n+1))]
            for j in range(n+1)]
    for base in range(0,len(a),step*(n+1)):
        for j, row in enumerate(rows):
            for h in range(base,base+step):
                total = 0
                for v, w in row:
                    total += a[h+v]*w
                out[h+j*step] = total
    return m, out




def check(polys, depth=0):
    if any(min(p[1]) >= 0 for p in polys):
        return 1
    if depth >= 27:
        raise ValueError("unresolved cell")
    axis = (2,0,1)[depth % 3]
    return 1+sum(check([cut(p,axis,b) for p in polys], depth+1)
                 for b in range(2))


def test(u):
    return 128*(z0+z1*u)+(128-u)*z0-64*deriv(u)


if __name__ == '__main__':
    positive = bern(z0)
    if min(positive.values()) < 0 or max(positive.values()) <= 0:
        raise ValueError("failed positive endpoint term")
    tangent = (128*z1+z0)*z0*z1-64*(a0*z1*z1-a1*z0*z1+a2*z0*z0)
    tests = [('slope',[64*(2*z1-a1)-z0]),
             ('end',[test(160),z0+160*z1]),
             ('start',[test(20),z0+20*z1]),
             ('tangent',[tangent,z0+160*z1,-z0-20*z1])]
    for mode in range(2):
        for name, polys in tests:
            print(mode,name,check([chart(p,mode) for p in polys]),flush=True)
