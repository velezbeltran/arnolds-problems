"""Rigorous enclosure for the positive temporal orders in attempts/16-diagonal.md.

Run with Python 3.10 or newer, no third-party libraries. All endpoints are
integers in units of 1/S. Failed boxes are bisected, with a fixed depth cap.
"""
from functools import lru_cache
from math import isqrt

S = 10**36


class I:
    __slots__ = ("a", "b")

    def __init__(self, a, b=None):
        self.a, self.b = (a*S, a*S) if b is None else (a, b)
        assert self.a <= self.b

    def __add__(self, v):
        if isinstance(v, int):
            v = I(v)
        return I(self.a + v.a, self.b + v.b)

    __radd__ = __add__

    def __neg__(self):
        return I(-self.b, -self.a)

    def __sub__(self, v):
        return self + (-v)

    def __rsub__(self, v):
        return (-self) + v

    def __mul__(self, v):
        if isinstance(v, int):
            return I(self.a*v, self.b*v) if v >= 0 else -self*(-v)
        ends = (self.a*v.a, self.a*v.b, self.b*v.a, self.b*v.b)
        return I(min(ends)//S, -((-max(ends))//S))

    __rmul__ = __mul__

    def __rtruediv__(self, v):
        assert self.a > 0
        return v * I(S*S//self.b, -((-S*S)//self.a))

    def __truediv__(self, v):
        if isinstance(v, int):
            assert v > 0
            return I(self.a//v, -((-self.b)//v))
        return v.__rtruediv__(self)

    def sq(self):
        if self.a <= 0 <= self.b:
            return I(0, (self*self).b)
        return self*self

    def root(self):
        assert self.a >= 0
        return I(isqrt(self.a*S), isqrt(self.b*S)+1)


pi_lo = 3141592653589793238462643383279502884
k0 = I(pi_lo, pi_lo+1)/2


@lru_cache(None)
def point(a_int):
    """K, E and (K-K0)/(1-a) at one endpoint by differentiated AGM."""
    a = I(a_int, a_int)
    if a_int == S:
        return k0, k0/2, k0/2
    x, y, p, q = I(1), a, I(0), I(1)
    for _ in range(10):
        p, q = (x*p+y*q)/(x+y), (p+q)/2
        x, y = (x+y)/2, (x*y).root()
    k = k0/I(y.a, x.b)
    return k, k*I(p.a, q.b), (k-k0)/(1-a)


# n, numerator of alpha in thousandths, constant in thousandths.
trials = [(2, 875, -135), (3, 1050, 80), (4, 900, 230),
          (5, 700, 340), (6, 800, 375), (7, 700, 400),
          (8, 600, 440), (9, 600, 500)]


extra = [(2, 890, -135), (3, 950, 110), (4, 830, 250),
         (5, 690, 340), (6, 830, 355), (7, 970, 365),
         (8, 1150, 370), (9, 600, 500)]


def verify(lo, hi, extended):
    a = I(lo, hi)
    e = 1-a
    kl, el, ul = point(lo)
    kh, eh, uh = point(hi)
    k, E, u = I(kh.a, kl.b), I(eh.a, el.b), I(uh.a, ul.b)
    # j is dE/da. Bound its magnitude by 1 via the integral formula.
    j = a*(2*E-k)/(1-a.sq()) if hi < S else I(-S, 0)
    adot = -a/E
    Edot = j*adot
    masslog = 1/k-1/E+a*j/E.sq()
    p0 = 32/(25*k.sq())
    p1 = 2/k.sq()-a/(2*E.sq())
    d0 = -2*p0/k
    d1 = -4/(k*k.sq())-adot/(2*E.sq())+a*Edot/(E*E.sq())
    eT = k0.sq()/(2*(1+a)*k.sq())
    for p, dp, other in ((p0, d0, p1), (p1, d1, p0)):
        if p.b < other.a:
            continue
        P = a/E.sq()+e*p
        if P.a <= 0:
            return False
        dP = adot/E.sq()-2*a*Edot/(E*E.sq())-adot*p+e*dp
        B = (-adot+e*masslog-e*dP/P)/P
        for n, num, const in (extra if extended else trials):
            limit = n*k0*20/19 if extended else n*k0
            if n < 9 and k.a >= limit.b:
                continue
            alpha = I(num)/1000
            l = alpha/u+e*const/1000
            gap = B+2*l/P-k
            Q = n*n*eT-e-(l.sq()-alpha/u.sq())/P-B*l
            margin = Q if n == 9 else Q*(limit-k)+gap*e
            if gap.a <= 0 or margin.a <= 0:
                return False
    return True


def count(lo, hi, depth, extended):
    if verify(lo, hi, extended):
        return 1
    if depth == 0:
        raise ValueError((lo, hi))
    mid = (lo+hi)//2
    return count(lo, mid, depth-1, extended)+count(mid, hi, depth-1, extended)


if __name__ == "__main__":
    assert point(S//2**22)[0].a >= 15*S
    for extended in (False, True):
        boxes = sum(count(S//2**j, S//2**(j-1), 28, extended)
                    for j in range(1, 23))
        print("Extended" if extended else "Initial", "table passed in", boxes, "boxes")
