"""Exact numerator check for attempts/20-inverse.md. Run with python3, assertions enabled.

A polynomial stores its first N ordinary q coefficients. Product via integer
packing places each signed coefficient in m bytes. Each product coefficient
is bounded by N times the two largest absolute input coefficients multiplied,
so the sign bit and a guard bit suffice. Packing accounts for borrowing from
the next digit. On decoding a negative digit contributes one to the next
signed digit. A final high carry has no effect modulo q**N.
"""
from math import isqrt
N=1000
if not __debug__: raise RuntimeError("Assertions must be enabled.")
class P(list):
 def __add__(self,b):return P(x+y for x,y in zip(self,b))
 def __sub__(self,b):return P(x-y for x,y in zip(self,b))
 def __rmul__(self,b):return P(b*x for x in self)
 def __mul__(self,b):
    bits=(max(map(abs,self)).bit_length()+max(map(abs,b)).bit_length()+N.bit_length()+2)
    m=(bits+7)//8
    def pack(a):
        carry=0; blob=bytearray()
        for x in a:
            w=x+carry
            blob.extend(w.to_bytes(m,'little',signed=True));carry=-int(w<0)
        return int.from_bytes(blob,'little',signed=True)
    raw=(pack(self)*pack(b)&((1<<(8*m*N))-1)).to_bytes(m*N,'little')
    out=P();carry=0
    for j in range(0,m*N,m):
        w=int.from_bytes(raw[j:j+m],'little',signed=True)
        out.append(w+carry);carry=int(w<0)
    return out
 def d(self):return P(-2*i*x for i,x in enumerate(self))
def zero():return P([0]*N)
one=zero();one[0]=1
def sq(a):return a*a
t=zero();t[0]=1
for j in range(1,isqrt(N-1)+1): t[j*j]=2
T=sq(t);U=P(x*(-1)**i for i,x in enumerate(T))
z=U*(sq(T)-sq(U));L=-1*T.d()
A=zero();C=zero();a=zero();d=zero()
for j in range(1,N,2):
 for k in range(1,(N-1)//j+1):
    coeff=32*k*(1 if k%2 else -1)
    A[j*k]+=coeff;C[j*k]+=coeff*(2*k*k+1)//3
for i in range(2,N,4):a[i]=32;d[i]=2
Q=sq(T)-sq(U)
d=18*one+3*T;Delta=d-4*Q;D=d-2*A
va=zero(); x0=zero(); x1=zero(); x2=zero()
for j in range(1,N//4+1):
    for k in range(1,(N-1)//(4*j)+1):
        i=4*j*k
        va[i]+=2048*j*j*k
        x0[i]+=2048*k
        x1[i]-=2048*8*j*k*k
        x2[i]+=2048*16*j*j*k*(2*k*k+1)//3
vb=x0*sq(L)+x1*L*T+x2*sq(T)
X=64*sq(z)*sq(T)*Delta
Y=16*C*sq(T)*Delta+2*vb
F=D*Delta+4*va
G=A*D*Delta+2*d*va
def power(a,k):
    b=one
    for j in range(k): b=b*a
    return b
u=21*T; v=25*(T-U)
J=10000*power(u,6)
P0=zero()
for j,k in enumerate([1446,-6993,48635,-81525,55003]):
    P0=P0+k*power(u,4-j)*power(v,j+2)
W=X*J+Y*A*P0; V=Y*A*J
R=X*Y*A*J*(T*L*z.d()-z*(T*L.d()+2*sq(L)))-(X.d()*Y-X*Y.d())*A*J*T*L*z+4*sq(z)*W*Y*T*L-4*z*sq(z)*sq(T)*sq(Y)*A*J
S=2*z*X*sq(V)*F-2*z*Y*sq(W)*G+X*G*(W.d()*V-W*V.d())
H=R*X*A*J*G+sq(z)*sq(T)*(2*one-T)*S
for name,f in zip("DRH",(Delta,R,H)):
    first=next(i for i,x in enumerate(f) if x)
    assert first<=11 and f[first]>=1
    b=[x << 256 for x in f[first:]]
    for steps in range(24):
        if min(b)>=0:break
        for i in range(1,len(b)):
            b[i]+=b[i-1]*24//5
        assert b[-1]>=0
    assert min(b)>=0
    print(name,"leading power",first,"passes",steps)
