"""Directional Wronskian test. Same coefficient order as 10-directions.py."""
import sys
import runpy
from pathlib import Path
from itertools import permutations

e = runpy.run_path(str(Path(__file__).with_name("10-directions.py")))
combine, deriv, prod = (e[name] for name in ('combine','deriv','prod'))


def hessian(f):
    h = [[deriv(deriv(f,i),j) for j in range(3)] for i in range(3)]
    det = combine(*[(1 if j==(i+1)%3 else -1, prod(prod(h[0][i],h[1][j]),h[2][k]))
                    for i,j,k in permutations(range(3))])
    assert all(x%2==0 for x in det.values())
    return {m:-x//2 for m,x in det.items()}


def invariants(entries,t):
    u = combine((1,entries[0]),(2*t,entries[1]),(t*t,entries[2]))
    m = next((k for k in u if u[k]),None)
    if m is None:
        return 0,0
    # Fisher §7.2. Pencils at +1 and -1 recover both mixed terms.
    h = hessian(u)
    a = hessian(combine((1,u),(1,h)))
    b = hessian(combine((1,u),(-1,h)))
    six = combine((1,a),(-1,b),(-2,hessian(h)))
    A,r = divmod(six.get(m,0),6*u[m])
    assert not r
    twelve = combine((1,a),(1,b),(6*A-2,h))
    B,r = divmod(twelve.get(m,0),12*u[m])
    assert not r
    return A,B


def test(coeffs):
    q = e['entries'](coeffs)
    samples = [invariants(q,t) for t in range(25)]
    D = e['interpolate']([a**3-b**2 for a,b in samples])
    check = e['interpolate']([e['evaluate'](q,1,t,False) for t in range(25)])
    assert D==check or D==[-c for c in check]
    A = e['interpolate']([a for a,b in samples[:9]])
    B = e['interpolate']([b for a,b in samples[:13]])
    p = [0]*20
    for i,x in enumerate(A):
        for j,y in enumerate(B):
            if i+j:
                p[i+j-1]+=(2*j-3*i)*x*y
    p = e['primitive'](p)
    if not p:
        return 'identically zero'
    assert len(p)<=19
    infinity = 19-len(p)
    n,d = e['query'](p)
    total = n+infinity
    while len(d)>1:
        extra,d = e['query'](d)
        total += extra
    return dict(distinct=n+int(infinity>0),with_multiplicity=total)


if __name__=='__main__':
    if len(sys.argv)>1:
        print(test([int(x) for x in sys.argv[1:]]))
    else:
        for a in [
            [1,-37,-6,-52,9,-12,-19,-59,-4,41,-13,-25,64,-29,-11,9,-4,-2],
            [49,-85,30,299,-16,-34,-148,282,292,-11,223,-476,-1,-20,-12,106,-125,48],
            [-2880,0,4455,0,9600,0,495,8000,0,0,0,-8910,0,4800,0,-9600,0,4752],
        ]:
            print(test(a))
