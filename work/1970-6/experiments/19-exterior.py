"""Rational checks for exterior axis estimates in attempts/19-exterior.md."""
import runpy
from pathlib import Path

base = runpy.run_path(str(Path(__file__).with_name("16-diagonal.py")))
point, I, S, k0 = (base[name] for name in ("point", "I", "S", "k0"))


# n, lower and upper endpoints in hundredths, Chebyshev coefficients
rows = (
    (5,212,300,[-73394,-318831,88406,-125333,18437,-20236]),
    (5,300,345,[-254720,-156472,35675,-52103,5507,-5853]),
    (5,345,360,[-271850,-163860,55050,-55443,10143,-5217]),
    (5,360,380,[-280613,-146981,62031,-53253,14432,-6638,728]),
    (5,380,393,[-280603,-149250,69149,-50466,13213,-4614]),
    (9,212,393,[-205906,-249909,-21252,-67138]),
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
        return I(0), I(0)
    cost = I(35)/1000 if lower >= 360 else I(0)
    return 1/(4*k)+cost, -1/(4*k.sq())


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
    if k.b >= 360*S//100 and k.a <= 393*S//100:
        if (2*k*a*R/(k0*E)).b >= 3*S:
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
            Q = n*n*T-1-R*(lam.sq()+dl)-B*lam
            G = B+2*R*lam-k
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
