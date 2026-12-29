"""Exact polynomial test in 10-window.md."""
if not __debug__:
    raise RuntimeError("Assertions required")
from fractions import Fraction as F
from math import comb

def coeff(f, n):
    row = [f(F(i)) for i in range(n + 1)]
    out = [0] * (n + 1)
    basis = [F(1)]
    for j in range(n + 1):
        for k, b in enumerate(basis):
            out[k] += b * row[0]
        row = [y - x for x, y in zip(row, row[1:])]
        basis = [(x - j * y) / (j + 1) for x, y in zip([0] + basis, basis + [0])]
    return out

def bern(f, n, a0=0, a1=1):
    z = coeff(lambda s: f(a0 + (a1 - a0) * s), n)
    return [sum((z[k] * F(comb(i, k), comb(n, k)) for k in range(i + 1))) for i in range(n + 1)]

def f(t,u):
    e=t/2
    d=1-e
    rho=e*d
    p=e+d*u
    x=e+(1-t)*p
    return x*((u*p*(1+x)-(x-2*rho)*p*(1-u)+e*(1-u)*(1+x))*(2*(x-rho)-x**3)-2*x*x*(x+rho)*(1-u)*p*(1+x))+16*rho**2/25*(1-u)*p*(1+x)*(2*(x-rho)-x**3)
rows=[bern(lambda t: bern(lambda u: f(t,u), 7)[j],13) for j in range(8)]
assert min(map(min,rows)) == 0 and max(map(max,rows)) == 2
assert sum(x>0 for row in rows for x in row)==104
print("104 positive coefficients and 8 zeros.")
