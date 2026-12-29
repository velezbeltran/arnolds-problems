"""Five positive islands of the line-splitting model. Rational arithmetic only."""
from fractions import Fraction as Q
from math import comb

if not __debug__:
    raise RuntimeError("Keep assertions enabled")
t,u,w,eps=map(Q,("0.201","0.2","0.21","1e-12"))
def H(z,y):
    A=y-t+2*y*z
    B=z*z+z+(y-t)*(y-u)
    C=(y-t)*(y-u)**2+(2*y-t-u)*z+eps*(w-y)
    return A*C-B*B

def certify(f,a,b,depth=0):
    # quartic Bernstein ordinates from values at equally spaced points
    x0,x1,x2,x3,x4=[f(a+(b-a)*j/4) for j in range(5)]
    l=256*x1-81*x0-x4
    m=16*x2-x0-x4
    r=256*x3-x0-81*x4
    # l=108B1+54B2+12B3, m=4B1+6B2+4B3, r=12B1+54B2+108B3
    B2=(30*m-l-r)/72
    B1=(m-6*B2)/8+(l-r)/192
    B3=(m-6*B2)/8-(l-r)/192
    if max(x0,B1,B2,B3,x4)<0:
        return 1
    assert max(x0,x2,x4)<0 and depth<20,(a,b,x0,x2,x4)
    c=(a+b)/2
    return certify(f,a,c,depth+1)+certify(f,c,b,depth+1)

q=Q(1,4)
for lo,hi,y in [(Q(-1),Q(0),Q('-.5')),(u,Q(2),Q('.3'))]:
    print("lower",lo,hi)
    for wall in [lo,hi]:
        print(certify(lambda z:H(z,wall),Q(-5),-q))
    for wall in [Q(-5),-q]:
        print(certify(lambda y:H(wall,y),lo,hi))
    print(float(H(Q(-1),y)))
    assert lo<y<hi and H(Q(-1),y)>0

walls=[]
for a,b in [('0','.05'),('.1','.16'),('.23','.25')]:
    a,b=Q(a),Q(b)
    f=lambda y:2*y*(y-u)**2+u-t
    assert f(a)*f(b)<0
    for j in range(45):
        c=(a+b)/2
        if f(a)*f(c)<=0:b=c
        else:a=c
    walls.append((a+b)/2)
walls.insert(2,t-10000*eps)
for y in walls:
    mu=1+2*t*u-2*y*y-2*q+q*q
    v=(y-t)*(2*y*(y-u)**2+u-t)+2*y*eps*(w-y)
    print("upper wall",float(y),float(H(0,y)+v*v/(4*mu)))
    assert mu>0 and 4*mu*H(0,y)+v*v<0
for z in [-q,q]:
    print(certify(lambda y:H(z,y),Q(0),q))
for i,(z,y) in enumerate([('-.00005','.1'),('.00001','.18'),('-.00001','.22')]):
    z,y=Q(z),Q(y)
    print(float(H(z,y)))
    assert -q<z<q and walls[i]<y<walls[i+1] and H(z,y)>0

# Exterior discriminant. At x=1 the coefficient of x^(5-j)y^j
# in 20G is coeff[j], the coefficient of s^j in the product.
coeff=[Q(1)]
for c in map(Q,(".42",".104","3.85",".109","56")):
    coeff=[c*k+l for k,l in zip(coeff+[Q(0)],[Q(0)]+coeff)]
def angular(s):
    A=sum(coeff[j]*(5-j)*(4-j)*s**j for j in range(4))
    B=sum(coeff[j]*(5-j)*j*s**(j-1) for j in range(1,5))
    C=sum(coeff[j]*j*(j-1)*s**(j-2) for j in range(2,6))
    return C*(A-2*s*B+s*s*C)
for j,s in enumerate(map(Q,("-35","-20","-5","-1","-.4","-.18","-.1","1","4"))):
    assert (-1)**j*angular(s)>0
print("exterior passed")
