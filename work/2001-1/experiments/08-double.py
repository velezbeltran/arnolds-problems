"""Binary square obstruction in 08-double.md. Python 3.10+, assertions on."""
if not __debug__:
    raise RuntimeError("Enable assertions.")
from math import gcd


def trim(p):
    while p and not p[-1]: p.pop()
    return p
def add(a,b):
    c=[0]*max(len(a),len(b))
    for i,u in enumerate(a): c[i]+=u
    for i,u in enumerate(b): c[i]+=u
    return trim(c)
def scale(a,b):
    return trim([v*b for v in a])
def sub(a,b):
    return add(a,scale(b,-1))
def mul(a,b):
    c=[0]*(len(a)+len(b))
    for i,u in enumerate(a):
        for j,v in enumerate(b):
            c[i+j]+=u*v
    return trim(c)
def primitive(a):
    if not a: return []
    g=gcd(*a)
    if a[-1]<0:g=-g
    return [u//g for u in a]
def rem(a,b):
    while a and len(a)>=len(b):
        a=primitive(sub(scale(a,b[-1]),[0]*(len(a)-len(b))+scale(b,a[-1])))
    return a
def common(a,b):
    while b: a,b=b,rem(a,b)
    return primitive(a)

# D=32 U V^2 clears the coefficients of the scaled P and H.
# p0 and p2 below omit a factor e, with e^2=E.
X=[0,1]
U=[3,8,8]
V=[-1,-16,-24]
T=[3,14,12]
t=[9,28,24]
w=[1,2]
L=mul(U,V)
E=scale(mul(T,L),2)

p3=scale(mul(add(t,scale(X,8)),mul(L,V)),4)
assert all(a%3==0 for a in p3)
p3=[a//3 for a in p3]
p2=scale(mul(sub(U,scale(mul(X,w),8)),V),4)
p1=sub(scale(mul(mul(L,V),t),2),scale(mul(mul(w,T),L),32))
p0=scale(mul(w,add(scale(V,3),scale(mul(T,U),2))),-4)
H=mul(mul(L,V),t)
# y polynomials with coefficients in Z[X]+eZ[X], e²=E
def plus(a,b):
    return add(a[0],b[0]),add(a[1],b[1])
def times(a,b):
    return add(mul(a[0],b[0]),mul(E,mul(a[1],b[1]))),add(mul(a[0],b[1]),mul(a[1],b[0]))
def sc(a,b):return scale(a[0],b),scale(a[1],b)
def prod(*args):
    a=[([1],[])]
    for b in args:
        c=[([],[])]*(len(a)+len(b)-1)
        for i,u in enumerate(a):
            for j,v in enumerate(b):c[i+j]=plus(c[i+j],times(u,v))
        a=c
    return a
def diff(a):return [sc(v,i) for i,v in enumerate(a) if i]
def combine(*terms):
    a=[([],[])]*max(len(y) for x,y in terms)
    for x,y in terms:
        for i,v in enumerate(y):a[i]=plus(a[i],sc(v,x))
    return a
P=[([],p0),(p1,[]),([],p2),(p3,[])]
A=[([-1],[]),([],[]),([1],[])]
M=[([1],[]),([],[]),([2],[])]
h=[(H,[])]
K=combine((16,prod(P,P)),(-24,prod(h,A,diff(A),P)),(24,prod(h,A,A,diff(P))),(-36,prod(h,h,A,A,M)))
g=diff(K);l=diff(g);j=diff(l);i=diff(j)
Z=combine((8,prod(K,K,K,i)),(-16,prod(K,K,g,j)),(-12,prod(K,K,l,l)),(36,prod(K,g,g,l)),(-15,prod(g,g,g,g)))
assert not Z[0][1] and not Z[1][0]
factor=t
for v in [U]*4+[V]*6:
    factor=mul(factor,v)
assert common(primitive(Z[0][0]),primitive(Z[1][1]))==primitive(factor)
assert common(T,V)==[1]
print("Orders 0,1. GCD = U^4 V^6 (9+28X+24X^2).")
