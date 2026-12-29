"""Exact projection events of two quintic Hessians. Python 3, standard library.
All polynomials represented in ascending powers of x. See 08-even.md.
"""
import sys
from fractions import Fraction as F
from functools import reduce

def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,u in enumerate(a):
        for j,v in enumerate(b):
            c[i+j]+=u*v
    return c

def term(k,*args):
    return reduce(mul,args,[k])

def add(*args):
    c=[0]*max(map(len,args))
    for a in args:
        for i,x in enumerate(a):
            c[i]+=x
    return c

def evaluate(p,x):
    return sum(c*x**i for i,c in enumerate(p))

def sign(v):
    return (v>0)-(v<0)

def changes(seq):
    signs=[sign(c) for c in seq if c]
    return sum(x!=y for x,y in zip(signs,signs[1:]))

def transformed(p,l,r):
    # x=(l+r*u)/(1+u) for a bounded interval. On a ray use x=r-u or l+u.
    n=len(p)-1
    if l is None or r is None:
        x=[r,-1] if l is None else [l,1]
        den=[1]
    else:
        x,den=[l,r],[1,1]
    return add(*(term(c,*([x]*i+[den]*(n-i))) for i,c in enumerate(p)))

def count(p,l,r):
    coeff=transformed(p,l,r)
    assert coeff[0]*coeff[-1]!=0
    return changes(coeff)

def pointsign(p,l,r):
    assert count(p,l,r)==0
    return sign(evaluate(p,l))

def isolate(p,l,r,depth=0):
    assert depth<70
    n=count(p,l,r)
    if n==0:
        return []
    if n==1 and r-l<=F(1,100000):
        return [(l,r)]
    m=(l+r)/2
    return isolate(p,l,m,depth+1)+isolate(p,m,r,depth+1)

def isolate_all(p):
    L=F(-128); R=F(128)
    assert count(p,None,L)==count(p,R,None)==0
    # Split off-grid to avoid roots at the midpoints of dyadic subintervals.
    return isolate(p,L,F(1,17))+isolate(p,F(1,17),R)

k=F(501,100) if "--unbounded" in sys.argv else F(99,20)
P=term(k,[-1,1],[F(1,4),1],[F(-3,8),1])
Q=[F(-3,10),1,0,-1]
A=mul(P,Q)
B=add(mul(P,[5,3]),[-1,F(9,10),3,0,-6])
C=[-2,-15,-3]
D=add(term(1,C,C,B,B),term(4,B,B,B),term(-4,C,C,C,A),term(-27,A,A),term(-18,A,B,C))
U=add(mul(C,C),term(3,B))
V=add(term(-9,A),term(-1,C,B))
W=add(term(3,V),term(-2,C,U))

def sample(x):
    a,b,c,d=[evaluate(poly,x) for poly in (A,B,C,D)]
    assert a*d
    return changes([a,b,c,-1]) if d>0 else int(a>0)

def paper():
    """Replay the decimal interval table for the two examples in paper.tex."""
    def interval(j):
        return F(j-1,100000),F(j+2,100000)
    if k==F(99,20):
        indices=[-890309,-287059,-181118,-82752,-10494,30461,33885,104220]
        expected=[2,0,2,1,2,0,0,0]
    else:
        indices=[-181106,-177165,-94949,-11108,30785,33891,104165,6515598]
        expected=[0,2,1,2,0,0,0,2]
    for j in [-112542,33894,78648]:
        l,r=interval(j)
        assert evaluate(Q,l)*evaluate(Q,r)<0
    last=None
    for i,j in enumerate(indices):
        l,r=interval(j)
        if last is not None:
            assert last<l
        cut=F(-3,10)
        if last is not None and last<cut<l:
            assert count(D,last,cut)==count(D,cut,l)==0
        else:
            assert count(D,last,l)==0
        assert count(D,l,r)==1 and count(A,l,r)==0
        assert pointsign(U,l,r)==pointsign(W,l,r)==1
        sig=pointsign(V,l,r)
        n=sample(r)
        assert sig==(-1 if j in (33885,104220,33891,104165) else 1)
        assert n==expected[i]
        print(j,n,sig)
        last=r
    assert count(D,last,None)==0

def main():
    assert D[-1]!=0
    events=[]
    for l,r in isolate_all(A):
        events.append((l,r,'axis'))
    for l,r in isolate_all(D):
        assert pointsign(U,l,r)>0
        if pointsign(V,l,r)<0:
            label='ignore'
        elif pointsign(A,l,r)<0 or pointsign(W,l,r)<0:
            label='lower'
        else:
            label='upper'
        events.append((l,r,label))
    n=0
    for l,r,label in sorted(events):
        assert r>l
        if n:
            assert prev<l
        num=sample(r)
        print(l,r,label,num,float(l))
        n+=1
        prev=r

if __name__=='__main__':
    if "--paper" in sys.argv:
        paper()
    else:
        main()
