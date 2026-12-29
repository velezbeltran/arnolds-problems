"""An explicit rational all-real quintic with seven maxima (1983-5).

Exact rationals with independently checkable centers and radii.
Only standard Python 3. Assertions must be enabled.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations
from math import comb

b = F('0.1651648')
c = 1 + b*b
r, s = b-F('0.0002'), b-F('0.0001')
eps = F(1,10**3)


def coefficients():
    # p = ((x-a)^2-h)((x-d)^2+g)
    a, h, d, g = map(F, ('1.00575149', '.72157621', '.39652921', '.00009430'))
    p = [F(0)]*5
    for j,t in enumerate((a*a-h,-2*a,1)):
        for k,u in enumerate((d*d+g,-2*d,1)):
            p[j+k] += t*u
    qp = list(map(F, ('.23887059','-2.05950026','6.11532560',
                      '-6.68479417','.94050436'))) + [2*b**3+6*b]
    # Inner G = Y^3 / 3 + p(x) Y + q(x), Y = -y - b x^2
    poly = Counter()
    for j in range(4):
        poly[2*j,3-j] -= comb(3,j)*b**j/3
    for j,t in enumerate(p):
        poly[j,1] -= t
        poly[j+2,0] -= b*t
    for j,t in enumerate(qp):
        poly[j+1,0] += t/(j+1)
    assert poly[6,0] == 0
    assert (poly[0,3],poly[2,2],poly[4,1]) == (-F(1,3),-b,-c)
    # Insert the outer terms in the physical variables.
    f = Counter({(i,j):t*eps**(6-i-2*j) for (i,j),t in poly.items() if t})
    f[2,3] += 1
    f[0,4] += (1/r+1/s)/4
    f[0,5] -= 1/(5*r*s)
    assert max(i+j for i,j in f)==5
    return f


def derivative(f,axis):
    return {(i-1,j) if axis==0 else (i,j-1): t*(i,j)[axis]
            for (i,j),t in f.items() if (i,j)[axis]}


def evaluate(f,x,y):
    return sum(t*x**i*y**j for (i,j),t in f.items())


centers = [
    (292859494395135161617622, 33930112669155158743),
    (386614786180796860829036, -16616112676461259424),
    (411641439828465064621988, -17080866469228164632),
    (512279074887557221449459, 36968723982876228884),
    (566322839902160310660173, 70663922408300723436),
    (646755011494577618606418, 123698999003721658254),
    (791959475422259305558801, 221595242622644636667),
    (1050345688006346009298738, 372470796635546987793),
    (399730074798246873977268, -32476933496331554911),
    (1429821202195410849333209, -1098223496449721849680),
    (7804867982914602545789, 164964783870507923970555193),
    (14786230312502609499969, 165064859046901566101768596),
    (-1275269251594682006288154, 165231149889587071262595252),
    (842705340066169054376941, 165162573359946452864414606),
    (-10136630357356533408186760, 166699502088552808755947006),
    (14746851629559791742105521, 167474196008512503393258322),
]


def certify(f,x,y):
    fx,fy = derivative(f,0),derivative(f,1)
    aa,ab,bb = derivative(fx,0),derivative(fx,1),derivative(fy,1)
    def inverse(x,y):
        A,B,C = (evaluate(t,x,y) for t in (aa,ab,bb))
        delta = A*C-B*B
        assert delta
        return C/delta,-B/delta,A/delta,delta,A
    # Validate the supplied center directly.
    rho=F(1,10**21)
    def err(z):
        return sum(abs(t)*((abs(x)+rho)**i*(abs(y)+rho)**j
                           -abs(x)**i*abs(y)**j) for (i,j),t in z.items())
    u,v,w,delta,A = inverse(x,y)
    g,h=evaluate(fx,x,y),evaluate(fy,x,y)
    shift=max(abs(u*g+v*h),abs(v*g+w*h))
    row1,row2 = err(aa)+err(ab),err(ab)+err(bb)
    lipschitz=max(abs(u)*row1+abs(v)*row2,abs(v)*row1+abs(w)*row2)
    assert 10**6 * (shift+rho*lipschitz) < rho
    kind='saddle' if delta<0 else ('maximum' if A<0 else 'minimum')
    return x,y,rho,kind


def main():
    if not __debug__:
        raise RuntimeError('enable assertions')
    f=coefficients()
    assert 4*c > 9*r*s  # derivative of leading form at (1,t) is negative
    assert {(i,j):t for (i,j),t in f.items() if i+j==5 and i!=5} == {
        (4,1):-c, (2,3):1, (0,5):-1/(5*r*s)}
    boxes=[certify(f,F(x,10**27),F(y,10**27)) for x,y in centers]
    for (x,y,t,_),(X,Y,T,_) in combinations(boxes,2):
        assert max(abs(x-X),abs(y-Y))>t+T
    counts=Counter(k for _,_,_,k in boxes)
    assert counts=={'maximum':7,'minimum':1,'saddle':8}
    print(counts)


if __name__=='__main__':
    main()
