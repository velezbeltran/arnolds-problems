"""Exact identities for 09-seven.md. Python 3, standard library. Run with assertions."""
from pathlib import Path
import runpy
from math import comb

inv = runpy.run_path(str(Path(__file__).with_name('10-wronskian.py')))['invariants']


def simplex(n, d):
    if n == 0:
        yield ()
    else:
        for j in range(d+1):
            for t in simplex(n-1, d-j):
                yield (j,) + t


def check():
    m = [(2,0,1)] + [(1,2-j,j) for j in range(3)] + [(0,3-j,j) for j in range(4)]
    count = 0
    for row in simplex(8, 6):
        a,p,q,r,l,b,c,d = row
        A,B,C,D,E = p*p,2*p*q-4*a*l,q*q+2*p*r-4*a*b,2*q*r-4*a*c,r*r-4*a*d
        I = C*C+12*A*E-3*B*D
        J = 72*A*C*E+9*B*C*D-27*A*D*D-27*B*B*E-2*C**3
        U,V = inv([dict(zip(m,row)),{},{}],0)
        assert (U,2*V)==(I,J)
        count += 1
    assert count == comb(14,6)
    print(count, "ternary/quartic samples passed")


if __name__ == '__main__':
    check()
