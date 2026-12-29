"""Exact numerator check for attempts/20-disk.md. Run with python3, assertions enabled.

A polynomial stores its first N ordinary q coefficients. Product via integer
packing places each signed coefficient in m bytes. Each product coefficient
is bounded by N times the two largest absolute input coefficients multiplied,
so the sign bit and a guard bit suffice. Packing accounts for borrowing from
the next digit. On decoding a negative digit contributes one to the next
signed digit. A final high carry has no effect modulo q**N.
"""
from math import isqrt
N=2200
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
D=49*one-2*Q
V=4*T
alpha=2*z*V
# angular coefficients of M,B,C and their products (B scaled by 2zV)
As=[A];Bs=[zero()];Cs=[C]
for j in (1,2):
    sj=zero(); cj=one.copy()
    for i in range(2*j,N,4*j):sj[i]=2
    for i in range(4*j,N,4*j):cj[i]=2
    cj=P(cj)
    As.append(16*j*sj)
    Bs.append(16*(sj.d()*T+sj*L))
    Cs.append(2*A*sj*cj-16*j*sj*(one+2*sq(sj)))
Asq=[sq(A)];Bsq=[zero()];AB=[zero()]
for j in (1,2):
    Asq.append(2*A*As[j])
    Bsq.append(zero())
    AB.append(A*Bs[j])
Asq[2]=Asq[2]+sq(As[1])
Bsq[2]=Bsq[2]-sq(Bs[1])
AB[2]=AB[2]+As[1]*Bs[1]
for w in range(3):
    s0=zero();s1=zero();s2=zero();d0=zero();d1=zero();ac=zero()
    for j in range(1,N//4+1):
        for i in range(2*j,N,4*j):
            if N-i<=2*(j+w):break
            for k in range(2*(j+w),N-i,4*(j+w)):
                l=i+k
                ac[l]+=2048*j*(j+w)
                s0[l]+=2048
                s1[l]-=4096*l
                s2[l]+=8192*i*k
                d0[l]-=1024*w
                d1[l]+=2048*((j+w)*i-j*k)
    Asq[w]=Asq[w]+ac
    Bsq[w]=Bsq[w]+s0*sq(L)+s1*L*T+s2*sq(T)
    AB[w]=AB[w]+d0*L+d1*T
aa=[D*As[i]+Asq[i] for i in range(3)]
bb=[D*Bs[i]+AB[i] for i in range(3)]
cc=[D*sq(V)*Cs[i]+Bsq[i] for i in range(3)]
h=45*one+6*T
p1=49*h; p2=8820*one; p=p1*p2
K=[one,one,p1,one,p2,one]
M=[[zero() for i in range(8)] for j in range(8)]
labels=(0,-1,1)
for i,s in enumerate(labels):
    for j,t0 in enumerate(labels):
        ii,jj=2*i,2*j
        l=abs(s-t0)
        M[ii][jj]=K[ii]*K[jj]*cc[l]
        M[ii+1][jj+1]=aa[l]
        M[ii][jj+1]=M[jj+1][ii]=(1 if s<t0 else -1)*K[ii]*bb[l]
J=90*T*sq(T)
M[0][6]=M[6][0]=alpha*J;M[1][7]=M[7][1]=J
Q0=[[zero(),zero()],[zero(),p*sq(J)]]
e=T-U
f1=-90*e*sq(e)
f2=-135*sq(e)
for row,j,fi,pi,n,v in [(2,-3,p2,p1,225*(245*one-h),45),(4,5,p1,p2,15625*29*one,-125)]:
    # N^{-1} entries n/pi, v/3, 0; derivatives scaled by J
    M[row][row]=M[row][row]+D*sq(alpha)*n*pi
    M[row][row+1]=M[row+1][row]=M[row][row+1]+D*alpha*P(t*v//3 for t in pi)
    assert all(x%j==0 for P0 in (f1,f2) for x in P0)
    B=[[zero(),P(x//j for x in f1)],[f1,P(x//j for x in f2)]]
    Bi=[]
    for i,(x,y) in enumerate(B):
        assert all(t*v%3==0 for P0 in (x,y,pi) for t in P0)
        u=n*x+pi*P(t*v//3 for t in y)
        w=P(t*v//3 for t in x)
        Bi.append((u,w))
        M[row][6+i]=M[6+i][row]=-1*alpha*u
        M[row+1][6+i]=M[6+i][row+1]=-1*w
    for i,(x,y) in enumerate(B):
        for k,(u,w) in enumerate(Bi):
            Q0[i][k]=Q0[i][k]-49*fi*(x*u+y*pi*w)
from functools import lru_cache
@lru_cache(None)
def det(cols,last=0):
    if not cols:return one
    i=len(cols)-1
    if i==6:i+=last
    ans=zero()
    for j,c0 in enumerate(cols):
        if any(M[i][c0]):
            term=M[i][c0]*det(cols[:j]+cols[j+1:])
            ans=ans-term if (j+i-last)%2 else ans+term
    return ans
six=tuple(range(6))
d4=det(six[:4]);d6=det(six)
def coord(i,j):return Q0[i][j]*d6-49*p*D*det(six+(6+j,),i)
Y=49*sq(J)*p*d6; X=coord(0,0);Z=coord(0,1);F=coord(1,1)
assert Z==coord(1,0)
assert not any(Y[:6]) and Y[6]>0
assert not any(X[:7]) and not any(Z[:6])
def power(a,n):
    out=one
    for _ in range(n):out=out*a
    return out
B0=100000*power(T,7)
W=B0
for j,c0 in enumerate([-23013,389511,-1694918,3623766,-3892789,1628515]):
    W=W+c0*power(e,j+2)*power(T,5-j)
R=X*Y*B0*(T*L*z.d()-z*(T*L.d()+2*sq(L)))-(X.d()*Y-X*Y.d())*B0*T*L*z+4*sq(z)*W*sq(Y)*T*L-4*z*sq(z)*sq(T)*sq(Y)*B0
S=2*z*X*Y*sq(B0)*F-2*z*sq(W)*Y*sq(Y)+X*sq(Y)*(W.d()*B0-W*B0.d())+X*sq(B0)*(Z.d()*Y-Z*Y.d())
H=5*X*B0*R+2*sq(z)*sq(T)*(5*one-2*T)*S
for name,f in zip("D46XRH",(D,-1*d4,d6,X,R,H)):
    first=next(i for i,x in enumerate(f) if x)
    assert first<=23 and f[first]>=1
    b=[x<<128 for x in f[first:]]
    for steps in range(31):
        if min(b)>=0:break
        for i in range(1,len(b)): b[i]+=b[i-1]*7//2
        assert b[-1]>=0
    assert min(b)>=0
    print(name,first,steps)
