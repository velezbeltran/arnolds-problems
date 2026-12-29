"""Independent quartic checks by Sturm signs at infinity, Python 3.10+.

All input data are given here. See proofs/00-quartic.md for the derivation.
"""
from fractions import Fraction as Q
from math import gcd, lcm

# xy², y³, x², xy, y² follow the sign s in x⁴ + s x² y².
examples = [
    (-1, -2, 2, 1, 2, 2),
    (-1, 0, 2, -2, -2, 1),
    (-1, 2, 3, 0, -1, -2),
    (1, 1, 2, 2, 0, 1),
    (1, 2, 2, 0, 1, 3),
    (1, -1, Q(-1, 25), -5, -2, 0)
]


def multiply(f, g):
    h = [0]*(len(f)+len(g)-1)
    for i, x in enumerate(f):
        for j, y in enumerate(g):
            h[i+j] += x*y
    return h


def interpolate(values):
    # Reconstruct in the binomial basis from 0 through d.
    output = [0]*len(values)
    basis = [1]
    for i in range(len(values)):
        for j, x in enumerate(basis):
            output[j] += values[0]*x
        values = [b-a for a, b in zip(values, values[1:])]
        basis = [Q(x, i+1) for x in multiply(basis, [-i, 1])]
    return primitive(output)


def primitive(f):
    scale = lcm(*(x.denominator for x in f))
    z = [int(x*scale) for x in f]
    while z and not z[-1]:
        z.pop()
    return [x//gcd(*z) for x in z]


def remainder(f, g):
    h = list(f)
    while len(h) >= len(g):
        c = Q(h[-1], g[-1])
        for i, x in enumerate(reversed(g), 1):
            h[-i] -= c*x
        while h and not h[-1]:
            h.pop()
    return primitive(h)


def query(d, q):
    # Sum sign(q) over the distinct real zeros of d.
    derivative = [i*x for i, x in enumerate(d)][1:]
    p, r = d, remainder(multiply(derivative, q), d)
    sequence = [p]
    while r:
        sequence.append(r)
        p, r = r, [-x for x in remainder(p, r)]
    if len(p) != 1:
        raise ArithmeticError("nonconstant gcd")

    def changes(sign):
        signs = [a[-1]*sign**(len(a)-1) > 0 for a in sequence]
        return sum(a != b for a, b in zip(signs, signs[1:]))

    return changes(-1)-changes(1)


def check(s, c, d, e, j, g):
    discriminant, test = [], []
    for x in range(11):
        # Interpolate the cubic in y directly from Hessian values.
        def h(y):
            return ((12*x*x + 2*s*y*y + 2*e)*(2*s*x*x + 2*c*x + 6*d*y + 2*g)
                    - (4*s*x*y + 2*c*y + j)**2)
        u = h(0)
        b = Q(h(1)+h(-1), 2) - u
        a = Q(h(2)-4*b-u-h(1)+h(-1), 6)
        v = Q(h(1)-h(-1), 2)-a
        if a != 12*s*d or a == 0:
            raise ArithmeticError("unexpected cubic coefficient")
        # Translate to a depressed cubic. W/(27a^3) is the constant term.
        p = b*b-3*a*v
        w = 2*b**3 - 9*a*b*v + 27*a*a*u
        discriminant.append(4*p**3-w**2)
        test.append(a*w)
    poly = interpolate(discriminant)
    sign = interpolate(test)
    if len(poly) != 11 or s*poly[-1] <= 0 or len(sign) > 7:
        raise ArithmeticError("degree or leading sign mismatch")
    roots, signed = query(poly, [1]), query(poly, sign)
    if roots != signed or roots % 2:
        raise ArithmeticError("upper-sheet condition failed")
    return roots, signed, (roots//2-int(s > 0), 2+s)


if __name__ == '__main__':
    result = [check(*row) for row in examples]
    for i, val in enumerate(result, 1):
        print(i, *val)
    if [r[-1] for r in result] != [(1, 1), (2, 1), (3, 1), (0, 3), (1, 3), (2, 3)]:
        raise ArithmeticError("unexpected component counts")
