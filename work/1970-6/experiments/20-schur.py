"""Exact numerator check for attempts/20-schur.md. Run with python3, assertions enabled.

A polynomial stores its first N ordinary q coefficients. Product via integer
packing places each signed coefficient in m bytes. Each product coefficient
is bounded by N times the two largest absolute input coefficients multiplied,
so the sign bit and a guard bit suffice. Packing accounts for borrowing from
the next digit. On decoding a negative digit contributes one to the next
signed digit. A final high carry has no effect modulo q**N.
"""
from math import isqrt
N=4200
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
D=9*C-4*sq(z);V=4*T;B=T*a.d()+L*a
M=A*D*sq(V); X=(sq(A)-sq(a))*D*sq(V)-9*A*sq(B)
Y=C*M-D*sq(B)-9*A*sq(c)*sq(V); W=B*V*(a*D-9*A*c)
J=X.d()*M-X*M.d()
R=X*M*A*(T*L*z.d()-z*(T*L.d()+2*sq(L)))-J*L*T*A*z+4*sq(z)*X*M*L*T-4*z*sq(z)*sq(M)*A*sq(T)
S=Y*M*sq(A)*z+(W.d()*M-W*M.d())*sq(A)*z-W*M*sq(A)*z.d()+2*sq(z)*(J*A-X*M*A.d())-4*z*sq(z)*X*M
for name,f,n,steps in zip("DXRS",[D,X,R,S],[1,3,9,10],[8,5,24,10]):
    assert not any(f[:n]) and f[n] >= 1
    b=f[n:]
    for _ in range(steps):
        for i in range(1,len(b)):
            b[i]+=b[i-1]*6//5
        assert b[-1]>=0
    assert min(b)>=0
    print(name,"first power",n,"leading coefficient",f[n],"positive after",steps,"passes")
