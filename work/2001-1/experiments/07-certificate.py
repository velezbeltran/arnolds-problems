"""Finite exact checks for attempts/07-patchwork.md. Python 3.11+, no packages."""
from fractions import Fraction as F
from itertools import combinations, product

# Coordinates here have been translated by (-1,-1).
support = [(i,j) for i in range(4) for j in range(4-i)]
def h(i,j):
    return 3*i*i+3*i*j+j*j

def b(a,p):
    i,j = a[0]+1,a[1]+1
    k,l = p[0]+1,p[1]+1
    return i*(i-1)*l*(l-1)+j*(j-1)*k*(k-1)-2*i*j*k*l

def charts():
    for i in range(3):
        yield 'A',(i,0),(i+1,0),(i,1)
        for j in range(2-i):
            yield 'B',(i,j+1),(i+1,j),(i,j+2)
            yield 'C',(i+1,j),(i,j+2),(i+1,j+1)

def vec(a,p):
    return p[0]-a[0],p[1]-a[1]

def det(a,p):
    return a[0]*p[1]-a[1]*p[0]

def coords(a,p,q,r):
    s,t,w = vec(a,p),vec(a,q),vec(a,r)
    D = det(s,t)
    assert abs(D)==1
    return det(w,t)//D,det(s,w)//D

def plane(a,p,q):
    (u,v),(x,y) = coords(a,p,q,(a[0]+1,a[1])),coords(a,p,q,(a[0],a[1]+1))
    P,Q = h(*p)-h(*a),h(*q)-h(*a)
    s,r = u*P+v*Q,x*P+y*Q
    return s,r,h(*a)-s*a[0]-r*a[1]

def square(x):
    return x*x

def measure(a,p,q):
    x,y,z = -b(a,a),-b(p,p),-b(q,q)
    u,v,w = b(a,p),b(p,q),b(q,a)
    d = y*z-v*v
    D = -x*d+u*u*z+w*w*y+2*u*v*w
    assert d>0 and D>0
    center = F(u*z+w*v,d),F(w*y+u*v,d)
    R = F(D,d)
    assert F(1,2)<R<6
    widths = F(z,d),F(y,d)  # diagonal of P inverse
    strict = []
    for c,k in zip(center,widths):
        assert abs(c)<1 and R*k<square(F(3,5))
        assert (R+F(1,4))*k < square(2-abs(c))
        if c*c==R*k:
            strict.append(False)
        else:
            assert abs(c)>F(1,16)
            assert (R+F(1,4))*k < square(abs(c)-F(1,16))
            strict.append(True)
    # The vertex corresponding to neither coordinate can never stand alone.
    if not any(strict):
        assert x - 2*(abs(u)+abs(w))*F(1,16)>F(1,4)
    return d,D,center,R,tuple(strict)

def residual(a,p,q,strict,eps):
    s,r,m = plane(a,p,q)
    err = F(0)
    for w in support:
        if w in (a,p,q):
            continue
        height = h(*w)-s*w[0]-r*w[1]-m
        assert height>=1
        powers = coords(a,p,q,w)
        factor = eps**height
        for n,flag in zip(powers,strict):
            assert n>=0 or flag
            factor *= (2**n if n>=0 else 16**(-n))
        # Upper bound on the monomial and both partial derivatives.
        err += factor * max(1, *(16*abs(n) for n in powers))
    return err

def check():
    eps = F(1,2**36)
    cells = [frozenset((a,p,q)) for _,a,p,q in charts()]
    assert len(set(cells))==9
    edge = lambda a,p: any({a,p}<=T for T in cells)
    assert all(abs(b(a,p))<=128 for a,p in product(support,repeat=2))
    for a,p in combinations(support,2):
        if not edge(a,p):
            assert any(x[0]+y[0]==a[0]+p[0] and x[1]+y[1]==a[1]+p[1]
                       and h(*x)+h(*y)<h(*a)+h(*p)
                       for x,y in product(support,repeat=2))
    for L in range(1,5):
        for group in combinations(support,L):
            if all(edge(a,p) for a,p in combinations(group,2)):
                assert any(set(group)<=T for T in cells)
    assert F(100*128,2**18)<F(1,16)
    worst = F(0)
    for kind,a,p,q in charts():
        d,D,c,R,strict = measure(a,p,q)
        assert (not strict[0]) == (kind in 'AB' and a[0]==0)
        assert (not strict[1]) == (kind=='A')
        if not all(strict):
            for v,flag in zip((p,q),strict):
                if flag or not any(strict):
                    assert sum({a,v}<=T for T in cells)==1
        e = residual(a,p,q,strict,eps)
        worst = max(worst,e)
        assert e < F(1,2**16)
        print(kind, a, 'plane', plane(a,p,q), 'd,D',d,D,
              'center',*map(str,c),'R',str(R),'strict',strict)
    print('worst monomial C1 sum below 2^-16:',worst<F(1,2**16))
    print('largest binary exponent after scaling',
          max(36*(9*i+3*j-h(i,j)) for i,j in support))

if __name__=='__main__':
    check()
