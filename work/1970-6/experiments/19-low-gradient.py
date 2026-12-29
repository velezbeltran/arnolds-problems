"""Rational trace-gradient bounds for 19-low-gradient.md."""
import runpy
from pathlib import Path

base = runpy.run_path(str(Path(__file__).with_name("16-diagonal.py")))
point, I, S, p = (base[name] for name in ("point","I","S","k0"))


def decay(x):
    # exp(-x), via exp(x/128) with x/128 below 1/2
    assert 0 <= x.a <= x.b <= 64*S
    t = x/128
    q = I(S, 2*S)
    for j in range(19,0,-1):
        q = 1+t*q/j
    q = 1/q
    for j in range(7):
        q = q.sq()
    return q


def total():
    k, e, _ = point(S//10)
    assert k.b < 373*S//100 and e.a > 988*S//1000
    assert (404*decay(I(k.b,k.b))).a > 10*S
    rest = 0
    first = 0
    for i in range(373,2400):
        K = I(i*S//100,(i+1)*S//100)
        g = p/K
        et = decay(I(S,1003*S//1000)*g*p)
        f = I(S,1023*S//1000)*g.sq()
        mu = 409*decay(K)*K/(100*p.sq())
        high = i >= 800
        factor = mu*(15 if high else 3)
        eta = I(14 if high else 10)/100
        w = et
        for j in range(1,76,2):
            if j > 1:
                w = w*et.sq()
                if i < 400:
                    continue
            if j == 1:
                rho = eta*K.sq()*100/212
            elif j == 3:
                rho = K*K.sq()*10/335
            elif j%4 == 1:
                rho = eta*K.sq()/2
            elif i+1 < 146*j:
                continue
            else:
                rho = 8*K*K.sq()/(35*j*j)
            den = 1+w.sq()
            sech = 2*w/den
            tau = (1-w.sq())/den
            U2 = (2*g*sech).sq()
            L = j*f*tau
            A = U2*(L-1/K).sq()
            B = 2*(j*g).sq()*U2*(L-2/K).sq()
            integrand = factor*rho*(A*1000/6+B*1000/16)
            if j == 1:
                first = max(first,(K*integrand).b)
            else:
                rest += integrand.b
    # log(20/19) < .0513
    print("j=1, other terms (units 1e-6, rounded up)",
          1+first*513*100//S, 1+rest*10000//S)
    assert 513*first+100*rest < 9990*S


if __name__ == "__main__":
    total()
