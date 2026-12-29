# See 17-chiral. Exact coefficient checks for speed brackets.
from fractions import Fraction as F
from math import comb

class P(dict):
    def __init__(self, a):
        super().__init__(a if isinstance(a,dict) else {(0,0): F(a)})
    def __add__(self,b):
        d=P(self)
        for k,v in P(b).items():
            d[k]=d.get(k,0)+v
        return P({k:v for k,v in d.items() if v})
    __radd__=__add__
    def __mul__(self,b):
        d=P({})
        for (i,j),v in self.items():
            for (k,l),w in P(b).items():
                t=i+k,j+l
                d[t]=d.get(t,0)+v*w
        return P({k:v for k,v in d.items() if v})
    __rmul__=__mul__
    def __neg__(self):return self*(-1)
    def __sub__(self,b):return self+(-b)
    def __rsub__(self,b):return b+(-self)
    def __pow__(self,n):return self*self**(n-1) if n else P(1)
    def der(self):return P({(i-1,j):i*v for (i,j),v in self.items() if i})
    def check(self):
        # Degree-preserving transform t -> t/(1+t) in both variables
        m=max(i for i,j in self)
        n=max(j for i,j in self)
        for I in range(m+1):
            for J in range(n+1):
                s=sum(v*comb(m-i,I-i)*comb(n-j,J-j)
                      for (i,j),v in self.items() if i<=I and j<=J)
                assert s>0,(m,n,I,J,float(s))
        print('positive',m,n)

c=P({(0,1):F(1)})
r=F(94001,100000)
u=P({(1,0):r})
v=F(95,100)-u
def poly(coeff):
    return sum(F(x,10**6)*v**i for i,x in enumerate(coeff))
f=poly([831130,19601563,125277372,240171236,120676342,9354270])
g=poly([1000000,24423898,165457838,351809623,211889789,23516132])
h=poly([828714,19339105,123673698,241812111,123690831,9702881])
k=poly([1000000,24340217,166683520,362487004,222445611,25041081])
G=g*k
E=(1-c)*f*k+c*h*g
a=F(4,3)*(1-F(36,1000)*c)
t=a*(1-u)
b=a-1
d=2*t+b
A=(1-u)*(1-u-(1-a*u)**3)
B=(t-b)*(F(2,9)+a*(2*t*t+2*b*t-b*b))
(f*k-h*g).check()
for z in [-1,1]:
    H=G-u*(E+z*F(12,10000)*G)
    H.check()
    K=G.der()*H-H.der()*G
    R=G*H
    K.check()
    (K.der()*G-2*K*G.der()).check()
    Y=A*K
    T=d*R
    residual=(Y.der()*T-Y*T.der()+A*d*K*K)*F(1,r*r)-B*R*R
    (z*residual).check()
def at94(p):
    return sum(v*(F(94,100)/r)**i for (i,j),v in p.items())
assert 3*at94(H+F(24,10000)*u*G)<F(7,10)*at94(G)
