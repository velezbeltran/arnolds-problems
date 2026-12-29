"""Exact directional Wronskian certificate at m=200. Python 3."""
from fractions import Fraction as F
from pathlib import Path
from runpy import run_path

# Reuse the trace and tail tests on exactly this input.
support = run_path(str(Path(__file__).with_name("06-christoffel.py")))
m, d = 200, F(481,25)
l = d*(m-d)-1
X, U, V = F(-61367,1000), F(-417,125), F(1,2)
support["example"](l,m,X,U,V,d-m,-d,40,16,250)
assert -20 < -d < -17 and d-m < -170
assert 232**2 < m*m-4+4*l < 234**2
assert X+U < 0 < X+U+216*V < X+U+217*V
assert X-U+d*V < 0 < X-U+(m-d)*V

def values(z):
    # Binary coordinate (u,v)=(1+z,20(z-1)).
    u, v = 1+z, 20*(z-1)
    w = (u*u-v*v, 2*u*v)
    add, mul, inv, sc = (support[k] for k in ("add","mul","inv","sc"))
    f = mul(w, inv((l,m)))
    br, bi = sc(-1, mul(f, inv((l,m))))
    y, x = add((X*u*u,0), mul(f,(U,-V)))
    A, B, C, D = u*u+br, -bi, -br, bi
    p, q, r = B*B-A*C, B*C-A*D, C*C-B*D
    delta = q*q-4*p*r
    H = p*x*x+q*x*y+r*y*y
    J = (A*x*x+2*B*x*y+C*y*y)*(q*x+2*r*y)-(B*x*x+2*C*x*y+D*y*y)*(2*p*x+q*y)
    return H, J, delta

def interpolate(values):
    y = list(values)
    out = [F(0)]*len(y)
    basis = [F(1)]
    for j in range(len(y)):
        for k,b in enumerate(basis):
            out[k] += y[0]*b
        y = [c-b for b,c in zip(y,y[1:])]
        basis = [(b-j*c)/(j+1) for b,c in zip([0]+basis,basis+[0])]
    return out

H,J,D = map(interpolate,zip(*map(values,range(13))))
assert not any(H[9:]+D[9:])
def column(g):
    return [sum((2*j-3*i)*H[i]*g[j] for i in range(9)
                for j in range(len(g)) if i+j == k+1) for k in range(19)]
cols = [column(J)]+[column([F(0)]*j+D[:9]) for j in range(5)]

def dot(x,y):
    return sum(u*v for u,v in zip(x,y))

# Project this integer vector orthogonally off the six columns.
seed = [1000000,-753172,560619,-409965,293203,-196401,132751,-85647,49028,
        -32139,6894,4727,-31876,65440,-116991,198890,-310058,435983,-596762]
G = [[dot(u,v) for v in cols]+[dot(u,seed)] for u in cols]
for i in range(6):
    assert G[i][i]>0
    G[i] = [a/G[i][i] for a in G[i]]
    for j in range(6):
        if i != j:
            G[j] = [a-G[j][i]*b for a,b in zip(G[j],G[i])]
coef = [r[-1] for r in G]
w = [a-dot(coef,b) for a,b in zip(seed,zip(*cols))]
assert all(dot(w,v)==0 for v in cols)
for i in range(18):
    for r,s in [(19,15),(15,19)]:
        assert (-1)**i*(r*w[i]+s*w[i+1])>0
print("Wronskian separation passed")
