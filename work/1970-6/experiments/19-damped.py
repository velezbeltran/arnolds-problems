"""Upper bound on the damped wedge. Arithmetic model in 19-low-gradient.md."""
from functools import lru_cache
import math
import numpy as np

P = 1.5707963267948966
N = 4096


def hyper(x):
    """Return sinh(x)/x and cosh(x), also at zero."""
    t = (x/128)*(x/128)
    s, c = 1., 1.
    for i in range(10, 0, -1):
        s = 1+t*s/(2*i*(2*i+1))
        c = 1+t*c/(2*i*(2*i-1))
    for _ in range(7):
        s, c = s*c, 2*c*c-1
    return s, c


@lru_cache(maxsize=16384)
def end(R):
    # K(sech^2 U) = R
    l, h = 1., 13.
    for _ in range(38):
        u = (l+h)/2
        d = hyper(u)[1]
        x, y = 1., 1/(d*d)
        for _ in range(10):
            x, y = (x+y)/2, math.sqrt(x*y)
        if P/x < R:
            l = u
        else:
            h = u
    return (h+l)/2


def atan(x):
    # 0 <= x <= 0.5
    u = x*x
    y = 1/43
    for j in range(41,0,-2):
        y = 1/j-u*y
    return x*y


def height(r):
    s,c = hyper(r)
    t = s*r
    u = 1/(c+t)
    z = np.where(u<=.5,2*atan(u),P-2*atan(t/(c+1)))
    return c,z


def asin_ratio(x):
    r = 1.
    for i in range(10,0,-1):
        r = 1+r*x*x*((2*i-1)**2/(2*i*(2*i+1)))
    return r


def cos(x):
    r = 1.
    for i in range(10,0,-1):
        r = 1-r*x*x/(2*i*(2*i-1))
    return r


def panel(l,h,k):
    a = end(l)-1e-7
    b = end(h)+1e-7
    x = np.arange(N,dtype=np.float64)*(b/N)
    c,z = height(np.maximum(a-x-b/N,0.))
    d,w = height(b-x)
    u = hyper(a)[1]
    v = hyper(np.maximum(a-x,0.))[1]
    Y = v/(u*u)
    C = (v/u)**2*asin_ratio(Y)
    y = w*np.minimum(1.,C/(d*w))
    S, H = hyper(2*k*w)
    T, _ = hyper(2*k*y)
    weight = np.maximum(0.,cos(2*P*x/h))
    val = 2*(c*z*S+weight*C*T)/(H*(1-Y*Y))
    return float(2*(P/l)*(P/l)*b*np.mean(val))


def upper(Rlo,Rhi,k):
    """Upper bound over [Rlo,Rhi] for a fixed damping k in [0,20]."""
    l,h,k = map(float,(Rlo,Rhi,k))
    assert 3.9268 <= l <= h <= 24.001 and 0 <= k <= 20
    n = 1+int((h-l)/(.003*l))
    step = (h-l)/n
    return 1.000005*max(panel(l+j*step,l+(j+1)*step,k) for j in range(n))


if __name__ == '__main__':
    for R in (3.9269,5.,8.,12.,16.,24.):
        print(R,[upper(R,R,k) for k in (0.,2.,5.,10.,20.)])
