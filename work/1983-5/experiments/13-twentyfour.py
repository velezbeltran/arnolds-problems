"""Exact rational checks for 13-twentyfour.md. Python 3.9+, no packages."""
from fractions import Fraction as Q
from math import isqrt

class Box:
    def __init__(self,l,r=None):
        self.l,self.r=Q(l),Q(l if r is None else r)
        assert self.l<=self.r
    def __add__(self,v):
        v=box(v)
        return Box(self.l+v.l,self.r+v.r)
    __radd__=__add__
    def __neg__(self):
        return Box(-self.r,-self.l)
    def __sub__(self,v):
        return self+-box(v)
    def __rsub__(self,v):
        return -self+v
    def __mul__(self,v):
        v=box(v)
        vals=[i*j for i in (self.l,self.r) for j in (v.l,v.r)]
        return Box(min(vals),max(vals))
    __rmul__=__mul__
    def sign(self):
        assert self.l>0 or self.r<0
        return 1 if self.l>0 else -1
    def sqrt(self):
        assert self.l>0
        d=10**35
        return Box(Q(isqrt(int(self.l*d*d)),d),Q(isqrt(int(self.r*d*d))+1,d))

def box(v):
    return v if isinstance(v,Box) else Box(v)

a,b,c,p,q,u=map(Q,("10.88",".0091","19.636","42.368",".0698","-.2503"))
def data(t,s):
    A=a+b*t
    B=c+3*t-t*t*t
    D=1+u*t
    v=3-3*t*t
    I=b*D-4*u*A
    G=D*v-5*u*B
    z=(I+s*(I*I+4*u*G).sqrt())*Q(1,2*u)
    H=(z-p*D)*(z+q*D)
    C=z*z*Q(1,3)+A*z+B
    R=H*(z*z+4*A*z+5*B)-Q(5,4)*((q-p)*z*D-2*p*q*D*D)*C
    nz=I-2*u*z
    nt=-3*u*b*z-6*t*D-4*u*v
    # At each root the sign of the t derivative of R along N=0
    # is the sign of R at the right endpoint.
    return R,H,C,z,D,nz,nt

centers=[-51900985821,-36535121503,-7332780410,5337852987,28512425148,
         35362320399,-27863929995,50235769251,142098280863,157991466934]
assert min(y-x for x,y in zip(sorted(centers),sorted(centers)[1:]))>4
peaks=[]
for i,r in enumerate(centers):
    l,h=Q(r-2,10**10),Q(r+2,10**10)
    s=-1 if i<6 else 1
    sr=data(Box(h),s)[0].sign()
    assert data(Box(l),s)[0].sign()==-sr
    _,H,C,z,D,nz,nt=data(Box(l,h),s)
    for U in (H,C,z,D,nz):
        U.sign()
    if H.sign()>0 and sr*(z*D*nz).sign()>0 and (C*(D*nt+u*z*nz)).sign()<0:
        peaks.append(i+1)
assert peaks==[3,8,10]
def j(t):
    return (1+u*t)*(3-3*t*t)-5*u*(c+3*t-t*t*t)
for l,h in [(-5,-4),(-4,-3),(2,3)]:
    assert j(l)*j(h)<0
    for t in (l,h):
        assert 1+u*t>0 and c+3*t-t*t*t>0
print("Ten simple roots bracketed. Weighted peaks",peaks)
