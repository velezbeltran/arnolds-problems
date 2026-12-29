"""1970-6. Lower sum for the critical phase test, using only integers."""
from pathlib import Path
from runpy import run_path
data = run_path(str(Path(__file__).with_name("16-diagonal.py")))
I,S = data["I"],data["S"]
pi = I(3141592653589793238*S//10**18,3141592653589793239*S//10**18)
d = I(3).root()/2
D = pi.sq()/12-pi*d/12
J = 4*pi/9+d/3
t = ((3/(2*D)-2)*(2+6/(pi*J))).root()/2
l = 1/(1+t.sq()).root()
kap = d*l
C = 2*l/d
A = 2*t/(2+6/(pi*J))
la = 3*l*d/(2*D*pi)
b = 3*A/(pi*J)
CA = (2*pi/d)/(3*kap.sq())*5*pi.sq()/12
CR = (2*pi/d)/3
B = la.sq()*CA + b.sq()*CR
assert (B-6517*I(1)/1000).b<0 and (la.sq()*CA-6388*I(1)/1000).a>0
assert (l-84*I(1)/100).a>0 and (B*d/(2*pi)-I(9)/10).b<0
def exponential_lower(x,n=40):
    y = z = I(1)
    for j in range(1,n+1):
        y = y*x/j
        z += y
    return z
assert (exponential_lower(I(6216)/1000)-257*C).a>0
assert (exponential_lower(I(694)/1000)-2).a>0
assert (sum(I(1)/j for j in range(1,257))-8*I(69314)/100000-I(58)/100).b<0
atan = t
term = t
for j in range(1,33):
    term = -term*t.sq()
    atan += term/(2*j+1)
lead = 2*(la*A*2*pi*atan/kap+b*4*atan/3)-4*pi.sq()/9*(1+A.sq())
assert (lead+244*I(1)/100).b<0
c = (I(58)/100+3*I(694)/1000)/2-1
tot = I(0)
for j in range(1,601,2):
    tot += c*(2 if j%3==0 else 1)/(j*j)
    c -= I(1)/j + I(1)/(j+2)
assert (tot*36/(5*pi.sq())+176*I(1)/1000).b<0

def mul(u,v):
    a,b = u
    c,d = v
    return a*c-b*d,a*d+b*c


def add(u,v):
    return u[0]+v[0],u[1]+v[1]


def scale(u,t):
    return t*u[0],t*u[1]


E = [(I(1),I(0)),(-I(1)/2,d),(-I(1)/2,-d)]
unit = ((t.sq()-1)*l.sq(),2*t*l.sq())
powlist = [E[0],unit]
for j in range(2,257):
    powlist.append(mul(powlist[j//2],powlist[j-j//2]))
def coefficients(m):
    a = [mul(z,(I(0),-b/3)) for z in E]
    for j in range(3):
        dlt = m[(j+1)%3]-m[j-1]
        s = (dlt>0)-(dlt<0)
        v = scale(E[j],-s*la*pi/(6*kap))
        a[j-1] = add(a[j-1],v)
        a[(j+1)%3] = add(a[(j+1)%3],scale(v,-1))
    return a


def sq(v):
    return v[0].sq()+v[1].sq()


def partial():
    total = I(0)
    cp,cn = coefficients((1,0,0)),coefficients((-1,0,0))
    for n in range(2,257):
        r,s = powlist[n]
        for v,p,m in ((cp,(r,s),1),(cn,(r,-s),-1)):
            w = add(add(mul(v[0],p),add(v[1],v[2])),(-2*I(m)/(3*n),2*A/(3*n)))
            total += sq(w)/(n*n-1)
    for m in ((2,1,0),(1,2,0)):
        v = coefficients(m)
        u,t = (v[0],v[1]) if m[0]>m[1] else (v[1],v[0])
        for n in range(2,257):
            base = add(mul(u,powlist[n]),v[2])
            for j in range(1,n):
                total += sq(add(base,mul(t,powlist[j])))/(n*n-n*j+j*j-1)
    return total*3


if __name__=="__main__":
    val = partial()
    print(val.a)
    assert val.a>3645*S//100

