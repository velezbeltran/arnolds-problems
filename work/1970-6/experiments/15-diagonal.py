"""Independent rational check for 16-diagonal and 19-negative. Python 3.10+."""
from fractions import Fraction as F
from functools import lru_cache
from math import isqrt, factorial

def atan_bounds(d):
    s = sum(F((-1)**i, (2*i+1)*d**(2*i+1)) for i in range(28))
    return s, s + F(1, 57*d**57)

a,b = atan_bounds(5)
c,d = atan_bounds(239)
lo_pi, hi_pi = 16*a-4*d, 16*b-4*c
N = 3141592653589793238462643383279502884
assert F(N,10**36) < lo_pi < hi_pi < F(N+1,10**36)
assert sum(F(13**i, factorial(i)) for i in range(25)) > 100*15**3
S = 10**25

def floor(x):
    return F((x*S)//1, S)

class Box:
    def __init__(self, a, b=None):
        self.lo = floor(F(a))
        self.hi = -floor(-F(a if b is None else b))
        assert self.lo <= self.hi

    def __add__(self, other):
        z = box(other)
        return Box(self.lo+z.lo, self.hi+z.hi)

    __radd__ = __add__

    def __neg__(self):
        return Box(-self.hi,-self.lo)

    def __sub__(self, other):
        return self + (-other)

    def __rsub__(self, other):
        return other + (-self)

    def __mul__(self, other):
        z = box(other)
        products = [x*y for x in (self.lo,self.hi) for y in (z.lo,z.hi)]
        return Box(min(products),max(products))

    __rmul__ = __mul__

    def __rtruediv__(self, other):
        assert self.lo > 0
        return Box(1/self.hi,1/self.lo)*other

    def __truediv__(self, other):
        return self * (1/box(other))

def box(x):
    return x if isinstance(x,Box) else Box(x)

K0 = Box(lo_pi/2,hi_pi/2)

@lru_cache(None)
def period(x):
    if x == 1:
        return K0, K0/2, K0/2
    # Enclose x at successive transformed arguments via monotonicity.
    stack = [Box(x)]
    for _ in range(11):
        z = stack[-1]
        def step(v):
            return F(isqrt((4*v*S*S)//((1+v)**2)), S)
        stack.append(Box(step(z.lo),min(F(1),step(z.hi)+F(1,S))))
    y = stack.pop()
    K = Box(K0.lo,K0.hi/y.lo)
    E = K/2  # [K0.lo/2,K0.hi/(2*y.lo)] by the integral, no equality claimed.
    for z in reversed(stack):
        K = 2*K/(1+z)
        E = (K*z + E*(1-z)/(1+z))/(1+z)
    return K,E,(K-K0)/(1-x)

def check(x,y):
    K,E,U = [Box(r.lo,l.hi) for l,r in zip(period(x),period(y))]
    a = Box(x,y)
    A = 1-a*a
    b = F(33,100)+F(6,100)*a
    # Negative orders across the same cells, including a < 0.01.
    gap = K0*K0/(2*K*K) + A*((b+F(6,100)*a)/E-b/K-2*b*b/(K*K)-K0/(K0+K))
    gap += b*a*(a*(K-2*E)-b*(1+a))/(E*E)
    if gap.lo <= 0:
        return False
    # Positive orders. Derivatives now with respect to 'a' before conversion to K.
    e = 1-a
    J = Box(-1,0) if y == 1 else a*(2*E-K)/A
    Ka = -E/a
    logma = Ka/K+1/a-J/E
    branch = [(32/(25*K*K),-64*Ka/(25*K*K*K)),
              (2/(K*K)-a/(2*E*E),-4*Ka/(K*K*K)+a*J/(E*E*E)-1/(2*E*E))]
    for i,(p,pa) in enumerate(branch):
        if p.hi < branch[1-i][0].lo:
            continue
        P = a/(E*E)+e*p
        if P.lo <= 0:
            return False
        Pa = (1-2*a*J/E)/(E*E)-p+e*pa
        B = (1-e*logma+e*Pa/P)*a/(E*P)
        for n,(alpha0,c0) in enumerate(((875,-135),(1050,80),(900,230),
              (700,340),(800,375),(700,400),(600,440),(600,500)),2):
            if n<9 and K.lo >= n*K0.hi:
                continue
            alpha,c = F(alpha0,1000),F(c0,1000)
            L = alpha/U+c*e
            G = B-K+2*L/P
            eQ = n*n*K0*K0/(2*K*K*(1+a))-e+(alpha/(U*U)-L*L)/P-B*L
            test = eQ if n==9 else eQ*(n*K0-K)+e*G
            if min(G.lo,test.lo) <= 0:
                return False
    return True

def split(x,y,depth=0):
    if check(x,y):
        return 1
    if depth>=32:
        raise ValueError((x,y))
    mid = (x+y)/2
    return split(x,mid,depth+1)+split(mid,y,depth+1)

if __name__=='__main__':
    if not __debug__:
        raise RuntimeError("Run without -O")
    lo = F(1,2**22)
    assert period(lo)[0].lo >= 15
    print("Simultaneous passing leaves:",split(lo,F(1)))
