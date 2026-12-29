"""Exact numerator check for attempts/20-reverse.md. Run with python3, assertions enabled.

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
N4=t*th4; Q=sq(T)-sq(U)
H=th4*Q*(4*(T-U)-N4)
for m in [0,1,2,3]:
 n=4-m
 D=T*A*(m*m*C-4*sq(z))+2*A*N4*sq(Q)*(T+U)-sq(H)
 V=4*T;B=T*a.d()+L*a
 B1=m*t*A*B+V*H*a; C1=m*t*A*V*c-H*B
 if m==0: D=one; B1=C1=zero()
 M=A*D*sq(V); X=(sq(A)-sq(a))*D*sq(V)-sq(B1)
 Y=C*M-D*sq(B)-sq(C1); W=a*B*D*V-B1*C1
 J=X.d()*M-X*M.d()
 R=X*M*A*(T*L*z.d()-z*(T*L.d()+2*sq(L)))-J*L*T*A*z+4*n*sq(z)*X*M*L*T-4*z*sq(z)*sq(M)*A*sq(T)
 S=n*n*Y*M*sq(A)*z+n*(W.d()*M-W*M.d())*sq(A)*z-n*W*M*sq(A)*z.d()+2*n*sq(z)*(J*A-X*M*A.d())-4*n*n*z*sq(z)*X*M
 for name,f in zip('DXRS',[D,X,R,S]):
    first=next(i for i,x in enumerate(f) if x)
    assert first <= 12 and f[first]>=1
    b=[x << 256 for x in f[first:]] if m==0 else f[first:]
    for steps in range(36):
        if min(b)>=0:break
        for i in range(1,len(b)):
            b[i]+=b[i-1]*16//15
        assert b[-1]>=0
    assert min(b)>=0
    print("pair", n, -m, name,"first power",first,"passes",steps)
