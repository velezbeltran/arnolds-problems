"""Verify four simultaneous zero maxima in a family with three fixed nodes."""
import runpy
from fractions import Fraction as F
from math import factorial
from pathlib import Path

uniform=runpy.run_path(str(Path(__file__).with_name('08-six.py')))
lib=uniform['lib']
der=uniform['derivative']
mons=uniform['nodes']['monomials']
fixed=[(0,0),(1,0),(0,1)]
scale=10**46
coeff=[F(x,scale) for x in (
    -6201380000000000000000000000000000000000000000,
    -393750000000000000000000000000000000000000000,
    -1737260000000000000000000000000000000000000000,
    3947458369781820734379346920099561188552190977,
    526790000000000000000000000000000000000000000,
    -4270030000000000000000000000000000000000000000,
    -2422544472090233919072548972015815044424954311,
    478634294003292980138119824724675465832673077,
    505944441938285787490781797121465788031889099,
)]
extra=[(F(x,scale),F(y,scale)) for x,y in (
    (8086917788278501370158968739020354376292216431, -492022990197219507480609072452591042996307097),
    (5412282753061451690126037819761975521732657059, 7771440481880696675522024186024359235031575299),
    (21104452748600975622470104356176976046353955331, -4657061500700451127055759428199370154425778659),
    (-3140491824044485004705913898501896334261087590, -3522271858241401110621782583741470924480118319),
)]
eps=F(1,10**22)


def solve(rows,rhs):
    n=len(rows)
    a=[list(map(F,row))+[F(v)] for row,v in zip(rows,rhs)]
    for j in range(n):
        i=next(k for k in range(j,n) if a[k][j])
        a[i],a[j]=a[j],a[i]
        a[j]=[v/a[j][j] for v in a[j]]
        for k in range(n):
            if k!=j:
                a[k]=[u-a[k][j]*v for u,v in zip(a[k],a[j])]
    return [r[-1] for r in a]


def poly(c):
    # Nine independent second-derivative constraints at three prescribed points.
    rows=[[der({m:1},i,2-i,x,y) for m in mons] for x,y in fixed for i in range(3)]
    rows+=[[int(j==k) for j in range(18)] for k in (7,10,11,12,13,14,15,16,17)]
    return dict(zip(mons,solve(rows,[0]*9+c)))


def h(f,g):
    out={}
    for (i,j),x in f.items():
        for (k,m),y in g.items():
            v=i*(i-1)*m*(m-1)-i*j*k*m
            if v:
                b=i+k-2,j+m-2
                out[b]=out.get(b,0)+v*x*y
    return out


def add(f,g,n=1):
    return {k:f.get(k,0)+n*g.get(k,0) for k in set(f)|set(g)}


def diff(f,g):
    return add(h(f,g),h(g,f))


class Check(uniform['Uniform']):
    fixed_count=3
    def extra_leaf(self,controls,index,level):
        diameter=F(8,2**(level//2))
        if diameter>=self.limit[index]:
            return False
        return all(uniform['negative'](e) for c in controls for e in uniform['edges'](c))


def terms():
    f=poly(coeff)
    ids=[3,6,7,8]
    base=[poly([int(i==j) for j in range(9)]) for i in ids]
    matrix=[[der(diff(f,g),0,0,*p) for g in base] for p in extra]
    ds=[]
    for i in range(4):
        col=solve(matrix,[int(i==j) for j in range(4)])
        c=[0]*9
        for k,v in zip(ids,col):
            c[k]=eps*F(round(10**12*v),10**12)
        ds.append(poly(c))
    assert abs(f[5,0])>sum(abs(d[5,0]) for d in ds)
    for g in [f]+ds:
        for x,y in fixed:
            assert all(not der(g,i,2-i,x,y) for i in range(3))
    first=[diff(f,d) for d in ds]
    second=[h(d,d) for d in ds]+[diff(d,u) for i,d in enumerate(ds) for u in ds[i+1:]]
    return h(f,f),first+second


def main():
    base,variation=terms()
    c=Check(128,100000)
    c.limit=[]
    for i,p in enumerate(extra):
        z=[der(g,0,0,*p) for g in variation]
        margin=z[i]-abs(der(base,0,0,*p))-sum(abs(x) for j,x in enumerate(z) if i!=j)
        assert margin>0
        slope=sum(abs(der(g,j,1-j,*p)) for g in [base]+variation for j in (0,1))
        c.limit.append(margin/slope)
    # The whole parameter box lies in the convex hull of these controls.
    controls=[add(base,g,s*len(variation)) for g in variation for s in (-1,1)]
    a,b=uniform['a'],uniform['b']
    shifted=[]
    for h0 in controls:
        for p in fixed:
            assert all(not der(h0,i,j,*p) for i,j in [(0,0),(0,1),(1,0)])
        shifted.append(lib['primitive']({(i,j):F(der(h0,i,j,a,b),factorial(i)*factorial(j))
                         for i in range(7) for j in range(7-i)}))
    points=[((x-a+4)/8,(y-b+4)/8,i) for i,(x,y) in enumerate(fixed+extra)]
    assert all(0<x<1 and 0<y<1 for x,y,_ in points)
    charts=['center','left','right','bottom','top']
    c.children=iter([(points if k==0 else [],[lib['chart'](g,name,4,4) for g in shifted])
                     for k,name in enumerate(charts)])
    answer=c.run(shifted[0],4,4)
    print(answer,c.nesting,dict(c.cells))
    assert c.cells['fixed']==3 and c.cells['extra']==4
    assert answer==(2,0,2) and c.nesting==((-1,((1,()),)*2),)


if __name__=='__main__':
    main()
