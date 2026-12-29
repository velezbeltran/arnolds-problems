"""Rational checks for exterior axis estimates in attempts/19-margin.md."""
import runpy
from pathlib import Path

base = runpy.run_path(str(Path(__file__).with_name("16-diagonal.py")))
point, I, S, k0 = (base[name] for name in ("point", "I", "S", "k0"))


# n, lower and upper endpoints in hundredths, Chebyshev coefficients
rows = (
    (5,290,320,[-231206,-156226,28366,-49791]),
    (5,320,340,[-234836,-169307,45317,-48127]),
    (5,340,360,[-266685,-149571,52879,-52355,9210,-5441]),
    (5,360,370,[-283470,-140396,59381,-57905,17856,-10406,2767,-726]),
    (5,369,384,[-279370,-146309,66114,-53126,15004,-6727,1057]),
    (5,384,390,[-285069,-144519,68196,-53149,15656,-6556,829]),
    (5,390,393,[-289120,-142031,69071,-53722,16835,-7094,1104]),
    (9,290,393,[-205906,-249909,-21252,-67138]),
)


def cheb(k, s, co):
    x = 1-34*(k-s)/((k+3)*(14-s))
    dx = -34*(s+3)/((k+3).sq()*(14-s))
    prev, curr, dprev, dcurr = I(1), x, I(0), dx
    f, df = co[0]+co[1]*x, co[1]*dx
    for v in co[2:]:
        dprev, dcurr = dcurr, 2*x*dcurr+2*dx*curr-dprev
        prev, curr = curr, 2*x*curr-prev
        f, df = f+v*curr, df+v*dcurr
    return I(1)/2+f/1000000, df/1000000


def initial(n, lower, k):
    if n == 9:
        return -I(2)/100, I(0)
    return 1/(4*k)+I(32 if lower>=369 else 20)/1000, -1/(4*k.sq())


def verify(lo, hi):
    a = I(lo, hi)
    e = 1-a
    kl, el, ul = point(lo)
    kh, eh, uh = point(hi)
    k, E, u = I(kh.a, kl.b), I(eh.a, el.b), I(uh.a, ul.b)
    ja = a*(2*E-k)/(1-a.sq()) if hi < S else I(-S, 0)
    adot = -a/E
    Edot = ja*adot
    masslog = 1/k-1/E+a*ja/E.sq()
    P = 2*a.sq()/((1+a)*E.sq())+2*e/k.sq()
    if P.a <= 0:
        return False
    dP = 2*a*adot*(2+a)/((1+a).sq()*E.sq())-4*a.sq()*Edot/((1+a)*E*E.sq())-2*adot/k.sq()-4*e/(k*k.sq())
    B = (-adot+e*masslog-e*dP/P)/P
    eT = k0.sq()/(2*(1+a)*k.sq())


    if k.b < 212*S//100:
        return True
    if e.a <= 0:
        return False
    R, T = e/P, eT/e
    for j, c, d in ((3,I(112)/100,I(290)/100), (7,I(1),I(6))):
        F = c-d/k
        if k.b < 290*S//100:
            continue
        potential = j*k0/(j*k0+40*k/100)
        charge = max((I(25)/24*j*k0/(j*k0+42*k/100)).b, (I(50)/49*potential).b)
        if (j*j*T-F.sq()/R-d/k.sq()-masslog*F).a <= charge:
            return False
        if k.a <= 393*S//100:
            flux = I(96*S//100,98*S//100)*2*k*a*F/(k0*E)
            if flux.b >= (160 if j == 3 else -100)*S//1000:
                return False
            scale = I(96*S//100,98*S//100)*2*k*a*R/(k0*E)
            if scale.a <= 2*S or scale.b >= 290*S//100:
                return False
    for n, lower, upper, co in rows:
        t, s = I(lower)/100, I(upper)/100
        if k.b < t.a:
            continue
        trials = []
        if k.a <= s.b:
            trials.append(initial(n, lower, k))
        if k.b >= s.a and k.a <= 14*S:
            trials.append(cheb(k, s, co))
        if k.b >= 14*S:
            trials.append((I(1)/2, I(0)))
        for lam, dl in trials:
            c = I(50)/49 if lower >= 369 else I(25)/24
            Q = n*n*T-c-R*(lam.sq()+dl)-B*lam
            G = B+2*R*lam-c*k
            dist = n*t-k
            if (G+Q*I(max(dist.a,0),max(dist.b,0))).a <= 0:
                return False
            if n == 9:
                if Q.a <= 0:
                    return False
            else:
                dist = n*s-k
                if (G+Q*I(max(dist.a,0),max(dist.b,0))).a <= 0:
                    return False
    return True


def count(lo, hi, depth):
    if verify(lo, hi):
        return 1
    if depth == 0:
        raise ValueError((lo, hi))
    mid = (lo+hi)//2
    return count(lo, mid, depth-1)+count(mid, hi, depth-1)


if __name__ == "__main__":
    assert point(S//2**22)[0].a >= 15*S
    for n, lower, upper, co in rows:
        s = I(upper)/100
        assert initial(n, lower, s)[0].a > cheb(s, s, co)[0].b
        assert cheb(I(14), s, co)[0].a > S//2
    endpoints = sorted([S//2**j for j in range(23)])
    print(sum(count(a, b, 25) for a, b in zip(endpoints, endpoints[1:])), "boxes passed")
