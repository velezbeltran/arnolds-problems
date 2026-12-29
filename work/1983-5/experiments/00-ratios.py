"""Rational checks of two poles and strict log-convexity, 1983-5, 00-ratios.md."""
from fractions import Fraction as F

if not __debug__:
    raise RuntimeError("Run without -O")

# First 33 coefficients, with no rounding.
d = [F(0), F(1, 2)]
t = [F(1), F(1, 2)]
for n in range(2, 34):
    c = sum((2**i - 1)*d[i]*d[n-i] for i in range(1, n))
    d.append((c + d[n-2]/8)/(2**n-2))
    t.append(sum(d[i]*t[n-i] for i in range(1, n+1)) + F(n == 2, 8))
assert t[2:6] == [F(1, 2), F(35, 96), F(65, 224), F(37727, 161280)]
assert all(t[n]*t[n+2] > t[n+1]**2 for n in range(2, 32))
assert F(3, 100)*F(3, 2)**32 > 4000

# Integer enclosures for 2^n d_n in units 1/B.
B = 2**200
N = 160
lo, hi = [0, B], [0, B]


def ceil(a, b):
    return -(-a//b)


def numerator(row, k):
    return sum((2**j-1)*row[j]*row[k-j] for j in range(1, k)) + B*row[k-2]//2


for n in range(2, N+1):
    divisor = B*(2**n-2)
    lo.append(numerator(lo, n)//divisor)
    hi.append(ceil(numerator(hi, n), divisor))
    assert 0 <= lo[n] <= hi[n] <= B

# p(x) approximates D(3x/2) at |x| <= 1.
p = [lo[j]*3**j//4**j for j in range(N+1)]
err = sum(ceil(hi[j]*3**j, 4**j)-p[j] for j in range(N+1))
q = F(3, 4)
assert N*F(err, B) + q**(N+1)*(4*N+16) < F(1, 10**14)


def mul(a, b):
    out = [0]*(len(a)+len(b)-1)
    for i, x in enumerate(a):
        if x:
            for j, y in enumerate(b):
                out[i+j] += x*y
    return out


def sub(a, b):
    out = a[:] + [0]*max(0, len(b)-len(a))
    for i, y in enumerate(b):
        out[i] -= y
    return out


def norm(a):
    return sum(map(abs, a))


def root_squaring(a):
    """Return coefficients of b such that b(x^2) = a(x) a(-x)."""
    z = mul(a, [(-1)**i*c for i, c in enumerate(a)])
    assert not any(z[1::2])
    return z[::2]


# z=6x. S=1-p and P=p(2+z^2/128-p) in units 1/B^2.
S = mul([B], sub([B], p))
P = mul(p, sub([2*B, 0, 36*B//128], p))
# g = (S-P)^2-(1+z^2/32)PS in units 1/(32 B^4).
G = sub(mul([32], mul(sub(S, P), sub(S, P))), mul([32, 0, 36], mul(P, S)))
scale = 32*B**4
G1 = root_squaring(G)
G2 = root_squaring(G1)
margin = 2*abs(G2[2])-norm(G2)
assert norm(G) < 20*scale and norm(G1) < 136*scale**2
assert margin > 1500*scale**4
assert F(1500, 20*136) > F(55, 100)
print("finite determinants n = 2,...,31 and disk count pass")


# Rational intervals on the real axis.
class I:
    def __init__(self, a, b=None):
        self.a, self.b = F(a), F(a if b is None else b)
        assert self.a <= self.b

    def __add__(self, y):
        y = interval(y)
        return I(self.a+y.a, self.b+y.b)

    __radd__ = __add__

    def __neg__(self):
        return I(-self.b, -self.a)

    def __sub__(self, y):
        return self + (-y)

    def __rsub__(self, y):
        return y + (-self)

    def __mul__(self, y):
        y = interval(y)
        w = [u*v for u in (self.a, self.b) for v in (y.a, y.b)]
        return I(min(w), max(w))

    __rmul__ = __mul__

    def reciprocal(self):
        assert self.a*self.b > 0
        return I(1/self.b, 1/self.a)

    def inside(self, a, b):
        assert F(a) < self.a and self.b < F(b)


def interval(x):
    return x if isinstance(x, I) else I(x)


def values(z):
    # U and its z-derivative, estimated from positive coefficients at z/8.
    x = z * F(1, 8)
    x.inside(0, F(1, 2))
    u, v = I(0), I(0)
    for i in range(N, -1, -1):
        v = u + x*v
        u = I(F(lo[i], B), F(hi[i], B)) + x*u
    u += I(0, F(1, 2**N))
    du = (v + I(0, F(2*N+4, 2**N))) * F(1, 8)
    s, ds = 1-u, -du
    h = 2 + z*z*F(1, 128) - u
    a, da = u*h, du*h + u*(z*F(1, 64)-du)
    b = 1 + z*z*F(1, 32)
    g = (s-a)*(s-a) - b*a*s
    dg = 2*(s-a)*(ds-da) - z*F(1, 16)*a*s - b*(da*s+a*ds)
    num = (1 + z*z*F(1, 8))*s*(s-a)
    return g, dg, num


for lower, upper, k0, k1 in [
    (".80692744577110", ".80692744577111", ".68321118050", ".68321118051"),
    (".25499717825011", ".25499717825013", ".18252371176", ".18252371179")
]:
    z = I(lower, upper).reciprocal()
    assert (values(I(z.a))[0]*values(I(z.b))[0]).b < 0
    _, deriv, numerator_at_root = values(z)
    (-numerator_at_root * (z*deriv).reciprocal()).inside(k0, k1)
    print("reciprocal root", lower, upper, "coefficient", k0, k1)
