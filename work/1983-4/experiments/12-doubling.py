"""Independent exact rational examples for 1983-4. Run python3 with assertions enabled."""
from fractions import Fraction as F
from itertools import combinations
from math import comb, lcm


def trig(x):
    # Rational approximations need only yield correct final counts.
    c = F(1)
    s = x
    term = x
    for k in range(2, 48):
        term *= x / k
        if k % 2:
            s += (-1)**(k//2)*term
        else:
            c += (-1)**(k//2)*term
    def round_to_rat(v):
        return F(round(v*10**28), 10**28)
    return round_to_rat(s), round_to_rat(c)


def angle(i, m):
    pi = F('3.141592653589793238462643383279502884')
    return trig(pi*i / m)


def integer_line(a, b, c):
    scale = lcm(a.denominator, b.denominator, c.denominator)
    return tuple(int(x*scale) for x in (a,b,c))


def arrangement(m):
    q = 14 if m % 14 == 0 else 2
    h = F(1, 10**5)
    if q == 14:
        slopes = '1.66 4.4 3.28 14.4 13.1 -65 -52 -12.4 -22 -4.8 -5.3 -1.86'.split()
        old = [(-h, 50), (h, -45)]
        for i,p in zip([j for j in range(-6,7) if j],slopes):
            s,c = angle(i,14)
            old.append((s/c,F(p)))
    else:
        old = [(-h,1), (h,-1)]
    while q < m:
        d = F(min(abs(p) for _,p in old),q**10)
        for i in range(1,2*q,2):
            s,c = angle(i,q)
            a = (1-c)/s
            old.append((a,d*(s+1/(q**6*a))))
        q *= 2
    assert q == m
    # Chart Y+z-lambda^3*x=1 in homogeneous (x,Y,z), coordinates (x,z).
    t = F(1,10**8)
    d = t**4 * min(abs(p) for _,p in old)
    lines = [(0,1,0),integer_line(-t**3,1,-1)]
    lines.extend(integer_line(p-d*t**3,d-p*a,-d) for a,p in old)
    for i in range(1,m,2):
        s,c = angle(i,m)
        for sign in (1,-1):
            f = sign+t*t*c
            lines.append(integer_line(f*(s+t),f*c,-1))
    return lines


def count(lines):
    # A region is given by its unique sign vector. Every region has a
    # finite vertex here, and all four sign choices at each vertex occur.
    patterns = set()
    parallel = 0
    for i,j in combinations(range(len(lines)),2):
        a,b,c = lines[i]
        d,e,f = lines[j]
        X,Z,W = b*f-c*e,c*d-a*f,a*e-b*d
        if W == 0:
            assert X or Z
            parallel += 1
            continue
        mask = 0
        for l,(r,s,t) in enumerate(lines):
            val = r*X+s*Z+t*W
            assert (val == 0) == (l in (i,j)), 'multiple intersection'
            if val and ((val > 0) == (W > 0)):
                mask |= 1<<l
        for u,v in ((0,0),(1,0),(0,1),(1,1)):
            patterns.add(mask | u<<i | v<<j)
    even = sum(bin(mask).count('1') % 2 == 0 for mask in patterns)
    return parallel,even,len(patterns)-even


if __name__ == '__main__':
    print('N, pairs, sign counts, absolute difference')
    for m in (2,4,8,14,16,28,32,56):
        lines = arrangement(m)
        n = len(lines)
        p,e,o = count(lines)
        print(n,p,e,o,abs(e-o))
        assert p == m//2 and e+o == n*(n+1)//2+1-p
        assert abs(e-o) == n*(2*n+1)//12-1


def seed14():
    # Six positive roots of Im(1+i*x)^14/x are tan(k*pi/14), k=1..6.
    def polynomial(x):
        return sum(
            (-1)**j * comb(14,2*j+1)*x**(2*j) for j in range(7))
    error = F(1,10**8)
    grid = [error*t for t in (22824347,48157461,79747338,125396033,207652139,438128626)]
    assert all(polynomial(t)*polynomial(t+error)<0 for t in grid)
    a = [-t for t in reversed(grid)] + grid + [0,0]
    b = [1/F(p) for p in
         '1.66 4.4 3.28 14.4 13.1 -65 -52 -12.4 -22 -4.8 -5.3 -1.86 50 -45'.split()]
    # For any 0<h<10^-8 each intercept is within 'error' of a.
    contributions = []
    for i,j in combinations(range(14),2):
        assert b[i] != b[j]
        y = (a[i]-a[j]) / (b[j]-b[i])
        y_err = 2*error / abs(b[j]-b[i])
        if i == 12:
            sign = -1  # true y=2h/(b[12]-b[13]) is positive
        else:
            assert abs(y)>y_err
            sign = -1 if y>0 else 1
        for k in range(14):
            if k in (i,j):
                continue
            residual = a[i]-a[k]+(b[i]-b[k])*y
            assert abs(residual)>2*error+abs(b[i]-b[k])*y_err
            if residual<0:
                sign = -sign
        contributions.append(sign)
    print('seed 14 positive, negative, signed', contributions.count(1),
          contributions.count(-1), sum(contributions))
    assert sum(contributions) == -39


if __name__ == '__main__':
    seed14()
