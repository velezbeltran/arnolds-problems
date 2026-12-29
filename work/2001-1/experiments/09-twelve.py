"""Exact certificate of twelve affine components. See proofs/09-twelve.md.
Python 3.11+, assertions enabled. Coefficients in ascending powers.
"""
from fractions import Fraction as F

def mul(*args):
    z = [1]
    for p in args:
        v = [0]*(len(z)+len(p)-1)
        for i,x in enumerate(z):
            for j,y in enumerate(p):
                v[i+j] += x*y
        z = v
    return z

def m(k,*args):
    return mul([k],*args)

def add(*args):
    return [sum(p[i] for p in args if i<len(p)) for i in range(max(map(len,args)))]

def der(p):
    return [i*p[i] for i in range(1,len(p))]

def changes(seq):
    signs = [x>0 for x in seq if x]
    return sum(x!=y for x,y in zip(signs,signs[1:]))

def variations(p,l,h):
    # Substitute (l+h*z)/(1+z), h-z or l+z. Clear positive denominators.
    if l is None or h is None:
        x = [h,-1] if l is None else [l,1]
        d = [1]
    else:
        x,d = [l,h],[1,1]
    n = len(p)-1
    a = add(*(m(c,*([x]*i+[d]*(n-i))) for i,c in enumerate(p)))
    assert a[0] and a[-1]
    return changes(a)

def evaluate(p,x):
    z = 0
    for c in reversed(p):
        z = z*x+c
    return z

def check():
    # Expand f(X+Y,Y-X) = p(X)+q(X)Y^2/2+r(X)Y^4/12.
    t = F(1,1000)
    p = [0,0,-1,-2*t+t**11,2*t**3+t**-5,-2*t**6+2*t**-5+F(9,10)*t**17]
    q = m(2,[1,2*t+3*t**11,-2*t**-5,-4*t**6-4*t**-5+9*t**17])
    r = m(12,[-2*t**3+t**-5,6*t**6+2*t**-5+F(9,2)*t**17])
    P,Q,e = der(der(p)),m(F(1,2),der(der(q))),r[1]/3
    A = m(e**-2,P,q)
    B = m(e**-2,add(mul(P,r),mul(Q,q),m(-1,der(q),der(q))))
    C = m(e**-2,add(mul(Q,r),m(-2*e,der(q))))
    D = add(mul(C,C,B,B),m(4,B,B,B),m(-4,C,C,C,A),m(-27,A,A),m(-18,A,B,C))
    assert (len(A),len(B),len(C),len(D))==(7,5,3,13)
    assert D[-1]>0 and changes([A[-1],B[-1],C[-1],-1])==2
    bounds = [-600000000,-500000000,-100000000,-200000,-40000,-2000,-200,
              F(-1,2),F(-2,5),F(-1,4),F(-1,10),F(-2,10**8),0,F(2,10**8),F(3,10**8)]
    counts = []
    for i,(l,h) in enumerate(zip([None]+bounds,bounds+[None])):
        pair = variations(A,l,h),variations(D,l,h)
        expected = (0,0) if i in (0,15) else (0,1) if i<=7 or i==10 else (1,0)
        assert pair==expected
        if h is not None:
            a,b,c,d = [evaluate(p,h) for p in (A,B,C,D)]
            assert a*d
            counts.append(changes([a,b,c,-1]) if d>0 else int(a>0))
        print(i,l,h,pair,'positive roots at right:',counts[-1] if h is not None else '-')
    assert counts==[2,0,2,0,2,0,2,0,1,0,2,1,0,1,2]
    print("Certified events for 8 compact and 4 unbounded components by pairing in the note.")

if __name__=="__main__":
    check()
