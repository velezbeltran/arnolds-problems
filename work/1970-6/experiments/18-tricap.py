"""1970-6. Triangle first harmonic in the shifted, projected form."""
from pathlib import Path
from runpy import run_path

helper = run_path(str(Path(__file__).with_name("18-shift.py")))
I, S, endpoint, pi, ag = (helper[k] for k in ("I","S","endpoint","pi","ag"))


def trial(r,index):
    c = {45:(-5887,-2474,1308,-633,263,-103,37),
         54:(-5764,-2522,1199,-580,237,-94,31),
         60:(-5650,-2474,1015,-490,173,-64,12)}[index]
    t = 1-2*r*r
    a,b,da,db = I(1), t, I(0), I(4)
    y = c[0]*a+c[1]*b
    dy = c[1]*db
    for n in c[2:]:
        a,b,da,db = b,2*t*b-a,db,8*b+2*t*db-da
        y,dy = y+n*b,dy+n*db
    return y/10000,dy/10000


def bound(r,p,w0,w1,edge_test=False):
    x = (1-r*r)/2
    m = 16*r*r*r/((3-r)*(3-r)*(3-r)*(1+r))
    z = (3+r)*(3+r)*(3+r)*(1-r)/((3-r)*(3-r)*(3-r)*(1+r))
    a = z.root()
    lo,p0 = endpoint(a.a)
    hi,p1 = endpoint(min(S,a.b))
    v = I(lo.a,hi.b)
    P = I(p0.a,p1.b)
    omega = (3*(3-r)*(3-r)*(3-r)*(1+r)).root()*v/12
    if edge_test:
        return omega
    if omega.b <= w0.a:
        return I(0)
    # The dot derivative means r*d/dr.
    h = (3-r)*(1+r)/4
    dh = r*(1-r)/2
    g = 3 + 3*r/(3-r) - r/(1+r)
    vp = -P*m*g/(2*z)
    dP = g*((1-2*P)-m*P.sq()/z)/2
    u0 = 1/(2*h)
    u1 = 4*r/(x*(9-r*r))
    u = u0+u1*P
    du = -u0*dh/h + u1*(dP+P*(1+r*r/x+2*r*r/(9-r*r)))
    J = 2+r*(1+r)*u
    d = 1/(1+r*J.sq()/3)
    dd = -d.sq()*r*(J.sq()+2*J*r*((1+2*r)*u+(1+r)*du))/3
    C = (1-d)*P
    dC = (1-d)*dP-dd*P
    H = r*(1-P)/h
    L = 1-p*d
    if min((L-C).a,(L-H).a)<=0:
        return None
    lr = 1+(1-p)*C/(L-C)
    dr = (1-p)*(dC*L+C*p*dd)/(L-C).sq()
    R = h*d*lr
    dR = (dh*d+h*dd)*lr+h*d*dr
    T = omega.sq()*(1+(1-p)*H/(L-H))/h
    k,dk = trial(r,p.a*100//S)
    Q = 1-2*R*u-dR*u-R*du+2*k*u
    if Q.b>0:
        return None
    A = T-k.sq()/R+r*r*(-dk+k*u-Q/I((1-w0/omega).b,(1-w0/omega).b))
    if A.a<=0:
        return None
    # Scaled derivative of the affine coefficient.
    A0 = (3-r).sq()*(1+r)*v.sq()/(6*x*(3+r))
    dA0 = A0*(-2*r/(3-r)+r/(1+r)+2*vp+r*r/x-r/(3+r))
    if r.b<=S//100:
        f2 = I(0,12*S)
        th = I(S-2*r.sq().b,S)
    else:
        if m.a<=0:
            return None
        tau = pi*v/(3*ag(m))
        if tau.b>10*S:
            return None
        t = tau.sq()
        term = total = I(1)
        for i in range(1,19):
            term = term*t/((2*i)*(2*i-1))
            total = total+term
        sech2 = 1/I(total.a,total.b+term.b).sq()
        if sech2.b>=S:
            return None
        th = (1-sech2).root()
        f2 = 3*sech2/r.sq()
    f1 = -A0*th
    df1 = -dA0*th+A0.sq()*(1-th.sq())
    b = T+dR*f1+R*df1-R*f1*(f1-r*r*u)
    net = f2*(b.sq()/A-T-R*f1.sq())/omega
    if omega.a <= w1.b:
        net = I(max(0,net.a),max(0,net.b))
    return net


def split(a,b,p,w0,w1,depth=0):
    if depth>40:
        raise ArithmeticError(a,b,depth)
    if depth>=7:
        value = bound(I(a,b),p,w0,w1)
        if value is not None and (value.b-value.a < S//(8 if p.a==45*S//100 else 4) or value.b <= 0 and b <= S//100):
            return value*(I(b,b).sq()-I(a,a).sq())/2,1
    m = (a+b)//2
    first,n = split(a,m,p,w0,w1,depth+1)
    second,j = split(m,b,p,w0,w1,depth+1)
    return first+second,n+j


if __name__=="__main__":
    for t,w,z in ((60,40,49),(54,34,40),(45,33,34)):
        p,w0,w1 = I(t)/100,I(w)/100,I(z)/100
        edge = 983*S//1000
        assert bound(I(edge,edge),p,w0,w1,True).b < 33*S//100
        total,n = split(0,edge,p,w0,w1)
        assert total.b < {45:156,54:69,60:0}[t]*S//1000
        print(t,n,total.b,flush=True)

