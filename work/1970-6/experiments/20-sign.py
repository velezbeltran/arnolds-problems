"""Independent rational Fourier check, Python 3. No external libraries.

All inner products are normalized by 4*pi**2. Each dictionary stores a
real cosine sum or a real sine sum in (x,y). Its signed Laurent array
represents Fourier coefficients of the sum (cos) or i times the sum (sin).
"""
from collections import defaultdict
from fractions import Fraction as Q


def expand(terms, sine):
    result = defaultdict(Q)
    for (x, y), coeff in terms.items():
        assert type(x) is type(y) is int
        result[x, y] += Q(coeff, 2)
        result[-x, -y] += Q(coeff, 2) * (-1 if sine else 1)
    return result


def bracket(psi, f, sine=True):
    out = defaultdict(Q)
    for (a, b), u in expand(psi, False).items():
        for (p, q), v in expand(f, sine).items():
            out[a + p, b + q] -= (a*q - b*p) * u * v
    assert out[0, 0] == 0
    return {k:v for k,v in out.items() if v}


def form(output, lam):
    return sum((a*a + b*b - lam) * v*v for (a,b),v in output.items())


def check(m, n, c, f, sine=True):
    assert m > 0 and n > 0
    return form(bracket({(m,n):1, (m,-n):c}, f, sine), m*m+n*n)


def product(m,n,f,sine=False):
    # -cos(mx) cos(ny) multiplies the unit-amplitude sum by -1/2.
    return check(m,n,1,f,sine)/4


def benchmarks():
    f = {(1,0):1, (7,0):Q(-37,3026), (5,0):Q(-37,3026),
         (1,4):Q(1,34), (1,-4):Q(1,34)}
    print("Equation (17)", product(3,2,f))
    a,b,c,d = Q(139425,1899113),-Q(33231,3798226),-Q(66661217,854600850),-Q(19375654,427300425)
    f = {(1,0):1, (1,4):a/2, (1,-4):a/2, (1,8):b/2, (1,-8):b/2,
         (5,0):(c-d)/2, (3,0):(c+d)/2}
    print("Equation (18)", product(2,2,f))
    f = {(1,0):1, (1,2):Q(1,10), (3,0):-Q(1,20), (5,0):Q(1,100)}
    print("Theorem 4", product(1,1,f,True))
    assert product(1,1,f,True)==-Q(3,800)
    print("Theorem 4 test with c=1/2", check(1,1,Q(1,2),f))
    print("Theorem 4 test with c=0", check(1,1,0,f))


def sector(i,j,m=1,n=1):
    # cos((i+1/2)u) sin((j+1/2)v) with u=mx+ny, v=mx-ny
    return {((i+j+1)*m, (i-j)*n):Q(1,2), ((j-i)*m, -(i+j+1)*n):Q(1,2)}


if __name__ == "__main__":
    benchmarks()


def folded(c, coeffs):
    """Scaled Q via a different calculation on the 4*pi square."""
    d = defaultdict(Q)
    for (i,j), a in coeffs.items():
        p,q = 2*i+1, 2*j+1
        d[i+1,j] += q*a
        d[i-1 if i else 0,j] += (-1 if i else 1)*q*a
        d[i,j-1 if j else 0] += c*p*a
        d[i,j+1] -= c*p*a
    return Q(sum(((2*i+1)**2+(2*j+1)**2-4)*v*v for (i,j),v in d.items()),64)


def unfold(coeffs,m,n):
    f = defaultdict(Q)
    for (i,j), a in coeffs.items():
        for k,b in sector(i,j,m,n).items():
            f[k] += a*b
    return dict(f)


def crosscheck():
    # Arbitrary combinations exposing every quadratic cross term through size 4.
    modes = [(i,j) for i in range(4) for j in range(4)]
    count = 0
    for c in (Q(-3,2), Q(0), Q(1,5), Q(1,2), Q(1), Q(7)):
        for m,n in ((1,1), (2,3), (6,2)):
            for k,a in enumerate(modes):
                for b in modes[k:]:
                    coeffs = {a:1, b:2}
                    assert check(m,n,c,unfold(coeffs,m,n)) == m*m*n*n*(m*m+n*n)*folded(c,coeffs)
                    count += 1
    print("Original versus doubled torus checks", count)


if __name__ == "__main__":
    crosscheck()


def verify_explicit(matrix, D, abc, interval):
    """Read coefficients independently. Interpolate using physical modes only."""
    s = {(i,j):v for i,row in enumerate(matrix) for j,v in enumerate(row)}
    for m,n in ((1,1), (1,4), (6,2), (17,3)):
        f = unfold(s,m,n)
        norm = form(expand(f,True),0)
        lam = m*m+n*n
        assert 16*norm == lam*D
        H = lambda c: 64*check(m,n,c,f)/(m*m*n*n*lam)
        a = H(0)
        b = (H(1)-H(-1))/2
        d = H(1)-a-b
        assert (a,b,d) == abc and d>0
        margins = tuple(-25*H(c)-4*D for c in interval)
        assert min(margins)>0
        assert H(-interval[0])>0  # negative ratio needs a change of phase
    print("D, H, time margins", D, abc, tuple(map(str,margins)))


def explicit_checks():
    V = [[100,0,-1],[-15,-7,0],[-1,2,1]]
    W = [[100,-2,0],[-25,-4,1],[2,3,1]]
    verify_explicit(V,23370,(63376,-187504,118868),(Q(3,5),Q(1)))
    verify_explicit(W,27072,(56568,-226112,202876),(Q(1,2),Q(3,5)))
    # Five terms suffice at c=1/2 for the spatial sign alone.
    s = {(0,0):34,(1,0):-8,(2,0):1,(0,1):-1,(1,1):-1}
    for c in (Q(0),Q(1),Q(-1),Q(1,2)):
        assert folded(c,s) == (4697*c*c-4778*c+1214)/16
        assert folded(c,s) == check(1,1,c,unfold(s,1,1))/2
    print("Five-mode Q/(m²n²λ) at c=1/2", folded(Q(1,2),s))


if __name__ == "__main__":
    explicit_checks()
