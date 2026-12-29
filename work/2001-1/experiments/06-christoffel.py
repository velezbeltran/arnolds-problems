"""Exact checks for 06-christoffel.md. Builtins and fractions only."""
from fractions import Fraction as F
from math import comb

if not __debug__:
    raise RuntimeError('Assertions required')


# Gaussian rationals, and traces in Q(i)[t]/(t^2-S t+P).
def add(z, w):
    return (z[0]+w[0], z[1]+w[1])


def mul(z, w):
    a, b = z
    c, d = w
    return (a*c-b*d, a*d+b*c)


def sc(u, z):
    return (u*z[0], u*z[1])


def inv(z):
    a, b = z
    return sc(F(1, a*a+b*b), (a, -b))


def trace(S, P, L, R):
    """Return real parts of traces t^j / ((1+t^2)(L+Rt)), j=0..4."""
    def shift(a, b):
        return sc(-1, mul(P, b)), add(a, mul(S, b))
    a, b = shift(*shift(L, R))
    a, b = add(a, L), add(b, R)
    alpha = add(a, mul(S, b))
    scale = inv(add(mul(a, alpha), mul(P, mul(b, b))))
    a, b = mul(scale, alpha), sc(-1, mul(scale, b))
    for _ in range(5):
        yield add(sc(2, a), mul(S, b))[0]
        a, b = shift(a, b)


def example(l,m,X,U,V,left,partner,cut,inner,far):
    M = l*l+m*m
    assert m*m > 4*(1+l)
    a = trace((m, 0), (1-l, 0), (X+U, 0), (V, 0))
    b = trace((-m, 0), (1+l, 0), (X-U, 0), (-V, 0))
    c = trace((0, l), (1, m), (X, V), (0, -U))
    H = [x+y-2*z for x, y, z in zip(a, b, c)]
    h, i, j, k, r = H
    det = h*j*r+2*i*j*k-h*k*k-i*i*r-j**3
    assert h > 0 and h*j-i*i > 0 and det > 0
    if cut == 10:
        assert 36*j < r
    print("Moments", H)

    def coefficients(t):
        u = (1-t*t, 2*t)
        ik = inv((l, m))
        b = sc(-1, mul(u, mul(ik, ik)))
        L = add((X, 0), mul(u, mul((U, -V), ik)))
        return b, L


    def octic(t):
        (br, bi), (x, y) = coefficients(t)
        return M*M*((br*br+bi*bi)*(x*x+y*y) + y*(br*y-bi*x))


    (br, bi), (x, y) = coefficients(left)
    assert x-partner*y == X-U-left*V > 0
    assert -6*y-20*bi*(x-partner*y)*M/(10*(1+left*left)) != 0
    assert octic(left) == ((1+left*left)*(X-U-left*V))**2


    def gap(t):
        E = (j*r-k*k + 2*t*(j*k-i*r) + t*t*(2*i*k+h*r-3*j*j)
             + 2*t**3*(i*j-h*k) + t**4*(h*j-i*i))
        return E**2-det**2*octic(t)


    def interpolate(poly):
        # Interpolate by Newton differences.
        dif = [poly(n) for n in range(9)]
        basis = [F(1)]
        out = [F(0)]*9
        for n in range(9):
            for d, a in enumerate(basis):
                out[d] += dif[0]*a
            dif = [b-a for a, b in zip(dif, dif[1:])]
            basis = [(a-n*b)/(n+1) for a,b in zip([0]+basis,basis+[0])]
        return out


    assert j+cut*i > 0
    cost = cut*cut*j-r
    assert cost > 0


    def outer_gap(t):
        return t**4*(t*t-cut*cut)**2-cost**2*octic(t)


    for sign in (-1, 1):
        coeff = [x for x in interpolate(lambda n: octic(sign*n)) if x]
        assert sum(x*y < 0 for x, y in zip(coeff, coeff[1:])) == 3
        assert [octic(sign*t) < 0 for t in (0, 1, cut, far)] == [True, False]*2
        for poly, shift in [(outer_gap, cut), (gap, inner)]:
            out = interpolate(lambda n: poly(sign*(shift+n)))
            assert all(x > 0 for x in out)
            print("Tail", sign*shift, [float(x) for x in out])

    if cut != 20:
        return
    data = [([F(x, 10) for x in [52, 2588, 86, -1, -2]], (100, -111), 4),
            ([F(x, 10) for x in [119, -2644, 9, 3, -1]], (-103, 97), 6)]
    for coeffs, (p, n), count in data:
        assert 100*sum(x*y for x, y in zip(H, coeffs)) < count*n+(16-count)*p

    def check(x, y, depth):
        def positive(poly):
            pp = interpolate(lambda t: poly(x+(y-x)*t))
            return all(sum(pp[n]*F(comb(d, n), comb(8, n))
                           for n in range(d+1)) > 0 for d in range(9))

        def proves(coeffs, targets):
            def P(t):
                return sum(z*t**n for n, z in enumerate(coeffs))
            b0 = F(targets[y <= 0], 100)

            def sq(t):
                return P(t)**2-b0**2*octic(t)
            if b0 > 0:
                return positive(P) and positive(sq)
            return positive(P) or positive(lambda t: -sq(t))
        if positive(gap) or all(proves(c, b) for c, b, _ in data):
            return 1
        assert depth > 0
        z = (x+y)/2
        return check(x, z, depth-1)+check(z, y, depth-1)
    counts = check(F(-5), F(0), 20), check(F(0), F(5), 20)
    print("Parity leaves", counts)
    assert counts == (12, 13)


example(95, 20, -6, F(-23, 25), F(1, 2), -12, -8, 10, 6, 24)
example(543, 50, F(-376, 25), F(-10517, 5000), F(1, 2), -34, -16, 20, 5, 60)
