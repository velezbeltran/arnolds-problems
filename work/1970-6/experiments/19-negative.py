"""Exact rational certificate for attempts/19-negative.md. Standard Python 3."""
from fractions import Fraction as F
from math import isqrt

N = 10**5
k0_lo = F(157079, N)
k0_hi = F(157080, N)


def bounds(x, y, depth=3):
    """Enclose K and E for the entire interval [x,y]."""
    if not depth:
        return k0_lo, k0_hi/x, k0_lo/2, F(1)

    def floor_scaled_landen(t):
        return isqrt(4*t*N*N // (1+t)**2)

    left = F(floor_scaled_landen(x), N)
    right = min(F(1), F(floor_scaled_landen(y)+1, N))
    low, high, e, f = bounds(left, right, depth-1)
    low = 2*low/(1+y)
    high = 2*high/(1+x)
    return (low, high, low*x/(1+x) + e*(1-y)/(1+y)**2,
            high*y/(1+y) + f*(1-x)/(1+x)**2)


def lower(x, y):
    low, high, e, f = bounds(x, y)
    b = (33+6*x)/100
    d = (33+6*y)/100
    pos = (b+F(6,100)*x)/f
    neg = d/low + 2*(d/low)**2 + k0_hi/(k0_hi+low)
    return ((k0_lo/high)**2/2 + (1-y*y)*pos - (1-x*x)*neg
            + b*x*x*max(0,low-2*f)/f**2 - (d/e)**2*y*(1+y))


if __name__ == '__main__':
    value, index = min((lower(F(i,500), F(i+1,500)), i) for i in range(5,500))
    if value <= F(1,1000):
        raise ArithmeticError((index, value))
    print('495 intervals passed. Least lower bound exceeds 1/1000 at index', index)
