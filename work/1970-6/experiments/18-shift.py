"""Integer interval certificate for the negative first order in the hexagon."""
from pathlib import Path
from runpy import run_path

helper = run_path(str(Path(__file__).with_name("18-deltoid.py")))
I, S, endpoint = (helper[key] for key in ("I", "S", "endpoint"))
pi = I(3141592653589793238*S//10**18, 3141592653589793239*S//10**18)


def mid(x):
    n = (x.a+x.b)//2
    return I(n,n)


def hull(x, y):
    return I(min(x.a,y.a), max(x.b,y.b))


def ag(z):
    a = z.root()
    return I(endpoint(a.a)[0].a, endpoint(min(a.b,S))[0].b)


def field(r):
    x = (r*r - 1)/2
    B = r*r*(3-r)*(1+r)/4
    z = (r+3)*(r+3)*(r+3)*(r-1)/(16*r*r*r)
    a = z.root()
    lo, p0 = endpoint(a.a)
    hi, p1 = endpoint(min(S, a.b))
    speed = (12*r*r*r).root()*I(lo.a,hi.b)/12
    L = 3*x/(2*r*r)
    F = (3-r)*(3-r)*(1+r)/(2*r*r*(r+3))
    Y = 1 - L - F*I(p0.a,p1.b)/2
    BG = x*x + r*(r*(1+r)*(Y-1) + 2*x).sq()/3
    V = speed/(speed + I(freq)/100)
    if r.a==S or r.b==3*S:
        return x,B,speed,Y,BG,V,I(0,4*S),speed.sq()
    tau = pi*ag((r-1)*(r-1)*(r-1)*(r+3)/(16*r))/(2*ag((3-r)*(r+1)*(r+1)*(r+1)/(16*r)))
    assert tau.b <= 10*S
    t = tau.sq()
    term = total = I(1)
    for i in range(1,19):
        term = term*t/((2*i)*(2*i-1))
        total = total+term
    f = I(12).root()/I(total.a,total.b+term.b)
    if freq < 49 and x.a > 0:
        # Apply Schur improvement only where the interval factors are positive.
        p = I({33:78,34:82,40:87}[freq])/100
        d = x.sq()/BG
        delta = (3-r).sq()/(4*r*r)
        t = I(p0.a,p1.b)
        A = 1-p*d
        D = (1-d)*t
        H = delta*(1-t)
        if (A-D).a > 0 and (A-H).a > 0:
            gr = (1-p)*D/(A-D)
            gt = (1-p)*H/(A-H)
            BG = BG/(1+I(max(0,gr.a),max(0,gr.b)))
            speed2 = speed.sq()*(1+I(max(0,gt.a),max(0,gt.b)))
            return x,B,speed,Y,BG,V,f,speed2
    return x,B,speed,Y,BG,V,f,speed.sq()


def X(k):
    return (I(k,k).sq()-1)/2


def visit(a, b, c, d, depth=0):
    if depth > 55:
        raise ArithmeticError(a,b,c.a,d.a)
    r = I(min(a,b),max(a,b))
    x,B,speed,Y,BG,V,f,speed2 = field(r)
    G = BG/B
    W = speed2/B-V
    dx = X(b)-X(a)
    eps = I(2)/1000 + x*x/(600*B) if freq > 34 else I(1)/2000 + x*x/(2100*B)
    u = mid(c + dx*(eps-W-c*Y+G*c*c)/x)
    v = mid(d + dx*(-V*f-d*Y+G*c*d)/x)
    C, D = hull(u,c),hull(v,d)
    den = dx if a<b else -dx
    dc = (u-c)/den if a<b else (c-u)/den
    dd = (v-d)/den if a<b else (d-v)/den
    A = W+C*Y+x*dc-G*C.sq()
    H = V*f+D*Y+x*dd-G*C*D
    if A.a > 0 and H.sq().b < A.a//80 and A.b<3*eps.b:
        cost = den*(V*f.sq()+D.sq()*G+H.sq()/A)/speed
        return u,v,cost,1
    m = (a+b)//2
    c,d,cost,count = visit(a,m,c,d,depth+1)
    c,d,extra,n = visit(m,b,c,d,depth+1)
    return c,d,cost+extra,count+n


if __name__=="__main__":
    for freq in (56,49,40,34,33):
        a = S+S//(10**6 if freq != 33 else 10**9)
        b = 3*S-S//2000
        c0 = I(1)/5 if freq >=49 else I(35)/100
        c1 = I(36)/100
        pre = I(0)
        for r,c in ((I(S,a),c0),(I(b,3*S),c1)):
            x,B,speed,Y,BG,V,f,speed2=field(r)
            A=speed.sq()+B*(c*Y-V)-c*c*BG
            assert A.a>0
            mass=I(8)*X(a).root() if r.a==S else (4-X(b))/speed
            pre=pre+mass*(V*f.sq()+B*(V*f).sq()/A)
        l,s,L,n=visit(a,2*S,c0,I(0))
        t,u,T,m=visit(b,2*S,c1,I(0))
        speed=field(I(2))[2]
        gain=X(2*S)*(s-u).sq()/((l-t)*speed)
        assert (field(I(2))[6]+(s-u)/(l-t)).b < 0
        assert (gain-L-T-pre).a > {56:185,49:170,40:158,34:157,33:156}[freq]*S//10
        print(freq,n,m,(gain-L-T-pre).a,flush=True)
