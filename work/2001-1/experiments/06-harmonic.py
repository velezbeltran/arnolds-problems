"""Integer controls for the stationary determinant, 06-harmonic.md."""
from math import comb
from functools import lru_cache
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
a=A=P()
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
    assert i+j==0 and h.denominator==1 and (k-l-m+n+u)%5==0
    assert 1<=k+l+m+n<=6 and m+n<=4 and abs(u)<=12 and abs(k-l-m+n+u)<=15
    terms.append((u,(k-l-m+n+u)//5,k+l+m+n-1,m,n,int(h)))
assert len(terms)==187
assert [z for z in terms if z[0]==9]==[(9,2,2,0,0,14400)]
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

# Interpolate a power of an affine coordinate in the Bernstein basis.
@lru_cache(None)
def power(k,N,a,b,D):
    return tuple(sum(comb(k,i)*comb(r,i)*a**(k-i)*(b-a)**i*
                     (60//comb(N,i))*D**(N-k)
                     for i in range(min(r,k)+1)) for r in range(N+1))
@lru_cache(None)
def pp(m,n):
    out=[[0,0] for i in range(25)]
    for i in range(m+1):
        for j in range(n+1):
            realim=(i-j)%4
            scale=comb(m,i)*comb(n,j)*(1 if realim<2 else -1)
            xx=power(m+n-i-j,4,-4,5,10)
            yy=power(i+j,4,-1,1,2)
            for h in range(25):
                out[h][realim%2]+=scale*xx[h//5]*yy[h%5]
    return tuple(tuple(w)for w in out)

def start(rot):
    # Inputs have order angular numerator, Euler factor, radial size,
    # and real and imaginary parts of the normalized traceless term.
    blocks=[]
    for m,n,k,i,j,d in terms:
        A=power(k,5,1,150,100)
        C=pp(i,j)
        rows=[]
        for y in range(7):
            u=phase(3,0,y,n)
            rows.extend((q*a,q*b)for q in A for a,b in (mul(u,z) for z in C))
        # Replace the missing factor from converting the angular parameter.
        rows=[((60//comb(6,h//150))*a,(60//comb(6,h//150))*b)
              for h,(a,b) in enumerate(rows)]
        blocks.append((m,d,rows))
    import struct,sys
    out=sys.stdout.buffer
    for j in range(4):
        z={m:shift(j,m,rot) for m in range(-12,13)}
        for i in range(25):
            p=[0]*1050
            for m,d,arr in blocks:
                a,b=mul(z[m],phase(12,1,i,m))
                c=d*a;f=d*b
                for h,(u,v) in enumerate(arr):
                    p[h]+=c*u-f*v
            mag=max(abs(q)for q in p)
            assert mag>0
            out.write(struct.pack('=1050q',*((q<<60)//mag for q in p)))
if __name__=='__main__':
    start((3,4,5))
    start((1,0,1))
