"""Rational calculation in ../attempts/10-residues.md. Python 3.11+."""
from fractions import Fraction as F


def add(*ps):
    return [sum(p[i] for p in ps if i<len(p)) for i in range(max(map(len,ps)))]


def scale(a,p):
    return [a*x for x in p]


def mul(*ps):
    r=[1]
    for p in ps:
        r=add(*([0]*i+scale(c,p) for i,c in enumerate(r)))
    return r


a,c,d=[F(67,16),2],[0,0,1],[0,2,1]
D=add(mul(d,d,a,a),scale(-6,mul(d,a,c)),scale(4,mul(a,c,c,c)),
      scale(4,d),scale(-3,mul(c,c)))
r=F(-1,8)
E=[4,F(393,128),F(345,256),F(15,32),1]
assert D==scale(8,mul([0,1],[2,1],[-r,1],E))


def rem(p):
    while len(p)>4:
        p=add(p,[0]*(len(p)-5)+scale(-p[-1],E))[:-1]
    return (p+[0]*4)[:4]


def prod(*ps):
    return rem(mul(*ps))


def columns(p):
    return [prod(p,[0]*i+[1]) for i in range(4)]


def divide(p,q):
    # The prescribed pivots also check invertibility of q modulo E.
    m=[list(row) for row in zip(*columns(q),rem(p))]
    for i in range(4):
        assert m[i][i]
        m[i]=scale(F(1,m[i][i]),m[i])
        for j in range(4):
            if j!=i:
                m[j]=add(m[j],scale(-m[j][i],m[i]))
    ans=[row[-1] for row in m]
    assert prod(ans,q)==rem(p)
    return ans


def trace(p):
    return sum(col[i] for i,col in enumerate(columns(p)))


u=divide(add(c,scale(-1,mul(d,a))),scale(2,add(d,scale(-1,mul(c,c)))))
k=add(c,prod(d,u))
l=add([0,-2,-5],prod([-1,-10],u))
q=divide([1,0,1],prod(k,l))


def pair(t,w):
    assert F(67,16)+2*t+2*w+t*t*w*w==1+2*t*t*w+(2*t+t*t)*w*w==0
    return (t*t+(2*t+t*t)*w)*(-2*t-5*t*t+(-1-10*t)*w)


assert pair(-2,r)==F(-147,2) and pair(r,-2)==F(-651,4096)
v=[trace(prod(q,[0]*j+[1]))-int(j==0)-F(int(j==2),5)
   +5*(-2)**j/pair(-2,r)+(1+r*r)*r**j/pair(r,-2) for j in range(3)]
assert scale(43250764578385,v)==[-317980395126080,31824038540800,-51724363236032]
b=(v[1]+2*r)/(-2)
weights=[v[0]+2-b,v[2]+2*r*r-4*b,b,-2]
assert all(t<0 for t in weights)
print('Signed evaluation weights at 0, infinity, -2, -1/8:', *weights)
