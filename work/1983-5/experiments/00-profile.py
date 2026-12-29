"""Rational sign check for 12 maxima of H in proofs/00-profile.md."""
from fractions import Fraction as F


def sign(value):
    return (value > 0) - (value < 0)


def signs(x):
    x = F(x)
    d, dd = 1 + x*x, 2*x
    a = x*x + F("1.866318")*x + F("1.742461")
    da = 2*x + F("1.866318")
    p = -2*x*x - F("1.866298")*x - F("1.878186")
    dp = -4*x - F("1.866298")
    j = ((-F("8.000035")*x - F("16.796787"))*x - F("17.663438"))*x - F("6.744283")
    v = 3*da*d + dd*a
    norm = d*j*j - a*v*v
    axis = (j + 3*(da*p + a*dp))*d*d - 3*p*p*dp*d + p**3*dd
    if not all(isinstance(z, F) for z in (j, v, norm, axis)):
        raise TypeError("non-rational calculation")
    if not norm or not j or not v:
        raise ValueError("comparison requires nonzero entries at sample")
    plus = sign(j) if sign(j) == sign(v) else sign(norm)*sign(j)
    return plus, sign(axis)


if __name__ == "__main__":
    samples = [(-15, -10, -3, "-2.4", 0, "1.15", 2, 30),
               (-100, -50, "-1.5", -1, "2.4", 3, 6, 60)]
    for i, row in enumerate(samples):
        found = [signs(x)[i] for x in row]
        if found != [1, -1]*4:
            raise ArithmeticError((row, found))
        print(("upper" if i == 0 else "axis"), found)
