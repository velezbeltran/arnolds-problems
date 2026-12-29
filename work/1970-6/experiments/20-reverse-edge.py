"""Rational Taylor bounds for the separatrix end."""
from fractions import Fraction as Q
from math import factorial
if not __debug__: raise RuntimeError("Assertions must be enabled.")
delta = Q(1,625)
class Ball:
    # Polynomial followed by error bounded by rad * w**n.
    def __init__(self,p,rad=0):
        self.p=list(map(Q,p)); self.rad=Q(rad)
    def trim(self,n):
        return Ball(self.p[:n],self.err(n))
    def err(self,n):
        return self.rad*delta**(len(self.p)-n)+sum(abs(x)*delta**j for j,x in enumerate(self.p[n:]))
    def __neg__(self): return Ball([-x for x in self.p],self.rad)
    def __sub__(self,b): return self+(-b)
    def __add__(self,b):
        if isinstance(b,(int,Q)):b=scalar(b)
        n=min(len(self.p),len(b.p))
        return Ball([x+y for x,y in zip(self.p,b.p)],self.err(n)+b.err(n))
    def __mul__(self,b):
        if isinstance(b,(int,Q)):return Ball([b*x for x in self.p],abs(b)*self.rad)
        n=min(len(self.p),len(b.p))
        a,b=self.trim(n),b.trim(n)
        p=[Q(0)]*(2*n-1)
        for i,x in enumerate(a.p):
            for j,y in enumerate(b.p): p[i+j]+=x*y
        rad=a.rad*b.err(0)+b.rad*a.err(0)
        return Ball(p[:n],rad+sum(abs(x)*delta**j for j,x in enumerate(p[n:])))
    __rmul__=__mul__
    def inv(self):
        p=self.p
        lo=abs(p[0])-delta*self.err(1)
        assert lo>0
        b=[1/p[0]]
        for i in range(1,len(p)):
            b.append(-sum(p[j]*b[i-j] for j in range(1,i+1))/p[0])
        r=self*Ball(b)-1
        assert not any(r.p)
        return Ball(b,r.rad/lo)
    def shift(self):
        assert self.p[0]==0
        return Ball(self.p[1:],self.rad)
    def times_w(self):
        return Ball([0]+self.p,self.rad)
    def check(self,n,lo,hi):
        assert not any(self.p[:n])
        err=delta*self.err(n+1)
        assert lo<self.p[n]-err and self.p[n]+err<hi
def scalar(x,rad=0): return Ball([x,0,0,0],rad)
class Pair:
    # Function and t d/dt derivative.
    def __init__(self,x,y):self.x=x;self.y=y
    def __neg__(self): return Pair(-self.x,-self.y)
    def __sub__(self,b): return self+(-b)
    def __add__(self,b): return Pair(self.x+b.x,self.y+b.y)
    def __mul__(self,b):
        if isinstance(b,(int,Q)):return Pair(b*self.x,b*self.y)
        return Pair(self.x*b.x,self.x*b.y+self.y*b.x)
    __rmul__=__mul__
    def __truediv__(self,b):
        inv=b.x.inv()
        return self*Pair(inv,-b.y*inv*inv)
    def shift(self):return Pair(self.x.shift(),(self.y-2*self.x).shift())
    def times_w(self):return Pair(self.x.times_w(),(self.y+2*self.x).times_w())
def approx(x):return Pair(scalar(x,1),scalar(0,1))
def hyp(j):
    p=[Q(16**n,factorial(2*n+j)) for n in range(4)]
    return Pair(Ball(p,2),Ball([2*n*x for n,x in enumerate(p)],16))
h,k=hyp(1),hyp(0)
As,Cs,L,Z=approx(4),approx(Q(4,3)),approx(0),approx(0)
a=Pair(scalar(4),scalar(0))/h
B=(h-k).shift()/(h*h)+L.shift()/h
c=(As*k-a).shift()/(8*h*h)-a
p=Pair(Ball([0,0],Q(1,50)),Ball([0,0],4))
d=Pair(Ball([0,0],1),Ball([0,0],300))
for m in (1,2,3,0):
    if m:
        D=Cs+Q(1,m*m)*(d-4*Z-(p*p).times_w()/As)
        B1=B+Q(1,m)*p*a/As
        c1=c-Q(1,m)*(p*B).times_w()/As
    else:
        D=Cs
        B1=c1=Pair(scalar(0),scalar(0))
    E=As-a*a/As-(B1*B1/D).times_w()
    P=B*a/As-B1*c1/D
    F=Cs-(B*B).times_w()/As-c1*c1/D
    if m:
        E.x.check(2,85,97)
        E.y.check(2,320,400)
        P.x.check(1,-50,-41)
        P.y.check(1,-109,-73)
        F.x.check(1,20,26)
    else:
        E.x.check(1,21,22)
        E.y.check(1,42,44)
        P.x.check(0,-6,-5)
        P.y.check(0,-1,1)
        F.x.check(0,1,2)
    print("Taylor bounds verified for",4-m,-m)
