"""Rational check of the moment cubic in 09-elliptic.md on Robinson projections."""
from fractions import Fraction as F
from itertools import product
from math import prod


def rob(x, y, z):
    q = x*x, y*y, z*z
    return sum(i**3 for i in q) + 3*prod(q) - sum(i*j*j for a,i in enumerate(q)
                                                    for b,j in enumerate(q) if a != b)


def coefficients(vals):
    """Ordinary coefficients interpolating vals at consecutive integers."""
    out = [0] * len(vals)
    poly = [1]
    for k in range(len(vals)):
        for j, c in enumerate(poly):
            out[j] += c * vals[0]
        vals = [b-a for a,b in zip(vals,vals[1:])]
        poly = [F(a-k*b,k+1) for a,b in zip([0]+poly,poly+[0])]
    return out


def check(r):
    sites = [v for v in product((-1,0,1),repeat=3) if v > (0,0,0) and not rob(*v)]
    assert len(sites) == 10
    roots = [F(y-x,z-r*x-4*(y-x)) for x,y,z in sites if (x,y,z)!=(1,1,r)]
    def values(t):
        e,d,b,c,a = coefficients([rob(x,x+t,r*x+1+4*t) for x in range(5)])
        I = b*b-3*c*d+12*a*e
        J = 72*a*b*e+9*c*b*d-27*a*d*d-27*e*c*c-2*b**3
        return I,J
    ii = coefficients([values(t)[0] for t in range(9)])
    def res(t,j):
        n = roots.count(t)
        I,J = values(t)
        assert n in (1,2) and J < 0 and J**2 == 4*I**3
        s = -J/(2*I)
        q = prod(t-u for u in roots if u != t)
        if n == 1:
            return t**j*s/q
        ds = sum(i*v*t**(i-1) for i,v in enumerate(ii) if i)/(2*s)
        p = j*t**(j-1) if j else 0
        return (p*s+t**j*(ds-s*sum(1/(t-u) for u in roots if u!=t)))/q
    a,b,c,d = [sum(res(t,j) for t in set(roots)) for j in range(4)]
    u,v,w = b*d-c*c,b*c-a*d,a*c-b*b
    assert v*v < 4*u*w
    print("center", (1,1,r), "multiplicities", sorted(roots.count(t) for t in set(roots)),
          "quadratic denominator", (1,v/u,w/u))


if __name__ == "__main__":
    for r in (0,1):
        check(r)
