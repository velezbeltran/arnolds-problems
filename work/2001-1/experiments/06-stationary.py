"""Stationary norm and exact Fourier root count, 06-minimum.md."""
from math import comb
from functools import lru_cache
from collections import Counter
if not __debug__:
    raise RuntimeError("Assertions required")
from fractions import Fraction as F


class P(dict):
 def __add__(a,b):
   h=P(a)
   for k,v in b.items():
      h[k]=h.get(k,0)+v
      if not h[k]:del h[k]
   return h
 def __mul__(a,b):
   if not isinstance(b,P):return P({k:v*b for k,v in a.items()})
   h=P()
   for k,v in a.items():
    for l,y in b.items():
     z=tuple(i+j for i,j in zip(k,l))
     h[z]=h.get(z,0)+v*y
     if not h[z]:del h[z]
   return h
 __rmul__=__mul__
 def __neg__(a):return a*(-1)
 def __sub__(a,b):return a+(-b)
 def __truediv__(a,b):return a*F(1,b)
 def __pow__(a,b):
   return one if b==0 else a*(a**(b-1))
ids=tuple(P({tuple(int(i==j) for i in range(9)):F(1)}) for j in range(9))
a,A,b,B,c,C,z,w,t=ids
one=P({(0,)*9:F(1)})
s=P({(0,)*8+(-1,):F(1)})
a=A=c=C=P()
zz=-(2*a+s*s)*z/3-2*s*w/3-b/3
ww=-(2*A+t*t)*w/3-2*t*z/3-B/3
def red(P0):
 h=P()
 for k,v in P0.items():
   u=P({k:v})
   if k[6]>=2:h+=red(P({tuple(x-2*y for x,y in zip(k,next(iter(z)))):v})*zz)
   elif k[7]>=2:h+=red(P({tuple(x-2*y for x,y in zip(k,next(iter(w)))):v})*ww)
   else:h+=u
 return h
D=red(t*(z**3+a*z*z+b*z+c+w*w/2)-s*(w**3+A*w*w+B*w+C+z*z/2))
def row(u):
 h=red(u*D)
 return [P({k[:6]+(0,0,k[-1]):v for k,v in h.items() if k[6]+2*k[7]==i}) for i in range(4)]
def det(M):
 if not M:return one
 h=P()
 for i,v in enumerate(M[0]):
  if v:h+=(-1)**i*v*det([q[:i]+q[i+1:] for q in M[1:]])
 return h
R=det([row(u) for u in [one,z,w,z*w]])*3**10*16
terms=[]
for key,h in R.items():
    i,j,k,l,m,n,_,_,u=key
    assert i+j+m+n==0 and h.denominator==1 and (k-l+u)%5==0
    terms.append((u,(k-l+u)//5,k+l-2,int(h)))
assert len(terms)==48
def mul(a,b):
    x,y=a;u,v=b
    return (x*u-y*v,x*v+y*u)
@lru_cache(None)
def phase(n,r,i,j):
    # coefficients of (1+(r+i)t)^(n+j) (1+(r-i)t)^(n-j)
    v=[(1,0)]+[(0,0)]*(2*n)
    for b in range(2*n):
        for k in range(b+1,0,-1):
            u,w=mul(v[k-1],(r,1 if b<n+j else -1))
            x,y=v[k]
            v[k]=(x+u,y+w)
    return v[i]
@lru_cache(None)
def shift(a,m,h):
    p,q,d=h
    p,q=mul((p,q),[(1,0),(0,1),(-1,0),(0,-1)][a])
    out=(d**(12-abs(m)),0)
    for j in range(abs(m)):
        out=mul(out,(p,q if m>0 else -q))
    return out
def initial(h):
    p=[[0]*35 for _ in range(100)]
    for a in range(4):
        for m,n,k,c in terms:
            z=shift(a,m,h)
            for i in range(25):
                u=mul(phase(12,1,i,m),z)
                for j in range(7):
                    v=phase(3,0,j,n)
                    f=3600//(comb(6,j)*comb(4,k))
                    p[25*a+i][5*j+k]+=c*f*mul(u,v)[0]
    return p
def split(net,j):
    out0=[];out1=[]
    n,l=(6,5) if j else (4,7)
    for p in net:
        a=[];b=[]
        for h in range(l):
            w=p[h::5] if j else p[5*h:5*h+5]
            for d in range(n,-1,-1):
                a.append(w[0]<<d)
                b.append(w[d]<<d)
                w=[x+y for x,y in zip(w,w[1:])]
        if j:
            out0.append([a[h*7+i]for i in range(7) for h in range(5)])
            out1.append([b[h*7+6-i]for i in range(7) for h in range(5)])
        else:
            out0.append(a)
            out1.append([b[h*5+4-i]for h in range(7)for i in range(5)])
    return out0,out1
def variations(p):
    total=0
    for k in range(4):
        a=b=0
        for j,row in enumerate(p[25*k:25*k+25]):
            a,b=(max(a,b+(j>0)) if max(row)>=0 else -100,
                 max(b,a+(j>0)) if min(row)<=0 else -100)
        total+=max(a,b)
    return total
counts=Counter()
assert all((k>=0 and k<=4 and abs(m)<=12 and abs(n)<=3) for m,n,k,c in terms)
init=[initial(h)for h in [(3,4,5),(1,0,1)]]
def run(p,d=0):
    u=min(variations(z)for z in p)
    if u<=17:
        counts[d]+=1
        return
    assert d<13, (d,u)
    for q in zip(*(split(z,d%2)for z in p)):
        run(q,d+1)
run(init)
assert counts=={10:351,11:218,9:178,8:39,12:15,7:4,13:2,6:1}
print("48 terms, max depth",max(counts),"leaves",sum(counts.values()))
