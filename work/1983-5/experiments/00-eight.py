"""Explicit all-real quintic with eight local maxima. See proofs/00-eight.md.

Every computation below is exact over the rationals. Use Python 3 without -O.
The first eight boxes are in the small-scale chart. They are transformed
to physical coordinates before comparison with the other eight boxes.
"""
from fractions import Fraction as F
from itertools import combinations
from collections import Counter

A = [F(6161931,8457445), F(14567366,1691489), F(295910539,33829780)]
B = [F(16190279,42287225), F(14567366,1691489), F(6897051291,84574450),
     F(2107455173,169148900), F(1164422,42287225), F(-7,100)]
p = [F(0),F('-1.026'),F(2),F(-1)]
q = [F(t,10**8) for t in (261567655,-818438995,802702120,-172731065,-73350954)]
s=q[-1]/(5*B[-1])
eps=F(1,10**8)
dx,dy=eps**3/s,eps**5/s**2
inner = {(0,3):F(1,3)}
inner.update({(i,1):t for i,t in enumerate(p) if t})
inner.update({(i+1,0):t/(i+1) for i,t in enumerate(q)})
outer = {(i,j):t*dy**(3-j)/dx**i for (i,j),t in inner.items()}
assert outer[5,0] == B[-1]
outer.update({(i,4-i):t for i,t in enumerate(A)})
outer.update({(i,5-i):t for i,t in enumerate(B[:-1])})
small = {(i,j):t*dx**i*dy**(j-3) for (i,j),t in outer.items()}

centers = [
    (631039018774784030617236916, -319862111320364489692305970),
    (982065844496091601237623053, -160778122841414867867136211),
    (1270509012104846590429968002, -354969000236041274445384446),
    (1663143044536849441680023199, -880127129508800300076051851),
    (1902658484396670678149764123, -1264808870654519002208854623),
    (2010561667565831407874582730, -1451044913417641378912947534),
    (2570134369013782082060470149, -2530421913054217453616182130),
    (987685819391000996564098632, 160715822525595371993264388),
    (2666666680499755559668653995, -333333334916630823179539039),
    (0, -1000000000000000000000000000),
    (-124999961950367425803137355, -125000032764143302590804891),
    (-181818065306217586874603418, -90909140303630422222871754),
    (65645457028200575910576, -75260284606988802331),
    (-44710559987822057059323152, -373301820627475473637586970),
    (-132115243245124004338060059, -119192358854593061182205771),
    (-193167797422933353322121801, -86337855590715896771065556),
]


def derivative(f,axis):
    return {(i-1,j) if axis==0 else (i,j-1): t*(i,j)[axis]
            for (i,j),t in f.items() if (i,j)[axis]}


def evaluate(f,x,y):
    return sum(t*x**i*y**j for (i,j),t in f.items())


def certify(f,x,y):
    fx,fy = derivative(f,0),derivative(f,1)
    aa,ab,bb = derivative(fx,0),derivative(fx,1),derivative(fy,1)
    def inverse(x,y):
        A,B,C = (evaluate(t,x,y) for t in (aa,ab,bb))
        delta = A*C-B*B
        assert delta
        return C/delta,-B/delta,A/delta,delta,A
    # Check the supplied center directly.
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
        raise RuntimeError("enable assertions")
    assert max(i+j for i,j in outer)==5
    assert all(outer[i,5-i]==B[i] for i in range(6))
    boxes=[]
    for k,(a,b) in enumerate(centers):
        x,y,r,kind = certify(small if k<8 else outer,F(a,10**27),F(b,10**27))
        sx,sy = (dx,dy) if k<8 else (1,1)
        boxes.append((x*sx,y*sy,r*sx,r*sy,kind))
        print("inner" if k<8 else "outer", k+1, kind)
    for (x,y,r,t,_),(X,Y,R,T,_) in combinations(boxes,2):
        assert abs(x-X)>r+R or abs(y-Y)>t+T
    counts=Counter(b[-1] for b in boxes)
    assert counts=={"maximum":8,"saddle":8}
    print(counts)


if __name__=="__main__":
    main()
