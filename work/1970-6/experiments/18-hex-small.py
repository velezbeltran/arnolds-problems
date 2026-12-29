"""Moment upper bounds via the monotone angular speeds."""
from pathlib import Path
from runpy import run_path
from math import factorial

helpers = run_path(str(Path(__file__).with_name("18-deltoid.py")))
I, S, endpoint = (helpers[key] for key in ("I", "S", "endpoint"))


def reciprocal(x, hexagon):
    if hexagon:
        r = (1+2*x).root()
        z = (r+3)*(r+3)*(r+3)*(r-1)/(16*r*r*r)
        c = (12*r*r*r).root()/12
    else:
        r = (1-2*x).root()
        z = (3+r)*(3+r)*(3+r)*(1-r)/((3-r)*(3-r)*(3-r)*(1+r))
        c = (3*(3-r)*(3-r)*(3-r)*(1+r)).root()/12
    return 1/(c*endpoint(z.root().a)[0])


for k in (2, 4):
    total = I(0)
    for h in (False, True):
        x = I(4) if h else I(1)/2
        for _ in range(32):
            x = x/2
            v = reciprocal(x,h)
            term = x
            for _ in range(k+1):
                term = term*v
            total = total + term*(1 if h else 2)
        tail = x * sum(factorial(k+1)//factorial(j)*31**j * 2**(k+1-j)
                       for j in range(k+2))
        total = total + tail*(1 if h else 2)
    average = total*4/29
    print(k, average.b)
    assert average.b < (8 if k==2 else 160)*S
