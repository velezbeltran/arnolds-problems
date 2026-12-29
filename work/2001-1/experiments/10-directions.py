"""Exact directional cubic test. Standard Python 3.11+.
Usage: python3 10-directions.py [18 integer coefficients]
Order by degree 2,3,4,5 and by increasing x-exponent in each row.
See ../attempts/10-fibration.md for the mathematical hypotheses.
"""
import sys
from math import gcd, factorial
from itertools import permutations


def primitive(p):
    while p and not p[-1]:
        p.pop()
    if not p:
        return []
    d = gcd(*p)
    return [x//d for x in p]


def mul(p, q):
    if not p or not q:
        return []
    r = [0]*(len(p)+len(q)-1)
    for i, a in enumerate(p):
        for j, b in enumerate(q):
            r[i+j] += a*b
    return r


def interpolate(values):
    # Newton forward differences evaluated at 0,1,...,d.
    d = len(values)-1
    basis, p = [1], [0]*(d+1)
    for k in range(d+1):
        v = factorial(d)//factorial(k) * values[0]
        for j, b in enumerate(basis):
            p[j] += b*v
        values = [b-a for a,b in zip(values, values[1:])]
        basis = mul(basis, [-k,1])
    return primitive(p)


def remainder(p, q):
    # Multiply by positive scalars only, as required for Sturm chains.
    p = primitive(p[:])
    while len(p) >= len(q):
        m = len(p)-len(q)
        z = p[-1] if q[-1]>0 else -p[-1]
        u = abs(q[-1])
        p = primitive([u*a - (z*q[i-m] if i>=m else 0)
                       for i,a in enumerate(p)])
    return p


def query(p, w=(1,)):
    """Sum of signs of w at distinct real roots of p. Also return gcd(p,p'w)."""
    assert p
    der = [i*c for i,c in enumerate(p)][1:]
    seq = [p, remainder(mul(der,w), p)]
    while seq[-1]:
        seq.append([-c for c in remainder(seq[-2], seq[-1])])
    seq.pop()
    def var(sign):
        s = [sign**(len(q)-1)*q[-1] for q in seq]
        return sum(a*b<0 for a,b in zip(s,s[1:]))
    return var(-1)-var(1), seq[-1]


def determinant(a):
    # Fraction-free elimination, including row permutations.
    m, sign, last = [row[:] for row in a], 1, 1
    for i in range(len(m)-1):
        if m[i][i] == 0:
            j = next((j for j in range(i+1,len(m)) if m[j][i]), None)
            if j is None:
                return 0
            m[i],m[j] = m[j],m[i]
            sign *= -1
        for j in range(i+1,len(m)):
            for k in range(i+1,len(m)):
                m[j][k] = (m[i][i]*m[j][k] - m[i][k]*m[j][i])//last
        last = m[i][i]
    return m[-1][-1]*sign


def terms(d):
    return [(a,b,d-a-b) for a in range(d+1) for b in range(d+1-a)]


def deriv(f, i):
    d = {}
    for m,k in f.items():
        if m[i]:
            a = list(m)
            a[i] -= 1
            d[tuple(a)] = k*m[i]
    return d


def prod(a,b):
    r = {}
    for m,x in a.items():
        for n,y in b.items():
            z = tuple(i+j for i,j in zip(m,n))
            r[z] = r.get(z,0)+x*y
    return r


def combine(*items):
    r = {}
    for c, f in items:
        for m,y in f.items():
            r[m] = r.get(m,0)+c*y
    return r


def entries(coeffs):
    assert len(coeffs)==18
    it = iter(coeffs)
    f = {(a,d-a,5-d):next(it) for d in range(2,6) for a in range(d+1)}
    return [deriv(deriv(f,i),j) for i,j in [(0,0),(0,1),(1,1)]]


def rank_zero_excluded(Q):
    # A full row span modulo a prime implies a full row span over Q.
    p = 1000000007
    pivots = {}
    for f in Q:
        for v in terms(4):
            g = prod(f,{v:1})
            row = [g.get(m,0)%p for m in terms(7)]
            for i in range(len(row)):
                z = row[i]
                if not z:
                    continue
                if i not in pivots:
                    inv = pow(z,-1,p)
                    pivots[i] = [x*inv%p for x in row]
                    break
                row = [(a-z*b)%p for a,b in zip(row,pivots[i])]
    return len(pivots)==36


def evaluate(Q,s,t,score):
    g = combine((s*s,Q[0]),(2*s*t,Q[1]),(t*t,Q[2]))
    D = [deriv(g,i) for i in range(3)]
    H = [[deriv(row,j) for j in range(3)] for row in D]
    J = {}
    for i,j,k in permutations(range(3)):
        sign = 1 if j==(i+1)%3 else -1
        J = combine((1,J),(sign,prod(prod(H[0][i],H[1][j]),H[2][k])))
    def row(u):
        return [u.get(m,0) for m in terms(2)]
    M = [row(u) for u in D] + [row(deriv(J,i)) for i in range(3)]
    r = determinant(M)
    if not score:
        return r
    norm = [int(2 in m) for m in terms(2)]
    trace = {}
    for i,j in [(0,1),(0,2),(1,2)]:
        trace = combine((1,trace),(1,prod(H[i][i],H[j][j])),(-1,prod(H[i][j],H[j][i])))
    def replaced(i,u):
        return determinant(M[:i]+[u]+M[i+1:])
    # At r=0 a nonzero column of adj(M) is proportional to Veronese(p).
    w = sum(replaced(i,norm)*replaced(i,row(trace)) for i in range(6))
    return r,w


def analyze(coeffs):
    Q=entries(coeffs)
    A=combine((1,prod(Q[0],Q[2])),(-1,prod(Q[1],Q[1])))
    top=[A.get((j,6-j,0),0) for j in range(7)]
    strict = bool(top[-1]<0 and query(primitive(top[:]))[0]==0)
    basefree = rank_zero_excluded(Q)
    shift = next((s for s in range(25) if evaluate(Q,s,1,False)), None)
    if shift is None:
        return dict(discriminant='identically zero')
    samples = [evaluate(Q,1+shift*t,t,True) for t in range(49)]
    r = interpolate([a for a,b in samples[:25]])
    w = interpolate([b for a,b in samples])
    assert len(r)==25
    count, common = query(r)
    total, d = count, common
    while len(d)>1:
        extra, d = query(d)
        total += extra
    ans = dict(real_directions=count,with_multiplicity=total,squarefree=len(common)==1,
               no_basepoint_certified=basefree,negative_infinity=strict)
    if len(common)>1:
        return ans
    score, check = query(r,w)
    if len(check)>1 and query(check)[0]:
        return ans
    assert (count+score)%2==0 and abs(score)<=count
    ans.update(saddles=(count-score)//2,extrema=(count+score)//2)
    if basefree:
        ans.update(even_minus_odd=1-score//2)
    return ans


if __name__=='__main__':
    if len(sys.argv)>1:
        print(analyze([int(c) for c in sys.argv[1:]]))
    else:
        # Ortiz-Rodriguez and Sottile, Fig. 3(a) and 3(b), p. 6.
        for a in [[4,1,-6,-25,24,15,-33,1,-3,15,-19,-26,33,-2,-23,-30,-26,31],
                  [-54,-103,-26,-88,45,91,-96,-12,43,6,11,49,22,-20,-38,-14,45,76]]:
            print(analyze(a))
        # Symmetric rational example from 08-even.md, clearing denominators.
        a = [-2880,0,4455,0,9600,0,495,8000,0,0,0,-8910,0,4800,0,-9600,0,4752]
        print(analyze(a))
        # Triple nest with zero real directions. See the m >= 4 caveat.
        a = [-101,1,-100,1,-1,2,1,100,0,200,0,100,0,5,0,-10,0,1]
        print(analyze(a))
        # Lead's rescaling family, with t=1/1000 and all coefficients one.
        a = [1000**(27-(3*(i-1)**2+3*(i-1)*(d-i-1)+(d-i-1)**2))
             if 0<i<d else 0 for d in range(2,6) for i in range(d+1)]
        print(analyze(a))
