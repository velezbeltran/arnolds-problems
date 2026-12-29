"""Exact numerator check for attempts/20-same.md. Run with python3, assertions enabled.

A polynomial stores its first N ordinary q coefficients. Product via integer
packing places each signed coefficient in m bytes. Each product coefficient
is bounded by N times the two largest absolute input coefficients multiplied,
so the sign bit and a guard bit suffice. Packing accounts for borrowing from
the next digit. On decoding a negative digit contributes one to the next
signed digit. A final high carry has no effect modulo q**N.
"""
from math import isqrt
N=12000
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
ct=2*P([int(i%4==0) for i in range(N)])-one
c=2*A*ct*d-16*d*(one+2*sq(d))
th4=P(x*(-1)**i for i,x in enumerate(t))

V=4*T; B=T*a.d()+L*a
D=5*t*sq(T); Phi=10*th4*sq(T)-5*U*t*T+th4*sq(t-th4)*(T+5*th4*t-5*U); W0=D-Phi
M=A*C*sq(V)*W0
X=A*M-(sq(a)*C*sq(V)+A*sq(B))*D
Y=C*M-(C*sq(B)+A*sq(c)*sq(V))*D
W=B*(a*C-c*A)*V*D
G=Y*sq(A)-4*sq(z)*X
def radial(X,M,n):
 J=X.d()*M-X*M.d()
 R=X*M*A*(T*L*z.d()-z*(T*L.d()+2*sq(L)))-J*L*T*A*z+4*n*sq(z)*X*M*L*T-4*z*sq(z)*sq(M)*A*sq(T)
 return R
J=X.d()*M-X*M.d()
R=radial(X,M,5)
S=25*Y*M*sq(A)*z+5*(W.d()*M-W*M.d())*sq(A)*z-5*W*M*sq(A)*z.d()+10*sq(z)*(J*A-X*M*A.d())-100*z*sq(z)*X*M
H=radial(A*Phi,D,1)
for name,f in zip("XGRSH",(X,G,R,S,H)):
    first=next(i for i,x in enumerate(f) if x)
    assert first<=13 and f[first]>0
    b=[x << 512 for x in f[first:]]
    for steps in range(41):
        if min(b)>=0:break
        for i in range(1,len(b)):
            b[i]+=b[i-1]*16//15
        assert b[-1]>=-(1<<1000)
    assert min(b)>=0
    print(name,"first power",first,"passes",steps)
