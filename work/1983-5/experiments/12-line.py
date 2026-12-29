"""Exact half-plane tests for the linear gate in 12-flat. Run without -O."""
from fractions import Fraction as F
from math import comb
from collections import defaultdict

# Polynomials in r,d,k.
class P(dict):
    def __add__(self,b):
        out=P(self)
        for e,c in poly(b).items():
            out[e]=out.get(e,0)+c
        return out
    __radd__=__add__
    def __mul__(self,b):
        out=defaultdict(int)
        for (i,j,k),a in self.items():
            for (l,m,n),c in poly(b).items():
                out[i+l,j+m,k+n]+=a*c
        return P(out)
    __rmul__=__mul__
    def __sub__(self,b):
        return self+(-1)*b
    def __rsub__(self,b):
        return b+(-1)*self
    def __pow__(self,n):
        return poly(1) if n==0 else self*self**(n-1)
    def dr(self):
        return P({(a-1,b,c):a*v for (a,b,c),v in self.items() if a})
def poly(x):
    return x if isinstance(x,P) else P({(0,0,0):x})

r,d,k=[P({tuple(int(i==j) for i in range(3)):1}) for j in range(3)]
z=F('-7.77175445553196037391015191431507077')
y=F('3.32150378533903251065326008884894396')
x=1-3*r
a=(x-z*r)**2+(y*r)**2
b=sum(F(n,10**7)*r**(5-i)*x**i for i,n in enumerate(
    [64761116,1456736600,13794102582,2107455173,4657688,-11840423]))
def form(A):
    return (r+d)**2*b.dr()-5*(r+d)*b+k*((r+d)*A.dr()-6*A)
f=form(a*a)
B=F(169148900,10**7)
A=(123238620*r*r+1456736600*x*r+1479552695*x*x)*r*r*F(1,10**7)
g=(r+d)*b.dr()-5*b-k*(r+d)*((r+d)*A.dr()-4*A)+B*k*k*(r+d)**2*r*r*d
# Small terms from the exact scaled G, omitting x**5 already included in b.
eps=F(1,10**8)
ratio=F('0.73350954')/F('0.35')
dx,dy=eps**3/ratio,eps**5/ratio**2
def correction(i,j,w):
    n=i+j
    t=x**i*r**j*(w*dy**(3-j)/dx**i*B)
    return (r+d)**(5-n)*k**(5-n)*((-1)**(5-n))*((r+d)*t.dr()-n*t)
for i,w in enumerate(['0','-1.026','2','-1']):
    g+=correction(i,1,F(w))
for i,w in enumerate(['2.61567655','-8.18438995','8.02702120','-1.72731065'],1):
    g+=correction(i,0,F(w)/i)

def ev(p,u,v):
    re=im=poly(0)
    for (j,h,l),c in p.items():
        a,b=F(1),F(0)
        for _ in range(j):
            a,b=(a*u-b*v)/100,(b*u+a*v)/100
        m=d**h*k**l*c
        re+=m*a
        im+=m*b
    return re,im

def test(p,u,v):
    a,b=ev(p,u,v)
    c,e=ev(p.dr(),u,v)
    return a*e-b*c

# Rouche on the circle of radius 10^-28. Higher Taylor coefficients
# of the original quintic divided by 10^7 are below 10^10 for |z|<10.
raw=sum(r**i*F(n,10**7) for i,n in enumerate(
    [64761116,1456736600,13794102582,2107455173,4657688,-11840423]))
assert sum(abs(c[0,0,0]) for c in ev(raw,z*100,y*100)) < F('1e-27')
assert max(abs(c[0,0,0]) for c in ev(raw.dr(),z*100,y*100)) > 1000

# Positive orthant to tensor Bernstein coefficients.
def chart(h,inner):
    out=poly(0)
    if inner:
        for (_,a,b),c in h.items():
            out+=c*(F('.14')+F('.246')*d)**a*(1+d)**(10-a)*(F('.71')*k)**b*(1+k)**(8-b)
    else:
        for (_,a,b),c in h.items():
            out+=c*(F('.14')+d)**a*(1+d)**b*k**b
    m,n=(10,8) if inner else (4,2)
    assert all(i<=m and j<=n and h==0 for h,i,j in out)
    return [[out.get((0,i,j),0)/F(comb(m,i)*comb(n,j)) for j in range(n+1)] for i in range(m+1)]

def split(C):
    left=[]; right=[]
    while C:
        left.append(C[0]); right.append(C[-1])
        C=[[(a+b)/2 for a,b in zip(s,t)] for s,t in zip(C,C[1:])]
    return list(zip(*left)),list(zip(*right[::-1]))
def check(M,depth=0):
    if any(min(map(min,c))>F("1e-11") for c in M):
        return 1
    if depth>30:
        print('failed',max(float(min(map(min,c))) for c in M))
        raise ValueError
    return sum(check(c,depth+1) for c in zip(*map(split,M)))

grid=[(-14,5),(-14,8),(-11,10),(-10,3),(-10,6),(-12,1),(-13,6),(-12,9),(-13,5)]
print(check([chart(test(g,-20,1),True)]))
grid+=[(-10,5),(-10,8),(-10,9),(-11,5),(-11,8),(-12,5),(-13,10),(-15,6),
       (-16,5),(-16,6),(-16,7),(-9,6),(-9,7),(-9,8)]
print(check([chart(test(f,*pt),False) for pt in grid]))
