"""Exact sign and Hessian checks for the punctured profile in 12-quartic.md."""
from fractions import Fraction as F


class Box:
    """Rational interval, allowing degenerate point intervals."""

    def __init__(self, lo, hi=None):
        self.lo, self.hi = F(lo), F(lo if hi is None else hi)

    def __add__(self, other):
        obj = box(other)
        return Box(self.lo + obj.lo, self.hi + obj.hi)

    __radd__ = __add__

    def __neg__(self):
        return Box(-self.hi, -self.lo)

    def __sub__(self, other):
        return self + -other

    def __rsub__(self, other):
        return other + -self

    def __mul__(self, other):
        obj = box(other)
        vals = [x*y for x in (self.lo, self.hi) for y in (obj.lo, obj.hi)]
        return Box(min(vals), max(vals))

    __rmul__ = __mul__

    def __truediv__(self, other):
        obj = box(other)
        sign(obj)
        return self * Box(1/obj.hi, 1/obj.lo)

    def __rtruediv__(self, other):
        return box(other) / self


def box(x):
    return x if isinstance(x, Box) else Box(x)


def sign(x):
    obj = box(x)
    if obj.lo > 0:
        return 1
    if obj.hi < 0:
        return -1
    raise ArithmeticError("interval containing zero")


b0, b1, b2, j0, j1, j2, j3, m = map(F, """
-1.15701777 12.72281709 .72545318
.98143491 3.82904022 50.09156002 6.95792468
.05905281""".split())


def system(x, axis):
    b, db = b0 + x*(b1 + x*b2), b1 + 2*b2*x
    j, dj = j0 + x*(j1 + x*(j2 + j3*x)), j1 + x*(2*j2 + 3*j3*x)
    if axis:
        g = j - db*x*x - 2*x*b - 2*m*x*x*x - (1+x)*(1+x)*(1+4*x)
        hxx = dj - 2*b - 4*x*db - 2*b2*x*x - 6*m*x*x - (1+x)*(6+12*x)
        hyy = 2*((1+x)*(1+x)*(1+x)/x - b - m*x*x)
        return g, hyy, hxx*hyy
    q = x*(1+x)
    a, c = 3*q*(1+2*x), db*q
    u = (m*a*a + j*c)/(j*j - a*c - b*a*a/q)
    d = q/u
    g = a*u*u - j*u + c
    hdd = -m - 2*u*u*u
    hxd = -db + 3*(1+2*x)*u*u
    hxx = dj - 2*b2*d - 6*u*((1+2*x)*(1+2*x)+q)
    if sign(d-x*x) < 0:
        raise ArithmeticError("no real lift")
    return g, hdd, hxx*hdd - hxd*hxd


def verify(axis, centers):
    last = None
    found = []
    for x in map(F, centers.split()):
        radius = F(1, 1000 if axis or abs(x) > 1 else 50000)
        a, b = x - radius, x + radius
        if last is not None and last >= a:
            raise ValueError("overlap")
        last = b
        left = sign(system(a, axis)[0])
        if left == sign(system(b, axis)[0]):
            raise ArithmeticError(("no bracket", x))
        for _ in range(48):
            mid = (a+b)/2
            if sign(system(mid, axis)[0]) == left:
                a = mid
            else:
                b = mid
        _, diagonal, det = system(Box(a, b), axis)
        found.append("saddle" if sign(det) < 0 else
                     "maximum" if sign(diagonal) < 0 else "minimum")
    return found


if __name__ == "__main__":
    print("axis", verify(True, "-.108 .059 47.2005"))
    print("pairs", verify(False, """
    -123.18304 -14.16357 -9.63983 -.16672 -.05305
    .09706 .23008 .37202 48.67243"""))
