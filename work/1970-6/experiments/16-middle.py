"""Rational bulk bounds for 16-middle.md, 29 December 2026."""
from fractions import Fraction as F
from math import factorial, isqrt


def up(x, n=10**12):
    return F((x*n).__ceil__(), n)


def root(x, k):
    """Upper k-th root, scale 10^-8."""
    n = 10**8
    y = up(x, n**k).numerator * (n**k // up(x, n**k).denominator)
    if k == 2:
        return F(1+isqrt(y), n)
    l, h = 0, 200*n
    assert 0 <= y < h**k
    while h-l > 1:
        m = (l+h)//2
        if m**k > y:
            h = m
        else:
            l = m
    return F(h,n)


def sobolev():
    w = F(0)
    for j in range(2,11):
        for k in range(j):
            a = j*j+k*k-j*k
            if a >= 4:
                w += 6*root(F(1,(a-2)**4),3)
    w += 9*root((F(3,4)-F(2,121))**-4/100,3)
    assert w**3 < 6**4


def bulk():
    r = F(1,20)
    exp_step = up(1/sum(r**j/factorial(j) for j in range(11)), 10**22)
    c0 = F(1288,1000)
    assert c0 >= F(1-4*r**2*F(456,25),1-8*r**2*F(456,25))
    # Beyond p=40 use a common bound 10^-8.
    sums = [F(1,10**8)]*7
    for factor,mult in [(F(114,100),1),(F(67,100),2)]:
        e = up(exp_step**80,10**22)
        for j in range(81,801):
            p = j*r
            y = factor*p
            t = min(F(24,25),y/25)
            a = max(F(1),t*(1+t/2)/(1-t))
            c = (a-t)/(a-(1+a)*t)
            m = mult*F(552,1000)*y*e*r
            e = up(e*exp_step,10**22)
            z = F(365,100)
            b = 4*p/3
            u = F(566,100)+root(2*(z*z+b*b),2)
            sums[0] += m*root((a-1)**4,3)
            for i,f in enumerate([z*z,b*b,z*b,z*u,b*u,u*u],1):
                sums[i] += up(m*max(F(0),c-c0)*f,10**18)
    r0 = F(439,100)
    g = F(186,100)
    for i,f in enumerate([r0,r0,0,F(132,100)*g,F(132,100)*g,g*g],1):
        sums[i] += c0*f
    print("Upper bounds times 10^6, in order loss, PP RR PR P3 R3 33")
    print((6*root(sums[0]**3,4)*10**6).__ceil__(),
          *((v*10**6).__ceil__() for v in sums[1:]))


if __name__ == "__main__":
    sobolev()
    bulk()
