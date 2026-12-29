"""Exact check for the extra corner in 10-window.md."""
import runpy
from pathlib import Path

tools = runpy.run_path(str(Path(__file__).with_name("10-window.py")))
coeff, bern = tools["coeff"], tools["bern"]


def numerator(t, u, v):
    e, f, w = t * (1+t), t * (1-t), 1 + t*t
    d, g = 1-t, 1+t
    y = f + (e-f)*u
    h = 1-v+t*v
    z = -f*h+(g+f)*t*v
    a = (d-y)*(d*h+z)
    b = (e-y)*(e*h+z)
    c = (g+y)*(g*h-z)
    return h*((d-f)*d**2*b*c+(e-f)*e**2*a*c+(g+f)*g**2*a*b)-2*w*a*b*c


def check(j,i,k):
    def polynomial(t):
        return bern(lambda u: bern(lambda v: numerator(t,u,(v+j)/3),3)[k],3)[i]
    v = coeff(polynomial,17)
    q = [0]*16
    for l in range(17,1,-1):
        q[l-2] = -v[l]
        v[l-2] += v[l]
        v[l-1] -= 2*v[l]
    if v[0] == v[1] == 0:
        controls = bern(lambda x: sum(q[l]*(x*5/12)**l for l in range(16)),15)
    else:
        controls = bern(lambda x: polynomial(x*5/12),17)
    assert min(controls) >= 0
    return max(controls) > 0


for j in range(3):
    results = [[check(j,i,k) for k in range(4)] for i in range(4)]
    assert any(r[0] and r[-1] for r in results)
    print(j, sum(map(sum,results)))
